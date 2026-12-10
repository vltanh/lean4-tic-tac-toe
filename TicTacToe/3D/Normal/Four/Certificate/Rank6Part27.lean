module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200020101c_5000070000400000 : Winning 27 0x200020101c 0x5000070000400000 :=
  nodePacked 43 0 false
    [(0x2000000000000102, .force 63 23 (.force 5 53 (.fork 6 7 9))),
    (0xffff0dfff9feee0, .fork 0 1 8)]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000243808_1100020044408000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000243808_1101020044400000,
     True.intro⟩

public theorem win_200020101c_50000e0000400000 : Winning 27 0x200020101c 0x50000e0000400000 :=
  nodePacked 40 0 false
    [(0x103, .force 5 53 (.fork 6 7 9)),
    (0xffff0dfff9feee0, .fork 0 1 8)]
    [61, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2008205088_e004007000000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2008205088_d004007000000,
     True.intro⟩

public theorem win_200020101c_7000060000400000 : Winning 27 0x200020101c 0x7000060000400000 :=
  nodePacked 63 0 false
    [(0x10000000103, .force 43 23 (.force 6 9 (.fork 5 7 53))),
    (0xffff0dfff9feee0, .fork 0 1 8)]
    [43] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_5004208028_d00000b001000,
     True.intro⟩

public theorem win_200020101c_d000060000400000 : Winning 27 0x200020101c 0xd000060000400000 :=
  nodePacked 61 0 false
    [(0x103, .force 5 53 (.fork 6 7 9)),
    (0xffff0dfff9feee0, .fork 0 1 8)]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2422000029_8088444000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2422000029_8808444000001000,
     True.intro⟩

public theorem win_2000201049_d008008200 : Winning 27 0x2000201049 0xd008008200 :=
  nodePacked 51 1 false
    [(0xffd7ff0ff7df6c06, .force 5 53 (.fork 4 7 8)),
    (0x200000000001b0, .force 17 34 (.force 29 25 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000201049_800d000008200 : Winning 27 0x2000201049 0x800d000008200 :=
  nodePacked 27 1 false
    [(0xffd7ff0ff7df6c06, .force 5 53 (.fork 4 7 8)),
    (0x200000000001b0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208015_7448 : Winning 27 0x2000208015 0x7448 :=
  nodePacked 9 1 false
    [(0x7bdefbdffbdf0982, .force 53 5 (.force 63 42 (.fork 48 26 58))),
    (0x421000004000020, .force 42 63 (.force 22 62 (.force 52 7 (.fork 20 23 36)))),
    (0x8000040000000000, .force 53 5 (.force 55 38 (.force 52 54 (.force 22 7 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208019_1000220044400000 : Winning 27 0x2000208019 0x1000220044400000 :=
  nodePacked 18 1 false
    [(0xeedfdddfbb9b73c6, .fork 5 10 53),
    (0x120000000000420, .force 11 7 (.force 48 33 (.force 32 16 (.fork 42 47 63))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000248019_1000220044400800,
     True.intro⟩

public theorem win_2000208049_8000d00280 : Winning 27 0x2000208049 0x8000d00280 :=
  nodePacked 55 1 false
    [(0xff5fff5fff0f7916, .fork 5 10 53),
    (0x20000000000420, .force 42 63 (.force 32 47 (.fork 48 16 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208049_80000000d00280 : Winning 27 0x2000208049 0x80000000d00280 :=
  nodePacked 39 1 false
    [(0xff5fff5fff0f7916, .fork 5 10 53),
    (0x20000000000420, .force 26 48 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000221009_800d002008000 : Winning 27 0x2000221009 0x800d002008000 :=
  nodePacked 27 1 false
    [(0x2002220200000006, .force 4 8 (.force 5 53 (.fork 6 7 9))),
    (0xdff5dd0df5dd6ff0, .force 1 2 (.force 41 61 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000221009_800d00a000000 : Winning 27 0x2000221009 0x800d00a000000 :=
  nodePacked 15 1 false
    [(0xffd7ff0ff0dd6bd6, .fork 5 10 53),
    (0x20000001000420, .force 26 48 (.force 31 16 (.fork 63 42 47)))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000229009_800d00e000000,
     True.intro⟩

public theorem win_200022100a_8044402000001 : Winning 27 0x200022100a 0x8044402000001 :=
  nodePacked 46 2 false
    [(0xf7d7bb9bfdddcc94, .force 5 53 (.fork 9 6 13)),
    (0x20000000002260, .force 41 61 (.fork 33 45 49))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2a12000009_1208124000001000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2a12000009_1048124000001000,
     True.intro⟩

public theorem win_200022100a_8404402000001 : Winning 27 0x200022100a 0x8404402000001 :=
  nodePacked 42 2 false
    [(0xffd7bb9bfdddcd94, .force 5 53 (.fork 9 6 13)),
    (0x20000000002260, .force 41 61 (.fork 33 45 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000228009_800d00a000000 : Winning 27 0x2000228009 0x800d00a000000 :=
  nodePacked 12 1 false
    [(0xffd7ff0ff0dd6bd6, .fork 5 10 53),
    (0x20000001000420, .force 26 48 (.force 31 16 (.fork 63 42 47)))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000229009_800d00e000000,
     True.intro⟩

public theorem win_2000243008_1000020044400800 : Winning 27 0x2000243008 0x1000020044400800 :=
  nodePacked 56 0 false
    [(0xeedfdddfbb9b4595, .force 5 53 (.fork 9 1 6)),
    (0x20200000000262, .force 15 14 (.force 48 33 (.force 36 24 (.force 38 39 (.fork 25 49 51)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1000210601800_1100222004008000,
     True.intro⟩

public theorem win_2000243008_1000020044408000 : Winning 27 0x2000243008 0x1000020044408000 :=
  nodePacked 45 0 false
    [(0xeedfdddfbb9b4595, .force 5 53 (.fork 9 1 6)),
    (0x20000000000262, .force 25 49 (.fork 29 17 61))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2a12000009_1208124000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2a12000009_1048124000001000,
     True.intro⟩

public theorem win_2000243008_1100020044400000 : Winning 27 0x2000243008 0x1100020044400000 :=
  nodePacked 11 0 false
    [(0xeeeefddfbb9b0777, .fork 15 7 14),
    (0x10000000004080, .force 48 33 (.force 5 53 (.fork 9 1 6)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000243808_1100020044408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000243808_1101020044400000,
     True.intro⟩

public theorem win_2000243800_100020044400008 : Winning 27 0x2000243800 0x100020044400008 :=
  nodePacked 60 0 false
    [(0xefd9ddd9999c7f5, .force 25 49 (.force 29 17 (.force 61 45 (.fork 63 46 62)))),
    (0x2, .force 5 53 (.force 15 14 (.force 0 10 (.force 8 4 (.force 25 49 (.fork 42 59 63)))))),
    (0xe002600222020000, .force 5 53 (.force 9 1 (.force 10 8 (.fork 15 0 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000243800_1100020044400000 : Winning 27 0x2000243800 0x1100020044400000 :=
  nodePacked 3 0 false
    [(0xeeeefddfbb9b0777, .fork 15 7 14),
    (0x10000000004080, .force 48 33 (.force 5 53 (.fork 9 1 6)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000243808_1100020044408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000243808_1101020044400000,
     True.intro⟩

public theorem win_2000248009_220200030002 : Winning 27 0x2000248009 0x220200030002 :=
  nodePacked 49 2 false
    [(0xffddddddffd87bd4, .fork 5 10 53),
    (0x20000000000420, .force 7 11 (.force 26 48 (.fork 22 30 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000248009_2220200010002 : Winning 27 0x2000248009 0x2220200010002 :=
  nodePacked 17 2 false
    [(0xffddddddffd87bd4, .fork 5 10 53),
    (0x20000000000420, .force 7 11 (.force 22 52 (.fork 26 30 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000248009_2000021200020002 : Winning 27 0x2000248009 0x2000021200020002 :=
  nodePacked 49 2 false
    [(0xdfddfdcdffd97bd4, .fork 5 10 53),
    (0x20000000000420, .force 26 48 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000248009_2002021200000002 : Winning 27 0x2000248009 0x2002021200000002 :=
  nodePacked 17 2 false
    [(0xddd5fdc1ffd07ff4, .force 19 16 (.fork 51 34 35)),
    (0x208000c00090000, .force 53 5 (.force 7 11 (.force 22 52 (.fork 26 30 48))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000268009_2022021200000002,
     True.intro⟩

public theorem win_2000248009_4000220200020002 : Winning 27 0x2000248009 0x4000220200020002 :=
  nodePacked 49 2 false
    [(0xbfddddddffd97bd4, .fork 5 10 53),
    (0x20000000000420, .force 7 11 (.force 26 48 (.fork 22 30 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000248009_4002220200000002 : Winning 27 0x2000248009 0x4002220200000002 :=
  nodePacked 17 2 false
    [(0xbfddddddffd97bd4, .fork 5 10 53),
    (0x20000000000420, .force 16 19 (.fork 48 26 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028100a_8004012400040 : Winning 27 0x200028100a 0x8004012400040 :=
  nodePacked 54 0 false
    [(0xdfb0dd9dcd90cfb5, .force 41 61 (.force 33 45 (.force 18 48 (.fork 17 16 49)))),
    (0x20000002000, .force 5 53 (.force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0x2007200220070000, .force 5 53 (.force 0 2 (.force 13 9 (.fork 15 10 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000281018_1000020012400200 : Winning 27 0x2000281018 0x1000020012400200 :=
  nodePacked 57 0 false
    [(0x800040000000501, .force 5 53 (.force 7 6 (.force 51 35 (.force 38 55 (.force 39 36 (.fork 15 11 27)))))),
    (0x6577b993ed95e0e6, .force 0 8 (.force 51 35 (.force 38 55 (.force 34 17 (.fork 42 46 63))))),
    (0x8088404c00020800, .force 5 53 (.force 6 7 (.force 0 8 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028a001_9000800040408 : Winning 27 0x200028a001 0x9000800040408 :=
  nodePacked 33 1 false
    [(0x20000002025266, .force 45 41 (.force 61 29 (.force 63 42 (.fork 60 30 62)))),
    (0xffd4ffd5fdd10990, .force 49 25 (.force 12 14 (.force 1 17 (.fork 5 9 53))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002809210_82004000700040,
     True.intro⟩

public theorem win_200028a001_9000a00000408 : Winning 27 0x200028a001 0x9000a00000408 :=
  nodePacked 18 1 false
    [(0xfff0ffd0ddd05bf6, .force 17 16 (.fork 25 29 49)),
    (0x2030000, .force 5 53 (.force 12 14 (.force 4 8 (.force 38 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))))),
    (0x4000020000000, .force 49 25 (.force 16 17 (.force 63 42 (.fork 31 26 47))))]
    [32, 34, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002ca001_9000b00000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002ca001_9000e00000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002ca001_b000a00000408,
     True.intro⟩

public theorem win_200028a001_b000800000408 : Winning 27 0x200028a001 0xb000800000408 :=
  nodePacked 50 1 false
    [(0x7bf073157bd20bf6, .force 63 42 (.force 31 47 (.force 26 16 (.fork 14 12 38)))),
    (0x4000005000, .force 63 42 (.force 31 47 (.force 23 27 (.force 22 20 (.force 25 28 (.force 17 29 (.fork 16 18 26))))))),
    (0x84008c8084010000, .force 53 5 (.force 12 14 (.force 4 8 (.force 55 38 (.force 52 54 (.force 20 36 (.fork 22 7 23)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_5008241001_80000047480000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_5008241001_80000057400000,
     True.intro⟩

public theorem win_2000401019_20000004210120 : Winning 27 0x2000401019 0x20000004210120 :=
  nodePacked 31 1 false
    [(0xefcffccf7b8eee46, .force 52 7 (.force 20 36 (.fork 60 40 41))),
    (0x10001000100080, .force 9 6 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35))))),
    (0x1000030000000000, .force 52 7 (.force 36 20 (.force 38 39 (.fork 6 9 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401019_20000084200120 : Winning 27 0x2000401019 0x20000084200120 :=
  nodePacked 16 1 false
    [(0xefcffccf7b8eee46, .force 52 7 (.force 20 36 (.fork 60 40 41))),
    (0x1010031000100080, .force 32 48 (.force 42 47 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401029_1000004218200 : Winning 27 0x2000401029 0x1000004218200 :=
  nodePacked 31 1 false
    [(0xeeeeffdf7b9e6c06, .force 7 52 (.fork 4 6 8)),
    (0x100000000001d0, .force 1 2 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))),
    (0x1100000000000000, .force 4 8 (.fork 7 6 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401029_1000084208200 : Winning 27 0x2000401029 0x1000084208200 :=
  nodePacked 16 1 false
    [(0x7fee7fdf7b9e6006, .force 4 8 (.fork 7 6 52)),
    (0x100000000001d0, .force 60 41 (.force 28 44 (.fork 20 24 40))),
    (0xc00, .force 7 52 (.fork 4 6 8))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411029_1800084208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411029_8001000084208200,
     True.intro⟩

public theorem win_2000401029_100400400c040 : Winning 27 0x2000401029 0x100400400c040 :=
  nodePacked 50 1 false
    [(0xc420040000200002, .force 4 8 (.force 52 7 (.force 20 36 (.fork 60 40 41)))),
    (0x3bdafb9ffb9f2f90, .force 2 1 (.force 21 53 (.fork 42 62 63)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2008601018_800c002808080,
     True.intro⟩

public theorem win_2000401029_5004004008040 : Winning 27 0x2000401029 0x5004004008040 :=
  nodePacked 14 1 false
    [(0xc420040000200006, .force 4 8 (.force 52 7 (.force 20 36 (.fork 60 40 41)))),
    (0x3bd0fb9ffb9f2f90, .force 2 1 (.force 21 53 (.fork 42 62 63)))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405029_7004004008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405029_d004004008040,
     True.intro⟩

public theorem win_2000401029_1001000044008200 : Winning 27 0x2000401029 0x1001000044008200 :=
  nodePacked 45 1 false
    [(0xc520040000200006, .force 52 7 (.force 4 8 (.force 36 20 (.force 38 39 (.force 41 33 (.force 35 44 (.fork 51 19 25))))))),
    (0x2acedbdfbb9f6dd0, .force 2 1 (.force 21 53 (.fork 42 62 63)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000449041_1011020200000408,
     True.intro⟩

public theorem win_2000401029_1001000044048000 : Winning 27 0x2000401029 0x1001000044048000 :=
  nodePacked 45 1 false
    [(0x22c6, .force 21 53 (.force 23 20 (.fork 63 42 43))),
    (0xefeedfdfbbbb4d10, .force 52 7 (.force 9 6 (.fork 1 2 13)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000449041_1011220200000008,
     True.intro⟩

public theorem win_2000401029_1001200004008200 : Winning 27 0x2000401029 0x1001200004008200 :=
  nodePacked 30 1 false
    [(0xeeeedfdfbbbf6006, .force 4 8 (.fork 7 6 52)),
    (0xdd0, .force 2 1 (.force 21 53 (.fork 42 62 63))),
    (0x100000000000000, .force 52 7 (.force 21 53 (.force 23 20 (.fork 63 42 43))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a001029_b008004008040,
     True.intro⟩

public theorem win_2000401029_1011000004008200 : Winning 27 0x2000401029 0x1011000004008200 :=
  nodePacked 56 1 false
    [(0xe000040000000006, .force 4 8 (.force 6 7 (.force 38 54 (.fork 21 53 55)))),
    (0xecedbdfbb9f6dd0, .force 2 1 (.force 42 62 (.fork 21 53 63))),
    (0x20000000200000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1000802501001_1208021000080008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1000802501001_1048021000080008,
     True.intro⟩

public theorem win_2000401038_400420c080 : Winning 27 0x2000401038 0x400420c080 :=
  nodePacked 50 0 false
    [(0x103, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 49 13 (.fork 51 35 48)))))),
    (0x2644, .force 60 41 (.force 0 8 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0xfffbff9f7b9e0800, .force 0 8 (.force 1 2 (.fork 9 6 13)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2008401038_800c000028041,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2008401038_800c400008041,
     True.intro⟩

public theorem win_2000401038_4004218080 : Winning 27 0x2000401038 0x4004218080 :=
  nodePacked 31 0 false
    [(0x105, .force 41 60 (.force 45 33 (.force 9 6 (.force 25 57 (.force 28 19 (.force 29 30 (.fork 13 1 49))))))),
    (0x2, .force 41 60 (.force 45 33 (.force 9 6 (.force 25 57 (.force 28 19 (.force 29 30 (.fork 13 49 61))))))),
    (0x2240, .force 0 8 (.force 2 1 (.force 41 60 (.force 45 33 (.force 42 62 (.force 47 32 (.force 46 44 (.force 63 29 (.fork 43 23 40))))))))),
    (0xfffbff9f7b9e0c00, .force 0 8 (.force 1 2 (.fork 9 6 13)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808203_8000080020201028,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002808203_8000480000201028,
     True.intro⟩

public theorem win_2000401038_4084208080 : Winning 27 0x2000401038 0x4084208080 :=
  nodePacked 16 0 false
    [(0x101, .force 41 60 (.force 9 6 (.force 13 1 (.fork 25 49 57)))),
    (0x2246, .force 0 8 (.force 48 32 (.force 33 18 (.fork 41 45 60)))),
    (0x7ffb7f9f7b9e0c00, .force 0 8 (.force 1 2 (.fork 9 6 13)))]
    [14, 47, 50, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411038_408420c080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411038_804084208080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411038_4004084208080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411038_8000004084208080,
     True.intro⟩

public theorem win_2000401038_4004004208080 : Winning 27 0x2000401038 0x4004004208080 :=
  nodePacked 14 0 false
    [(0x105, .force 41 60 (.force 9 6 (.force 13 1 (.fork 25 49 57)))),
    (0x2, .force 6 9 (.force 2 10 (.force 8 0 (.force 42 62 (.force 25 59 (.force 28 19 (.fork 60 41 44))))))),
    (0x2240, .force 0 8 (.force 60 41 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0xfffbff9f7b9e0c00, .force 0 8 (.force 9 6 (.fork 1 2 13)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405038_4004004218080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405038_4004084208080,
     True.intro⟩

public theorem win_2000401038_8004000020841 : Winning 27 0x2000401038 0x8004000020841 :=
  nodePacked 34 1 false
    [(0xffc7ff8bff0de706, .force 21 53 (.force 20 23 (.fork 52 7 36))),
    (0x10000000000080, .force 41 60 (.force 33 45 (.force 32 35 (.force 42 47 (.force 2 62 (.fork 18 48 50)))))),
    (0x20001000b00000, .force 60 41 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401038_8004400000841 : Winning 27 0x2000401038 0x8004400000841 :=
  nodePacked 17 1 false
    [(0xffc7bb8bff0de706, .force 21 53 (.force 20 23 (.fork 52 7 36))),
    (0x10001000900080, .force 21 53 (.force 25 29 (.force 28 19 (.fork 60 41 44)))),
    (0x20000000200000, .force 52 7 (.force 36 20 (.force 48 24 (.fork 60 41 56))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000411038_8040000084208080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000411038_40800084208080,
     True.intro⟩

public theorem win_2000401403_2200268 : Winning 27 0x2000401403 0x2200268 :=
  nodePacked 17 2 false
    [(0x106010b00040004, .force 51 34 (.force 4 8 (.force 52 7 (.force 36 20 (.force 39 38 (.force 15 27 (.fork 48 24 26))))))),
    (0x800041009100110, .force 7 52 (.force 49 33 (.force 51 34 (.force 48 50 (.force 26 15 (.force 18 30 (.fork 16 19 32))))))),
    (0x10000000000080, .force 4 8 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 47 (.fork 26 15 58))))))),
    (0xf4e0f8c0f089e800, .force 4 8 (.force 49 33 (.force 51 34 (.force 48 50 (.force 36 24 (.fork 52 7 20)))))),
    (0x1000004000000, .force 4 8 (.force 33 49 (.force 41 45 (.force 52 7 (.force 20 36 (.force 40 60 (.force 42 43 (.force 32 47 (.fork 34 35 51))))))))),
    (0x8000400000000, .force 4 8 (.force 33 49 (.force 41 45 (.force 52 7 (.force 36 20 (.force 48 24 (.force 56 60 (.fork 26 11 15))))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000421403_20002200268,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000421403_200000002200268,
     True.intro⟩

public theorem win_2000401403_2220260 : Winning 27 0x2000401403 0x2220260 :=
  nodePacked 29 2 false
    [(0xc, .force 4 8 (.force 52 7 (.force 36 20 (.force 48 24 (.force 63 46 (.force 58 53 (.fork 26 15 42))))))),
    (0x800040000000110, .force 7 52 (.force 3 2 (.force 15 11 (.force 13 14 (.force 26 48 (.force 30 18 (.fork 45 60 61))))))),
    (0x1010011000100080, .force 4 8 (.force 2 3 (.force 42 62 (.force 26 58 (.force 32 47 (.fork 48 15 16)))))),
    (0xe5eff8cfdd8de800, .force 4 8 (.force 3 2 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002800419_4000700260,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002800419_40000000700260,
     True.intro⟩

public theorem win_2000401403_22200260 : Winning 27 0x2000401403 0x22200260 :=
  nodePacked 17 2 false
    [(0xc, .force 51 34 (.force 4 8 (.force 49 33 (.force 52 7 (.force 36 20 (.fork 48 24 50)))))),
    (0xededdddddd9de910, .force 7 52 (.force 3 2 (.force 33 49 (.fork 41 45 60)))),
    (0x10000000000080, .force 4 8 (.force 3 2 (.force 33 49 (.fork 41 45 60)))),
    (0x1002200200000000, .force 2 3 (.force 34 51 (.force 42 62 (.force 26 58 (.fork 18 30 50)))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000421403_20022200260,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000421403_200000022200260,
     True.intro⟩

public theorem win_2000401403_20002200260 : Winning 27 0x2000401403 0x20002200260 :=
  nodePacked 57 2 false
    [(0x440080000401800c, .force 4 8 (.force 52 7 (.force 20 36 (.force 60 40 (.force 44 28 (.force 51 54 (.force 17 34 (.force 49 33 (.fork 48 50 56))))))))),
    (0xb9ee79ded99c6910, .force 7 52 (.force 2 3 (.force 42 62 (.force 32 47 (.force 48 16 (.fork 26 15 58)))))),
    (0x10000000000080, .force 4 8 (.force 2 3 (.force 42 62 (.force 32 47 (.force 48 16 (.fork 26 15 58)))))),
    (0x1000100000000, .force 4 8 (.force 2 3 (.force 42 62 (.force 26 58 (.force 18 30 (.force 50 34 (.force 52 7 (.force 36 20 (.fork 38 14 39))))))))),
    (0x40000000000, .force 8 4 (.force 7 52 (.force 3 2 (.force 15 11 (.force 14 13 (.force 26 48 (.force 30 18 (.force 60 45 (.force 28 44 (.force 29 31 (.fork 46 62 63)))))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2442010009_204760000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2442010009_204e60000,
     True.intro⟩

public theorem win_2000401403_200000002200260 : Winning 27 0x2000401403 0x200000002200260 :=
  nodePacked 41 2 false
    [(0x100000000000000c, .force 4 8 (.force 52 7 (.force 36 20 (.force 38 39 (.force 44 35 (.force 32 40 (.fork 48 16 24))))))),
    (0xedeffddfdd9de910, .force 7 52 (.fork 3 2 60)),
    (0x10000000000080, .force 4 8 (.fork 3 2 60))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2004405201_400444000000460,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2004405201_400044400000460,
     True.intro⟩

public theorem win_2000401409_840102000104 : Winning 27 0x2000401409 0x840102000104 :=
  nodePacked 59 1 false
    [(0xf7ef7bdefdbf6252, .force 7 52 (.fork 15 5 11)),
    (0x100000000088a0, .force 41 60 (.force 6 9 (.force 38 54 (.force 36 39 (.force 48 24 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_840180008004 : Winning 27 0x2000401409 0x840180008004 :=
  nodePacked 63 1 false
    [(0x7fff7bde7fbf60a2, .force 9 6 (.fork 8 4 11)),
    (0xb50, .force 23 43 (.force 20 21 (.fork 60 40 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_20000004210060 : Winning 27 0x2000401409 0x20000004210060 :=
  nodePacked 31 1 false
    [(0xff0fffdf7b9e6006, .force 7 52 (.force 11 15 (.fork 8 4 9))),
    (0x110, .force 7 52 (.force 15 11 (.force 47 63 (.force 42 32 (.fork 2 1 62))))),
    (0x10000000000080, .force 4 8 (.force 2 1 (.force 42 62 (.force 47 32 (.force 63 15 (.force 43 23 (.fork 41 40 60))))))),
    (0xc0000000008a00, .force 4 8 (.force 52 7 (.force 20 36 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_20000084200060 : Winning 27 0x2000401409 0x20000084200060 :=
  nodePacked 16 1 false
    [(0x7f0f7fdf7b9e6006, .force 7 52 (.force 11 15 (.fork 8 4 9))),
    (0x110, .force 7 52 (.force 48 32 (.force 33 18 (.fork 41 45 60)))),
    (0x80d0800000008a80, .force 4 8 (.force 41 60 (.force 48 32 (.fork 33 18 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_800840100000104 : Winning 27 0x2000401409 0x800840100000104 :=
  nodePacked 25 1 false
    [(0xf7b77b9efdbfe8b2, .force 6 9 (.fork 38 51 54)),
    (0x48004000000240, .force 28 19 (.fork 60 41 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_1000040002000124 : Winning 27 0x2000401409 0x1000040002000124 :=
  nodePacked 59 1 false
    [(0x200030200042002, .force 7 52 (.force 11 15 (.force 43 27 (.force 23 63 (.force 39 55 (.force 38 36 (.fork 6 9 54))))))),
    (0xe4b6f80db0bb4890, .force 6 9 (.force 38 54 (.force 36 39 (.force 48 24 (.force 18 33 (.fork 26 15 30)))))),
    (0x48004000000240, .force 7 52 (.force 15 11 (.force 48 26 (.force 16 32 (.force 18 33 (.force 24 36 (.force 20 28 (.force 23 21 (.force 63 43 (.force 31 47 (.fork 19 17 27))))))))))),
    (0x5008000, .force 6 9 (.force 7 52 (.force 38 54 (.force 39 36 (.force 55 23 (.force 51 63 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 41 44 45)))))))))),
    (0x101000008000000, .force 6 9 (.force 38 54 (.force 36 39 (.force 52 7 (.force 4 20 (.force 55 21 (.force 51 63 (.force 35 19 (.force 41 44 (.force 33 45 (.fork 34 17 32))))))))))),
    (0x9040000000, .force 6 9 (.force 7 52 (.force 38 54 (.force 15 11 (.force 48 26 (.force 32 16 (.force 33 18 (.force 41 45 (.fork 35 34 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_1800040000000124 : Winning 27 0x2000401409 0x1800040000000124 :=
  nodePacked 25 1 false
    [(0xe7f7fb97edb7ead2, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 13 49 (.force 15 14 (.fork 7 11 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401409_8000840100008004 : Winning 27 0x2000401409 0x8000840100008004 :=
  nodePacked 31 1 false
    [(0x7fff7bde7fbf60a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 7 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 29 30 (.force 17 21 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401418_400040004200081 : Winning 27 0x2000401418 0x400040004200081 :=
  nodePacked 63 1 false
    [(0x7bb5fb9f799e0922, .force 6 9 (.force 14 2 (.force 13 15 (.force 25 49 (.fork 38 51 54))))),
    (0x4a004000002244, .force 46 29 (.force 60 41 (.force 44 28 (.force 45 47 (.force 30 15 (.fork 62 14 61)))))),
    (0x200c000, .force 6 9 (.force 38 54 (.force 39 36 (.force 43 23 (.force 35 47 (.fork 41 44 60))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_1000404281008_808444002010000,
     transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_1000404281008_8444002010100,
     True.intro⟩

public theorem win_2000401418_400040004210080 : Winning 27 0x2000401418 0x400040004210080 :=
  nodePacked 31 0 false
    [(0x7bfffbdf7b9ee026, .force 9 6 (.fork 8 0 11)),
    (0x340, .force 60 41 (.force 28 44 (.force 25 19 (.force 13 49 (.force 15 14 (.fork 30 29 45)))))),
    (0x8000000000000800, .force 0 8 (.force 6 9 (.fork 2 1 14)))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080401418_400040004210081,
     True.intro⟩

public theorem win_2000401418_400040084200080 : Winning 27 0x2000401418 0x400040084200080 :=
  nodePacked 16 0 false
    [(0x7bfffbdf7b9ee026, .force 9 6 (.fork 8 0 11)),
    (0x8000000000000a40, .force 0 8 (.force 41 60 (.force 48 32 (.fork 33 18 45)))),
    (0x100, .force 6 9 (.force 14 2 (.force 13 15 (.force 25 49 (.fork 38 51 54)))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000411418_400040084200081,
     True.intro⟩

public theorem win_2000401821_1110020004000008 : Winning 27 0x2000401821 0x1110020004000008 :=
  nodePacked 48 1 false
    [(0xeeeedddfbbbf60c6, .force 10 15 (.fork 8 4 9)),
    (0x200040008710, .force 32 16 (.force 42 47 (.fork 21 53 63)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
