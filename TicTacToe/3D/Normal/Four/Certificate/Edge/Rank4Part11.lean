module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1089_200040408000 : Winning 29 0x1089 0x200040408000 :=
  nodePacked 60 1 false
    [(0xefffdfffbbbb6c06, .force 6 9 (.fork 4 5 8)),
    (0x260, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x100, .force 6 9 (.force 4 5 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))]
    [4, 18, 26] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_3000002102000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_7000002002000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_b000002002000,
     True.intro⟩

public theorem win_1089_400000408010 : Winning 29 0x1089 0x400000408010 :=
  nodePacked 48 1 false
    [(0xa000000000002, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 40 (.force 38 41 (.force 39 37 (.force 23 55 (.fork 43 47 63))))))))),
    (0xfff0bff8ffb06f60, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x90000, .force 6 9 (.force 18 33 (.force 2 1 (.force 50 34 (.force 14 10 (.force 38 26 (.fork 51 25 49))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 25 37 (.fork 51 38 50))))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 17, 18, 33, 34] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_804000800028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_804000010028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_804000080028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_804010000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_804080000028,
     True.intro⟩

public theorem win_1089_400000408020 : Winning 29 0x1089 0x400000408020 :=
  nodePacked 51 1 false
    [(0x7737bbbbdd9d6e06, .force 17 34 (.force 8 4 (.force 25 38 (.force 42 59 (.fork 21 29 63))))),
    (0x88c0044022200150, .force 34 17 (.force 2 1 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 42 63 (.force 1 2 (.force 41 61 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000408040 : Winning 29 0x1089 0x400000408040 :=
  nodePacked 51 1 false
    [(0x7777b33fcd156e26, .force 38 25 (.force 4 8 (.force 55 21 (.force 23 39 (.fork 63 43 59))))),
    (0x88800c8032a00110, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x20000, .force 38 25 (.force 4 8 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [19, 38] (by decide +kernel)
    ⟨moveForcesPacked 38 25 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004608040_1804000040088),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_804000008088,
     True.intro⟩

public theorem win_1089_400000408100 : Winning 29 0x1089 0x400000408100 :=
  nodePacked 63 1 false
    [(0x37773033f51f6e62, .force 21 42 (.force 23 43 (.force 55 39 (.force 38 4 (.fork 51 25 59))))),
    (0x4000070400000004, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))),
    (0x4002000010, .force 42 21 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x200000, .force 6 9 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x80080000800000, .force 6 9 (.force 5 4 (.force 2 1 (.force 10 14 (.force 21 42 (.force 53 37 (.force 48 58 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 23 43 (.fork 55 38 39))))),
    (0x800008000000000, .force 42 21 (.force 6 9 (.force 5 4 (.force 2 1 (.force 10 14 (.force 58 26 (.force 48 53 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000408200 : Winning 29 0x1089 0x400000408200 :=
  nodePacked 51 1 false
    [(0x7737bbbbdd9d6c26, .force 17 34 (.force 8 4 (.force 25 38 (.force 42 59 (.fork 21 29 63))))),
    (0x88c0044022200150, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_444000000800 : Winning 29 0x1089 0x444000000800 :=
  nodePacked 34 1 false
    [(0xffffbbbbffffe006, .force 6 9 (.fork 4 5 8)),
    (0x770, .force 2 1 (.force 18 50 (.force 17 51 (.force 48 33 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_444000008000 : Winning 29 0x1089 0x444000008000 :=
  nodePacked 34 1 false
    [(0xffffbbbbffff6c06, .force 6 9 (.fork 4 5 8)),
    (0x370, .force 2 1 (.force 18 50 (.force 33 48 (.force 51 17 (.fork 35 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000400030 : Winning 29 0x1089 0x800000400030 :=
  nodePacked 51 1 false
    [(0x2, .force 38 25 (.force 17 34 (.force 15 11 (.force 39 27 (.force 37 36 (.force 26 48 (.fork 14 13 50))))))),
    (0x2000f00070004, .force 6 9 (.force 38 25 (.force 15 11 (.force 39 27 (.force 37 36 (.force 26 48 (.fork 14 13 50))))))),
    (0xfff47770ffb0ef40, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x1088000080000, .force 6 9 (.force 17 34 (.force 1 2 (.force 49 33 (.force 15 11 (.force 13 14 (.fork 25 37 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000400060 : Winning 29 0x1089 0x800000400060 :=
  nodePacked 38 1 false
    [(0x77773bbfdd9dee06, .force 25 51 (.force 4 8 (.force 21 55 (.force 29 17 (.fork 63 42 46))))),
    (0x8880440020220110, .force 15 11 (.force 14 13 (.force 26 50 (.force 37 48 (.force 39 36 (.fork 51 25 27)))))),
    (0x8000002000000, .force 15 11 (.force 14 13 (.force 4 8 (.force 21 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000400120 : Winning 29 0x1089 0x800000400120 :=
  nodePacked 51 1 false
    [(0x3000600070006, .force 38 25 (.force 19 35 (.force 15 11 (.force 39 27 (.force 55 23 (.force 21 4 (.fork 63 42 59))))))),
    (0xfff47770ffb0ee50, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 1 2 (.force 25 38 (.force 15 11 (.force 13 14 (.force 37 49 (.force 26 48 (.fork 27 24 39))))))),
    (0x88100000000, .force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000400220 : Winning 29 0x1089 0x800000400220 :=
  nodePacked 51 1 false
    [(0x4007040e00070004, .force 38 25 (.force 15 11 (.force 39 27 (.force 55 23 (.fork 4 8 21))))),
    (0xbff07bf1ffb0ed50, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x80000, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10400000100018,
     True.intro⟩

public theorem win_1089_800000400420 : Winning 29 0x1089 0x800000400420 :=
  nodePacked 51 1 false
    [(0x77b73bbbdd9dea06, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8840404022200110, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x40400020040, .force 38 25 (.force 15 11 (.force 39 27 (.force 55 23 (.fork 4 8 21)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000400820 : Winning 29 0x1089 0x800000400820 :=
  nodePacked 51 1 false
    [(0x77b73bbbdd9de606, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8840444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000408010 : Winning 29 0x1089 0x800000408010 :=
  nodePacked 51 1 false
    [(0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57))))))))),
    (0x7ff477507bb06f60, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x308ab04090000, .force 17 34 (.force 1 2 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))),
    (0x20000, .force 6 9 (.force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.fork 48 33 49)))))))]
    [1, 18, 31, 34, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_404000100028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_404000080028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_404400000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_404080000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_444000000028,
     True.intro⟩

public theorem win_1089_800000408020 : Winning 29 0x1089 0x800000408020 :=
  nodePacked 51 1 false
    [(0x77377bbb5d9d6e06, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x8c0044022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_404400000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_444000000018,
     True.intro⟩

public theorem win_1089_800000408040 : Winning 29 0x1089 0x800000408040 :=
  nodePacked 48 1 false
    [(0x6eae6eae7eae6e26, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111001100110, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [31, 38, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_404400000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_404000008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_404000000888,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_444000000088,
     True.intro⟩

public theorem win_1089_800000408100 : Winning 29 0x1089 0x800000408100 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 6 9 (.force 19 35 (.force 18 16 (.force 5 4 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.fork 48 33 50)))))))))),
    (0x7ff07fd07bb16e70, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x4000400060000, .force 6 9 (.force 4 5 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))),
    (0x3002b04080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 41 61 (.fork 9 6 57))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_20404400000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_20444000000008,
     True.intro⟩

public theorem win_1089_800000408200 : Winning 29 0x1089 0x800000408200 :=
  nodePacked 51 1 false
    [(0x77377bbb5d9d6c26, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x8c0044022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10404400000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10444000000008,
     True.intro⟩

public theorem win_1089_800080408000 : Winning 29 0x1089 0x800080408000 :=
  nodePacked 63 1 false
    [(0x7fff7fff7fbf6c06, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x260, .force 4 8 (.force 21 42 (.force 23 43 (.fork 55 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_804000008010 : Winning 29 0x1089 0x804000008010 :=
  nodePacked 21 1 false
    [(0x6, .force 63 42 (.force 9 6 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0xfaf70af7f8f6f20, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x50011080000040, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x40000c0000100000, .force 9 6 (.force 1 2 (.force 5 13 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))),
    (0x3000020000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))))]
    [22, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_804000408010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8000804000008010,
     True.intro⟩

public theorem win_1089_804000008020 : Winning 29 0x1089 0x804000008020 :=
  nodePacked 22 1 false
    [(0x6eef60877eaf6e46, .force 4 8 (.force 60 41 (.force 20 40 (.fork 52 36 37)))),
    (0x110103801100110, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x1000030000000000, .force 2 1 (.force 9 6 (.force 8 4 (.force 11 10 (.force 37 52 (.force 42 62 (.force 59 25 (.force 43 27 (.fork 63 21 23))))))))),
    (0xc0000000000, .force 8 4 (.force 60 41 (.force 40 20 (.force 56 24 (.fork 52 37 48)))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_102010001040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000102000001040,
     True.intro⟩

public theorem win_1089_804000008040 : Winning 29 0x1089 0x804000008040 :=
  nodePacked 22 1 false
    [(0x60002c0040800006, .force 8 4 (.force 60 41 (.force 40 20 (.force 56 24 (.fork 52 37 48))))),
    (0xfff50bf3f1f6f30, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x1000020000200000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x10000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43)))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_102010001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000102000001020,
     True.intro⟩

public theorem win_1089_804000008100 : Winning 29 0x1089 0x804000008100 :=
  nodePacked 22 1 false
    [(0x40000000002, .force 6 9 (.force 5 4 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0x6000200040a00004, .force 6 9 (.force 4 5 (.force 60 41 (.force 20 40 (.fork 52 36 37))))),
    (0xeff50bf3e1f6e70, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x11000b0001000000, .force 2 1 (.force 6 9 (.force 5 4 (.force 37 52 (.force 42 62 (.fork 21 53 63))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_102010001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000102000001800,
     True.intro⟩

public theorem win_1089_804000008200 : Winning 29 0x1089 0x804000008200 :=
  nodePacked 60 1 false
    [(0x6eef6c0e7eaf6066, .force 4 8 (.force 20 40 (.force 52 36 (.fork 22 37 41)))),
    (0x11010b101000d10, .force 41 22 (.force 1 2 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10000100000, .force 2 1 (.force 4 8 (.force 5 6 (.force 22 41 (.force 42 62 (.force 37 52 (.fork 21 53 63))))))),
    (0x20000400000, .force 44 28 (.force 8 4 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_200000082000201,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_20082000201,
     True.intro⟩

public theorem win_1089_804080008000 : Winning 29 0x1089 0x804080008000 :=
  nodePacked 63 1 false
    [(0x7fff7fbf7fff6c06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1000000400810 : Winning 29 0x1089 0x1000000400810 :=
  nodePacked 63 1 false
    [(0x77763333d51de766, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x888088c0a820000, .force 1 2 (.force 9 6 (.force 13 5 (.force 14 15 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x404020000000, .force 6 9 (.force 2 1 (.force 23 43 (.force 42 21 (.force 55 39 (.force 59 51 (.force 25 8 (.force 10 14 (.force 26 58 (.force 27 24 (.force 31 19 (.fork 15 5 47)))))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_9040020040000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8040020048000,
     True.intro⟩

public theorem win_1089_1000000400820 : Winning 29 0x1089 0x1000000400820 :=
  nodePacked 21 1 false
    [(0x7f3ef30fff1fe006, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8080088000800110, .force 1 2 (.force 41 61 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40003000000640, .force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1000000400840 : Winning 29 0x1089 0x1000000400840 :=
  nodePacked 38 1 false
    [(0x7b56bbbbcd95e626, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.fork 4 8 55))))),
    (0x80000000000110, .force 1 2 (.force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x4204404300a0000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x8000000000000000, .force 1 2 (.force 51 25 (.force 4 8 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000006000000820,
     True.intro⟩

public theorem win_1089_1000000400a00 : Winning 29 0x1089 0x1000000400a00 :=
  nodePacked 63 1 false
    [(0x377e7037f71fe062, .force 21 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x40808b8808000404, .force 8 4 (.force 46 29 (.force 42 21 (.force 38 34 (.fork 25 51 59))))),
    (0x10, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x800000000800000, .force 21 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x4000000000, .force 8 4 (.force 23 43 (.force 42 21 (.force 55 39 (.fork 59 25 51)))))]
    [8, 21, 42] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8040070000000,
     moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c00080_10040010108008),
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8040030008000,
     True.intro⟩

public theorem win_1089_1000000400c00 : Winning 29 0x1089 0x1000000400c00 :=
  nodePacked 63 1 false
    [(0x337e7037f31fe062, .force 21 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x44808b880c000204, .force 8 4 (.force 46 29 (.force 42 21 (.force 38 34 (.fork 25 51 59))))),
    (0x110, .force 9 6 (.force 46 29 (.force 23 43 (.force 55 39 (.force 42 21 (.force 38 34 (.fork 51 25 59))))))),
    (0x800000000800000, .force 21 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x4000000000, .force 42 21 (.force 23 43 (.force 8 4 (.force 55 39 (.fork 59 25 51))))),
    (0x40000000000, .force 9 6 (.force 23 43 (.force 55 39 (.force 4 8 (.force 38 21 (.fork 51 25 59))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_90400a0000000,
     True.intro⟩

public theorem win_1089_1000000408010 : Winning 29 0x1089 0x1000000408010 :=
  nodePacked 63 1 false
    [(0x77763313d91d6f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x888088c02820000, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x440020200000, .force 6 9 (.force 2 1 (.force 14 10 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 50 18 (.fork 38 25 26))))))))),
    (0x4000000000, .force 21 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 46 29 (.force 34 17 (.force 6 9 (.force 2 1 (.force 14 10 (.force 62 30 (.force 60 61 (.force 54 57 (.fork 50 18 58)))))))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8008040000240000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8040000240001,
     True.intro⟩

public theorem win_1089_1000000408020 : Winning 29 0x1089 0x1000000408020 :=
  nodePacked 38 1 false
    [(0x77567717f11f6e46, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x80000000000110, .force 9 6 (.force 1 2 (.force 25 51 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46))))))),
    (0x200000, .force 25 51 (.force 9 6 (.force 8 4 (.force 11 10 (.force 42 59 (.force 41 57 (.force 40 43 (.fork 56 24 26)))))))),
    (0x8820888808800000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x2000000, .force 4 8 (.force 6 9 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x8000000000000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000022000000048,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000002000400048,
     True.intro⟩

public theorem win_1089_1000000408040 : Winning 29 0x1089 0x1000000408040 :=
  nodePacked 38 1 false
    [(0x77767717f11f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x80000000000110, .force 1 2 (.force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x200000, .force 8 4 (.force 1 2 (.force 25 51 (.force 42 59 (.force 46 34 (.force 63 29 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44))))))))))))),
    (0x800888808800000, .force 51 25 (.force 34 17 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x8000000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000022000000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000002000400028,
     True.intro⟩

public theorem win_1089_1000000408100 : Winning 29 0x1089 0x1000000408100 :=
  nodePacked 37 1 false
    [(0x2246200200006002, .force 6 9 (.force 5 4 (.force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 55 39 (.fork 51 38 59))))))))),
    (0x9d90d99ddd9f0810, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 49 (.force 41 57 (.force 45 33 (.fork 61 21 29))))))),
    (0x20000000, .force 6 9 (.force 5 4 (.force 21 53 (.force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 25 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 41 45 (.fork 1 2 61))))))))))))),
    (0x4000020000000000, .force 6 9 (.force 5 4 (.force 21 53 (.force 63 42 (.force 2 1 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.fork 23 43 55)))))))))),
    (0x8000000000000, .force 1 2 (.force 6 9 (.force 5 4 (.force 21 53 (.force 61 41 (.force 63 42 (.force 62 60 (.force 43 23 (.force 29 46 (.force 25 17 (.fork 13 45 49))))))))))),
    (0x20000000000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 49 (.force 41 57 (.force 61 21 (.fork 45 29 33)))))))]
    [2, 5, 6, 9, 10, 21, 25, 38, 42] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020000004801,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020000004021,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020000004201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020000004041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020000004401,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000022000004001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000024000004001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020002004001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000020004004001,
     True.intro⟩

public theorem win_1089_1000000408200 : Winning 29 0x1089 0x1000000408200 :=
  nodePacked 25 1 false
    [(0x7776bb9bd90f6c66, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x8880000000900110, .force 1 2 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 21 29 (.force 53 5 (.fork 61 41 57)))))))),
    (0x200000, .force 8 4 (.force 1 2 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44))))))))))))),
    (0x20000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 21 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44))))))))))))),
    (0x440400000000, .force 4 8 (.force 5 6 (.force 38 51 (.force 21 55 (.force 17 29 (.force 37 53 (.force 49 13 (.fork 1 2 33)))))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57))))))))),
    (0x8000000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44)))))))))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_1000000004400028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_1000020004000028,
     True.intro⟩

public theorem win_1089_1000004208000 : Winning 29 0x1089 0x1000004208000 :=
  nodePacked 37 1 false
    [(0xfffeffdf7bde6c06, .force 6 9 (.fork 4 5 8)),
    (0x370, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 20 40 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000842000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000042100000001,
     True.intro⟩

public theorem win_1089_1000004408000 : Winning 29 0x1089 0x1000004408000 :=
  nodePacked 37 1 false
    [(0xfffeffdfbbbb6c06, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 49 (.force 41 57 (.force 45 33 (.fork 61 21 29))))))),
    (0x200, .force 4 8 (.force 5 6 (.force 21 53 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [5, 6, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000060000000021,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000060000000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_80000e0000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000070000000001,
     True.intro⟩

public theorem win_1089_1002000408000 : Winning 29 0x1089 0x1002000408000 :=
  nodePacked 26 1 false
    [(0xfffeffdffbbf6c06, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 6 9 (.force 2 1 (.force 10 14 (.force 42 58 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))))))),
    (0x20, .force 9 6 (.force 8 4 (.force 11 10 (.force 41 56 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_8000040000400041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_8000040000400201,
     True.intro⟩

public theorem win_1089_1004004008000 : Winning 29 0x1089 0x1004004008000 :=
  nodePacked 37 1 false
    [(0xfffaff9ffbff2c06, .force 6 9 (.fork 4 5 8)),
    (0x370, .force 2 1 (.force 22 52 (.force 42 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8000040002000101,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_8800040002000001,
     True.intro⟩

public theorem win_1089_2000000408010 : Winning 29 0x1089 0x2000000408010 :=
  nodePacked 63 1 false
    [(0x77753333dd1d6f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x888088c02820000, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x444020200000, .force 6 9 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000408020 : Winning 29 0x1089 0x2000000408020 :=
  nodePacked 63 1 false
    [(0x7f757337f71f6e46, .force 4 8 (.force 23 43 (.force 55 39 (.fork 21 38 42)))),
    (0x110, .force 46 29 (.force 42 21 (.force 38 34 (.force 6 9 (.force 23 43 (.force 55 39 (.fork 51 25 59))))))),
    (0x4000200000, .force 4 8 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x88000800000, .force 4 8 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0x8800808000000, .force 4 8 (.force 21 42 (.force 23 43 (.fork 55 38 39)))),
    (0x40000000000, .force 4 8 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59))))),
    (0x80000000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000408040 : Winning 29 0x1089 0x2000000408040 :=
  nodePacked 38 1 false
    [(0x77757737f51f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x80000000000110, .force 1 2 (.force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x200000, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.force 63 29 (.force 23 43 (.force 39 55 (.force 37 36 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 9 57 (.force 11 10 (.force 44 35 (.force 60 28 (.fork 56 26 52))))))))))))))))),
    (0x880800800000, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8800008008000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000408100 : Winning 29 0x1089 0x2000000408100 :=
  nodePacked 63 1 false
    [(0x37757037f51f6e62, .force 21 42 (.force 23 43 (.force 55 39 (.force 38 4 (.fork 51 25 59))))),
    (0x4800030002000004, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.fork 21 38 42))))),
    (0x80000000000010, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x4000200000, .force 6 9 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x88000800000, .force 6 9 (.force 4 5 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51)))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 55 38 (.fork 23 39 43))))),
    (0x40000000000, .force 46 29 (.force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000408200 : Winning 29 0x1089 0x2000000408200 :=
  nodePacked 63 1 false
    [(0x7f757337f71f6066, .force 4 8 (.force 23 43 (.force 55 39 (.fork 21 38 42)))),
    (0x110, .force 46 29 (.force 42 21 (.force 38 34 (.force 1 2 (.force 23 43 (.force 55 39 (.fork 51 25 59))))))),
    (0x80088000000c00, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x4000200000, .force 4 8 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x800000, .force 4 8 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0x8800808000000, .force 4 8 (.force 21 42 (.force 23 43 (.fork 55 38 39)))),
    (0x40000000000, .force 4 8 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400400000c000 : Winning 29 0x1089 0x400400000c000 :=
  nodePacked 26 1 false
    [(0xfffbffbffbff2c06, .force 6 9 (.fork 4 5 8)),
    (0x20, .force 2 1 (.force 9 6 (.force 8 4 (.force 11 10 (.force 41 56 (.force 25 57 (.force 27 24 (.fork 59 42 43))))))))]
    [4, 6, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_80004000004011,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20908c_80004000000851),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_80004000002011,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_80004000000211,
     True.intro⟩

public theorem win_1089_4004004008000 : Winning 29 0x1089 0x4004004008000 :=
  nodePacked 14 1 false
    [(0xfffaff9ffbff2c06, .force 4 8 (.fork 6 5 9)),
    (0x130, .force 2 1 (.fork 6 9 10)),
    (0x200, .force 2 1 (.force 4 8 (.fork 6 5 10)))]
    [6, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3809_2002002008200,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3809_2002006008000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3809_3002002008000,
     True.intro⟩

public theorem win_1089_4024004000000 : Winning 29 0x1089 0x4024004000000 :=
  nodePacked 14 1 false
    [(0xfefbedb7fbff0776, .fork 15 11 13),
    (0xa000, .force 4 8 (.fork 6 5 9)),
    (0x100000000000000, .force 11 15 (.force 4 8 (.fork 6 5 9)))]
    [11, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3809_2002002400080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3809_2002002480000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3809_2002012400000,
     True.intro⟩

public theorem win_1089_8000000400030 : Winning 29 0x1089 0x8000000400030 :=
  nodePacked 42 1 false
    [(0x7717f31fc5052002, .force 9 6 (.force 11 15 (.force 8 10 (.force 59 25 (.force 63 21 (.fork 43 23 27)))))),
    (0x800008008000744, .force 63 21 (.force 29 46 (.force 15 11 (.force 31 47 (.force 30 28 (.force 13 14 (.fork 45 60 61))))))),
    (0x8800, .force 1 2 (.force 9 6 (.force 21 63 (.force 41 61 (.force 40 43 (.force 25 57 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 56 59))))))))))),
    (0x400860329a4000, .force 1 2 (.force 11 15 (.force 21 63 (.force 41 61 (.force 26 56 (.force 10 58 (.fork 9 6 8))))))),
    (0x20000000200000, .force 9 6 (.force 11 15 (.force 8 10 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 56 24 26))))))),
    (0x8080000000000000, .force 2 1 (.force 9 6 (.force 11 15 (.force 10 8 (.force 26 58 (.force 41 56 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 38 35 (.force 34 46 (.fork 50 14 18)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000000400060 : Winning 29 0x1089 0x8000000400060 :=
  nodePacked 60 1 false
    [(0xeea6eeafeeaeee06, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110110, .force 44 28 (.force 2 1 (.force 15 11 (.force 45 30 (.force 46 47 (.force 13 14 (.fork 29 61 63))))))),
    (0x10000000, .force 40 20 (.force 2 1 (.force 8 4 (.force 15 11 (.force 45 30 (.force 13 14 (.force 24 56 (.force 36 48 (.force 44 32 (.force 46 47 (.fork 29 61 63))))))))))),
    (0x100000000000, .force 40 20 (.force 2 1 (.force 8 4 (.force 11 15 (.force 9 10 (.force 56 24 (.force 41 26 (.force 42 43 (.fork 25 57 59)))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_1040010010001,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_1040110010000,
     True.intro⟩

public theorem win_1089_8000000400120 : Winning 29 0x1089 0x8000000400120 :=
  nodePacked 63 1 false
    [(0x5000000000000202, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.fork 15 11 31)))))))),
    (0x2ff70fff0fbf0054, .force 46 29 (.force 15 11 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))),
    (0xb000d000ec00, .force 43 23 (.force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x400020000000, .force 42 21 (.force 15 11 (.force 47 31 (.force 37 32 (.force 13 14 (.force 9 6 (.force 25 49 (.force 41 57 (.fork 43 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000000400210 : Winning 29 0x1089 0x8000000400210 :=
  nodePacked 63 1 false
    [(0x1000700070006002, .force 43 23 (.force 15 11 (.force 21 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))))),
    (0x2ff70fff0fbf0044, .force 46 29 (.force 15 11 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))),
    (0x820, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 44 35 (.force 60 28 (.force 58 53 (.fork 26 10 15)))))))))))))),
    (0x4000800080000100, .force 46 29 (.force 42 21 (.force 38 34 (.force 15 11 (.force 10 5 (.force 26 58 (.fork 14 13 50))))))),
    (0x400, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 44 35 (.force 60 28 (.force 58 53 (.force 26 15 (.fork 56 11 52))))))))))))))),
    (0x8000, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 44 35 (.force 60 28 (.force 58 53 (.force 26 10 (.fork 56 11 52)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000000400220 : Winning 29 0x1089 0x8000000400220 :=
  nodePacked 63 1 false
    [(0x40000000004, .force 46 29 (.force 43 23 (.force 15 11 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x8008c000a00010, .force 46 29 (.force 15 11 (.force 47 31 (.force 45 44 (.force 14 13 (.force 1 2 (.fork 30 60 62))))))),
    (0x3f777037f71f4c40, .force 21 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x4000000000000100, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.fork 15 11 31)))))))),
    (0x30000002000, .force 1 2 (.force 4 8 (.force 23 43 (.force 55 39 (.fork 21 38 42))))),
    (0x800808008000, .force 4 8 (.force 21 42 (.force 23 43 (.fork 55 38 39))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8020011010000,
     True.intro⟩

public theorem win_1089_8000000400240 : Winning 29 0x1089 0x8000000400240 :=
  nodePacked 60 1 false
    [(0xeea6eeaeec07ec26, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111011103b80110, .force 15 11 (.force 10 5 (.force 45 30 (.force 13 14 (.force 29 61 (.force 46 63 (.fork 44 28 47))))))),
    (0x10000000, .force 40 20 (.force 2 1 (.force 8 4 (.force 15 11 (.force 45 30 (.force 13 14 (.force 24 56 (.force 36 48 (.force 44 32 (.force 46 47 (.fork 29 61 63))))))))))),
    (0x100000000000, .force 40 20 (.force 8 4 (.force 11 15 (.force 1 2 (.force 56 24 (.force 41 26 (.force 42 43 (.fork 21 61 63))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_1040080010001,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_1040180010000,
     True.intro⟩

public theorem win_1089_8000000400300 : Winning 29 0x1089 0x8000000400300 :=
  nodePacked 42 1 false
    [(0x7bd6fbde7b9e0056, .force 15 11 (.force 10 5 (.force 13 14 (.force 26 58 (.force 48 37 (.force 16 32 (.fork 21 31 63))))))),
    (0x20002000002420, .force 11 15 (.force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 26 56 (.force 60 20 (.force 44 28 (.force 32 36 (.fork 16 31 48)))))))))),
    (0x4000, .force 15 11 (.force 10 5 (.force 26 58 (.force 37 48 (.force 47 32 (.fork 63 21 31)))))),
    (0x8000, .force 2 1 (.force 63 21 (.force 46 29 (.force 34 38 (.force 18 50 (.force 23 43 (.force 48 33 (.force 32 16 (.force 36 24 (.force 47 37 (.fork 44 40 45))))))))))),
    (0x401000104010000, .force 2 1 (.force 15 11 (.force 10 5 (.force 13 14 (.force 63 21 (.force 29 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))))),
    (0x200000, .force 15 11 (.force 10 5 (.force 26 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 46 29 (.force 38 34 (.fork 14 13 50))))))))),
    (0x8000000080000000, .force 15 11 (.force 10 5 (.force 26 58 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.force 38 46 (.fork 14 13 50)))))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_80200000000d0,
     True.intro⟩

public theorem win_1089_8000000400420 : Winning 29 0x1089 0x8000000400420 :=
  nodePacked 60 1 false
    [(0xeee0eeeeee0fea46, .force 40 20 (.force 8 4 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x117011101b00110, .force 44 28 (.force 15 11 (.force 9 6 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 13 14 61))))))),
    (0x10000000, .force 40 20 (.force 6 9 (.force 8 4 (.force 15 11 (.force 45 30 (.force 13 14 (.force 24 56 (.force 36 48 (.force 44 32 (.force 46 47 (.fork 29 61 63))))))))))),
    (0x100000000000, .force 40 20 (.force 6 9 (.force 8 4 (.force 11 15 (.force 1 2 (.force 56 24 (.force 41 26 (.force 42 43 (.fork 21 61 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000000400600 : Winning 29 0x1089 0x8000000400600 :=
  nodePacked 63 1 false
    [(0x3b777037f31f6062, .force 21 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))),
    (0x4800fc80ca00004, .force 46 29 (.force 15 11 (.force 8 4 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62))))))),
    (0x4000000000000010, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.fork 15 11 31)))))))),
    (0x100, .force 11 15 (.force 46 29 (.force 42 21 (.force 34 38 (.force 2 1 (.force 18 50 (.force 48 33 (.force 36 24 (.force 32 16 (.force 47 37 (.fork 44 40 45))))))))))),
    (0x800, .force 8 4 (.force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 15 31 (.force 13 14 (.fork 25 49 59))))))))))),
    (0x800000008000, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 39 55 (.force 36 37 (.force 48 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000000400810 : Winning 29 0x1089 0x8000000400810 :=
  nodePacked 63 1 false
    [(0x7040020000000006, .force 46 29 (.force 42 21 (.force 38 34 (.force 6 9 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 15 31 (.force 26 48 (.fork 14 13 50))))))))))),
    (0xdb7b1bbdd0de520, .force 43 23 (.force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x240, .force 46 29 (.force 42 21 (.force 38 34 (.force 1 2 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 15 31 (.force 14 13 (.fork 26 48 50))))))))))),
    (0x200080402920000, .force 1 2 (.force 9 6 (.force 13 5 (.force 14 15 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x400020000000, .force 42 21 (.force 6 9 (.force 2 1 (.force 10 14 (.force 58 26 (.force 48 53 (.force 16 32 (.force 24 36 (.force 43 23 (.force 20 28 (.fork 40 41 60))))))))))),
    (0x4000000000, .force 46 29 (.force 43 23 (.force 6 9 (.force 2 1 (.force 10 14 (.force 5 15 (.force 21 42 (.force 53 37 (.force 48 58 (.force 36 24 (.force 33 18 (.force 32 16 (.force 44 40 (.force 47 45 (.fork 35 34 39)))))))))))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_9020020040000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8020020048000,
     True.intro⟩

public theorem win_1089_8000000400820 : Winning 29 0x1089 0x8000000400820 :=
  nodePacked 21 1 false
    [(0x7f37f30ff71f6006, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8008b008808510, .force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))),
    (0x40004000000240, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28)))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8040000400820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8008000000400820,
     True.intro⟩

public theorem win_1089_8000000400840 : Winning 29 0x1089 0x8000000400840 :=
  nodePacked 48 1 false
    [(0xeda6eeaeeeaee626, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x1010000000000010, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 40 (.force 38 41 (.force 39 37 (.force 23 55 (.fork 43 47 63))))))))),
    (0x10000000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x200100000000000, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))]
    [8, 16, 20, 24, 32, 36, 38, 40, 54] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00040_60000004100088),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000004020088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4000000400008a,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_42000004000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000024000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000004002088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000004008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2040000004000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000004000888,
     True.intro⟩

