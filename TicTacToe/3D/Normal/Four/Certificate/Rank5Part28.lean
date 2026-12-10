module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1048009_1003000001800 : Winning 28 0x1048009 0x1003000001800 :=
  nodePacked 39 1 false
    [(0x4000400000006, .force 51 27 (.force 19 35 (.force 16 17 (.force 20 28 (.force 60 40 (.force 30 45 (.fork 22 26 41))))))),
    (0xfff2ff4bf6f967f0, .force 2 1 (.force 34 50 (.fork 51 17 27))),
    (0x8020000, .force 2 1 (.force 10 5 (.force 14 6 (.force 50 34 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))),
    (0x8000000000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 50 34 (.force 26 38 (.force 25 27 (.force 22 30 (.fork 42 58 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048009_1007000001000 : Winning 28 0x1048009 0x1007000001000 :=
  nodePacked 39 1 false
    [(0x4000000000006, .force 51 27 (.force 19 35 (.fork 17 16 34))),
    (0xfff2ff0bf6f96ff0, .force 51 27 (.force 2 1 (.fork 34 17 50))),
    (0x408020000, .force 11 7 (.force 10 5 (.force 8 9 (.force 40 56 (.force 60 20 (.force 22 41 (.fork 30 26 45)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240101009_1001222000008000,
     True.intro⟩

public theorem win_1048009_100b000001000 : Winning 28 0x1048009 0x100b000001000 :=
  nodePacked 38 1 false
    [(0x4000400004006, .force 7 11 (.force 5 10 (.force 6 4 (.force 22 54 (.force 60 41 (.fork 30 26 45)))))),
    (0xfffaff0bfafb2b90, .force 2 1 (.force 50 34 (.force 14 26 (.fork 10 5 6)))),
    (0x4000460, .force 2 1 (.force 34 50 (.force 42 46 (.force 51 17 (.force 35 19 (.force 41 44 (.fork 22 60 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_12620000 : Winning 28 0x1081009 0x12620000 :=
  nodePacked 29 1 false
    [(0xfff6ffe04800eff6, .force 48 36 (.force 32 16 (.force 35 51 (.fork 33 18 34)))),
    (0x9001f84050000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2600284_105b,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2600284_114b,
     True.intro⟩

public theorem win_1081009_12700000 : Winning 28 0x1081009 0x12700000 :=
  nodePacked 23 1 false
    [(0xfff6ffe04800eff6, .force 51 35 (.force 17 34 (.force 18 16 (.fork 48 33 36)))),
    (0x9001f84050000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1881009_12720000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1881009_32700000,
     True.intro⟩

public theorem win_1081009_12d00000 : Winning 28 0x1081009 0x12d00000 :=
  nodePacked 21 1 false
    [(0xfff6ffe0ec00eff6, .force 51 35 (.force 17 34 (.force 18 16 (.fork 48 33 36)))),
    (0x9001f00070000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_12e00000 : Winning 28 0x1081009 0x12e00000 :=
  nodePacked 20 1 false
    [(0xeefffeffcc05eee6, .force 40 60 (.fork 8 4 56)),
    (0x1100010000000110, .force 48 36 (.force 18 33 (.fork 16 17 32)))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1181009_12e20000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1181009_32e00000,
     True.intro⟩

public theorem win_1081009_32600000 : Winning 28 0x1081009 0x32600000 :=
  nodePacked 17 1 false
    [(0xfff7fff30c05eff6, .fork 51 34 35),
    (0x8000c00000000, .force 48 36 (.fork 18 16 33))]
    [20, 23, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a1009_32700000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a1009_32e00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a1009_72600000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a1009_b2600000,
     True.intro⟩

public theorem win_1081009_1000012400004 : Winning 28 0x1081009 0x1000012400004 :=
  nodePacked 42 1 false
    [(0x7fb6a9b3cc95efb2, .force 51 35 (.force 34 17 (.force 46 38 (.fork 63 21 29)))),
    (0x40524400000040, .force 51 35 (.force 63 21 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))),
    (0x8000800220000, .force 8 4 (.force 9 6 (.force 40 56 (.force 43 41 (.force 23 63 (.force 27 31 (.fork 11 10 59))))))),
    (0x8000000020000000, .force 8 4 (.force 6 9 (.force 35 51 (.force 40 56 (.force 41 43 (.force 44 38 (.force 32 36 (.force 33 34 (.fork 37 45 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_1000012400010 : Winning 28 0x1081009 0x1000012400010 :=
  nodePacked 15 1 false
    [(0x6666, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0xfffeffffecb70980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_1000012400020 : Winning 28 0x1081009 0x1000012400020 :=
  nodePacked 21 1 false
    [(0x7b56bbb3ec95eec6, .force 42 63 (.force 4 8 (.force 51 35 (.force 34 17 (.fork 38 46 55))))),
    (0x420000000000110, .force 51 35 (.force 17 34 (.force 16 18 (.force 63 42 (.force 59 55 (.force 23 43 (.fork 31 26 27))))))),
    (0x88404c00020000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 8 4 56))))),
    (0x8000040000000000, .force 6 9 (.force 8 4 (.force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 56 40 (.force 41 11 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_1000012400040 : Winning 28 0x1081009 0x1000012400040 :=
  nodePacked 21 1 false
    [(0x7736bbb3ec95eea6, .force 51 35 (.force 4 8 (.force 34 17 (.force 38 55 (.fork 42 46 63))))),
    (0x110, .force 51 35 (.force 17 34 (.force 16 18 (.force 63 42 (.force 59 55 (.force 23 43 (.fork 31 26 27))))))),
    (0x888400c00020000, .force 8 4 (.force 40 56 (.force 42 63 (.force 41 43 (.fork 1 2 61))))),
    (0x8000040000000000, .force 8 4 (.force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 56 40 (.force 41 11 (.fork 1 2 61))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1281009_1004012400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1281009_41000012400040,
     True.intro⟩

public theorem win_1081009_1000012400100 : Winning 28 0x1081009 0x1000012400100 :=
  nodePacked 42 1 false
    [(0x7776335740066e76, .force 51 35 (.force 63 21 (.force 29 46 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x888088a088918080, .force 2 1 (.force 6 9 (.force 51 35 (.force 34 17 (.force 38 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x8400804000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 63 21 (.force 23 43 (.force 31 27 (.fork 15 5 47))))))),
    (0x20000000, .force 51 35 (.force 17 34 (.force 63 21 (.force 23 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1800201009_1164000000010,
     True.intro⟩

public theorem win_1081009_1000012400200 : Winning 28 0x1081009 0x1000012400200 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 8 4 (.force 35 51 (.force 40 56 (.force 42 43 (.force 38 44 (.force 46 34 (.fork 63 21 29))))))),
    (0x110, .force 1 2 (.force 35 51 (.force 38 44 (.force 21 61 (.force 42 63 (.force 34 46 (.force 32 33 (.force 43 40 (.fork 47 37 39))))))))),
    (0x4eeef0ffec97ece0, .force 8 4 (.force 40 56 (.force 1 2 (.force 42 43 (.fork 21 61 63))))),
    (0x40000200000, .force 2 1 (.force 8 4 (.force 51 35 (.force 56 40 (.force 11 26 (.force 15 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))),
    (0x9110090000000000, .force 35 51 (.force 1 2 (.force 38 44 (.force 21 61 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_1000012400400 : Winning 28 0x1081009 0x1000012400400 :=
  nodePacked 21 1 false
    [(0x7b56bbb3ec95eae6, .force 51 35 (.force 34 17 (.force 42 63 (.force 38 46 (.fork 4 8 55))))),
    (0x20000000000110, .force 51 35 (.force 17 34 (.force 16 18 (.force 63 42 (.force 59 55 (.force 23 43 (.fork 31 26 27))))))),
    (0x88404c00020000, .force 8 4 (.force 40 56 (.force 42 63 (.force 41 43 (.fork 1 2 61))))),
    (0x8400040000000000, .force 6 9 (.force 8 4 (.force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 56 40 (.force 41 11 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_10000012400080 : Winning 28 0x1081009 0x10000012400080 :=
  nodePacked 37 1 false
    [(0xffe6ffc0ecb0ef76, .force 51 35 (.force 17 34 (.force 18 16 (.fork 48 33 36)))),
    (0x9001f00070000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081009_10002012400000 : Winning 28 0x1081009 0x10002012400000 :=
  nodePacked 7 1 false
    [(0xf7edfbdfecb7cc06, .force 4 8 (.fork 6 5 9)),
    (0x800040000000370, .force 51 35 (.force 17 34 (.force 18 16 (.fork 48 33 36))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1081089_10002012402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1081089_12002012400000,
     True.intro⟩

public theorem win_1089001_12500010 : Winning 28 0x1089001 0x12500010 :=
  nodePacked 21 1 false
    [(0xffceffcfe8876bce, .force 5 10 (.force 37 53 (.fork 48 26 36))),
    (0x20000000000420, .force 63 42 (.force 31 47 (.force 26 16 (.fork 48 36 37)))),
    (0x1000004000000, .force 10 5 (.force 14 13 (.force 63 42 (.force 31 47 (.force 23 27 (.force 3 43 (.fork 2 1 6))))))),
    (0x10002000000000, .force 36 48 (.force 5 10 (.force 13 14 (.force 1 9 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1289001_1012500010,
     True.intro⟩

public theorem win_1089001_1012400010 : Winning 28 0x1089001 0x1012400010 :=
  nodePacked 21 1 false
    [(0x7bce7bcee8866bce, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000000000420, .force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 16 18 26)))))),
    (0x21802100010000, .force 5 10 (.force 13 14 (.force 1 9 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))),
    (0x4000000, .force 13 14 (.force 63 42 (.force 29 46 (.force 61 45 (.force 1 41 (.force 9 5 (.fork 3 2 6))))))),
    (0x40000000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))))),
    (0x8000000000000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 26 (.fork 3 2 18))))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1289001_1012500010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1289001_10001012400010,
     True.intro⟩

public theorem win_1089001_1012400020 : Winning 28 0x1089001 0x1012400020 :=
  nodePacked 63 1 false
    [(0xeef9eef8ca70e0e, .force 29 46 (.force 8 4 (.force 13 14 (.force 40 56 (.force 45 61 (.fork 60 20 30)))))),
    (0x7110610020006150, .force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.force 16 18 (.fork 21 26 42)))))),
    (0x40100080, .force 31 47 (.force 27 23 (.force 21 42 (.force 26 16 (.force 14 13 (.force 38 50 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1012400100 : Winning 28 0x1089001 0x1012400100 :=
  nodePacked 42 1 false
    [(0x7bdefbce08966ade, .force 10 5 (.force 26 58 (.force 21 63 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 14 13 (.force 63 21 (.force 47 31 (.force 37 32 (.force 26 48 (.force 38 50 (.fork 46 29 34))))))),
    (0x421002144010000, .force 13 14 (.force 5 10 (.force 9 1 (.force 63 21 (.force 31 47 (.force 23 27 (.fork 3 6 43))))))),
    (0x80000000a0200000, .force 10 5 (.force 14 13 (.force 2 6 (.force 26 58 (.force 38 50 (.force 34 46 (.force 17 51 (.force 16 18 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1012400200 : Winning 28 0x1089001 0x1012400200 :=
  nodePacked 63 1 false
    [(0x35de79ce689668da, .force 31 47 (.force 21 42 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x4800000000010104, .force 10 5 (.force 42 21 (.force 26 58 (.force 37 48 (.fork 47 31 32))))),
    (0x21042104200420, .force 31 47 (.force 29 46 (.force 8 4 (.force 13 14 (.force 40 56 (.force 45 61 (.fork 60 20 30))))))),
    (0x800080000000, .force 29 46 (.force 21 42 (.force 8 4 (.force 13 14 (.force 40 56 (.force 45 61 (.fork 60 20 30)))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600204_4008000000081048,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600204_4000000800081048,
     True.intro⟩

public theorem win_1089001_1012400400 : Winning 28 0x1089001 0x1012400400 :=
  nodePacked 63 1 false
    [(0xffd0bcf0c950bfa, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x6002702060026004, .force 8 4 (.force 40 56 (.force 31 47 (.force 23 27 (.force 43 3 (.fork 42 21 41)))))),
    (0x840080200000, .force 29 46 (.force 8 4 (.force 13 14 (.force 40 56 (.force 45 61 (.fork 60 20 30)))))),
    (0x1000000000000000, .force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.force 16 18 (.fork 21 26 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1012402000 : Winning 28 0x1089001 0x1012402000 :=
  nodePacked 37 1 false
    [(0x7bde7bcee8964bde, .force 5 10 (.force 21 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 8 4 (.force 48 26 (.force 32 16 (.force 42 47 (.force 40 56 (.force 41 43 (.force 45 33 (.fork 60 20 30)))))))),
    (0x8420840000210000, .force 8 4 (.force 10 5 (.force 26 48 (.force 56 40 (.fork 11 9 41))))),
    (0x104000000, .force 8 4 (.force 5 10 (.force 40 56 (.force 21 53 (.force 42 63 (.force 41 43 (.force 45 33 (.fork 60 20 30)))))))),
    (0x1000000000000, .force 4 8 (.force 5 10 (.force 21 53 (.force 55 38 (.force 63 42 (.force 59 51 (.force 31 47 (.force 23 27 (.fork 7 6 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1012404000 : Winning 28 0x1089001 0x1012404000 :=
  nodePacked 3 1 false
    [(0xffffffefecb72006, .force 7 11 (.force 5 10 (.fork 6 4 9))),
    (0xff0, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1000012400008 : Winning 28 0x1089001 0x1000012400008 :=
  nodePacked 41 1 false
    [(0xfefefcfda8b360c6, .force 8 4 (.force 56 40 (.force 11 26 (.fork 10 5 9)))),
    (0x100010040000010, .force 5 10 (.force 13 14 (.force 1 9 (.force 21 61 (.force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 16 18 26)))))))))),
    (0x4000e20, .force 13 14 (.force 8 4 (.force 40 56 (.force 42 43 (.force 63 21 (.force 29 46 (.force 45 61 (.fork 60 20 30))))))))]
    [8, 18, 33] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1800409001_1124000000018,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1800409001_1124200000008,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1800409001_1124000040008,
     True.intro⟩

public theorem win_1089001_1000012400010 : Winning 28 0x1089001 0x1000012400010 :=
  nodePacked 3 1 false
    [(0x6666, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0xfffeffffecb70980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1000012400020 : Winning 28 0x1089001 0x1000012400020 :=
  nodePacked 63 1 false
    [(0xefe9eff8ca70e0e, .force 29 46 (.force 8 4 (.force 13 14 (.force 45 61 (.force 40 56 (.fork 60 20 30)))))),
    (0x7100610020006150, .force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.force 16 18 (.fork 21 26 42)))))),
    (0x40100080, .force 21 42 (.force 31 47 (.force 26 16 (.force 14 13 (.force 38 50 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1000012400040 : Winning 28 0x1089001 0x1000012400040 :=
  nodePacked 38 1 false
    [(0xecf0f09fe8b70006, .force 8 4 (.force 14 13 (.force 26 50 (.force 56 40 (.force 11 41 (.fork 10 5 9)))))),
    (0x13000b0000000908, .force 10 5 (.force 14 13 (.force 26 50 (.force 42 58 (.force 46 34 (.fork 63 21 29)))))),
    (0x2000000420, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 3 35 (.force 2 1 (.force 50 18 (.fork 14 13 26))))))))),
    (0x6000004006280, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))))),
    (0x8040000000000, .force 13 14 (.force 8 4 (.force 40 56 (.force 60 20 (.force 45 30 (.force 29 61 (.force 46 63 (.force 44 47 (.force 41 35 (.force 36 32 (.fork 37 33 39)))))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1802009001_1124000000300,
     True.intro⟩

public theorem win_1089001_1000012400100 : Winning 28 0x1089001 0x1000012400100 :=
  nodePacked 63 1 false
    [(0x7fc0bdf0c950efa, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x3800b000c0000004, .force 42 21 (.force 10 5 (.force 26 58 (.force 14 13 (.force 38 50 (.fork 46 29 34)))))),
    (0x2000000006000, .force 10 5 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.force 16 18 (.fork 21 26 42))))))),
    (0x4000402020220000, .force 31 47 (.force 23 27 (.force 10 5 (.force 3 43 (.force 35 51 (.force 2 1 (.fork 14 6 13)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2004600204_1040000041048,
     True.intro⟩

public theorem win_1089001_1000012400200 : Winning 28 0x1089001 0x1000012400200 :=
  nodePacked 51 1 false
    [(0x71d6f57704376576, .force 27 39 (.force 23 31 (.force 3 35 (.force 43 63 (.fork 11 7 59))))),
    (0x800088888000888, .force 14 13 (.force 8 4 (.force 34 17 (.force 40 56 (.force 60 20 (.force 30 45 (.force 46 62 (.force 42 38 (.fork 63 21 29))))))))),
    (0x8000000000800000, .force 34 17 (.force 8 4 (.force 40 56 (.force 10 5 (.force 35 3 (.force 39 27 (.force 43 47 (.force 41 42 (.force 44 38 (.fork 32 33 36)))))))))),
    (0x420000060000000, .force 27 39 (.force 3 35 (.force 11 7 (.force 43 59 (.fork 23 31 63)))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006400820_8000020080008401,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006400820_820080008401,
     True.intro⟩

public theorem win_1089001_1000012400400 : Winning 28 0x1089001 0x1000012400400 :=
  nodePacked 63 1 false
    [(0xefe9eff8ca70aaa, .force 29 46 (.force 8 4 (.force 13 14 (.force 45 61 (.force 40 56 (.fork 60 20 30)))))),
    (0x40100004, .force 8 4 (.force 40 56 (.force 31 47 (.force 23 27 (.force 43 3 (.fork 42 21 41)))))),
    (0x7100610020006150, .force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.force 16 18 (.fork 21 26 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_1000012402000 : Winning 28 0x1089001 0x1000012402000 :=
  nodePacked 7 1 false
    [(0xfffcffdfecb74a0e, .force 5 10 (.fork 4 6 8)),
    (0x20, .force 3 11 (.force 4 8 (.force 51 35 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59))))))),
    (0x40, .force 8 4 (.force 10 5 (.fork 11 3 9))),
    (0x100, .force 5 10 (.force 6 4 (.fork 3 9 11))),
    (0x400, .force 4 8 (.force 6 5 (.fork 3 9 11)))]
    [4, 37, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1089081_1000012402010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1089081_1002012402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1089081_3000012402000,
     True.intro⟩

public theorem win_1089001_1000012404000 : Winning 28 0x1089001 0x1000012404000 :=
  nodePacked 63 1 false
    [(0x81000a800000ee6, .force 31 47 (.force 29 46 (.force 42 21 (.force 23 27 (.force 43 3 (.force 8 4 (.fork 40 41 56))))))),
    (0x880088000008, .force 42 21 (.force 29 46 (.force 10 5 (.force 26 58 (.force 8 4 (.force 56 40 (.fork 11 9 41))))))),
    (0x110, .force 31 47 (.force 10 5 (.force 27 23 (.force 51 39 (.force 17 34 (.force 16 18 (.fork 21 26 42))))))),
    (0x77ee775764372000, .force 31 47 (.force 23 27 (.force 3 43 (.force 2 1 (.force 11 7 (.force 8 4 (.fork 10 5 9))))))),
    (0x800000, .force 31 47 (.force 21 42 (.force 26 16 (.force 10 5 (.force 8 4 (.force 11 9 (.fork 56 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089001_10000012400010 : Winning 28 0x1089001 0x10000012400010 :=
  nodePacked 37 1 false
    [(0xffeeffcfe8a76fee, .fork 48 26 36),
    (0x4100000, .force 36 48 (.force 10 5 (.force 14 13 (.force 6 2 (.force 39 38 (.force 51 27 (.fork 3 9 35))))))),
    (0x1000000000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 21 53 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1804009001_100124001000100,
     True.intro⟩

public theorem win_1400288_100030000000900 : Winning 28 0x1400288 0x100030000000900 :=
  nodePacked 26 0 false
    [(0xfeeef0ddbabb7477, .force 18 30 (.force 37 52 (.fork 48 15 33))),
    (0x11002240048000, .force 12 6 (.force 25 27 (.force 19 28 (.fork 51 35 38))))]
    [42, 43] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2a01140_8000e000000090,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2a01140_8000d000000090,
     True.intro⟩

public theorem win_1401009_2b20000 : Winning 28 0x1401009 0x2b20000 :=
  nodePacked 29 1 false
    [(0x2000000000106, .force 9 6 (.force 48 36 (.force 33 18 (.force 41 60 (.force 37 45 (.force 15 26 (.fork 7 11 52))))))),
    (0x7fdb9b9dc0deef0, .force 2 1 (.force 63 46 (.force 62 42 (.fork 60 41 61)))),
    (0xf800464600000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401009_122a0000 : Winning 28 0x1401009 0x122a0000 :=
  nodePacked 29 1 false
    [(0xee7ffcbfcc80eee6, .force 8 4 (.force 40 56 (.fork 60 20 41))),
    (0x1180034000100110, .force 1 2 (.force 9 6 (.force 5 13 (.force 48 36 (.force 18 33 (.force 26 30 (.fork 15 10 37)))))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2601084_26b,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2601084_224b,
     True.intro⟩

public theorem win_1401009_22b00000 : Winning 28 0x1401009 0x22b00000 :=
  nodePacked 17 1 false
    [(0x3003200042006, .force 6 9 (.force 51 34 (.force 54 38 (.fork 60 41 57)))),
    (0xfffcffcddc09cff0, .force 1 2 (.force 33 49 (.fork 48 18 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401009_32280000 : Winning 28 0x1401009 0x32280000 :=
  nodePacked 17 1 false
    [(0x3001200040006, .force 8 4 (.force 40 56 (.fork 60 20 41))),
    (0xfffcffed0c91eff0, .force 1 2 (.force 48 36 (.fork 33 18 49)))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1421009_72280000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1421009_b2280000,
     True.intro⟩

public theorem win_1401009_11102008000 : Winning 28 0x1401009 0x11102008000 :=
  nodePacked 44 1 false
    [(0xefffeceeecbf6ff6, .fork 60 28 41),
    (0x10000000, .force 4 8 (.force 1 2 (.force 6 9 (.force 38 54 (.force 21 55 (.fork 41 35 60)))))),
    (0x20000000000, .force 2 1 (.force 28 60 (.force 20 16 (.force 21 23 (.fork 42 62 63))))),
    (0x1000000000000000, .force 4 8 (.force 1 2 (.force 6 9 (.force 38 54 (.force 21 55 (.fork 41 35 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401009_111002008000 : Winning 28 0x1401009 0x111002008000 :=
  nodePacked 32 1 false
    [(0xf002e00072006, .force 4 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))),
    (0xfff0eec0fcb84ff0, .force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401009_1020012000004 : Winning 28 0x1401009 0x1020012000004 :=
  nodePacked 21 1 false
    [(0x7dfef1ffec0fedf2, .force 23 20 (.fork 63 42 43)),
    (0x8000080000900000, .force 4 8 (.force 38 55 (.fork 6 9 54))),
    (0x200040000000000, .force 9 6 (.force 20 23 (.force 40 60 (.fork 8 4 56))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1601009_1020012000204,
     True.intro⟩

public theorem win_1401009_2000012002010 : Winning 28 0x1401009 0x2000012002010 :=
  nodePacked 37 1 false
    [(0xffecffcfe8af4766, .force 7 52 (.force 15 11 (.fork 48 26 36))),
    (0x11001004108880, .force 2 1 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401009_2002012000010 : Winning 28 0x1401009 0x2002012000010 :=
  nodePacked 13 1 false
    [(0x66, .force 60 41 (.force 40 20 (.force 56 8 (.fork 48 36 52)))),
    (0xfffdffdfecbfcd80, .force 1 2 (.fork 9 5 6)),
    (0x200, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401009_1011002000000080 : Winning 28 0x1401009 0x1011002000000080 :=
  nodePacked 56 1 false
    [(0xeeeefedffabf6e66, .fork 8 4 40),
    (0x10000000110, .force 2 1 (.force 6 9 (.force 42 62 (.force 63 21 (.force 46 29 (.fork 38 34 54))))))]
    [15, 26] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206208002_1000222040400000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206208002_1000222040000008,
     True.intro⟩

public theorem win_1401088_1000010110001 : Winning 28 0x1401088 0x1000010110001 :=
  nodePacked 32 1 false
    [(0xedb6ecb6eca0ed36, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x2401208000e0240, .force 15 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 51 38 (.fork 27 26 39)))))),
    (0x8014002000000, .force 60 41 (.force 37 52 (.force 42 47 (.force 62 2 (.force 15 11 (.force 30 45 (.fork 14 13 46)))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101401088_1001000010110001,
     True.intro⟩

public theorem win_1401088_1000110110000 : Winning 28 0x1401088 0x1000110110000 :=
  nodePacked 0 1 false
    [(0xfffefffeeeaeec06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 2 1 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1408041_1001004001004 : Winning 28 0x1408041 0x1001004001004 :=
  nodePacked 21 1 false
    [(0xff0effaffa9f6b0a, .force 38 54 (.force 4 55 (.fork 5 7 10))),
    (0xf00040000004b0, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1408041_1001004001020 : Winning 28 0x1408041 0x1001004001020 :=
  nodePacked 60 1 false
    [(0xfeef0edfa0b6f82, .force 40 20 (.force 41 3 (.force 42 43 (.force 62 2 (.fork 63 21 61))))),
    (0x400006020000000c, .force 38 54 (.force 30 45 (.force 20 40 (.force 28 16 (.force 23 21 (.force 31 29 (.fork 19 25 27))))))),
    (0x8010090000940010, .force 30 45 (.force 3 41 (.force 2 1 (.force 14 10 (.fork 62 42 46))))),
    (0x2000000000200000, .force 38 54 (.force 30 45 (.force 40 20 (.force 41 3 (.force 42 43 (.force 46 34 (.fork 62 2 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1408041_1001004001400 : Winning 28 0x1408041 0x1001004001400 :=
  nodePacked 42 1 false
    [(0xfba9babba9b2bba, .force 38 54 (.force 46 34 (.force 62 2 (.force 30 14 (.force 60 45 (.fork 63 21 61)))))),
    (0x6044204440004004, .force 21 63 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60)))))),
    (0x1000400000040000, .force 2 62 (.force 3 1 (.force 7 11 (.force 4 5 (.force 38 54 (.fork 21 55 63)))))),
    (0x8000000000200000, .force 38 54 (.force 46 34 (.force 62 2 (.force 30 14 (.force 60 45 (.force 41 3 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1408041_1003000001020 : Winning 28 0x1408041 0x1003000001020 :=
  nodePacked 21 1 false
    [(0xeffecc0c2a0a6f9e, .force 20 23 (.force 16 28 (.force 60 40 (.force 30 45 (.fork 26 18 31))))),
    (0x3383d0910000, .force 38 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x1000000004040000, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 7 11 (.fork 55 4 39))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_1007000001020,
     True.intro⟩

public theorem win_1408041_1003000001400 : Winning 28 0x1408041 0x1003000001400 :=
  nodePacked 42 1 false
    [(0x70200b000080002e, .force 38 54 (.force 34 46 (.force 51 17 (.force 27 39 (.force 25 26 (.force 59 8 (.fork 63 21 55))))))),
    (0xfdef00ffe1f6b90, .force 63 21 (.force 2 62 (.force 3 1 (.force 43 23 (.fork 41 40 60))))),
    (0x8000008000200000, .force 38 54 (.force 46 34 (.force 62 2 (.force 30 14 (.force 60 45 (.force 41 3 (.fork 40 20 43)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_80000e0000000028,
     True.intro⟩

public theorem win_1408041_1005000001020 : Winning 28 0x1408041 0x1005000001020 :=
  nodePacked 21 1 false
    [(0xeff6ce0d20026f96, .force 20 23 (.force 16 28 (.force 26 31 (.force 30 18 (.fork 60 40 45))))),
    (0x1000110000900008, .force 63 42 (.force 31 47 (.force 26 16 (.force 25 27 (.force 28 19 (.fork 29 17 30)))))),
    (0x2002dc0d0000, .force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.fork 42 62 63)))))]
    [25, 37, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_1005002001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_1007000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_100d000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_9005000001020,
     True.intro⟩

public theorem win_1408041_1005000001400 : Winning 28 0x1408041 0x1005000001400 :=
  nodePacked 42 1 false
    [(0x6010120004000886, .force 21 63 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60)))))),
    (0x108, .force 62 2 (.force 63 21 (.force 31 47 (.force 60 61 (.force 20 40 (.force 28 16 (.fork 30 29 45))))))),
    (0xee6e00fe8bf6230, .force 2 62 (.force 3 1 (.force 11 7 (.force 41 60 (.force 40 43 (.fork 56 8 26)))))),
    (0x1100090010000000, .force 2 62 (.force 3 1 (.force 7 11 (.force 4 5 (.force 63 21 (.force 47 31 (.fork 37 32 52))))))),
    (0x8000000000000000, .force 2 62 (.force 3 1 (.force 7 11 (.force 5 4 (.force 60 41 (.force 20 40 (.force 21 23 (.fork 37 52 53))))))))]
    [25, 37, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_80000a0000400028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_80000e0000000028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_80000b0000000028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_90000a0000000028,
     True.intro⟩

public theorem win_1408041_1005002001000 : Winning 28 0x1408041 0x1005002001000 :=
  nodePacked 51 1 false
    [(0xbbf2bb0b98992b9a, .force 10 5 (.force 2 14 (.force 34 17 (.force 18 50 (.force 26 30 (.fork 42 58 62)))))),
    (0x4404442464064004, .force 39 27 (.force 5 10 (.force 7 4 (.force 3 11 (.force 35 19 (.force 43 47 (.fork 23 55 63))))))),
    (0x200000, .force 10 5 (.force 2 14 (.force 42 62 (.force 26 58 (.force 30 18 (.force 60 45 (.fork 3 1 41)))))))]
    [5, 10, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002410801_101020014008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002410801_101020004088000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002410801_111020004008000,
     True.intro⟩

public theorem win_1408041_1007000001000 : Winning 28 0x1408041 0x1007000001000 :=
  nodePacked 39 1 false
    [(0xbbd2bb0bb2992b9a, .force 51 27 (.force 10 5 (.force 2 14 (.force 34 17 (.force 18 50 (.force 26 30 (.fork 42 58 62))))))),
    (0x424, .force 27 51 (.force 25 26 (.force 19 28 (.force 23 31 (.force 7 55 (.force 3 11 (.force 63 43 (.fork 21 20 42)))))))),
    (0x442444044c064000, .force 5 10 (.force 7 4 (.force 3 11 (.force 41 60 (.force 1 2 (.force 23 55 (.fork 21 20 61))))))),
    (0x200000, .force 5 10 (.force 7 4 (.force 55 23 (.force 3 11 (.force 1 2 (.force 9 13 (.force 27 51 (.force 25 26 (.fork 41 57 60)))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240201028_1001222000008000,
     True.intro⟩

public theorem win_1408041_100d000001000 : Winning 28 0x1408041 0x100d000001000 :=
  nodePacked 37 1 false
    [(0xffe6ff0ffcbf6b0e, .force 5 10 (.fork 7 4 52)),
    (0x10000000000090, .force 10 5 (.force 2 14 (.force 42 62 (.force 47 32 (.fork 63 21 31))))),
    (0x420, .force 7 52 (.force 3 11 (.force 2 1 (.force 42 62 (.force 47 32 (.fork 63 21 31))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001408041_100d002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001408041_900d000001000,
     True.intro⟩

public theorem win_1408041_5001000001020 : Winning 28 0x1408041 0x5001000001020 :=
  nodePacked 21 1 false
    [(0xeff0ceee2a0a6f9e, .force 20 23 (.force 16 28 (.force 60 40 (.force 30 45 (.fork 26 18 31))))),
    (0x3001d4050000, .force 42 63 (.force 2 62 (.force 3 1 (.force 20 23 (.fork 60 40 41))))),
    (0x1000010000900000, .force 63 42 (.force 31 47 (.force 26 16 (.force 25 27 (.force 28 19 (.fork 29 17 30))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_7001000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_d001000001020,
     True.intro⟩

public theorem win_1408041_5001000001400 : Winning 28 0x1408041 0x5001000001400 :=
  nodePacked 42 1 false
    [(0x4050004000000ab6, .force 21 63 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60)))))),
    (0x200008, .force 38 54 (.force 34 46 (.force 51 17 (.force 27 39 (.force 25 26 (.force 8 59 (.force 28 19 (.force 40 56 (.fork 20 16 60))))))))),
    (0x8ca0400020000100, .force 54 38 (.force 2 62 (.force 3 1 (.force 11 7 (.force 60 41 (.force 30 45 (.force 26 18 (.force 27 25 (.fork 51 39 57))))))))),
    (0x3300bbafde9f6000, .force 38 54 (.force 21 63 (.force 4 55 (.force 7 5 (.force 3 11 (.fork 2 1 62))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_e000080000000028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_b000080000000028,
     True.intro⟩

public theorem win_1408041_7001000001000 : Winning 28 0x1408041 0x7001000001000 :=
  nodePacked 51 1 false
    [(0x4400440000024422, .force 27 39 (.force 26 25 (.force 30 18 (.force 60 45 (.fork 54 38 57))))),
    (0x40004600000004, .force 39 27 (.force 5 10 (.force 7 4 (.force 3 11 (.force 60 41 (.force 20 40 (.fork 23 21 55))))))),
    (0xbbb0bba9febd2b98, .force 38 54 (.force 10 5 (.force 2 14 (.force 34 17 (.fork 42 46 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1408041_9001000001020 : Winning 28 0x1408041 0x9001000001020 :=
  nodePacked 21 1 false
    [(0x7ff07b8e680e6f9e, .force 20 23 (.force 63 42 (.force 31 47 (.fork 16 26 28)))),
    (0x802192910000, .force 38 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000040004000000, .force 20 23 (.force 28 16 (.force 25 19 (.force 60 40 (.force 30 45 (.fork 29 17 31))))))]
    [38, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_9005000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_b001000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1608041_d001000001020,
     True.intro⟩

public theorem win_1408041_9001000001400 : Winning 28 0x1408041 0x9001000001400 :=
  nodePacked 42 1 false
    [(0xdb09babbe9b2bba, .force 38 54 (.force 46 34 (.force 63 21 (.force 62 2 (.force 30 14 (.fork 60 45 61)))))),
    (0x6240000400004004, .force 21 63 (.force 20 23 (.force 16 28 (.force 26 31 (.force 30 18 (.fork 60 40 45)))))),
    (0x1000600040040000, .force 2 62 (.force 3 1 (.force 7 11 (.force 5 4 (.force 63 21 (.force 47 31 (.fork 37 32 52))))))),
    (0x8000000000200000, .force 38 54 (.force 46 34 (.force 62 2 (.force 30 14 (.force 60 45 (.force 40 20 (.fork 41 3 43)))))))]
    [38, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_90000a0000000028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_d000080000000028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808201_b000080000000028,
     True.intro⟩

public theorem win_1408041_9005000001000 : Winning 28 0x1408041 0x9005000001000 :=
  nodePacked 25 1 false
    [(0xbbf0fb0ff0bf2b9a, .force 26 27 (.force 10 5 (.force 2 14 (.fork 42 58 62)))),
    (0x4400040000004424, .force 26 27 (.force 30 18 (.force 60 45 (.force 20 40 (.fork 28 16 19))))),
    (0xc000000, .force 5 10 (.force 28 19 (.force 20 16 (.force 7 4 (.force 37 52 (.fork 21 23 53))))))]
    [37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_1101022004000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_111022004000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_101222004000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_101022204000000,
     True.intro⟩

end TicTacToe.Qubic
