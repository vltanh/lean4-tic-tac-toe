module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200409_7020000 : Winning 29 0x200409 0x7020000 :=
  nodePacked 27 1 false
    [(0x77fff3fff05d7256, .force 63 42 (.force 15 5 (.force 43 23 (.fork 11 7 59)))),
    (0x8000000008089a0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000000000, .force 1 2 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_e020000 : Winning 29 0x200409 0xe020000 :=
  nodePacked 24 1 false
    [(0x6, .force 5 15 (.force 63 42 (.force 53 37 (.force 48 58 (.force 12 36 (.force 9 6 (.fork 8 4 11))))))),
    (0xffff1fff00dfbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 15 5 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_22008002 : Winning 29 0x200409 0x22008002 :=
  nodePacked 22 2 false
    [(0xeffffcffdd0f7bf4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 42 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_22008004 : Winning 29 0x200409 0x22008004 :=
  nodePacked 22 1 false
    [(0x7ffff3ffdd0f7bf2, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))),
    (0x80000c0000000000, .force 20 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_27000000 : Winning 29 0x200409 0x27000000 :=
  nodePacked 27 1 false
    [(0x77fff3ffd05f7256, .force 63 42 (.force 15 5 (.force 43 23 (.fork 11 7 59)))),
    (0x8000800000089a0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 15 5 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_2e000000 : Winning 29 0x200409 0x2e000000 :=
  nodePacked 24 1 false
    [(0x20000000006, .force 5 15 (.force 63 42 (.force 53 37 (.force 48 58 (.force 12 36 (.force 9 6 (.fork 8 4 11))))))),
    (0xfffd1ffd00fdbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0002c0000d02000, .force 5 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_2002022000 : Winning 29 0x200409 0x2002022000 :=
  nodePacked 49 1 false
    [(0x6, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0xfff5ff9ffddd0010, .force 2 1 (.force 6 14 (.force 9 12 (.force 15 5 (.fork 11 7 8))))),
    (0x800400000dbe0, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_40000082020 : Winning 29 0x200409 0x40000082020 :=
  nodePacked 12 1 false
    [(0xfffffbffffd7c006, .force 9 6 (.fork 8 4 11)),
    (0x110, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))),
    (0xac0, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_40002002020 : Winning 29 0x200409 0x40002002020 :=
  nodePacked 8 1 false
    [(0xfffdfbdffddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1050, .force 1 2 (.force 11 9 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 15 7 37))))))),
    (0xa00, .force 1 2 (.force 4 12 (.force 38 55 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 44 35 (.force 32 40 (.force 48 16 (.force 18 33 (.force 26 30 (.fork 37 15 39)))))))))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_42002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_2040002002020,
     True.intro⟩

public theorem win_200409_40022008000 : Winning 29 0x200409 0x40022008000 :=
  nodePacked 8 1 false
    [(0xfffffbffdddf60a6, .force 9 11 (.fork 12 4 6)),
    (0x1050, .force 1 2 (.force 11 9 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))),
    (0xa00, .force 1 2 (.force 4 12 (.force 38 55 (.force 41 61 (.force 22 60 (.force 6 54 (.force 7 5 (.force 20 23 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_2000002002020 : Winning 29 0x200409 0x2000002002020 :=
  nodePacked 37 1 false
    [(0x7bfc7bde79de59d4, .force 42 63 (.force 32 47 (.force 48 16 (.fork 26 15 58)))),
    (0x401800184018200, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_204400009_4004000044004,
     True.intro⟩

public theorem win_200409_2002002020000 : Winning 29 0x200409 0x2002002020000 :=
  nodePacked 13 1 false
    [(0xfffdffddfddd0004, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11)))),
    (0x20000dbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201481_10002000500010,
     True.intro⟩

public theorem win_200409_8000000000c00002 : Winning 29 0x200409 0x8000000000c00002 :=
  nodePacked 12 2 false
    [(0x7fffffffff1fe0a4, .force 8 4 (.fork 9 6 11)),
    (0x910, .force 6 9 (.force 14 2 (.fork 15 5 13))),
    (0x240, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_8000000000c00020 : Winning 29 0x200409 0x8000000000c00020 :=
  nodePacked 12 1 false
    [(0x7fffffffff1fe006, .force 8 4 (.fork 9 6 11)),
    (0x990, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200421_8b00 : Winning 29 0x200421 0x8b00 :=
  nodePacked 3 1 false
    [(0x7000c000c0007006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x80c00440004000d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0xf3f3bbf3f9f0000, .force 2 1 (.force 6 14 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200421_18900 : Winning 29 0x200421 0x18900 :=
  nodePacked 3 1 false
    [(0x2006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdedddddfd9dc50d0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2122222026020200, .force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 42 63 (.fork 22 54 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200421_40000008a00 : Winning 29 0x200421 0x40000008a00 :=
  nodePacked 3 1 false
    [(0xd00100009050d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0xef0ff8dfff0f0100, .force 2 1 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x2000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x400000, .force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 56 60 (.force 63 58 (.force 46 29 (.force 50 34 (.fork 51 49 59))))))))))))))),
    (0x1020002000000000, .force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.fork 22 20 54)))))))))),
    (0x20000000000, .force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 19 28 (.force 29 17 (.fork 63 43 46)))))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200429_40000008a02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200429_40000008a04,
     True.intro⟩

public theorem win_200421_400040000008040 : Winning 29 0x200421 0x400040000008040 :=
  nodePacked 1 2 false
    [(0x53dcd9ddfddd4894, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x800000000001108, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2000200, .force 3 2 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x2000, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 23 20 (.force 55 39 (.force 63 43 (.force 51 59 (.force 35 19 (.fork 38 4 44))))))))))),
    (0x22000000020000, .force 3 2 (.force 9 13 (.force 11 8 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))),
    (0x8001002200000000, .force 9 13 (.force 8 11 (.force 12 4 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x220000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x2000000000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200421_400040000008800 : Winning 29 0x200421 0x400040000008800 :=
  nodePacked 3 1 false
    [(0x53d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0xfbfffbffffdf2000, .force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200429_400040000008802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200429_400040000008804,
     True.intro⟩

public theorem win_200421_400040000408000 : Winning 29 0x200421 0x400040000408000 :=
  nodePacked 12 1 false
    [(0x2a4a, .force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 16 32 (.force 26 31 (.force 50 14 (.fork 51 25 49))))))))),
    (0x80, .force 8 4 (.force 9 11 (.force 3 6 (.fork 1 2 13)))),
    (0xbbfffbffff9f4000, .force 8 4 (.force 9 11 (.force 1 13 (.fork 3 2 6))))]
    [2, 4, 8, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200429_400040002008100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200429_400040002008002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200429_400040002008004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200429_c00040002008000,
     True.intro⟩

public theorem win_200421_400044000008000 : Winning 29 0x200421 0x400044000008000 :=
  nodePacked 1 2 false
    [(0x59dc, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 3 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.force 55 39 (.force 63 43 (.force 51 59 (.force 34 17 (.force 35 19 (.fork 33 32 45))))))))))))),
    (0xfbffbbbbffdf0000, .force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200423_400044400008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200423_400444000008000,
     True.intro⟩

public theorem win_200441_40004010020 : Winning 29 0x200441 0x40004010020 :=
  nodePacked 12 1 false
    [(0x620e, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 60 40 (.fork 28 19 44))))))),
    (0xfffffbfffbde8990, .force 3 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_200441_1000040000000300 : Winning 29 0x200441 0x1000040000000300 :=
  nodePacked 25 1 false
    [(0xef77dbbb9ddd6006, .force 5 15 (.force 4 7 (.force 17 29 (.force 51 34 (.fork 38 12 55))))),
    (0x80200040000898, .force 14 2 (.force 15 5 (.force 17 29 (.force 51 34 (.fork 12 13 38))))),
    (0x9020, .force 2 14 (.force 17 29 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.fork 3 1 33))))))),
    (0x20020000, .force 5 15 (.force 4 7 (.force 2 14 (.force 3 1 (.force 38 55 (.force 22 54 (.force 19 28 (.fork 51 12 35)))))))),
    (0x8004400000000, .force 2 14 (.force 1 3 (.force 5 15 (.force 17 29 (.force 37 53 (.fork 49 13 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608_c00022 : Winning 29 0x200608 0xc00022 :=
  nodePacked 26 0 false
    [(0x8000040000000001, .force 11 8 (.force 15 7 (.force 41 56 (.force 25 57 (.force 37 48 (.force 13 49 (.fork 12 6 14))))))),
    (0x7bdefbfffb1fe084, .force 8 11 (.force 42 58 (.force 0 63 (.fork 12 4 6)))),
    (0x20000000001050, .force 31 16 (.force 42 58 (.force 63 0 (.force 15 47 (.fork 11 7 8))))),
    (0x1000000000900, .force 12 6 (.force 42 58 (.force 63 0 (.force 46 29 (.force 38 34 (.force 51 25 (.fork 55 4 59))))))),
    (0x400000000000000, .force 8 11 (.force 12 6 (.force 4 0 (.force 38 55 (.force 25 51 (.force 24 27 (.force 14 50 (.force 15 13 (.fork 48 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608_c00102 : Winning 29 0x200608 0xc00102 :=
  nodePacked 15 0 false
    [(0x1, .force 7 11 (.force 6 12 (.force 4 5 (.force 14 2 (.force 38 55 (.force 26 50 (.force 31 16 (.force 48 37 (.force 63 47 (.fork 58 42 53)))))))))),
    (0xffffffffff1f6004, .force 5 0 (.force 7 11 (.fork 6 4 12))),
    (0x18d0, .force 0 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_c00122,
     True.intro⟩

public theorem win_200608_c00802 : Winning 29 0x200608 0xc00802 :=
  nodePacked 0 2 false
    [(0x7beefbde7b1e7154, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x4110021840180a0, .force 63 42 (.force 12 6 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x8000040000000000, .force 12 6 (.force 4 8 (.force 15 5 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200803_8000c0000000100 : Winning 29 0x200803 0x8000c0000000100 :=
  nodePacked 25 2 false
    [(0xd5ddd0ddddddd6dc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2200000000002020, .force 3 2 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))),
    (0x22212220020000, .force 41 61 (.force 3 2 (.force 15 7 (.force 5 10 (.fork 9 13 57)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602088_2000222000000002,
     True.intro⟩

public theorem win_200809_20000000086 : Winning 29 0x200809 0x20000000086 :=
  nodePacked 12 4 false
    [(0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))),
    (0xfffffdffffdfe000, .force 8 4 (.fork 9 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000000092 : Winning 29 0x200809 0x20000000092 :=
  nodePacked 51 2 false
    [(0x7777f17ff75ff704, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x80088008800000, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 6 38)))))),
    (0x8800040000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22)))))))]
    [5, 6] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_400000d0004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_400000b0004,
     True.intro⟩

public theorem win_200809_200000000a2 : Winning 29 0x200809 0x200000000a2 :=
  nodePacked 48 2 false
    [(0x7ffcd1d00b08d504, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x2202f20070000, .force 63 42 (.force 43 23 (.force 59 27 (.force 55 51 (.force 53 58 (.force 52 54 (.force 60 56 (.force 20 40 (.fork 4 36 38))))))))),
    (0xd4d00000, .force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))),
    (0x80000c0000000000, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))))]
    [4, 6, 9, 13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_400000d0004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_40000070004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_40400050004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_4040000050004,
     True.intro⟩

public theorem win_200809_200000000c2 : Winning 29 0x200809 0x200000000c2 :=
  nodePacked 5 2 false
    [(0x7bde79de7bde7314, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 53 37 (.force 63 42 (.force 43 23 (.force 58 48 (.force 59 27 (.force 57 56 (.force 61 49 (.force 60 62 (.fork 51 54 55))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 59 27 (.fork 51 17 55))))))))),
    (0x421002104010000, .force 10 15 (.force 8 9 (.force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0x8000800080000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 13 49 (.force 17 29 (.fork 51 34 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000000182 : Winning 29 0x200809 0x20000000182 :=
  nodePacked 51 2 false
    [(0x7777f07ff75ff674, .force 63 42 (.force 59 55 (.fork 43 23 27))),
    (0x8008800000, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x88800d0000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000000282 : Winning 29 0x200809 0x20000000282 :=
  nodePacked 51 2 false
    [(0x7577f17ff55fd554, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x80088008800000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800040000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22)))))))]
    [5, 13, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40400050004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_4040400010004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_44400010004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_440400010004,
     True.intro⟩

public theorem win_200809_20000000482 : Winning 29 0x200809 0x20000000482 :=
  nodePacked 51 2 false
    [(0x7377f17ff35ff374, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x48008800c800000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800040000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000001082 : Winning 29 0x200809 0x20000001082 :=
  nodePacked 51 2 false
    [(0x7777f17ff75fe774, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x800000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.force 19 35 (.force 22 28 (.fork 23 20 43))))))),
    (0x88800c8000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000002082 : Winning 29 0x200809 0x20000002082 :=
  nodePacked 9 2 false
    [(0xfffffdffffdfc024, .force 8 10 (.fork 12 4 6)),
    (0x1050, .force 42 63 (.force 10 8 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))),
    (0x500, .force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000004082 : Winning 29 0x200809 0x20000004082 :=
  nodePacked 12 2 false
    [(0xfffffdffffdfa004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000008082 : Winning 29 0x200809 0x20000008082 :=
  nodePacked 12 2 false
    [(0xfffffdffffdf6004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000010082 : Winning 29 0x200809 0x20000010082 :=
  nodePacked 12 2 false
    [(0xfffffdffffdee004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000018002 : Winning 29 0x200809 0x20000018002 :=
  nodePacked 12 2 false
    [(0xfffffdffffde60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 43 23 (.force 59 27 (.force 51 55 (.fork 17 25 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000020082 : Winning 29 0x200809 0x20000020082 :=
  nodePacked 8 2 false
    [(0xfffdfdfdffdde024, .force 9 10 (.fork 12 4 6)),
    (0x1010, .force 42 63 (.force 10 9 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))),
    (0x640, .force 63 42 (.force 43 23 (.force 59 27 (.force 55 51 (.fork 4 12 38)))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200909_20200020082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200909_2020000020082,
     True.intro⟩

public theorem win_200809_20000028002 : Winning 29 0x200809 0x20000028002 :=
  nodePacked 4 2 false
    [(0x7775f13d775577e4, .force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51)))),
    (0x88080c0088080000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))))),
    (0x80008000800000, .force 63 42 (.force 12 8 (.force 46 29 (.force 6 9 (.force 5 7 (.force 53 37 (.force 48 58 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x4000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 36 24 (.force 52 20 (.force 55 54 (.fork 59 27 51)))))))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_20200028002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_2020000028002,
     True.intro⟩

public theorem win_200809_20000040082 : Winning 29 0x200809 0x20000040082 :=
  nodePacked 12 2 false
    [(0xfffffdffffdbe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000048002 : Winning 29 0x200809 0x20000048002 :=
  nodePacked 12 2 false
    [(0xfffffdffffdb60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 43 23 (.force 59 27 (.force 51 55 (.fork 17 25 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000080082 : Winning 29 0x200809 0x20000080082 :=
  nodePacked 51 2 false
    [(0x7777f07ff757f774, .force 63 42 (.force 59 55 (.fork 43 23 27))),
    (0x8880098008800000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_60000010014,
     True.intro⟩

public theorem win_200809_20000088002 : Winning 29 0x200809 0x20000088002 :=
  nodePacked 12 2 false
    [(0xfffffdffffd760a4, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x640, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000100082 : Winning 29 0x200809 0x20000100082 :=
  nodePacked 12 2 false
    [(0xfffffdffffcfe004, .force 9 6 (.fork 8 4 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000400082 : Winning 29 0x200809 0x20000400082 :=
  nodePacked 37 2 false
    [(0x7bde79df7b9e7354, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))))))),
    (0x8000, .force 53 5 (.force 63 42 (.force 48 58 (.force 33 18 (.force 32 16 (.force 35 34 (.force 43 23 (.force 59 27 (.fork 51 19 55))))))))),
    (0x401800084010000, .force 5 53 (.force 10 15 (.force 8 9 (.force 4 12 (.force 55 38 (.force 63 42 (.force 43 23 (.fork 59 27 51)))))))),
    (0x40000000000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))))),
    (0x8000000000000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000408002 : Winning 29 0x200809 0x20000408002 :=
  nodePacked 12 2 false
    [(0xfffffdffff9f60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.fork 29 25 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000800022 : Winning 29 0x200809 0x20000800022 :=
  nodePacked 51 2 false
    [(0x77f7b9bbdd5dc4c4, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x10, .force 17 34 (.force 35 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 6 38))))))),
    (0x8800440022001100, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 15 7 (.fork 48 32 37)))))),
    (0x400020000, .force 19 35 (.force 7 15 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.force 54 6 (.fork 52 37 53))))))))),
    (0x4000000000, .force 17 34 (.force 35 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40400140004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_4040000140004,
     True.intro⟩

public theorem win_200809_20000800082 : Winning 29 0x200809 0x20000800082 :=
  nodePacked 51 2 false
    [(0x7777b93bdd5de664, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800440000001110, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22))))))),
    (0x20000, .force 63 42 (.force 55 59 (.force 4 38 (.force 8 12 (.force 10 9 (.force 5 15 (.force 53 37 (.force 48 58 (.force 49 50 (.force 57 61 (.fork 54 52 60))))))))))),
    (0x22000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 9 8 (.force 15 5 (.fork 48 32 37))))))))),
    (0x400000000, .force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 16 18 (.force 32 48 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))))))),
    (0x4000000000, .force 17 34 (.force 35 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40001110004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_40010110004,
     True.intro⟩

public theorem win_200809_20000800402 : Winning 29 0x200809 0x20000800402 :=
  nodePacked 12 2 false
    [(0xfffffdffff5f6004, .force 4 8 (.force 7 15 (.fork 6 5 9))),
    (0x110, .force 63 42 (.force 46 29 (.force 15 7 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x82e0, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20000808002 : Winning 29 0x200809 0x20000808002 :=
  nodePacked 25 2 false
    [(0x777779ff7d5f60a4, .force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 10)))),
    (0x8000040000001750, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 28 22 (.force 24 20 (.fork 26 27 31))))))),
    (0x888800080000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 8 4 (.fork 9 6 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20001000082 : Winning 29 0x200809 0x20001000082 :=
  nodePacked 12 2 false
    [(0xfffffdfffedfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20002000082 : Winning 29 0x200809 0x20002000082 :=
  nodePacked 51 2 false
    [(0x7577f17ff55ff474, .force 63 42 (.force 43 23 (.fork 59 27 55))),
    (0x880088008800100, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 48 32 37))))))))]
    [9, 42, 57, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_44400010004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_64000010004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_444000010004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_1000044000010004,
     True.intro⟩

public theorem win_200809_20002008002 : Winning 29 0x200809 0x20002008002 :=
  nodePacked 48 2 false
    [(0x6dfc51d0090875f4, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x802f30570000, .force 63 42 (.force 43 23 (.force 58 53 (.force 59 27 (.force 57 56 (.force 51 55 (.force 54 60 (.fork 50 49 62)))))))),
    (0x1002080040800000, .force 16 32 (.force 42 63 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 38 46 (.fork 26 14 31)))))))),
    (0x4000000, .force 18 33 (.force 16 32 (.force 17 19 (.force 34 51 (.force 2 50 (.force 42 63 (.force 22 62 (.force 23 20 (.force 38 46 (.force 55 4 (.force 54 6 (.force 52 53 (.fork 7 37 39))))))))))))),
    (0x200080000000, .force 33 18 (.force 32 16 (.force 35 34 (.force 63 42 (.force 53 58 (.force 37 5 (.force 43 23 (.force 39 47 (.force 38 36 (.force 55 4 (.fork 51 19 59))))))))))),
    (0x40000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 26 31 (.force 22 30 (.force 38 14 (.force 6 54 (.force 4 55 (.fork 12 8 9)))))))))))]
    [9, 57, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_1044400000004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408009_1444000000004,
     moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100408409_1001044000000024),
     True.intro⟩

