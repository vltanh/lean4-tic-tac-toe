module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_211009_800000e020000000 : Winning 28 0x211009 0x800000e020000000 :=
  nodePacked 36 1 false
    [(0x7ffeff0ededeeff6, .fork 48 24 32),
    (0x1000101000000, .force 4 8 (.force 20 52 (.force 22 23 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_8001000080880000 : Winning 28 0x211009 0x8001000080880000 :=
  nodePacked 27 1 false
    [(0x6, .force 4 8 (.force 38 55 (.force 51 25 (.force 15 39 (.force 7 11 (.fork 6 5 9)))))),
    (0x67f0, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40))))),
    (0x7bde7fff77560800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [15, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1488009_1008000010111000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1488009_1008100010110000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1488009_1048000010110000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1488009_1208000010110000,
     True.intro⟩

public theorem win_211009_8021000000880000 : Winning 28 0x211009 0x8021000000880000 :=
  nodePacked 58 1 false
    [(0x7bdefbff7356e006, .force 8 4 (.force 9 6 (.force 10 11 (.fork 26 31 42)))),
    (0x4000ff0, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40))))),
    (0x40008000000, .force 31 26 (.force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_106408400_8420000000e0,
     True.intro⟩

public theorem win_211009_8401000000880000 : Winning 28 0x211009 0x8401000000880000 :=
  nodePacked 53 1 false
    [(0x8002006, .force 31 26 (.force 4 8 (.force 6 9 (.fork 5 7 37)))),
    (0x7bdeffdf73564d90, .force 5 37 (.force 1 2 (.fork 9 6 13))),
    (0x2004008260, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102600021_842000000444,
     True.intro⟩

public theorem win_218009_400d0000002 : Winning 28 0x218009 0x400d0000002 :=
  nodePacked 29 2 false
    [(0xfbdefbde0bde7bd4, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x421002104000420, .force 17 25 (.force 51 34 (.fork 19 18 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_840180100000 : Winning 28 0x218009 0x840180100000 :=
  nodePacked 37 1 false
    [(0xffdf7bde7fce7bd6, .fork 5 10 53),
    (0x20000000000420, .force 1 2 (.force 7 11 (.force 41 61 (.fork 22 52 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_840180400000 : Winning 28 0x218009 0x840180400000 :=
  nodePacked 37 1 false
    [(0xbfdf7bde7f9e7bd2, .fork 5 10 53),
    (0x20000000000420, .force 11 7 (.force 26 48 (.force 41 56 (.fork 1 2 61)))),
    (0x4000000000000000, .force 2 1 (.fork 5 10 53))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000218009_840180400004,
     True.intro⟩

public theorem win_218009_880880000002 : Winning 28 0x218009 0x880880000002 :=
  nodePacked 39 2 false
    [(0xffde77567bde7bd4, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 42 63 (.force 51 27 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_880880000004 : Winning 28 0x218009 0x880880000004 :=
  nodePacked 39 1 false
    [(0xffde77567bde3b92, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21000004004460, .force 7 11 (.force 55 23 (.force 63 42 (.fork 51 27 59)))),
    (0x2100000000, .force 7 11 (.force 55 23 (.force 4 38 (.fork 5 6 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_888080000002 : Winning 28 0x218009 0x888080000002 :=
  nodePacked 35 2 false
    [(0xffde77567bde7bd4, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 7 11 (.force 42 63 (.force 51 19 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_888080000004 : Winning 28 0x218009 0x888080000004 :=
  nodePacked 35 1 false
    [(0xffde77567bde7bd2, .force 48 32 (.force 37 26 (.fork 5 10 53))),
    (0x21002104000420, .force 7 11 (.force 42 63 (.force 51 19 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_1840180000000 : Winning 28 0x218009 0x1840180000000 :=
  nodePacked 37 1 false
    [(0xffde7bde7fde7bd6, .fork 5 10 53),
    (0x20000000000420, .force 1 2 (.force 7 11 (.force 41 61 (.fork 22 52 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_1842080000000 : Winning 28 0x218009 0x1842080000000 :=
  nodePacked 32 1 false
    [(0x3002, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 19 35 (.fork 17 18 34)))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 20 23 (.force 25 57 (.fork 28 19 24)))))))))),
    (0xfffe7bce7ede0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x4ee0, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))),
    (0x1001000100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_20840180000000 : Winning 28 0x218009 0x20840180000000 :=
  nodePacked 37 1 false
    [(0xef0f78de77067776, .force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))),
    (0x10d0010008980880, .force 48 26 (.force 1 2 (.force 41 61 (.fork 33 18 45)))),
    (0x20000400000, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_400840080000400 : Winning 28 0x218009 0x400840080000400 :=
  nodePacked 26 1 false
    [(0xfbfe7bde7bde7bf6, .fork 48 32 37),
    (0x100000000, .force 37 48 (.force 11 7 (.force 41 56 (.fork 1 2 61)))),
    (0x2000000000, .force 32 48 (.force 1 2 (.force 11 7 (.fork 41 56 61)))),
    (0x1000000000000, .force 11 7 (.force 41 56 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_400840180000000 : Winning 28 0x218009 0x400840180000000 :=
  nodePacked 37 1 false
    [(0xfbdf7bde7bde7bd6, .fork 5 10 53),
    (0x420, .force 26 48 (.force 1 2 (.force 11 7 (.fork 41 56 61)))),
    (0x20000004000000, .force 10 5 (.force 1 2 (.force 7 11 (.force 22 52 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_2000840180000000 : Winning 28 0x218009 0x2000840180000000 :=
  nodePacked 37 1 false
    [(0xdfdf7bde7fde7bd6, .fork 5 10 53),
    (0x20000000000420, .force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_4000840180000000 : Winning 28 0x218009 0x4000840180000000 :=
  nodePacked 37 1 false
    [(0x20000000000422, .force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))),
    (0xbfdf7bde7fde7bd0, .force 2 1 (.fork 5 10 53))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000218009_4000840180000004,
     True.intro⟩

public theorem win_218009_8000800080880000 : Winning 28 0x218009 0x8000800080880000 :=
  nodePacked 27 1 false
    [(0x7001222304040006, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 39 (.force 17 34 (.force 25 29 (.fork 12 9 38))))))),
    (0xffe5ddc73527ff0, .force 1 2 (.force 41 61 (.force 48 32 (.force 37 26 (.fork 33 18 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000800088800000 : Winning 28 0x218009 0x8000800088800000 :=
  nodePacked 19 1 false
    [(0x7ff77ff377507ff6, .force 17 18 (.fork 51 34 35)),
    (0x8000c00060000, .force 5 10 (.force 37 53 (.fork 48 26 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000802180000000 : Winning 28 0x218009 0x8000802180000000 :=
  nodePacked 42 1 false
    [(0x6, .force 10 5 (.force 26 58 (.force 11 7 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))),
    (0x2fff58dc7f0e7ff0, .force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40)))),
    (0x5000230200d00000, .force 7 11 (.force 5 10 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000840180000000 : Winning 28 0x218009 0x8000840180000000 :=
  nodePacked 37 1 false
    [(0x7fdf7bde7fde7bd6, .fork 5 10 53),
    (0x20000000000420, .force 7 11 (.force 1 2 (.force 22 52 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000880880000000 : Winning 28 0x218009 0x8000880880000000 :=
  nodePacked 39 1 false
    [(0x7fde77567bde7bd6, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 7 11 (.force 1 2 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220049_8000002020001020 : Winning 28 0x220049 0x8000002020001020 :=
  nodePacked 46 1 false
    [(0x7000a020d2006, .force 34 51 (.force 38 42 (.force 22 54 (.force 20 23 (.fork 60 40 41))))),
    (0x7ff0bfd1ddd0cf90, .force 51 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x8000400000000, .force 2 1 (.force 14 10 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220083_800000008008808 : Winning 28 0x220083 0x800000008008808 :=
  nodePacked 43 2 false
    [(0x57f7f07ff7dd7774, .force 41 61 (.fork 42 40 63)),
    (0x2000028000000000, .force 51 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 25 29 (.fork 37 13 47))))))),
    (0x8000050000000000, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_204088c00_8000d00000009,
     True.intro⟩

public theorem win_220083_800080000008808 : Winning 28 0x220083 0x800080000008808 :=
  nodePacked 27 2 false
    [(0x50ddd0ddd5dd5554, .force 63 42 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x500202022002220, .force 33 49 (.force 41 61 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63)))))),
    (0x2222070200000000, .force 25 29 (.force 26 24 (.force 31 16 (.force 23 19 (.force 55 39 (.force 51 34 (.fork 38 4 12)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_344011_4000440044400000,
     True.intro⟩

public theorem win_220089_8088008000800000 : Winning 28 0x220089 0x8088008000800000 :=
  nodePacked 59 1 false
    [(0x2006, .force 25 29 (.force 8 42 (.force 12 4 (.force 9 6 (.fork 11 10 15))))),
    (0x1f70, .force 1 2 (.force 33 49 (.force 41 61 (.force 37 45 (.fork 22 52 60))))),
    (0x7777ff7fff5d4000, .force 15 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104088408_9000000070001,
     True.intro⟩

public theorem win_220103_800042102000000 : Winning 28 0x220103 0x800042102000000 :=
  nodePacked 47 2 false
    [(0x4, .force 4 12 (.force 38 55 (.force 41 61 (.force 35 44 (.force 43 39 (.force 51 34 (.force 3 19 (.force 23 63 (.fork 22 20 60))))))))),
    (0x8009ef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 51 34 (.force 35 19 (.fork 43 39 63))))))),
    (0x4000080000402000, .force 49 33 (.force 4 12 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 34 (.fork 3 2 19))))))),
    (0xb7fd73def59d4000, .force 3 2 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [3, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c00a800_2842002000008,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c00a800_802842002000000,
     True.intro⟩

public theorem win_220103_800440402000000 : Winning 28 0x220103 0x800440402000000 :=
  nodePacked 38 2 false
    [(0xf77fbbbbfdddeeec, .fork 4 12 55),
    (0x80000000001010, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 41 61 (.fork 35 44 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220103_800840102000000 : Winning 28 0x220103 0x800840102000000 :=
  nodePacked 37 2 false
    [(0xd7fd59dcfdddfefc, .force 41 61 (.fork 33 45 49)),
    (0x2002220200000000, .force 5 53 (.force 9 13 (.fork 10 11 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220109_800000008000e00 : Winning 28 0x220109 0x800000008000e00 :=
  nodePacked 43 1 false
    [(0x77fff3fff75df0f6, .fork 63 23 42),
    (0x8000040000800000, .force 12 4 (.force 25 29 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220109_800080000000e00 : Winning 28 0x220109 0x800080000000e00 :=
  nodePacked 27 1 false
    [(0x75ffb1ffd5dde0e6, .force 12 4 (.force 29 25 (.fork 63 42 46))),
    (0x8200460022001010, .force 51 34 (.force 19 35 (.force 31 23 (.fork 16 18 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_20406000002 : Winning 28 0x220209 0x20406000002 :=
  nodePacked 11 2 false
    [(0xfffffdfbf0dd7054, .force 15 7 (.fork 10 5 8)),
    (0x80a0, .force 12 6 (.fork 8 4 10)),
    (0x500, .force 6 12 (.force 7 15 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220a09_20407000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220a09_2040e000002,
     True.intro⟩

public theorem win_220209_20406000004 : Winning 28 0x220209 0x20406000004 :=
  nodePacked 18 1 false
    [(0xfefefdf8e090f5f2, .force 16 19 (.fork 48 32 33)),
    (0x110490000, .force 6 12 (.force 33 48 (.force 1 49 (.force 5 13 (.force 37 53 (.force 7 4 (.fork 15 10 11))))))),
    (0x1000200000000, .force 12 6 (.force 8 4 (.force 19 16 (.force 35 51 (.force 63 42 (.force 43 23 (.force 47 39 (.force 15 31 (.fork 10 5 11)))))))))]
    [11, 24, 27, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260209_20406000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260209_20407000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260209_2040e000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260209_100020406000004,
     True.intro⟩

public theorem win_220209_20406000800 : Winning 28 0x220209 0x20406000800 :=
  nodePacked 56 1 false
    [(0xfeeec0c0f0c0e406, .force 12 6 (.force 8 4 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 19 32)))))),
    (0x100001011d0, .force 42 63 (.force 1 2 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 49))))))),
    (0x20, .force 12 6 (.force 2 1 (.force 4 8 (.force 55 38 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 52 36 48))))))))),
    (0x11383b000d0000, .force 12 6 (.force 8 4 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 40 24 60))))))),
    (0x40000000000, .force 1 2 (.force 5 13 (.force 37 53 (.force 33 49 (.force 18 48 (.force 16 19 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.force 24 28 (.fork 40 8 60))))))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011100_80100000004000b,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206011100_80100000004000d,
     True.intro⟩

public theorem win_220209_20407000000 : Winning 28 0x220209 0x20407000000 :=
  nodePacked 27 1 false
    [(0x72ffb1bbf05de0a6, .force 12 6 (.force 63 42 (.force 43 23 (.force 11 59 (.fork 8 4 10))))),
    (0x8c004c0000800010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x4000001540, .force 1 2 (.force 5 13 (.force 33 49 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 18)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1440409_4020e000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1440409_80004020e000000,
     True.intro⟩

public theorem win_220209_2040e000000 : Winning 28 0x220209 0x2040e000000 :=
  nodePacked 24 1 false
    [(0xfefeddc0f0d0e5b6, .force 12 6 (.force 48 36 (.force 18 33 (.fork 16 19 32)))),
    (0x1040, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 16 28 (.force 48 32 (.fork 18 19 33))))))),
    (0x1203b000d0000, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_341041_14044404000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_341041_4014044400000,
     True.intro⟩

public theorem win_220209_8020102001000 : Winning 28 0x220209 0x8020102001000 :=
  nodePacked 38 1 false
    [(0x18000000000c8d0, .force 63 42 (.force 1 2 (.force 33 49 (.force 48 18 (.force 53 58 (.fork 5 13 37)))))),
    (0x2002000002020, .force 2 1 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0xfe75fd9ef9dd0100, .force 1 2 (.force 5 13 (.force 15 10 (.force 7 11 (.fork 4 6 55))))),
    (0x4000400, .force 1 2 (.force 5 13 (.force 37 53 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_204200029_1022000008102,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_204200029_1022000008104,
     True.intro⟩

public theorem win_220209_100020406000000 : Winning 28 0x220209 0x100020406000000 :=
  nodePacked 11 1 false
    [(0xfefffdfbf0dd7056, .force 15 7 (.fork 10 5 8)),
    (0x80a0, .force 12 6 (.fork 8 4 10)),
    (0x500, .force 6 12 (.force 7 15 (.force 5 4 (.fork 1 2 13))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220a09_100020407000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220a09_10002040e000000,
     True.intro⟩

public theorem win_220209_222020002000000 : Winning 28 0x220209 0x222020002000000 :=
  nodePacked 61 1 false
    [(0x1006, .force 63 42 (.force 43 23 (.force 51 34 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))),
    (0x100000004008df0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0xdcddfddff9dd4000, .force 12 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20441000c_1000d00020001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20441000c_9000d00000001,
     True.intro⟩

public theorem win_220209_800000008000d00 : Winning 28 0x220209 0x800000008000d00 :=
  nodePacked 43 1 false
    [(0x77fff3fff55df0f6, .fork 63 23 42),
    (0x8000040000800000, .force 25 29 (.force 51 34 (.fork 12 6 38))),
    (0x2000000, .force 42 63 (.force 1 2 (.fork 41 40 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_800080000000d00 : Winning 28 0x220209 0x800080000000d00 :=
  nodePacked 27 1 false
    [(0x2200020022004046, .force 42 63 (.force 51 34 (.force 19 35 (.force 31 23 (.fork 16 18 26))))),
    (0xd5fff5ffd5ddb0b0, .force 25 29 (.force 1 2 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_2220020002000000 : Winning 28 0x220209 0x2220020002000000 :=
  nodePacked 49 1 false
    [(0x200000006, .force 34 51 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 42 46 63))))),
    (0xddddfdfdfdddfdf0, .fork 1 2 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_220809_22000400082 : Winning 28 0x220809 0x22000400082 :=
  nodePacked 52 2 false
    [(0xc880880188880004, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x376751587715f770, .force 63 42 (.force 43 23 (.force 59 27 (.fork 51 34 55)))),
    (0x8008400000000, .force 25 29 (.force 42 63 (.force 59 8 (.force 27 43 (.force 26 24 (.force 16 31 (.force 18 19 (.fork 48 32 33)))))))),
    (0x40000000000, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 25 29 (.force 38 12 (.force 50 14 (.fork 48 32 49))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_180400049_40004210404,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_180400049_400040004210004,
     True.intro⟩

public theorem win_220809_22200000082 : Winning 28 0x220809 0x22200000082 :=
  nodePacked 45 2 false
    [(0x776751587715f774, .force 63 42 (.force 43 23 (.force 59 27 (.fork 51 34 55)))),
    (0x888588880000, .force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6))))),
    (0x40000000000, .force 25 29 (.force 51 34 (.force 38 12 (.force 35 19 (.force 55 4 (.force 63 59 (.force 43 23 (.force 47 39 (.force 31 15 (.force 26 16 (.force 14 50 (.force 24 27 (.force 46 44 (.force 62 30 (.force 60 61 (.force 40 20 (.force 56 8 (.force 52 48 (.fork 54 53 57))))))))))))))))))),
    (0x8000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 8 4 (.fork 9 6 10))))),
    (0x8880000000000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 9 6 10)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009080_222004002800,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009080_100222000002800,
     True.intro⟩

public theorem win_220809_220200000082 : Winning 28 0x220809 0x220200000082 :=
  nodePacked 37 2 false
    [(0x7777d1597755f774, .force 63 42 (.force 43 23 (.force 59 27 (.fork 51 34 55)))),
    (0x888088408880000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x8000040080000000, .force 51 34 (.force 5 53 (.force 10 15 (.force 9 8 (.force 12 6 (.fork 25 29 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220809_222000000082 : Winning 28 0x220809 0x222000000082 :=
  nodePacked 33 2 false
    [(0xffe6ddd0ff98f774, .force 34 51 (.force 48 18 (.fork 32 16 35))),
    (0x1000d00050000, .force 25 29 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 12 4 6))))),
    (0x8000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 9 6 (.fork 8 4 10)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100400449_400040004210004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100400449_400040084010004,
     True.intro⟩

public theorem win_220809_10022000000082 : Winning 28 0x220809 0x10022000000082 :=
  nodePacked 22 2 false
    [(0x7fefd1cdff0df764, .force 23 20 (.fork 63 42 43)),
    (0x80000c1000900010, .force 25 29 (.force 51 34 (.fork 19 28 35)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_620809_10022200000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_620809_10222000000082,
     True.intro⟩

public theorem win_220809_100020004440000 : Winning 28 0x220809 0x100020004440000 :=
  nodePacked 30 1 false
    [(0x3273b1bbb319f3f2, .force 51 34 (.force 63 42 (.force 43 23 (.fork 59 27 55)))),
    (0x404, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xcc8c4c4408800000, .force 2 1 (.force 15 7 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220809_100020044040000 : Winning 28 0x220809 0x100020044040000 :=
  nodePacked 22 1 false
    [(0x7efff1ffbb09f7f6, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 25 29 (.force 51 34 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220809_101020004008000 : Winning 28 0x220809 0x101020004008000 :=
  nodePacked 37 1 false
    [(0x2000222002006, .force 51 34 (.force 63 42 (.force 43 23 (.fork 59 27 55)))),
    (0xeeecfdddd9dd57f0, .force 1 2 (.force 49 33 (.fork 25 13 29)))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104400049_1842080008000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104400049_8001842000008000,
     True.intro⟩

public theorem win_220809_111020004000000 : Winning 28 0x220809 0x111020004000000 :=
  nodePacked 60 1 false
    [(0x6eeef0dfba097676, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0x10041540180, .force 63 42 (.force 43 23 (.force 51 34 (.fork 59 27 55)))),
    (0x80000c0000800000, .force 25 29 (.force 51 34 (.force 19 35 (.force 28 22 (.fork 12 38 44)))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200540000c_100d002001000,
     moveForcesPacked 15 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2006441100_1001220240000008),
     True.intro⟩

public theorem win_220809_1101020004000000 : Winning 28 0x220809 0x1101020004000000 :=
  nodePacked 52 1 false
    [(0x6266b19bf35d73f6, .force 51 34 (.force 63 42 (.force 43 23 (.fork 59 27 55)))),
    (0x8c884c4408800400, .force 25 29 (.force 1 2 (.force 49 33 (.force 37 13 (.fork 7 15 22))))),
    (0x2000000000, .force 15 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_180400049_8001842000008000,
     True.intro⟩

public theorem win_220c01_100070004000000 : Winning 28 0x220c01 0x100070004000000 :=
  nodePacked 43 1 false
    [(0xf6f7b03bf2dd72de, .force 15 5 (.force 51 34 (.fork 27 39 59))),
    (0x800408009008020, .force 8 9 (.force 25 29 (.force 12 4 (.fork 51 34 38)))),
    (0x8004400000000, .force 25 29 (.force 5 15 (.force 37 53 (.force 13 49 (.fork 9 1 8)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20c008022_2000222000202000,
     True.intro⟩

public theorem win_220c01_1000e0004000000 : Winning 28 0x220c01 0x1000e0004000000 :=
  nodePacked 40 1 false
    [(0xfef7f0bbd9dde0ee, .force 8 9 (.force 25 29 (.force 12 4 (.fork 51 34 38)))),
    (0x8004400001010, .force 5 15 (.force 37 53 (.force 9 8 (.force 25 29 (.fork 13 1 49))))),
    (0x300, .force 15 5 (.force 7 3 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 20 22 60)))))),
    (0x22000000, .force 15 5 (.force 3 7 (.force 2 1 (.force 6 14 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221005_8000404400040000 : Winning 28 0x221005 0x8000404400040000 :=
  nodePacked 42 1 false
    [(0x77ffbbbbddd9eeea, .force 8 4 (.fork 25 29 59)),
    (0x800000022000110, .force 3 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000004440002 : Winning 28 0x221009 0x8000004440002 :=
  nodePacked 30 2 false
    [(0x7ff7bbff8091eff4, .force 29 25 (.fork 63 42 46)),
    (0x19080000, .force 63 42 (.fork 29 25 46)),
    (0x22000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 14 2 (.force 46 62 (.force 42 63 (.fork 38 34 55)))))))),
    (0x8000440000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 29 25 (.force 28 31 (.force 60 44 (.fork 15 5 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000004440010 : Winning 28 0x221009 0x8000004440010 :=
  nodePacked 30 1 false
    [(0x7ff7bbff8091efe6, .force 29 25 (.fork 63 42 46)),
    (0x8000440019080000, .force 9 6 (.force 25 29 (.force 41 57 (.fork 1 2 61)))),
    (0x22000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 33 49 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000004440020 : Winning 28 0x221009 0x8000004440020 :=
  nodePacked 30 1 false
    [(0x7ff7bbff8091efd6, .force 29 25 (.fork 63 42 46)),
    (0x8000440019080000, .force 9 6 (.force 25 29 (.force 41 57 (.fork 1 2 61)))),
    (0x22000000, .force 1 2 (.force 41 61 (.force 33 49 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 45 15 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000044400002 : Winning 28 0x221009 0x8000044400002 :=
  nodePacked 18 2 false
    [(0xfff6fffcbb90eff4, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 63 42 (.fork 29 25 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000044400010 : Winning 28 0x221009 0x8000044400010 :=
  nodePacked 18 1 false
    [(0xfff6fffcbb90efe6, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 63 42 (.fork 29 25 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000044400020 : Winning 28 0x221009 0x8000044400020 :=
  nodePacked 18 1 false
    [(0xfff6fffcbb90efd6, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 63 42 (.fork 29 25 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8022200000002 : Winning 28 0x221009 0x8022200000002 :=
  nodePacked 45 2 false
    [(0x7ff710dcddddeff4, .force 63 42 (.fork 29 25 46)),
    (0x22000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 19 18 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))))),
    (0x8000cd0100000000, .force 9 6 (.force 29 25 (.force 13 61 (.force 15 14 (.force 8 4 (.fork 10 5 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8222000000002 : Winning 28 0x221009 0x8222000000002 :=
  nodePacked 33 2 false
    [(0x7df599ddddddcdf4, .force 29 25 (.fork 63 42 46)),
    (0x8202440022002200, .force 4 8 (.force 48 18 (.force 32 16 (.force 34 35 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