public theorem win_1089_8000000400c00 : Winning 29 0x1089 0x8000000400c00 :=
  nodePacked 42 1 false
    [(0x6037f0bff51fa022, .force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.force 43 40 (.fork 63 21 23)))))),
    (0x100030000000054, .force 63 21 (.force 46 29 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 44 45 (.force 15 31 (.force 26 48 (.fork 14 13 50))))))))))),
    (0x100, .force 9 6 (.force 63 21 (.force 46 29 (.force 38 34 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 15 31 (.force 26 48 (.fork 14 13 50))))))))))),
    (0x240004002800200, .force 8 4 (.force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x80000000004000, .force 2 1 (.force 9 6 (.force 63 21 (.force 46 29 (.force 8 4 (.force 38 34 (.force 25 59 (.force 41 57 (.fork 43 23 40))))))))),
    (0x1c00080008000000, .force 2 1 (.force 63 21 (.force 46 29 (.force 34 38 (.force 18 50 (.force 48 33 (.force 32 16 (.force 36 24 (.force 44 40 (.fork 47 37 45))))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_80600000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_80080200000000a0,
     True.intro⟩

public theorem win_1089_8000000402010 : Winning 29 0x1089 0x8000000402010 :=
  nodePacked 63 1 false
    [(0x3bd673df7b0e4042, .force 43 23 (.force 15 11 (.force 5 10 (.force 21 42 (.force 37 53 (.force 31 47 (.fork 26 16 48))))))),
    (0x4000080000000204, .force 46 29 (.force 42 21 (.force 15 11 (.force 47 31 (.force 37 32 (.force 26 48 (.fork 10 5 58))))))),
    (0x421802084018d20, .force 43 23 (.force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x40000b00000, .force 15 11 (.force 47 31 (.force 46 29 (.force 45 44 (.force 6 9 (.force 30 60 (.force 14 62 (.fork 2 1 10))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000000402040 : Winning 29 0x1089 0x8000000402040 :=
  nodePacked 48 1 false
    [(0xeea6eeaefeaece26, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x110, .force 36 24 (.force 16 32 (.force 15 11 (.force 26 37 (.force 21 31 (.force 10 5 (.fork 42 58 63))))))),
    (0x100010000, .force 4 8 (.force 36 24 (.force 15 11 (.force 37 26 (.force 38 39 (.force 21 55 (.fork 5 10 53))))))),
    (0x1110111001100000, .force 4 8 (.force 16 32 (.force 15 11 (.force 26 37 (.force 21 31 (.force 10 5 (.fork 42 58 63)))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000888,
     True.intro⟩

public theorem win_1089_8000000408010 : Winning 29 0x1089 0x8000000408010 :=
  nodePacked 41 1 false
    [(0xd95b93fd59d2920, .force 1 2 (.force 9 6 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x262000000024640, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 46 34 (.force 47 45 (.fork 32 36 37)))))))))),
    (0x20200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 33 45 (.force 48 18 (.force 32 16 (.force 36 24 (.force 44 40 (.fork 35 34 38))))))))))),
    (0x2000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 37 53 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))))))),
    (0x9000400000000000, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 21 (.force 45 29 (.force 37 33 (.fork 25 49 57)))))))]
    [1, 2, 27, 38, 39, 42, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_1040000001802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_1040000001804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_1041000001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_1040004001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_1040001001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_1040000401800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_2001040000001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_4001040000001800,
     True.intro⟩

end TicTacToe.Qubic
