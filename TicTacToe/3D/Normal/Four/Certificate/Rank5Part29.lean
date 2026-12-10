module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1408041_b001000001000 : Winning 28 0x1408041 0xb001000001000 :=
  nodePacked 50 1 false
    [(0xffb0ffaff8bf2b9a, .force 10 5 (.force 14 2 (.fork 38 26 54))),
    (0x2000424, .force 38 54 (.force 26 14 (.force 30 18 (.force 60 45 (.force 20 40 (.force 16 28 (.fork 21 23 31))))))),
    (0x40000004004000, .force 5 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 42 62 (.force 21 63 (.fork 37 52 53)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202410801_101222004000000,
     True.intro⟩

public theorem win_1408041_d001000001000 : Winning 28 0x1408041 0xd001000001000 :=
  nodePacked 49 1 false
    [(0x2000000020e, .force 5 10 (.force 4 7 (.force 38 54 (.force 21 55 (.force 23 20 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25))))))))),
    (0x110010000100990, .force 10 5 (.force 2 14 (.force 3 1 (.force 42 62 (.force 60 41 (.force 30 45 (.fork 26 18 58))))))),
    (0x2000000004206000, .force 5 10 (.force 7 4 (.force 3 11 (.force 1 2 (.force 33 17 (.force 41 60 (.fork 37 45 52))))))),
    (0xcee0fcaff88f0000, .force 10 5 (.force 2 14 (.force 3 1 (.force 11 7 (.force 60 41 (.force 40 20 (.fork 8 9 56))))))),
    (0x2000000, .force 38 54 (.force 10 5 (.force 2 14 (.force 3 1 (.force 11 7 (.force 60 41 (.force 40 20 (.fork 8 9 56)))))))),
    (0x1000000000000000, .force 5 10 (.force 7 4 (.force 3 11 (.force 2 1 (.force 42 62 (.force 63 21 (.force 47 31 (.fork 37 32 52))))))))]
    [5, 10, 38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_214201080_10222000410000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_214201080_10222080400000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_214201080_1010222000400000,
     True.intro⟩

public theorem win_1409001_1000020002000208 : Winning 28 0x1409001 0x1000020002000208 :=
  nodePacked 57 1 false
    [(0x6dfee4ce680e6df6, .force 48 36 (.force 16 32 (.force 20 28 (.force 21 23 (.fork 26 31 37))))),
    (0x8000190194a10000, .force 4 8 (.force 36 48 (.force 52 20 (.force 7 37 (.fork 5 6 10))))),
    (0x1003000100000, .force 8 4 (.force 10 5 (.force 56 40 (.force 58 59 (.force 42 26 (.force 2 62 (.fork 14 6 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1409001_1200020002000008 : Winning 28 0x1409001 0x1200020002000008 :=
  nodePacked 9 1 false
    [(0x6422, .force 48 36 (.force 16 32 (.force 20 28 (.force 21 23 (.fork 26 31 37))))),
    (0xedb7fdfffcbf09d4, .force 5 10 (.fork 13 1 14))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1409201_1208020002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1409201_1240020002000008,
     True.intro⟩

public theorem win_1409008_2b20000 : Winning 28 0x1409008 0x2b20000 :=
  nodePacked 29 0 false
    [(0xffeeffcfd80d6767, .force 7 11 (.force 48 36 (.fork 37 26 52))),
    (0x11003004000890, .force 13 14 (.force 45 61 (.fork 60 30 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1409008_22b00000 : Winning 28 0x1409008 0x22b00000 :=
  nodePacked 17 0 false
    [(0xffeeffcd98096fe7, .force 48 36 (.force 18 33 (.fork 26 30 37))),
    (0x11003244040010, .force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c001_1001004001004 : Winning 28 0x140c001 0x1001004001004 :=
  nodePacked 60 1 false
    [(0xeeeefceffaaf2042, .force 10 5 (.force 3 41 (.force 40 20 (.force 8 56 (.fork 11 7 9))))),
    (0x110020000000fb8, .force 30 45 (.force 20 40 (.force 21 23 (.force 62 46 (.fork 63 42 61))))),
    (0x10000100000, .force 30 45 (.force 3 41 (.force 11 7 (.force 62 46 (.force 63 61 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c001_1001004001008 : Winning 28 0x140c001 0x1001004001008 :=
  nodePacked 6 1 false
    [(0xfffeffedfabb2b92, .fork 10 2 5),
    (0x4, .force 5 10 (.force 4 7 (.force 38 54 (.force 21 55 (.force 42 63 (.force 46 34 (.force 30 62 (.force 60 45 (.fork 20 23 40))))))))),
    (0x20, .force 2 10 (.force 38 54 (.force 42 62 (.force 34 46 (.force 51 17 (.force 27 39 (.force 63 21 (.force 31 47 (.force 19 23 (.force 25 28 (.fork 59 8 55)))))))))))]
    [10, 18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_140c041_1001004001408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_140c041_1001004041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_140c041_1001204001008,
     True.intro⟩

public theorem win_140c001_1001004001010 : Winning 28 0x140c001 0x1001004001010 :=
  nodePacked 60 1 false
    [(0x110020000000cee, .force 20 40 (.force 30 45 (.force 21 23 (.force 62 46 (.fork 63 42 61))))),
    (0xeeeefdeffaaf2300, .force 10 5 (.force 3 41 (.fork 2 1 6)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002c08002_2000020020202008,
     True.intro⟩

public theorem win_140c001_1001004001020 : Winning 28 0x140c001 0x1001004001020 :=
  nodePacked 60 1 false
    [(0xffe0bef9a9f2fda, .force 30 45 (.force 62 46 (.force 42 2 (.fork 63 21 61)))),
    (0x20000004, .force 30 45 (.force 20 40 (.force 21 23 (.force 62 46 (.fork 63 42 61))))),
    (0xe000f40040200000, .force 40 20 (.force 8 56 (.force 3 41 (.force 11 7 (.force 10 9 (.fork 2 1 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c001_1001004001040 : Winning 28 0x140c001 0x1001004001040 :=
  nodePacked 3 1 false
    [(0xc400644460000006, .force 10 5 (.force 60 41 (.force 40 20 (.force 8 56 (.fork 11 7 9))))),
    (0x2bfe99ab9abf2bb0, .force 2 1 (.force 62 42 (.force 30 46 (.fork 60 41 45)))),
    (0x1000000000000400, .force 2 1 (.force 7 11 (.force 42 62 (.force 52 37 (.force 63 21 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))),
    (0x20000000000, .force 11 7 (.force 2 1 (.force 62 42 (.force 30 46 (.force 60 45 (.force 40 20 (.force 8 56 (.fork 10 5 9))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c001_1001004001080 : Winning 28 0x140c001 0x1001004001080 :=
  nodePacked 42 1 false
    [(0xbffefbeffabf2b1a, .force 2 62 (.fork 10 5 6)),
    (0x4000000000000464, .force 21 63 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c001_1001004001200 : Winning 28 0x140c001 0x1001004001200 :=
  nodePacked 3 1 false
    [(0x2466, .force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 62 46 (.fork 63 42 61)))))),
    (0xfffeffeffabf0990, .force 2 1 (.fork 10 5 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c001_1001004001400 : Winning 28 0x140c001 0x1001004001400 :=
  nodePacked 42 1 false
    [(0xffe9bef3a9e2bfa, .force 63 21 (.force 62 2 (.force 30 46 (.fork 60 45 61)))),
    (0x4000200040000004, .force 21 63 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60)))))),
    (0x2000000080210000, .force 62 2 (.force 30 46 (.force 60 45 (.force 41 3 (.fork 40 20 43))))),
    (0x8000400000000000, .force 2 62 (.force 3 1 (.force 60 41 (.force 30 45 (.force 20 40 (.force 28 16 (.force 25 19 (.force 29 31 (.fork 21 17 23))))))))),
    (0x1000000000000000, .force 62 2 (.force 21 63 (.force 20 23 (.force 28 16 (.force 30 46 (.force 29 31 (.fork 25 17 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1441008_1000000010110001 : Winning 28 0x1441008 0x1000000010110001 :=
  nodePacked 40 1 false
    [(0xeffefeedeeaaeff6, .fork 48 33 36),
    (0x1200000000, .force 6 9 (.force 26 30 (.force 25 27 (.fork 38 51 54))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20c028001_90000000d0008,
     True.intro⟩

public theorem win_1441008_1000010010110000 : Winning 28 0x1441008 0x1000010010110000 :=
  nodePacked 0 1 false
    [(0xeffefeedeeaaeff6, .fork 48 33 36),
    (0x1001200000000, .force 6 9 (.force 26 30 (.force 25 27 (.fork 38 51 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1801009_2720000 : Winning 28 0x1801009 0x2720000 :=
  nodePacked 29 1 false
    [(0x7fffb7ffcc05eff6, .fork 63 43 46),
    (0x8000480000000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1849008_5e400000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1849008_4e480000,
     True.intro⟩

public theorem win_1801009_2780000 : Winning 28 0x1801009 0x2780000 :=
  nodePacked 28 1 false
    [(0xeeeeeeeecc05eee6, .force 44 60 (.force 36 48 (.force 40 32 (.fork 8 4 56)))),
    (0x1111111100000110, .force 9 6 (.force 1 2 (.force 5 13 (.force 63 43 (.force 29 46 (.force 31 30 (.fork 15 10 47)))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1889008_5e400000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1889008_1e440000,
     True.intro⟩

public theorem win_1801009_e440000 : Winning 28 0x1801009 0xe440000 :=
  nodePacked 30 1 false
    [(0x67ff06ff0002e7f6, .force 63 43 (.force 29 46 (.force 28 31 (.force 60 44 (.fork 20 16 40))))),
    (0x9800f900a0310800, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1829008_32700000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1829008_22780000,
     True.intro⟩

public theorem win_1801009_e480000 : Winning 28 0x1801009 0xe480000 :=
  nodePacked 28 1 false
    [(0xefffeeffa022eff6, .force 60 44 (.fork 20 16 40)),
    (0x1000110000110000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1889008_32700000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1889008_12720000,
     True.intro⟩

public theorem win_1801009_12700000 : Winning 28 0x1801009 0x12700000 :=
  nodePacked 19 1 false
    [(0xfff6ffe04800eff6, .force 51 35 (.force 17 34 (.force 18 16 (.fork 48 33 36)))),
    (0x9001f84050000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1881009_12720000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1881009_32700000,
     True.intro⟩

public theorem win_1801009_1e400000 : Winning 28 0x1801009 0x1e400000 :=
  nodePacked 19 1 false
    [(0xfffeffeca030eff6, .force 48 36 (.force 18 33 (.fork 16 17 32))),
    (0x1001300030000, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1881009_1e440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1881009_5e400000,
     True.intro⟩

public theorem win_1801009_22700000 : Winning 28 0x1801009 0x22700000 :=
  nodePacked 17 1 false
    [(0xffeeffeccc00efe6, .force 48 36 (.force 18 33 (.fork 16 19 32))),
    (0x10000100010010, .force 1 2 (.force 33 49 (.fork 48 18 36))),
    (0x1001200040000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1821009_22780000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1821009_32700000,
     True.intro⟩

public theorem win_1801009_4e400000 : Winning 28 0x1801009 0x4e400000 :=
  nodePacked 18 1 false
    [(0xfffeffeda033eff6, .fork 48 33 36),
    (0x1001200000000, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1841009_4e480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1841009_5e400000,
     True.intro⟩

public theorem win_1a08001_1001000001048 : Winning 28 0x1a08001 0x1001000001048 :=
  nodePacked 9 1 false
    [(0x7ffe7bcc70526db6, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0x800084218e090000, .force 10 5 (.force 8 11 (.force 20 22 (.fork 40 56 60))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a08201_1001000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a08201_1001200001048,
     True.intro⟩

public theorem win_1a08001_1001000001208 : Winning 28 0x1a08001 0x1001000001208 :=
  nodePacked 6 1 false
    [(0x7ffe7bcc70526db6, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0x800084218e090000, .force 5 10 (.force 4 7 (.force 22 20 (.fork 38 54 55))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a08041_1001000041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a08041_1001200001208,
     True.intro⟩

public theorem win_1a08001_1001000041008 : Winning 28 0x1a08001 0x1001000041008 :=
  nodePacked 33 1 false
    [(0x7ffe7bcc70506db6, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0x840082090000, .force 5 10 (.force 20 22 (.force 37 53 (.force 45 41 (.fork 60 30 40))))),
    (0x2108020000, .force 20 22 (.force 16 28 (.force 63 42 (.fork 31 26 47)))),
    (0x4000000, .force 5 10 (.force 37 53 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))),
    (0x8000000000000000, .force 5 10 (.force 20 22 (.force 16 28 (.force 26 31 (.force 25 27 (.force 29 17 (.force 60 40 (.force 45 30 (.fork 37 41 53)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a08001_1001000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a08001_1001000041208,
     True.intro⟩

public theorem win_1a08001_1001200001008 : Winning 28 0x1a08001 0x1001200001008 :=
  nodePacked 18 1 false
    [(0x7ffe7bcc72506db6, .force 63 42 (.force 31 47 (.force 19 27 (.fork 16 17 26)))),
    (0x8021880b0000, .force 10 5 (.force 22 20 (.force 26 30 (.fork 42 58 63)))),
    (0x4000000, .force 63 42 (.force 20 22 (.force 31 47 (.force 19 27 (.fork 16 17 28))))),
    (0x8000040000000000, .force 20 22 (.force 16 28 (.force 31 26 (.fork 19 17 27))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a48001_1001200001048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a48001_1001200001208,
     True.intro⟩

public theorem win_2081108_8000000088808000 : Winning 28 0x2081108 0x8000000088808000 :=
  nodePacked 47 0 false
    [(0x7ff77fb775776ef7, .fork 51 35 38),
    (0x4800000000, .force 9 6 (.force 41 57 (.fork 22 28 60)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_102083008_9000000070001,
     True.intro⟩

public theorem win_2081108_8000800088800000 : Winning 28 0x2081108 0x8000800088800000 :=
  nodePacked 15 0 false
    [(0x7ff77fb775776ef7, .fork 51 35 38),
    (0x8004800000000, .force 9 6 (.fork 11 7 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098001_8000000180800008 : Winning 28 0x2098001 0x8000000180800008 :=
  nodePacked 43 1 false
    [(0x7f72f77020207f72, .force 17 18 (.force 51 34 (.force 27 39 (.force 24 26 (.fork 28 20 22))))),
    (0x8c008c00000084, .force 5 10 (.force 17 18 (.force 21 29 (.force 28 22 (.force 24 20 (.force 26 27 (.fork 37 48 53))))))),
    (0x200060000, .force 10 5 (.force 28 22 (.force 20 24 (.force 40 60 (.force 41 42 (.force 9 57 (.force 11 8 (.force 27 59 (.force 51 39 (.force 12 38 (.force 13 14 (.force 37 49 (.fork 26 48 56))))))))))))),
    (0x55500000, .force 17 18 (.force 51 34 (.force 27 39 (.force 59 11 (.force 8 42 (.fork 12 4 38)))))),
    (0x1000008000000, .force 10 5 (.force 22 28 (.force 18 17 (.force 30 26 (.force 60 45 (.force 40 20 (.force 42 41 (.force 2 62 (.force 14 6 (.force 12 13 (.fork 8 4 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098001_8000002080800008 : Winning 28 0x2098001 0x8000002080800008 :=
  nodePacked 43 1 false
    [(0x7f72f70920207f72, .force 17 18 (.force 51 34 (.force 27 39 (.force 24 26 (.fork 28 20 22))))),
    (0x5000244000004, .force 10 5 (.force 28 22 (.force 20 24 (.force 60 40 (.force 12 44 (.force 51 38 (.fork 17 18 34))))))),
    (0x11500080, .force 5 10 (.force 17 18 (.force 51 34 (.force 12 38 (.force 13 14 (.force 1 9 (.force 8 4 (.force 49 33 (.fork 48 32 50))))))))),
    (0x8004400060000, .force 10 5 (.force 28 22 (.force 20 24 (.force 60 40 (.force 12 44 (.force 14 13 (.force 8 4 (.force 59 42 (.fork 11 9 27))))))))),
    (0x80009008000000, .force 10 5 (.force 17 18 (.force 28 22 (.force 20 24 (.force 51 34 (.force 60 40 (.fork 12 38 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098001_8000080180000008 : Winning 28 0x2098001 0x8000080180000008 :=
  nodePacked 23 1 false
    [(0x7ffff7fe0d007ff6, .force 22 28 (.force 21 20 (.fork 17 18 29))),
    (0x20260000, .force 28 22 (.force 24 20 (.force 26 27 (.force 48 37 (.force 12 36 (.force 14 13 (.fork 38 50 51))))))),
    (0x50500000, .force 17 18 (.force 51 34 (.force 39 27 (.force 55 7 (.force 38 12 (.fork 21 4 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098001_8000082080000008 : Winning 28 0x2098001 0x8000082080000008 :=
  nodePacked 23 1 false
    [(0x7ffff7df0d007ff6, .force 22 28 (.force 21 20 (.fork 17 18 29))),
    (0x60000, .force 28 22 (.force 24 20 (.force 26 27 (.force 48 32 (.force 12 36 (.force 38 51 (.fork 14 13 50))))))),
    (0x70700000, .force 5 10 (.force 17 18 (.force 51 34 (.force 39 27 (.force 7 55 (.force 4 6 (.fork 12 8 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a1008_8131 : Winning 28 0x20a1008 0x8131 :=
  nodePacked 10 1 false
    [(0x8004800002202, .force 16 18 (.force 21 29 (.force 22 28 (.force 23 20 (.fork 31 26 27))))),
    (0xfff7ffb7fdf54884, .force 6 9 (.fork 51 35 38))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a1408_8171,
     True.intro⟩

public theorem win_20a1008_8511 : Winning 28 0x20a1008 0x8511 :=
  nodePacked 5 1 false
    [(0xfff7ffb7fdf560c6, .fork 51 35 38),
    (0x8004800000800, .force 9 6 (.force 22 28 (.fork 41 57 60)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a1028_8711,
     True.intro⟩

public theorem win_2288001_8020010110000 : Winning 28 0x2288001 0x8020010110000 :=
  nodePacked 24 1 false
    [(0xffd6fddfe0c67bde, .force 26 27 (.force 5 10 (.fork 37 48 53))),
    (0x2100200c000420, .force 29 17 (.force 63 42 (.force 47 31 (.force 46 12 (.force 45 44 (.force 60 30 (.fork 61 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2288001_8020011010000 : Winning 28 0x2288001 0x8020011010000 :=
  nodePacked 20 1 false
    [(0x6ff779ff64067ff6, .force 23 22 (.force 31 27 (.fork 63 42 47))),
    (0x9000840088c00008, .force 5 10 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.force 36 52 (.fork 38 39 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2288001_8008000010020004 : Winning 28 0x2288001 0x8008000010020004 :=
  nodePacked 26 1 false
    [(0x7777ffff60447ffa, .force 27 24 (.fork 31 16 23)),
    (0x89910000, .force 5 10 (.fork 37 48 53))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2401409_e0040000024,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401409_44408000120,
     True.intro⟩

public theorem win_2288001_8008000010020020 : Winning 28 0x2288001 0x8008000010020020 :=
  nodePacked 26 1 false
    [(0x7776ffde69d47fde, .force 48 37 (.fork 16 31 32)),
    (0x80010000, .force 24 27 (.force 48 37 (.force 12 36 (.force 14 13 (.force 4 8 (.fork 38 50 55)))))),
    (0x1002100000000, .force 27 24 (.fork 31 16 23))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2401409_e0000080024,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401409_44410000120,
     True.intro⟩

public theorem win_2288001_8008000010020100 : Winning 28 0x2288001 0x8008000010020100 :=
  nodePacked 26 1 false
    [(0x7777ffff60447efe, .force 31 16 (.fork 27 23 24)),
    (0x89910000, .force 5 10 (.fork 37 48 53))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2401409_e0000100024,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401409_44400020120,
     True.intro⟩

public theorem win_2288001_8008000010020400 : Winning 28 0x2288001 0x8008000010020400 :=
  nodePacked 26 1 false
    [(0x7776ffde69d47bfe, .force 48 37 (.fork 16 31 32)),
    (0x80010000, .force 24 27 (.force 48 37 (.force 12 36 (.force 14 13 (.force 38 50 (.fork 4 8 55)))))),
    (0x1002100000000, .force 27 24 (.fork 31 16 23))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2401409_e0010000024,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401409_44400080120,
     True.intro⟩

public theorem win_2288001_8008000010022000 : Winning 28 0x2288001 0x8008000010022000 :=
  nodePacked 26 1 false
    [(0x7756ffdfe9d55bde, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 27 24 (.fork 31 16 23))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2401409_e0000020024,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401409_44400100120,
     True.intro⟩

public theorem win_2288001_8008002010020000 : Winning 28 0x2288001 0x8008002010020000 :=
  nodePacked 3 1 false
    [(0x6, .force 10 5 (.force 11 7 (.force 9 8 (.force 41 57 (.force 26 56 (.force 31 16 (.fork 27 23 24))))))),
    (0x5577fddfedd51990, .force 1 2 (.force 5 10 (.force 9 13 (.fork 41 57 61)))),
    (0x6660, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 27 23 24)))))),
    (0x2200020000000000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2288009_8088002010020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2288009_8808002010020000,
     True.intro⟩

public theorem win_2288001_8088000008020000 : Winning 28 0x2288001 0x8088000008020000 :=
  nodePacked 59 1 false
    [(0x7376fbde71d47ade, .force 10 5 (.force 42 8 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002184010420, .force 22 28 (.force 20 23 (.force 60 40 (.force 3 41 (.force 42 8 (.fork 2 1 62)))))),
    (0x40000000100, .force 22 28 (.force 20 23 (.force 5 10 (.force 60 40 (.force 30 45 (.force 26 18 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2288001_8088000010020000 : Winning 28 0x2288001 0x8088000010020000 :=
  nodePacked 59 1 false
    [(0x7376fbde69d47ade, .force 10 5 (.force 42 8 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x20, .force 8 42 (.force 12 4 (.force 13 14 (.force 37 49 (.force 48 26 (.force 24 36 (.force 56 40 (.force 52 60 (.force 7 22 (.force 3 11 (.force 9 6 (.fork 57 41 58)))))))))))),
    (0x401002184010000, .force 10 5 (.force 8 42 (.force 9 11 (.force 12 4 (.force 14 13 (.fork 6 2 3)))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.force 6 7 (.fork 9 1 3)))))))]
    [8, 10] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_204208208_222000040840,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_204208208_222000010840,
     True.intro⟩

public theorem win_2288001_8808000008020000 : Winning 28 0x2288001 0x8808000008020000 :=
  nodePacked 55 1 false
    [(0x7777f73fe404730e, .force 22 28 (.force 23 20 (.force 7 39 (.force 5 10 (.fork 4 6 38))))),
    (0x4000000430, .force 22 28 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))),
    (0x8011d100c0, .force 4 38 (.force 12 8 (.force 5 10 (.force 37 53 (.fork 13 14 49)))))]
    [11, 43] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202408028_222020002080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202408028_2000222000002080,
     True.intro⟩

public theorem win_2288001_8808000010020000 : Winning 28 0x2288001 0x8808000010020000 :=
  nodePacked 55 1 false
    [(0x7346ff1fed053b0a, .force 5 10 (.force 37 53 (.force 4 38 (.force 7 6 (.force 22 52 (.fork 23 20 39)))))),
    (0x43100a000504004, .force 4 38 (.force 5 10 (.force 6 7 (.force 12 8 (.force 9 3 (.force 1 13 (.fork 41 57 61))))))),
    (0x4000800090, .force 5 10 (.force 37 53 (.force 13 49 (.force 1 9 (.force 3 2 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))),
    (0x440, .force 4 38 (.force 12 8 (.force 13 14 (.force 37 49 (.force 53 5 (.force 52 54 (.force 22 7 (.fork 20 23 36))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202408028_222000080480,
     True.intro⟩

public theorem win_2288001_a008000010020000 : Winning 28 0x2288001 0xa008000010020000 :=
  nodePacked 60 1 false
    [(0x4776d6de09005ff6, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0x280040c00008, .force 20 40 (.force 5 10 (.force 37 53 (.force 48 26 (.force 52 56 (.force 4 36 (.force 8 12 (.force 32 16 (.fork 42 47 59))))))))),
    (0x101a0152000, .force 5 10 (.force 37 53 (.force 48 26 (.force 52 56 (.force 22 7 (.force 41 3 (.fork 45 30 33))))))),
    (0x1000004000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 5 10 (.force 3 41 (.force 1 2 (.force 13 9 (.fork 37 49 53)))))))),
    (0x2000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 24 27 (.force 16 31 (.force 48 32 (.force 56 52 (.fork 41 3 11)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002400409_e0200000024,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002400409_70200000024,
     True.intro⟩

public theorem win_240020c_2000000022022 : Winning 28 0x240020c 0x2000000022022 :=
  nodePacked 33 0 false
    [(0xedfdfdfdfdbdddd1, .fork 41 57 60),
    (0x1200020000000000, .force 19 28 (.force 51 35 (.fork 12 6 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_240020c_2000200002022 : Winning 28 0x240020c 0x2000200002022 :=
  nodePacked 17 0 false
    [(0xedfdfdfdfdbdddd1, .fork 41 57 60),
    (0x1200020000000000, .force 19 28 (.force 51 35 (.fork 12 6 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400809_d000040000200000 : Winning 28 0x2400809 0xd000040000200000 :=
  nodePacked 61 1 false
    [(0x1006, .force 15 7 (.force 10 5 (.force 9 8 (.force 41 57 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))),
    (0x2000200000c7f0, .force 19 28 (.force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0xfdffbdffd9f2000, .force 15 7 (.force 10 5 (.force 9 8 (.force 2 1 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400841_100020004001200 : Winning 28 0x2400841 0x100020004001200 :=
  nodePacked 3 1 false
    [(0xe4a6, .force 19 28 (.force 51 35 (.force 17 34 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))),
    (0xfefffdfff9bf0110, .force 15 7 (.force 10 5 (.fork 2 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400841_100024004000200 : Winning 28 0x2400841 0x100024004000200 :=
  nodePacked 42 1 false
    [(0x600000000000a4ae, .force 19 28 (.force 21 63 (.force 59 8 (.force 27 43 (.fork 23 20 31))))),
    (0x9efbe9b7f99f1110, .force 2 62 (.force 3 1 (.force 15 7 (.fork 10 5 14)))),
    (0x200000, .force 8 59 (.force 4 12 (.force 2 62 (.force 5 7 (.fork 10 14 15)))))]
    [14, 35, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408042_2000024000200210,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408042_2000024800200200,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408042_2000124000200200,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408042_2080024000200200,
     True.intro⟩

public theorem win_2400841_108020004000200 : Winning 28 0x2400841 0x108020004000200 :=
  nodePacked 42 1 false
    [(0x400440404000e4ae, .force 19 28 (.force 21 63 (.force 23 20 (.force 59 8 (.fork 27 31 43))))),
    (0xbef3b9bfb9bf1110, .force 2 62 (.force 10 14 (.force 15 5 (.fork 3 1 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400841_140020004000200 : Winning 28 0x2400841 0x140020004000200 :=
  nodePacked 42 1 false
    [(0x440440404000e4ae, .force 19 28 (.force 59 8 (.force 27 43 (.force 21 63 (.fork 23 20 31))))),
    (0xbabbb9bfb9bf1110, .force 2 62 (.force 10 14 (.force 15 5 (.fork 3 1 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401048_40000000008221 : Winning 28 0x2401048 0x40000000008221 :=
  nodePacked 10 1 false
    [(0xefbfedffedb74994, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 2 14 (.force 42 62 (.force 59 8 (.force 51 38 (.force 63 55 (.force 43 23 (.force 27 11 (.fork 26 24 58))))))))]
    [1, 13] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2401068_40000000008e01,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2401068_40000000008701,
     True.intro⟩

public theorem win_2401048_40000000088201 : Winning 28 0x2401048 0x40000000088201 :=
  nodePacked 5 1 false
    [(0x6507b63bd5056d06, .force 4 7 (.force 38 51 (.force 21 55 (.force 23 20 (.force 63 43 (.fork 29 17 46)))))),
    (0x8aa0490420320000, .force 7 4 (.force 52 37 (.force 60 41 (.force 48 56 (.force 24 36 (.force 26 27 (.fork 18 30 33))))))),
    (0xc008800000, .force 7 4 (.force 37 52 (.force 13 49 (.force 41 60 (.force 45 33 (.force 61 29 (.fork 21 1 53))))))),
    (0x8000000000000, .force 60 41 (.force 28 44 (.force 7 4 (.force 52 37 (.force 48 56 (.force 24 36 (.force 20 16 (.force 23 21 (.force 63 43 (.force 29 46 (.force 30 31 (.fork 26 18 27)))))))))))),
    (0x10000000000000, .force 4 7 (.force 38 51 (.force 21 55 (.force 53 37 (.force 23 20 (.force 63 43 (.fork 29 17 46))))))),
    (0x1000000000000000, .force 7 4 (.force 37 52 (.force 49 13 (.force 51 38 (.force 48 50 (.force 33 18 (.force 17 1 (.fork 21 29 53))))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2401068_40000000088211,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2401068_40000000088281,
     True.intro⟩

public theorem win_2401048_40000010008201 : Winning 28 0x2401048 0x40000010008201 :=
  nodePacked 37 1 false
    [(0xed27ff0bed0d6906, .force 38 51 (.force 39 36 (.force 7 52 (.force 55 23 (.fork 4 5 21))))),
    (0x290009000b20090, .force 49 13 (.force 51 38 (.force 48 50 (.force 33 18 (.fork 41 45 60))))),
    (0x8004400000000, .force 13 49 (.force 52 7 (.force 60 41 (.force 48 56 (.force 18 33 (.force 24 36 (.fork 26 27 30))))))),
    (0x1000000000000000, .force 7 52 (.force 49 13 (.force 51 38 (.force 48 50 (.force 18 33 (.force 24 36 (.fork 26 27 30)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002401048_40000010008221,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002401048_40000010008601,
     True.intro⟩

public theorem win_2408041_9004000001020 : Winning 28 0x2408041 0x9004000001020 :=
  nodePacked 21 1 false
    [(0x7ff07ba70c906f96, .force 28 19 (.force 29 17 (.force 31 30 (.fork 63 42 47)))),
    (0x8000040000000008, .force 29 17 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 28 19 31))))),
    (0x8008f00f0000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2418009_1006004084000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2418009_5006004080000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2418009_100e004080000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2418009_1007004080000,
     True.intro⟩

public theorem win_2408041_9004000001400 : Winning 28 0x2408041 0x9004000001400 :=
  nodePacked 42 1 false
    [(0x40000b000000098e, .force 19 28 (.force 21 63 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))),
    (0xa7f0f0aff4bf6230, .force 2 62 (.force 3 1 (.force 11 7 (.force 59 8 (.force 43 27 (.fork 41 40 60)))))),
    (0x1800000008000000, .force 2 62 (.force 3 1 (.force 7 11 (.force 4 5 (.force 63 21 (.force 47 31 (.fork 37 32 52)))))))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408041_8008004020001020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408041_8008404000001020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408041_8808004000001020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408041_8088004000001020,
     True.intro⟩

public theorem win_2408041_9004001001000 : Winning 28 0x2408041 0x9004001001000 :=
  nodePacked 36 1 false
    [(0xe, .force 5 10 (.force 4 7 (.force 20 52 (.force 21 23 (.force 29 17 (.force 60 40 (.force 30 45 (.fork 28 19 31)))))))),
    (0x1280020000200010, .force 10 5 (.force 2 14 (.force 3 1 (.force 11 7 (.force 42 62 (.fork 8 9 59)))))),
    (0x2b80, .force 10 5 (.force 2 14 (.force 42 62 (.force 26 58 (.force 30 18 (.force 60 45 (.fork 3 1 41))))))),
    (0xed70fdaffc9f4000, .force 5 10 (.force 7 4 (.force 3 11 (.force 1 2 (.force 9 13 (.fork 41 57 60))))))]
    [5, 10, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202408201_1001020000040028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202408201_1001020000040408,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202408201_1011020000040008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202408201_1101020000040008,
     True.intro⟩

public theorem win_2408041_9005000001000 : Winning 28 0x2408041 0x9005000001000 :=
  nodePacked 24 1 false
    [(0xbbf0fb0ff0bf2b9a, .force 26 27 (.force 10 5 (.force 2 14 (.fork 42 58 62)))),
    (0x4400040000004424, .force 26 27 (.force 30 18 (.force 60 45 (.force 20 40 (.fork 28 16 19))))),
    (0xc000000, .force 5 10 (.force 28 19 (.force 20 16 (.force 7 4 (.force 37 52 (.fork 21 23 53))))))]
    [37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_1101022004000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_111022004000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_101222004000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2418801_101022204000000,
     True.intro⟩

public theorem win_2408041_b004000001000 : Winning 28 0x2408041 0xb004000001000 :=
  nodePacked 50 1 false
    [(0xbbf0bbabb8bb2b9a, .force 10 5 (.force 2 14 (.force 18 34 (.force 26 30 (.fork 42 58 62))))),
    (0x4, .force 5 10 (.force 7 4 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.fork 3 11 41))))))),
    (0x4400440444044000, .force 5 10 (.force 7 4 (.force 3 11 (.force 1 2 (.force 9 13 (.fork 41 57 60))))))]
    [5, 10, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202418001_1222014000000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202418001_1222004080000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202418001_1222004000800,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202418001_101222004000000,
     True.intro⟩

end TicTacToe.Qubic
