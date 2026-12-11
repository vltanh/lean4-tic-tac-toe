module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20282cc008_d6512000 : Winning 24 0x20282cc008 0xd6512000 :=
  nodePacked 24 0 false
    [(0xfff7ff5700821ff7, .fork 51 35 39),
    (0x8008800000000, .force 5 53 (.force 7 11 (.force 6 4 (.fork 10 0 2))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20282cc008_d7412000 : Winning 24 0x20282cc008 0xd7412000 :=
  nodePacked 20 0 false
    [(0xfff7ff5700821ff7, .fork 51 35 39),
    (0x8008800000000, .force 5 53 (.force 7 11 (.force 6 4 (.fork 10 0 2))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028c48009_80000000123b0080 : Winning 24 0x2028c48009 0x80000000123b0080 :=
  nodePacked 24 1 false
    [(0x7ffeffdf80007f76, .fork 26 30 48),
    (0x1000040000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 41 60 (.fork 45 33 61)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2029c48009_80000000163b0080,
     True.intro⟩

public theorem win_2028c48009_80000000132b0080 : Winning 24 0x2028c48009 0x80000000132b0080 :=
  nodePacked 20 1 false
    [(0x7ffeffdf80007f76, .fork 26 30 48),
    (0x1000040000000, .fork 60 40 41)]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028d48009_80000000172b0080,
     True.intro⟩

public theorem win_2028c48009_80000000162b0080 : Winning 24 0x2028c48009 0x80000000162b0080 :=
  nodePacked 31 1 false
    [(0x6bdedddd40007f76, .force 33 48 (.fork 41 45 60)),
    (0x1020200000000, .force 39 51 (.force 38 36 (.force 10 5 (.force 6 54 (.fork 2 1 14))))),
    (0x1420200000000000, .force 2 1 (.force 50 34 (.force 51 39 (.fork 48 33 49))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8c48009_80000000163b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8c48009_80000000172b0080,
     True.intro⟩

public theorem win_2028d48008_172b0080 : Winning 24 0x2028d48008 0x172b0080 :=
  nodePacked 31 0 false
    [(0x7fff77df40007f77, .fork 63 43 47),
    (0x8000880000000000, .force 41 60 (.fork 33 45 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2029c48008_163b0080 : Winning 24 0x2029c48008 0x163b0080 :=
  nodePacked 31 0 false
    [(0x7fff77df40007f77, .fork 63 43 47),
    (0x8000880000000000, .force 33 48 (.fork 41 45 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_202c608208_8021020092880000 : Winning 24 0x202c608208 0x8021020092880000 :=
  nodePacked 58 0 false
    [(0x7bcefddf41177577, .fork 7 11 52),
    (0x10000000000880, .force 39 51 (.force 38 36 (.fork 6 12 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_203c208208_8021020082c80000 : Winning 24 0x203c208208 0x8021020082c80000 :=
  nodePacked 58 0 false
    [(0x7b5ef95f41177077, .force 11 7 (.fork 10 8 42)),
    (0x80048000000d80, .force 12 6 (.force 60 44 (.force 45 30 (.fork 13 14 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204808d005_4000040016402110 : Winning 24 0x204808d005 0x4000040016402110 :=
  nodePacked 59 1 false
    [(0xb7fffbdfa1b70a8a, .fork 10 5 6),
    (0x60, .force 51 39 (.fork 3 1 35))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_10440a4800c40_840048040000d208,
     True.intro⟩

public theorem win_204808d005_4000040016402410 : Winning 24 0x204808d005 0x4000040016402410 :=
  nodePacked 58 1 false
    [(0xa, .force 39 51 (.force 31 23 (.force 63 47 (.force 48 53 (.fork 36 24 38))))),
    (0xb3f7fb57a1b70ae0, .force 51 39 (.fork 3 1 35)),
    (0x8008800000000, .force 23 31 (.force 3 1 (.force 11 7 (.fork 43 59 63))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_1044084802c40_840048040000d208,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_1044084802c40_840008042000d208,
     True.intro⟩

public theorem win_204808d005_4800040016402010 : Winning 24 0x204808d005 0x4800040016402010 :=
  nodePacked 8 1 false
    [(0xb7fffbdfa1b70a8a, .fork 10 5 6),
    (0x60, .force 51 39 (.fork 3 1 35))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d105_4800040016402410,
     True.intro⟩

public theorem win_204808d101_800040016402410 : Winning 24 0x204808d101 0x800040016402410 :=
  nodePacked 58 1 false
    [(0x33ff3bdf01070aea, .force 31 23 (.force 63 47 (.fork 46 29 62))),
    (0x80008000a0b00004, .force 62 46 (.force 51 39 (.force 54 50 (.fork 60 45 57)))),
    (0x400000000000, .force 51 39 (.force 35 3 (.force 34 17 (.force 33 32 (.fork 45 41 60)))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym115 (by decide +kernel) (by decide +kernel) win_10840c4402840_804000002084d208,
     True.intro⟩

public theorem win_204808d101_4800040016402010 : Winning 24 0x204808d101 0x4800040016402010 :=
  nodePacked 2 1 false
    [(0xb7fffbdfa1b70a8a, .fork 10 5 6),
    (0x60, .force 51 39 (.fork 3 1 35))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d105_4800040016402410,
     True.intro⟩

public theorem win_2048099108_17d00081 : Winning 24 0x2048099108 0x17d00081 :=
  nodePacked 21 1 false
    [(0xef77fe57a0066e76, .fork 51 35 39),
    (0x8010800000000, .force 60 45 (.force 5 53 (.force 13 14 (.fork 9 1 6)))),
    (0x80000000000000, .force 39 51 (.force 5 53 (.force 13 14 (.fork 9 1 6))))]
    [39, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048299108_8017d00081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048299108_1000000017d00081,
     True.intro⟩

public theorem win_2048099108_1000000017500081 : Winning 24 0x2048099108 0x1000000017500081 :=
  nodePacked 40 1 false
    [(0xeff7fe57a0066e76, .fork 51 35 39),
    (0x8008800200000, .force 23 31 (.force 9 6 (.force 11 10 (.fork 43 59 63))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_245801900c_80000264e2001,
     True.intro⟩

public theorem win_204809d001_17d02010 : Winning 24 0x204809d001 0x17d02010 :=
  nodePacked 21 1 false
    [(0xffcfffcfa0060bce, .fork 5 10 53),
    (0x20000000000420, .force 32 48 (.fork 42 47 63))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204829d001_1017d02010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204829d001_10000017d02010,
     True.intro⟩

public theorem win_204809d001_1017502010 : Winning 24 0x204809d001 0x1017502010 :=
  nodePacked 52 1 false
    [(0xffe7ff4ba0000fee, .force 17 18 (.fork 51 34 39)),
    (0x8008400260000, .force 23 31 (.force 48 32 (.fork 60 45 56)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100020e204860_200000102b20e,
     True.intro⟩

public theorem win_204809d001_10000017502010 : Winning 24 0x204809d001 0x10000017502010 :=
  nodePacked 36 1 false
    [(0xffe7ff0fa0060fee, .fork 39 38 51),
    (0x800c000200000, .force 23 31 (.force 32 48 (.force 44 40 (.force 46 62 (.fork 45 47 60)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2258018809_20000264e0082,
     True.intro⟩

public theorem win_2048189108_97410081 : Winning 24 0x2048189108 0x97410081 :=
  nodePacked 21 1 false
    [(0xfff6ff5620866e76, .fork 51 35 39),
    (0x8008800000000, .force 5 53 (.force 9 6 (.fork 13 1 14)))]
    [32, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048389108_197410081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048389108_1000097410081,
     True.intro⟩

public theorem win_2048189108_117410081 : Winning 24 0x2048189108 0x117410081 :=
  nodePacked 48 1 false
    [(0xff76ff5620266e76, .force 31 23 (.fork 51 35 39)),
    (0x88008800800000, .force 33 18 (.fork 45 41 60))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002006c04a10_200000012094e8,
     True.intro⟩

public theorem win_2048189108_1000017410081 : Winning 24 0x2048189108 0x1000017410081 :=
  nodePacked 32 1 false
    [(0x7f7e7b5e20266e76, .force 31 23 (.fork 47 42 63)),
    (0x8080848000800000, .force 45 60 (.force 33 41 (.fork 35 34 51)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2148189108_1000097410081,
     True.intro⟩

public theorem win_204818d001_97412010 : Winning 24 0x204818d001 0x97412010 :=
  nodePacked 21 1 false
    [(0xffdfffdf20860bce, .fork 5 10 53),
    (0x20000000000420, .fork 60 40 45)]
    [] (by decide +kernel)
    True.intro

public theorem win_2048299800_8017d00080 : Winning 24 0x2048299800 0x8017d00080 :=
  nodePacked 55 0 false
    [(0x420044000000531, .force 14 13 (.force 59 43 (.force 63 51 (.fork 46 29 62)))),
    (0xfb5ffb1fa006624e, .force 5 53 (.force 0 10 (.fork 4 8 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081841089_14798020 : Winning 24 0x2081841089 0x14798020 :=
  nodePacked 25 1 false
    [(0xfffeffcd68026f56, .fork 48 33 36),
    (0x1001200000000, .force 2 1 (.force 34 50 (.fork 51 17 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082601841_403400e088 : Winning 24 0x2082601841 0x403400e088 :=
  nodePacked 50 1 false
    [(0x57fbdb9f499f0626, .force 8 4 (.fork 42 59 63)),
    (0x800000000000110, .force 20 23 (.force 53 5 (.force 60 40 (.force 63 42 (.force 58 48 (.fork 62 54 61)))))),
    (0x40000000000, .force 5 53 (.force 20 23 (.force 40 60 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 32 16 44))))))),
    (0x8000000000000000, .force 23 20 (.force 27 19 (.force 59 43 (.fork 8 4 42))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008042281409_10800000d448300,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008042281409_801000d448300,
     True.intro⟩

public theorem win_2082601841_20403400a088 : Winning 24 0x2082601841 0x20403400a088 :=
  nodePacked 61 1 false
    [(0x47fbdb9f099f0626, .force 8 4 (.fork 42 59 63)),
    (0x8800040000000110, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [14, 30, 50, 60] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000418601409_1004000047048044,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000418601409_100400000704c044,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000418601409_1004200007048044,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000418601409_1004004007048044,
     True.intro⟩

public theorem win_2082601841_400403400a088 : Winning 24 0x2082601841 0x400403400a088 :=
  nodePacked 14 1 false
    [(0x57fbdb9f499f0626, .force 8 4 (.fork 42 59 63)),
    (0x110, .force 2 10 (.fork 42 62 63)),
    (0x8800040000000000, .force 8 4 (.fork 10 2 9))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082604a09_10002800488b080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082604a09_18002000488b080,
     True.intro⟩

public theorem win_2082601841_200000403400a088 : Winning 24 0x2082601841 0x200000403400a088 :=
  nodePacked 45 1 false
    [(0x57fbdb9f499f0626, .force 8 4 (.fork 42 59 63)),
    (0x110, .force 20 23 (.force 40 60 (.force 41 33 (.fork 42 43 63)))),
    (0x8800040000000000, .force 8 4 (.force 41 33 (.fork 9 10 57)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5014602409_1004000211d110,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5014602409_81004000211d010,
     True.intro⟩

public theorem win_2083805009_14752020 : Winning 24 0x2083805009 0x14752020 :=
  nodePacked 30 1 false
    [(0x2, .force 9 6 (.force 19 27 (.fork 51 35 38))),
    (0xfff7ff9720028dd4, .force 19 27 (.fork 51 35 38)),
    (0x8004808000200, .force 1 2 (.force 63 43 (.fork 46 29 62)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a8441809_172b00a0,
     True.intro⟩

public theorem win_2083805009_54712020 : Winning 24 0x2083805009 0x54712020 :=
  nodePacked 18 1 false
    [(0x4001041200000006, .force 9 6 (.force 19 27 (.fork 51 35 38))),
    (0xbffefbcd280a8fd0, .force 1 2 (.fork 48 33 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084a81060_802100402a410000 : Winning 24 0x2084a81060 0x802100402a410000 :=
  nodePacked 58 0 false
    [(0x73defb9e51166a0e, .force 4 7 (.force 0 8 (.fork 10 15 42))),
    (0x800000000000190, .force 9 3 (.force 13 1 (.force 15 14 (.fork 10 0 42)))),
    (0x400, .force 7 4 (.force 3 9 (.force 51 35 (.force 11 15 (.force 41 56 (.force 1 61 (.force 0 2 (.force 17 34 (.fork 33 45 49))))))))),
    (0x8000, .force 4 7 (.force 3 9 (.force 0 8 (.force 2 1 (.fork 10 14 42))))),
    (0x40000000000, .force 9 3 (.force 13 1 (.force 4 7 (.force 15 14 (.fork 0 8 10)))))]
    [0, 32] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004980008223_8040004213418,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1004980008223_408000004213418,
     True.intro⟩

public theorem win_2086601840_20403001a088 : Winning 24 0x2086601840 0x20403001a088 :=
  nodePacked 61 0 false
    [(0x4e7fd51f090e4735, .force 20 23 (.fork 41 1 56)),
    (0x20000000002, .force 20 23 (.force 24 27 (.force 36 48 (.force 4 52 (.force 0 8 (.force 63 42 (.fork 60 40 62))))))),
    (0x8080080000900000, .force 24 27 (.fork 41 1 56)),
    (0x1100008000000000, .force 30 18 (.force 53 5 (.force 57 49 (.fork 41 1 9))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2280a608012_20080000040822e8,
     True.intro⟩

public theorem win_2086601840_200000403001a088 : Winning 24 0x2086601840 0x200000403001a088 :=
  nodePacked 45 0 false
    [(0xdeffdd9d488e4737, .fork 41 33 56),
    (0x100000, .force 24 27 (.fork 41 33 56)),
    (0x1000000, .force 20 23 (.fork 41 33 56)),
    (0x200000000, .force 41 56 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63))))),
    (0x20000000000, .force 24 27 (.force 20 23 (.force 30 18 (.force 48 36 (.force 53 5 (.force 63 58 (.force 0 42 (.force 8 4 (.fork 40 56 60))))))))),
    (0x100000000000000, .force 41 33 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088129003_17292008 : Winning 24 0x2088129003 0x17292008 :=
  nodePacked 22 2 false
    [(0xfff7ff5b60844ff4, .fork 51 34 39),
    (0x8400000000, .force 52 7 (.fork 4 8 36))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088529003_8000017292008,
     True.intro⟩

public theorem win_2090841089_d718020 : Winning 24 0x2090841089 0xd718020 :=
  nodePacked 25 1 false
    [(0x6ff7975f000a6f56, .force 29 30 (.fork 63 43 46)),
    (0x9000688060000000, .force 51 38 (.force 48 33 (.fork 49 13 50))),
    (0x8000000000000, .force 39 55 (.force 63 43 (.fork 29 30 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098029003_7b12008 : Winning 24 0x2098029003 0x7b12008 :=
  nodePacked 22 2 false
    [(0x7ff7f75b600c4ff4, .fork 51 34 39),
    (0x8088400000000, .force 63 47 (.fork 29 30 46))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098429003_8000000007b12008,
     True.intro⟩

public theorem win_20a8448011_172b0020 : Winning 24 0x20a8448011 0x172b0020 :=
  nodePacked 20 1 false
    [(0xffefffcf40807f4e, .fork 52 7 36),
    (0x10001000000080, .force 63 47 (.fork 12 8 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a8508011_172b0020 : Winning 24 0x20a8508011 0x172b0020 :=
  nodePacked 18 1 false
    [(0xffefffcf40807f4e, .fork 52 7 36),
    (0x10001000000080, .force 63 47 (.fork 12 8 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a8848009_80000000162b0080 : Winning 24 0x20a8848009 0x80000000162b0080 :=
  nodePacked 22 1 false
    [(0x6bdedddd40007f76, .force 33 48 (.fork 41 45 60)),
    (0x1020200000000, .force 39 51 (.force 38 36 (.force 10 5 (.force 6 54 (.fork 2 1 14))))),
    (0x1420200000000000, .force 2 1 (.force 50 34 (.force 51 39 (.fork 48 33 49))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8c48009_80000000163b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8c48009_80000000172b0080,
     True.intro⟩

public theorem win_20a8c48008_163b0080 : Winning 24 0x20a8c48008 0x163b0080 :=
  nodePacked 24 0 false
    [(0x7fff77df40007f77, .fork 63 43 47),
    (0x8000880000000000, .force 33 48 (.fork 41 45 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a8c48008_172b0080 : Winning 24 0x20a8c48008 0x172b0080 :=
  nodePacked 20 0 false
    [(0x7fff77df40007f77, .fork 63 43 47),
    (0x8000880000000000, .force 41 60 (.fork 33 45 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2100429203_2001020022202060 : Winning 24 0x2100429203 0x2001020022202060 :=
  nodePacked 45 2 false
    [(0x111000000000088c, .force 4 8 (.force 34 51 (.fork 33 35 49))),
    (0xceeedddedd9d4510, .force 7 52 (.fork 3 2 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106388008_1008088810083 : Winning 24 0x2106388008 0x1008088810083 :=
  nodePacked 55 2 false
    [(0xff76771671466f64, .force 51 35 (.fork 38 4 12)),
    (0x8884800001010, .force 22 28 (.force 30 18 (.fork 60 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106468200_b020448010001 : Winning 24 0x2106468200 0xb020448010001 :=
  nodePacked 50 1 false
    [(0xbbb079dab1b879fa, .force 42 47 (.force 58 10 (.fork 62 2 54))),
    (0x4440840000000404, .force 7 52 (.force 3 11 (.force 12 6 (.fork 14 13 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2200224618_800000800b123 : Winning 24 0x2200224618 0x800000800b123 :=
  nodePacked 39 2 false
    [(0xff77ff0df7dd08c4, .fork 38 36 55),
    (0x80005000000000, .force 25 29 (.fork 41 45 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2200224618_800800000b123 : Winning 24 0x2200224618 0x800800000b123 :=
  nodePacked 27 2 false
    [(0x5df79d5dd5dd08c4, .force 25 29 (.fork 41 45 57)),
    (0x2200220022000000, .force 38 55 (.force 2 6 (.force 50 26 (.fork 18 34 48)))),
    (0x8000400000000000, .force 41 45 (.fork 25 29 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_220431a004_102008044002b : Winning 24 0x220431a004 0x102008044002b :=
  nodePacked 60 4 false
    [(0xeffeeddd6a8a0fd0, .force 12 14 (.fork 28 24 44)),
    (0x100011005000, .force 45 30 (.force 29 61 (.fork 25 17 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2224c09020_10040022400d8 : Winning 24 0x2224c09020 0x10040022400d8 :=
  nodePacked 55 0 false
    [(0xdf7edd9dd91b0b03, .force 13 14 (.fork 45 41 61)),
    (0x2000220000006404, .force 63 46 (.force 51 59 (.force 27 39 (.fork 31 19 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2224c09020_810000022400d8 : Winning 24 0x2224c09020 0x810000022400d8 :=
  nodePacked 38 0 false
    [(0xff7aff9dd91b0f07, .fork 14 13 50),
    (0x4000000006000, .force 10 0 (.force 42 58 (.fork 46 34 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2226402090_12200040029102 : Winning 24 0x2226402090 0x12200040029102 :=
  nodePacked 60 0 false
    [(0x24802000000066d, .force 27 24 (.force 19 28 (.force 23 31 (.force 55 39 (.fork 21 20 38))))),
    (0xeda5dd9d99bd4800, .force 6 5 (.force 41 3 (.force 54 38 (.fork 57 9 51)))),
    (0x4000000000, .force 24 27 (.force 28 19 (.force 16 20 (.force 5 6 (.fork 21 31 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2244623000_1011200030044008 : Winning 24 0x2244623000 0x1011200030044008 :=
  nodePacked 56 0 false
    [(0x6a0cdddd8b990555, .force 5 53 (.force 41 11 (.fork 1 9 49))),
    (0x84e00200000088a2, .force 25 49 (.force 24 27 (.force 8 40 (.force 51 38 (.fork 0 4 34))))),
    (0x200, .force 5 53 (.force 41 11 (.fork 1 49 61))),
    (0x2000000000000, .force 5 53 (.force 41 11 (.fork 1 9 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2248e00081_18208000108038 : Winning 24 0x2248e00081 0x18208000108038 :=
  nodePacked 36 1 false
    [(0xffe7df4533027f46, .force 26 18 (.fork 31 16 19)),
    (0x80010000, .force 26 18 (.force 24 25 (.force 42 63 (.force 47 32 (.force 58 10 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))))),
    (0x804040000, .force 19 31 (.force 25 28 (.force 17 29 (.fork 49 1 13))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3248e00081_18208000188038,
     True.intro⟩

public theorem win_2248e00081_18208000188028 : Winning 24 0x2248e00081 0x18208000188028 :=
  nodePacked 35 1 false
    [(0x7fe75b40b7077f46, .force 32 34 (.fork 42 47 63)),
    (0x8000840500000000, .force 26 18 (.force 25 24 (.force 17 29 (.fork 49 1 13))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a48e00081_18208000188038,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a48e00081_18209000188028,
     True.intro⟩

public theorem win_2248e00081_18209000108028 : Winning 24 0x2248e00081 0x18209000108028 :=
  nodePacked 4 1 false
    [(0xffe7df4533027f46, .force 26 18 (.fork 31 16 19)),
    (0x800010000, .force 19 31 (.force 26 18 (.fork 25 24 28))),
    (0x84040000, .force 42 63 (.force 47 32 (.force 62 2 (.force 46 14 (.fork 38 34 55)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248e00091_18209000188028,
     True.intro⟩

public theorem win_2264601800_1101000012048088 : Winning 24 0x2264601800 0x1101000012048088 :=
  nodePacked 52 0 false
    [(0x80001000100011, .force 45 41 (.force 46 63 (.force 47 44 (.force 62 14 (.fork 42 2 32))))),
    (0x6e6ebb4d890b6666, .force 63 46 (.force 20 23 (.force 4 36 (.fork 0 8 42)))),
    (0x8000448000000100, .force 53 5 (.force 55 54 (.force 4 38 (.fork 20 23 36)))),
    (0x800000, .force 53 5 (.force 55 54 (.force 4 38 (.force 63 46 (.fork 0 8 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2306380004_100040087000b : Winning 24 0x2306380004 0x100040087000b :=
  nodePacked 51 4 false
    [(0x3ff673d8e900fff0, .force 22 28 (.fork 42 47 62)),
    (0x4000840010400000, .force 38 12 (.force 36 39 (.fork 4 52 55)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002308384_8000080147b,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002308384_800000000080147b,
     True.intro⟩

public theorem win_2306380004_108000087000b : Winning 24 0x2306380004 0x108000087000b :=
  nodePacked 63 4 false
    [(0x3ffe7350e900fff0, .force 34 35 (.force 22 28 (.fork 42 47 62))),
    (0x10400000, .force 41 45 (.force 57 9 (.force 56 11 (.force 59 58 (.fork 42 8 47))))),
    (0x4000848800000000, .force 53 5 (.force 22 28 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_102a000604a10_100100b4e8,
     True.intro⟩

public theorem win_2306380004_800100000087000b : Winning 24 0x2306380004 0x800100000087000b :=
  nodePacked 43 4 false
    [(0x3bde73d0e900fff0, .force 34 35 (.force 22 28 (.fork 42 47 62))),
    (0x4400840810400000, .force 53 5 (.force 27 24 (.force 41 45 (.fork 11 56 59))))]
    [34, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14c06c10002_10080002001e000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14c06c10002_10480000001e000d,
     True.intro⟩

public theorem win_240060d801_4441040024c0 : Winning 24 0x240060d801 0x4441040024c0 :=
  nodePacked 58 1 false
    [(0xeb5f8008bb0f0316, .force 5 53 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x1000331240100008, .force 4 8 (.force 51 17 (.force 27 39 (.force 53 5 (.force 63 48 (.fork 59 43 55)))))),
    (0xa0088000800020, .force 4 8 (.force 17 51 (.force 25 29 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240060d801_4450040024c0 : Winning 24 0x240060d801 0x4450040024c0 :=
  nodePacked 58 1 false
    [(0xeb5f8008bb0f0316, .force 5 53 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 3 33))))),
    (0x1000330340100008, .force 4 8 (.force 51 17 (.force 27 39 (.force 53 5 (.force 63 48 (.fork 59 43 55)))))),
    (0xa0088000800020, .force 4 8 (.force 17 51 (.force 25 29 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24022080d8_8004000421921 : Winning 24 0x24022080d8 0x8004000421921 :=
  nodePacked 32 1 false
    [(0xfff6ed90f9996006, .force 33 35 (.fork 48 18 26)),
    (0x120a00040000, .force 47 42 (.force 31 63 (.fork 26 16 48))),
    (0x1000004000000, .force 47 42 (.force 63 31 (.force 43 23 (.fork 35 33 39))))]
    [9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_25022080d8_8004000421b21,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_25022080d8_8004000421d21,
     True.intro⟩

public theorem win_24022080d8_28004000421821 : Winning 24 0x24022080d8 0x28004000421821 :=
  nodePacked 47 1 false
    [(0x73563f9b599c6706, .force 31 63 (.fork 26 16 48)),
    (0x8c804000a0010000, .force 32 42 (.force 33 35 (.fork 48 18 26))),
    (0x1000004000000, .force 63 31 (.force 43 23 (.force 35 39 (.fork 32 33 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24022081c8_8044000421811 : Winning 24 0x24022081c8 0x8044000421811 :=
  nodePacked 41 1 false
    [(0xbff6d999f9996622, .force 33 45 (.fork 48 18 26)),
    (0x1200204040000, .force 1 61 (.force 5 53 (.fork 9 13 57)))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_600160240d_104100600d102,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_600160240d_80104100600d002,
     True.intro⟩

end TicTacToe.Qubic