public theorem win_200809_20002028000 : Winning 29 0x200809 0x20002028000 :=
  nodePacked 9 1 false
    [(0xfffffdfffddd60a6, .force 8 10 (.fork 12 4 6)),
    (0x1010, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 10 8 (.force 14 6 (.force 26 58 (.force 18 30 (.fork 50 34 38))))))))),
    (0x40, .force 63 42 (.force 43 23 (.force 59 27 (.force 8 10 (.force 4 12 (.fork 55 38 51)))))),
    (0x500, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 6 12 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20004000082 : Winning 29 0x200809 0x20004000082 :=
  nodePacked 12 2 false
    [(0xfffffdfffbdfe004, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 59 27 (.fork 51 38 55)))))),
    (0x660, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20008000022 : Winning 29 0x200809 0x20008000022 :=
  nodePacked 9 2 false
    [(0xfffffdfff7dfe084, .force 8 10 (.fork 12 4 6)),
    (0x1050, .force 42 63 (.force 10 8 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 7 37)))))),
    (0x100, .force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 15 7 (.force 14 13 (.force 26 50 (.fork 31 16 47)))))))))),
    (0x400, .force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20008000082 : Winning 29 0x200809 0x20008000082 :=
  nodePacked 12 2 false
    [(0xfffffdfff7dfe004, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 6 9 (.force 22 54 (.fork 23 20 43))))))),
    (0x660, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20008000402 : Winning 29 0x200809 0x20008000402 :=
  nodePacked 51 2 false
    [(0x7377f07ff15f7274, .force 7 15 (.force 63 42 (.force 55 59 (.fork 23 39 43)))),
    (0x480098004808080, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800040002000100, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 15 7 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20008008002 : Winning 29 0x200809 0x20008008002 :=
  nodePacked 51 2 false
    [(0x7777f0bbd5dd66e4, .force 63 42 (.force 55 59 (.force 17 34 (.force 38 4 (.fork 25 12 29))))),
    (0x1110, .force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 63 42 43)))))),
    (0x420020000, .force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))),
    (0x2000000, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 42 63 (.force 22 62 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))))))),
    (0x4000000000, .force 17 34 (.force 35 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6))))))),
    (0x8880090000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x40000000000, .force 19 35 (.force 17 34 (.force 18 16 (.force 25 29 (.force 22 28 (.force 20 23 (.force 38 12 (.force 54 6 (.fork 60 40 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20010000082 : Winning 29 0x200809 0x20010000082 :=
  nodePacked 12 2 false
    [(0xfffffdffefdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_20010008002 : Winning 29 0x200809 0x20010008002 :=
  nodePacked 12 2 false
    [(0xfffffdffefdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
