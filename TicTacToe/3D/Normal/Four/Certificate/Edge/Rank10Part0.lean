module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_264d013_4007014002144 : Winning 23 0x264d013 0x4007014002144 :=
  nodePacked 39 3 false
    [(0xfff3ff0bc1990ea8, .force 51 27 (.fork 17 29 34)),
    (0x8000428020000, .force 20 23 (.force 60 40 (.fork 41 3 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_264d013_400e014002144 : Winning 23 0x264d013 0x400e014002144 :=
  nodePacked 36 3 false
    [(0xffebff0fe90b0ea8, .fork 20 23 52),
    (0x10000000900000, .force 29 17 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_104259105_1042083006018 : Winning 23 0x104259105 0x1042083006018 :=
  nodePacked 49 1 false
    [(0xfff0fbda78d00ee2, .force 34 50 (.fork 17 19 51)),
    (0xc000400020000, .force 30 22 (.force 60 45 (.force 40 20 (.fork 44 28 36)))),
    (0x80000, .force 5 10 (.force 22 30 (.force 34 50 (.force 35 33 (.force 51 17 (.force 20 23 (.force 27 39 (.force 60 40 (.force 54 57 (.force 38 6 (.fork 44 28 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104259105_3042083004018 : Winning 23 0x104259105 0x3042083004018 :=
  nodePacked 13 1 false
    [(0xfff0fbd260100ee2, .force 17 19 (.fork 34 50 51)),
    (0xc08820000, .force 30 22 (.force 60 45 (.force 40 20 (.fork 44 28 36)))),
    (0x8000010080000, .force 50 34 (.force 10 5 (.force 11 9 (.force 41 56 (.force 61 1 (.force 45 29 (.fork 30 22 60))))))),
    (0x400000, .force 10 5 (.force 11 9 (.force 41 56 (.force 61 1 (.force 45 29 (.force 60 30 (.force 28 44 (.force 17 19 (.fork 34 50 51)))))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10425b105_7042083004018,
     True.intro⟩

public theorem win_108608c19_600051100e4 : Winning 23 0x108608c19 0x600051100e4 :=
  nodePacked 28 1 false
    [(0xf7fff1fee28e6002, .force 43 59 (.fork 8 9 12)),
    (0x800000000001300, .force 51 39 (.fork 19 25 35))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c19_e00051100e4,
     True.intro⟩

public theorem win_108608c19_600141100e4 : Winning 23 0x108608c19 0x600141100e4 :=
  nodePacked 24 1 false
    [(0xf7fff1fee28e6002, .force 43 59 (.fork 8 9 12)),
    (0x800000000001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c19_e00141100e4,
     True.intro⟩

public theorem win_108608c19_e00041100e4 : Winning 23 0x108608c19 0xe00041100e4 :=
  nodePacked 40 1 false
    [(0xfffff0fee28e6002, .fork 8 9 12),
    (0x1300, .force 36 44 (.force 38 55 (.fork 39 37 51)))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d403_444004072320,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d403_4440040b2320,
     True.intro⟩

public theorem win_108608c49_600051100b4 : Winning 23 0x108608c49 0x600051100b4 :=
  nodePacked 28 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [36, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c49_610051100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c49_e00051100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c49_100600051100b4,
     True.intro⟩

public theorem win_108608c49_600141100b4 : Winning 23 0x108608c49 0x600141100b4 :=
  nodePacked 24 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [36, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c49_610141100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c49_e00141100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c49_100600141100b4,
     True.intro⟩

public theorem win_108608c49_610041100b4 : Winning 23 0x108608c49 0x610041100b4 :=
  nodePacked 52 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 35 19 (.fork 34 17 33)))]
    [24, 28, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1001380620809_6a0088d0082,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1001380620809_800620088d0082,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1001380620809_720088d0082,
     True.intro⟩

public theorem win_108608c49_e00041100b4 : Winning 23 0x108608c49 0xe00041100b4 :=
  nodePacked 40 1 false
    [(0xffeff0eee28e6002, .fork 9 8 12),
    (0x10000000001300, .force 36 44 (.force 38 54 (.fork 39 37 51)))]
    [24, 28, 36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d601_444004072122,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d601_4440040b2122,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d601_444204032122,
     True.intro⟩

public theorem win_108608c49_100600041100b4 : Winning 23 0x108608c49 0x100600041100b4 :=
  nodePacked 36 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800080002001300, .force 40 44 (.force 39 51 (.fork 38 37 54)))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_34220d601_2044004072122,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_34220d601_20440040b2122,
     True.intro⟩

public theorem win_109608c09_600141100b4 : Winning 23 0x109608c09 0x600141100b4 :=
  nodePacked 6 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [36, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c49_610141100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c49_e00141100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c49_100600141100b4,
     True.intro⟩

public theorem win_109608c09_600141100e4 : Winning 23 0x109608c09 0x600141100e4 :=
  nodePacked 4 1 false
    [(0xf7fff1fee28e6002, .force 43 59 (.fork 8 9 12)),
    (0x800000000001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c19_e00141100e4,
     True.intro⟩

public theorem win_109608c09_e00141100a4 : Winning 23 0x109608c09 0xe00141100a4 :=
  nodePacked 40 1 false
    [(0xfefff0fee28e7002, .fork 8 9 56),
    (0x100000000000300, .force 51 39 (.force 35 19 (.fork 34 17 33)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54224d401_4440040b2122,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54224d401_4440040b2320,
     True.intro⟩

public theorem win_118608c09_600051100b4 : Winning 23 0x118608c09 0x600051100b4 :=
  nodePacked 6 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [36, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c49_610051100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c49_e00051100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c49_100600051100b4,
     True.intro⟩

public theorem win_118608c09_600051100e4 : Winning 23 0x118608c09 0x600051100e4 :=
  nodePacked 4 1 false
    [(0xf7fff1fee28e6002, .force 43 59 (.fork 8 9 12)),
    (0x800000000001300, .force 51 39 (.fork 19 25 35))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c19_e00051100e4,
     True.intro⟩

public theorem win_118608c09_e00051100a4 : Winning 23 0x118608c09 0xe00051100a4 :=
  nodePacked 40 1 false
    [(0xff777076e0067302, .force 51 39 (.fork 19 25 35)),
    (0x88808802880000, .force 44 36 (.force 12 60 (.fork 8 4 9)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54228d401_444004072122,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54228d401_444004072320,
     True.intro⟩

public theorem win_182809231_802000702d80 : Winning 23 0x182809231 0x802000702d80 :=
  nodePacked 52 1 false
    [(0xffe77f1e7507404e, .force 27 19 (.fork 51 38 39)),
    (0x800c008080000, .force 48 16 (.force 60 56 (.force 28 44 (.fork 30 29 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182809831_802000702780 : Winning 23 0x182809831 0x802000702780 :=
  nodePacked 52 1 false
    [(0xffe77f1e7507404e, .force 27 19 (.fork 51 38 39)),
    (0x800c008080000, .force 48 16 (.force 60 56 (.force 28 44 (.fork 30 29 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20260914a_102220001022b0 : Winning 23 0x20260914a 0x102220001022b0 :=
  nodePacked 36 0 false
    [(0xdfeeddcddc8b4c05, .fork 48 18 24),
    (0x2001000001040000, .force 29 17 (.fork 38 51 54))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120260914a_102220201022b0,
     True.intro⟩

public theorem win_20260914a_102220200022b0 : Winning 23 0x20260914a 0x102220200022b0 :=
  nodePacked 61 0 false
    [(0xdfa7dd8ddd8f4c05, .fork 38 51 54),
    (0x48005000000000, .force 20 23 (.force 0 2 (.fork 42 59 63)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2000416c21009_d0010011d0014,
     True.intro⟩

public theorem win_20260921c_20070000220e2 : Winning 23 0x20260921c 0x20070000220e2 :=
  nodePacked 39 0 false
    [(0xedfdfd0dfd9d4d01, .fork 41 57 60),
    (0x1200020000000000, .force 0 8 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_20260921c_200e0000220e2 : Winning 23 0x20260921c 0x200e0000220e2 :=
  nodePacked 36 0 false
    [(0xff7cff0dfc194d01, .fork 48 18 24),
    (0x81000001040000, .force 23 20 (.fork 41 57 60))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120260914a_102220201022b0,
     True.intro⟩

public theorem win_20420b388_222002004874 : Winning 23 0x20420b388 0x222002004874 :=
  nodePacked 10 0 false
    [(0x8400040000000001, .force 16 31 (.force 18 48 (.force 19 17 (.force 22 30 (.force 23 20 (.force 39 55 (.fork 51 27 35))))))),
    (0x7bff59dd79de0002, .force 31 16 (.force 42 58 (.fork 63 0 47))),
    (0x800080010000, .force 18 48 (.force 22 30 (.force 23 20 (.force 42 58 (.fork 63 0 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20420b388_222002004c70 : Winning 23 0x20420b388 0x222002004c70 :=
  nodePacked 2 0 false
    [(0x8000840080010003, .force 18 48 (.force 22 30 (.force 23 20 (.force 34 50 (.force 39 55 (.force 51 27 (.fork 35 19 32))))))),
    (0x7fff59dd79de0000, .force 0 1 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620a419_100222001000b22 : Winning 23 0x20620a419 0x100222001000b22 :=
  nodePacked 40 2 false
    [(0x7affd8ddf8df50c4, .fork 42 58 63),
    (0x8400040000000000, .force 12 14 (.fork 38 51 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_22600c829_2400270000002680 : Winning 23 0x22600c829 0x2400270000002680 :=
  nodePacked 43 1 false
    [(0xdbded0ddd9dd1156, .force 21 17 (.fork 37 48 53)),
    (0x21002000220000, .force 1 2 (.fork 27 24 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_22600c829_24002e0000002680 : Winning 23 0x22600c829 0x24002e0000002680 :=
  nodePacked 40 1 false
    [(0x4001002000440006, .force 21 17 (.force 16 31 (.force 24 27 (.fork 20 28 60)))),
    (0x9bfed0ddd9bb1150, .force 1 2 (.fork 48 18 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_24a21040d_b0400044e0002 : Winning 23 0x24a21040d 0xb0400044e0002 :=
  nodePacked 50 4 false
    [(0xfff0fbcdb0902010, .force 6 14 (.force 9 12 (.force 15 5 (.fork 11 7 8)))),
    (0x20, .force 6 14 (.force 9 12 (.force 11 8 (.force 59 43 (.force 41 57 (.force 15 7 (.fork 45 37 60))))))),
    (0x40, .force 15 5 (.force 60 45 (.force 20 40 (.force 28 24 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 13 62)))))))),
    (0x80, .force 6 14 (.force 9 12 (.force 11 8 (.force 59 43 (.force 41 57 (.force 15 5 (.fork 45 37 60))))))),
    (0x300, .force 14 6 (.force 15 5 (.force 13 12 (.force 60 45 (.force 62 46 (.force 63 61 (.force 43 23 (.fork 11 7 59)))))))),
    (0x2000000800, .force 15 5 (.force 60 45 (.force 20 40 (.force 28 24 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 6 13)))))))),
    (0x1001005000, .force 15 5 (.force 45 60 (.force 11 7 (.force 9 8 (.fork 41 37 57)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100081e840803_80200017b8008,
     True.intro⟩

public theorem win_3062a002a_b022020018401 : Winning 23 0x3062a002a 0xb022020018401 :=
  nodePacked 50 2 false
    [(0x7ff07dcc00046bd4, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x8000801081901000, .force 34 35 (.force 18 2 (.fork 22 28 30))),
    (0x400000, .force 34 35 (.force 27 24 (.force 23 31 (.force 38 14 (.force 42 46 (.force 59 8 (.fork 43 11 63))))))),
    (0x50000000, .force 38 14 (.force 4 55 (.force 6 7 (.fork 9 12 13))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_5004402875_4100200124d088,
     True.intro⟩

public theorem win_3062a040a_b022020018021 : Winning 23 0x3062a040a 0xb022020018021 :=
  nodePacked 50 2 false
    [(0x10cc00044044, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0xfff0ed10d1d03b90, .force 34 35 (.force 2 18 (.fork 14 6 38)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200a2041ea_2800c00042b011,
     True.intro⟩

public theorem win_536440018_90000410b1101 : Winning 23 0x536440018 0x90000410b1101 :=
  nodePacked 36 1 false
    [(0xeee0dcc088a0ee66, .force 33 35 (.force 52 20 (.force 37 7 (.fork 41 45 60)))),
    (0x1012220a00100080, .force 50 2 (.force 38 14 (.force 37 39 (.fork 42 46 47)))),
    (0x100002000000000, .force 40 44 (.force 41 60 (.force 52 20 (.force 42 43 (.fork 2 50 62)))))]
    [40, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440018_90100410b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440018_d0000410b1101,
     True.intro⟩

public theorem win_536440018_d0000400b1101 : Winning 23 0x536440018 0xd0000400b1101 :=
  nodePacked 49 1 false
    [(0xeff0ddc088b00ee6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x3000002000, .force 24 27 (.force 35 33 (.force 41 60 (.force 38 44 (.force 21 55 (.force 61 1 (.fork 57 9 53))))))),
    (0xc000, .force 33 35 (.force 41 60 (.force 45 37 (.force 57 9 (.fork 61 13 53))))),
    (0x220a00000000, .force 37 13 (.force 52 7 (.force 42 47 (.force 36 20 (.fork 38 39 46))))),
    (0x1000000000000000, .force 37 13 (.force 52 7 (.force 42 47 (.force 38 46 (.fork 36 20 39)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1017010c00182_101010800010105d,
     True.intro⟩

public theorem win_536440108_90000410b1011 : Winning 23 0x536440108 0x90000410b1011 :=
  nodePacked 36 1 false
    [(0x3770fbea88b0eee2, .force 42 59 (.fork 2 50 62)),
    (0xc880040000000004, .force 35 33 (.force 44 40 (.fork 41 38 60))),
    (0x2000000000000, .force 50 2 (.force 42 59 (.fork 38 14 46)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440108_d0000410b1011,
     True.intro⟩

public theorem win_536440108_d0000400b1011 : Winning 23 0x536440108 0xd0000400b1011 :=
  nodePacked 49 1 false
    [(0x77707bca88b0cee6, .force 42 59 (.fork 37 13 47)),
    (0x8880843000002000, .force 24 27 (.force 56 40 (.fork 41 11 60)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1000a34810209_2000201027e0002,
     True.intro⟩

public theorem win_54220d401_444004032122 : Winning 23 0x54220d401 0x444004032122 :=
  nodePacked 9 2 false
    [(0x200000000004c, .force 33 35 (.force 41 57 (.fork 45 37 60))),
    (0xfffdbbb8b9d00890, .fork 6 2 3)]
    [18, 19, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54220d601_444004072122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54220d601_4440040b2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54220d601_444204032122,
     True.intro⟩

public theorem win_54220d401_444004032320 : Winning 23 0x54220d401 0x444004032320 :=
  nodePacked 1 2 false
    [(0x4c, .force 33 35 (.force 41 61 (.fork 45 37 60))),
    (0xffffbbbab9d00890, .fork 2 3 6)]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54220d403_444004072320,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54220d403_4440040b2320,
     True.intro⟩

public theorem win_54220d401_444004072120 : Winning 23 0x54220d401 0x444004072120 :=
  nodePacked 19 1 false
    [(0xcfff0bba899008dc, .force 60 45 (.fork 28 22 44)),
    (0x3000b00030400000, .force 35 33 (.force 3 51 (.fork 2 1 6)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54228d401_444004072122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54228d401_444004072320,
     True.intro⟩

public theorem win_54220d401_4440040b2120 : Winning 23 0x54220d401 0x4440040b2120 :=
  nodePacked 18 1 false
    [(0x4000000000044, .force 60 45 (.force 44 28 (.fork 40 20 36))),
    (0xfffbbbbab9d00898, .fork 2 6 50)]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54224d401_4440040b2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54224d401_4440040b2320,
     True.intro⟩

public theorem win_546009045_4044444000414100 : Winning 23 0x546009045 0x4044444000414100 :=
  nodePacked 58 1 false
    [(0x20a, .force 24 27 (.fork 48 36 37)),
    (0xbbbbbbbab9be2cb0, .fork 3 1 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_607388004_a08008882000b : Winning 23 0x607388004 0xa08008882000b :=
  nodePacked 63 4 false
    [(0x77f1f7f9600077f0, .force 50 18 (.fork 28 16 22)),
    (0x4000010450000, .force 48 37 (.force 12 36 (.force 14 13 (.force 10 6 (.fork 58 42 53)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1088066280081_80800020807880a,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1088066280081_80a000208078808,
     True.intro⟩

public theorem win_607388004_800a00008882000b : Winning 23 0x607388004 0x800a00008882000b :=
  nodePacked 43 4 false
    [(0x7774f7d960047ff0, .force 48 37 (.fork 28 16 22)),
    (0x1002010410000, .force 50 18 (.force 38 14 (.force 42 46 (.force 41 40 (.fork 35 32 44)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1060ec11002_101500001114000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1060ec11002_110500001114000d,
     True.intro⟩

public theorem win_1202609148_102220001022b0 : Winning 23 0x1202609148 0x102220001022b0 :=
  nodePacked 1 0 false
    [(0xdfeeddcddc8b4c05, .fork 48 18 24),
    (0x2001000001040000, .force 29 17 (.fork 38 51 54))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120260914a_102220201022b0,
     True.intro⟩

public theorem win_1400c0d821_8044c0040024c0 : Winning 23 0x1400c0d821 0x8044c0040024c0 :=
  nodePacked 58 1 false
    [(0xfb6fbb2b7b0e020e, .force 20 21 (.fork 4 8 52)),
    (0x10000080010110, .force 21 20 (.force 53 37 (.fork 48 24 63))),
    (0x300000, .force 4 8 (.force 48 24 (.force 63 53 (.force 3 43 (.force 33 18 (.fork 32 16 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c0d821_48044c0000024c0 : Winning 23 0x1400c0d821 0x48044c0000024c0 :=
  nodePacked 26 1 false
    [(0xf37ebb0bf83f020e, .force 4 8 (.fork 48 24 37)),
    (0x801002003000110, .force 21 20 (.force 16 31 (.force 18 30 (.fork 17 19 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140440d821_40044c0008024c0 : Winning 23 0x140440d821 0x40044c0008024c0 :=
  nodePacked 55 1 false
    [(0xfb7ebb0bfa3f031e, .fork 48 24 37),
    (0x1002001000000, .force 30 18 (.force 41 56 (.fork 60 3 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_140440d821_48044c0000024c0 : Winning 23 0x140440d821 0x48044c0000024c0 :=
  nodePacked 23 1 false
    [(0xf37ebb0bf83f020e, .force 4 8 (.fork 48 24 37)),
    (0x801002003000110, .force 21 20 (.force 16 31 (.force 18 30 (.fork 17 19 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404609403_400e000044074 : Winning 23 0x1404609403 0x400e000044074 :=
  nodePacked 7 3 false
    [(0x7bfbfb0bfb9b2b08, .fork 42 58 63),
    (0x8400040000000000, .force 3 11 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1466410018_90100010e1101 : Winning 23 0x1466410018 0x90100010e1101 :=
  nodePacked 56 1 false
    [(0xeef0fceb98a0e6e6, .fork 41 11 60),
    (0x1000020000000800, .force 20 52 (.fork 21 23 31)),
    (0x100000, .force 60 41 (.fork 31 21 28))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_101e000c04212_101000101010144d,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_101e000c04212_101010100010144d,
     True.intro⟩

public theorem win_1466410018_b0000010e1101 : Winning 23 0x1466410018 0xb0000010e1101 :=
  nodePacked 50 1 false
    [(0xfef0fee90890eee4, .fork 31 21 28),
    (0x90200000, .force 52 20 (.force 37 7 (.fork 38 14 39)))]
    [1, 33, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011010100120b,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011100100120b,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011000100122b,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011000100320b,
     True.intro⟩

public theorem win_1466410018_d0000010e1101 : Winning 23 0x1466410018 0xd0000010e1101 :=
  nodePacked 49 1 false
    [(0xfef0feeb0890eee6, .fork 31 21 28),
    (0x90200000, .force 52 20 (.fork 37 7 13))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_101e010c00212_101010100010144d,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_101e010c00212_101010100010504d,
     True.intro⟩

public theorem win_1466410018_1090000010e1101 : Winning 23 0x1466410018 0x1090000010e1101 :=
  nodePacked 40 1 false
    [(0xeef0fceb0890eee6, .force 60 41 (.fork 31 21 28)),
    (0x1000020090200000, .force 52 20 (.force 37 7 (.force 38 39 (.force 42 46 (.fork 32 44 47)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1060ec11002_101500001114000d,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1060ec11002_110500001114000d,
     True.intro⟩

public theorem win_1502409811_d460001001c0 : Winning 23 0x1502409811 0xd460001001c0 :=
  nodePacked 45 1 false
    [(0xfffe0982fcae662e, .fork 48 16 24),
    (0x1020001010000, .force 35 33 (.force 51 17 (.fork 19 3 28)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1830240c00b_9e2800022204,
     True.intro⟩

public theorem win_1502409811_10d460000001c0 : Winning 23 0x1502409811 0x10d460000001c0 :=
  nodePacked 45 1 false
    [(0xffee0982fcbe662e, .fork 48 16 24),
    (0x1020001010000, .force 35 33 (.force 19 28 (.fork 51 3 17)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1830240c00b_29e2800002204,
     True.intro⟩

public theorem win_1502409811_800d460000001c0 : Winning 23 0x1502409811 0x800d460000001c0 :=
  nodePacked 45 1 false
    [(0xf7fe0982fcbe662e, .fork 48 16 24),
    (0x1020001010000, .force 35 33 (.force 19 28 (.fork 51 3 17)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1830240c00b_40009e2800002204,
     True.intro⟩

public theorem win_1506208821_884e880000500 : Winning 23 0x1506208821 0x884e880000500 :=
  nodePacked 43 1 false
    [(0xf6f7700270d772d6, .force 41 56 (.fork 27 24 59)),
    (0x800010009080000, .force 3 7 (.force 1 2 (.fork 41 56 61))),
    (0x100020000000000, .force 44 40 (.force 24 27 (.fork 48 12 16)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_18a06401148_1127110000a01,
     True.intro⟩

public theorem win_1536440008_90000410b1011 : Winning 23 0x1536440008 0x90000410b1011 :=
  nodePacked 8 1 false
    [(0x3770fbea88b0eee2, .force 42 59 (.fork 2 50 62)),
    (0xc880040000000004, .force 35 33 (.force 44 40 (.fork 41 38 60))),
    (0x2000000000000, .force 50 2 (.force 42 59 (.fork 38 14 46)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440108_d0000410b1011,
     True.intro⟩

public theorem win_1536440008_90000410b1101 : Winning 23 0x1536440008 0x90000410b1101 :=
  nodePacked 4 1 false
    [(0xeee0dcc088a0ee66, .force 33 35 (.force 52 20 (.force 37 7 (.fork 41 45 60)))),
    (0x1012220a00100080, .force 50 2 (.force 38 14 (.force 37 39 (.fork 42 46 47)))),
    (0x100002000000000, .force 40 44 (.force 41 60 (.force 52 20 (.force 42 43 (.fork 2 50 62)))))]
    [40, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440018_90100410b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440018_d0000410b1101,
     True.intro⟩

public theorem win_1536440008_d0000410b1001 : Winning 23 0x1536440008 0xd0000410b1001 :=
  nodePacked 49 1 false
    [(0xeff0ddc088b00ee6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x20200000e000, .force 44 40 (.force 35 33 (.fork 41 38 60))),
    (0x1000020a00000000, .force 37 13 (.force 42 47 (.fork 38 39 46)))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1017010c00380_101010800010105b,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1017010c00380_101010800010105d,
     True.intro⟩

public theorem win_1a0640120c_1726000084040 : Winning 23 0x1a0640120c 0x1726000084040 :=
  nodePacked 47 0 false
    [(0x4000500000001, .force 42 62 (.force 30 18 (.force 8 59 (.fork 10 11 58)))),
    (0xbffa0d80b9b2adb2, .force 34 32 (.fork 18 30 50)),
    (0x40050000, .force 62 42 (.force 34 32 (.force 0 1 (.force 8 4 (.force 11 10 (.force 43 39 (.fork 27 24 59))))))),
    (0x4000000000000000, .force 30 18 (.force 0 1 (.force 8 4 (.force 10 11 (.fork 42 58 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a0640120c_1b26000084040 : Winning 23 0x1a0640120c 0x1b26000084040 :=
  nodePacked 46 0 false
    [(0xb3fe0985f9b7a0b3, .force 42 62 (.force 8 59 (.fork 10 11 58))),
    (0x4c00040000000d00, .force 32 34 (.force 1 0 (.force 17 49 (.fork 29 21 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a0ae10008_802e0b1100000 : Winning 23 0x1a0ae10008 0x802e0b1100000 :=
  nodePacked 30 0 false
    [(0xfff6fd05000afff7, .fork 18 26 48),
    (0x4040000, .force 63 43 (.force 32 34 (.fork 0 42 48))),
    (0x1000000000000, .force 63 43 (.force 34 32 (.force 42 0 (.force 2 62 (.fork 18 26 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a1c620040_b0000011c1208 : Winning 23 0x1a1c620040 0xb0000011c1208 :=
  nodePacked 50 0 false
    [(0xffb0ffa5e281adb7, .fork 38 14 54),
    (0x40000000004000, .force 31 16 (.fork 29 25 30))]
    [38] (by decide +kernel)
    ⟨moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2008587640020_d002048838401),
     True.intro⟩

end TicTacToe.Qubic
