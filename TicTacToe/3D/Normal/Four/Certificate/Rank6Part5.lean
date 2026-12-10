module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_289041_8024800000018 : Winning 27 0x289041 0x8024800000018 :=
  nodePacked 44 1 false
    [(0xeff7edb7ff970b82, .force 14 13 (.fork 10 2 5)),
    (0x406424, .force 60 28 (.force 45 30 (.force 46 47 (.fork 63 29 42))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180401409_8001842000008004,
     True.intro⟩

public theorem win_289041_8104800000018 : Winning 27 0x289041 0x8104800000018 :=
  nodePacked 41 1 false
    [(0xfff7edb7ffd70b82, .force 14 13 (.fork 10 2 5)),
    (0x6424, .force 1 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 23 (.force 24 25 (.fork 48 36 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_289201_20012400408 : Winning 27 0x289201 0x20012400408 :=
  nodePacked 60 1 false
    [(0xfff99ff899309b2, .force 13 14 (.force 45 30 (.force 29 61 (.fork 63 42 46)))),
    (0x4000600064046044, .force 20 40 (.force 4 8 (.force 52 36 (.force 55 38 (.force 54 53 (.force 51 57 (.fork 63 42 59))))))),
    (0xa000040000000000, .force 13 14 (.force 5 1 (.force 8 4 (.force 37 53 (.force 40 20 (.force 24 56 (.fork 48 26 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_289201_1000000012400408 : Winning 27 0x289201 0x1000000012400408 :=
  nodePacked 41 1 false
    [(0x2000000000006022, .force 8 4 (.force 63 42 (.force 31 47 (.force 26 16 (.force 56 11 (.force 24 40 (.fork 48 36 37))))))),
    (0xffffdffed9709d4, .force 1 61 (.fork 13 5 14)),
    (0xc000000000000000, .force 13 14 (.fork 1 5 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_28b001_20012404008 : Winning 27 0x28b001 0x20012404008 :=
  nodePacked 60 1 false
    [(0xdff99ff89930df6, .force 45 30 (.force 29 61 (.fork 63 42 46))),
    (0x4040000, .force 63 42 (.force 29 46 (.fork 61 45 62))),
    (0xe000640060000000, .force 5 10 (.force 9 1 (.force 8 4 (.force 37 53 (.force 40 20 (.force 24 56 (.fork 48 26 36)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002620408_1000024018021,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002620408_1000124008021,
     True.intro⟩

public theorem win_28b001_20012404200 : Winning 27 0x28b001 0x20012404200 :=
  nodePacked 57 1 false
    [(0x69def9de099609d6, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421000004010420, .force 8 4 (.force 63 42 (.force 29 46 (.force 31 47 (.force 27 23 (.force 51 39 (.force 60 54 (.fork 61 45 62)))))))),
    (0x40160000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 27 23 (.force 39 51 (.force 38 36 (.fork 4 8 55)))))))),
    (0x8000000080000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 17 (.force 3 33 (.force 4 8 (.force 11 7 (.force 38 55 (.fork 36 24 39)))))))))),
    (0x2000000000, .force 4 8 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 17 18 (.force 48 32 (.force 34 51 (.fork 38 46 55)))))))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102620408_1000024018021,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102620408_1002020018021,
     True.intro⟩

public theorem win_28b001_200000012404200 : Winning 27 0x28b001 0x200000012404200 :=
  nodePacked 41 1 false
    [(0x2000200020000002, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x5dff99ffcd970dfc, .force 61 1 (.force 29 45 (.fork 63 42 46))),
    (0x8000440000000000, .force 61 1 (.force 45 29 (.force 37 33 (.fork 5 10 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28b001_200020012404000 : Winning 27 0x28b001 0x200020012404000 :=
  nodePacked 9 1 false
    [(0x422, .force 63 42 (.force 31 47 (.force 23 27 (.fork 3 6 43)))),
    (0xedfffdffed9709d4, .fork 5 1 10),
    (0x1000000000000000, .force 3 6 (.fork 1 2 5))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b201_200020012404008,
     True.intro⟩

public theorem win_28b001_1000020012404000 : Winning 27 0x28b001 0x1000020012404000 :=
  nodePacked 3 1 false
    [(0x466, .force 51 35 (.force 27 39 (.force 23 31 (.fork 63 42 43)))),
    (0xedfffdffed970990, .force 5 10 (.fork 1 2 9)),
    (0x200000000000000, .force 9 6 (.fork 1 2 5))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b009_1000020012404200,
     True.intro⟩

public theorem win_28d008_9002004002040 : Winning 27 0x28d008 0x9002004002040 :=
  nodePacked 25 0 false
    [(0x7ff077df60060fb7, .force 22 28 (.force 23 20 (.force 31 27 (.fork 63 43 47)))),
    (0x8000880009910000, .force 29 17 (.force 28 22 (.force 30 31 (.fork 60 44 45)))),
    (0x90400000, .force 7 11 (.force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.force 23 43 (.fork 55 38 39)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228d008_b002004002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228d008_d002004002040,
     True.intro⟩

public theorem win_298009_8008088800080 : Winning 27 0x298009 0x8008088800080 :=
  nodePacked 55 1 false
    [(0xff76ff7c77507f76, .force 18 17 (.fork 48 32 33)),
    (0x1000300060000, .force 1 2 (.force 42 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29a020_17500000 : Winning 27 0x29a020 0x17500000 :=
  nodePacked 27 0 false
    [(0xfff3ff37a0820d95, .force 9 1 (.force 12 14 (.force 51 39 (.fork 3 6 35)))),
    (0xc00c84000524a, .force 18 17 (.force 31 23 (.force 63 47 (.fork 0 10 42))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1495040_8ea20000,
     True.intro⟩

public theorem win_2a8009_8008088800080 : Winning 27 0x2a8009 0x8008088800080 :=
  nodePacked 55 1 false
    [(0x3000200050006, .force 29 25 (.force 63 42 (.force 12 46 (.fork 4 8 38)))),
    (0xff74ff7d77507f70, .force 18 16 (.force 1 2 (.fork 33 48 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a8009_8000080088800800 : Winning 27 0x2a8009 0x8000080088800800 :=
  nodePacked 59 1 false
    [(0x77f7f7f3775577f6, .fork 51 34 35),
    (0x8000c00000000, .force 18 16 (.force 1 2 (.fork 33 48 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c010a_800042002012000 : Winning 27 0x2c010a 0x800042002012000 :=
  nodePacked 49 0 false
    [(0xf7fc7bdcfdd0def5, .fork 33 17 48),
    (0x1000200020000, .force 0 2 (.force 35 51 (.force 41 61 (.force 4 12 (.fork 38 44 55)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002020ca_2842002000110,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002020ca_802842002000010,
     True.intro⟩

public theorem win_2c010a_800042102010000 : Winning 27 0x2c010a 0x800042102010000 :=
  nodePacked 47 0 false
    [(0x5, .force 48 33 (.force 35 51 (.force 43 39 (.force 41 61 (.force 22 60 (.fork 23 20 63)))))),
    (0xb7f43b90fd90def0, .force 0 2 (.force 51 35 (.force 17 34 (.fork 33 48 49)))),
    (0x9404e00020000, .force 0 2 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x4000000000400000, .force 35 51 (.force 43 39 (.force 41 61 (.force 38 44 (.force 63 23 (.force 15 31 (.force 7 11 (.force 4 55 (.fork 0 2 12)))))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104882808_2842082000100,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104882808_802842082000000,
     True.intro⟩

public theorem win_2c010a_800842002010000 : Winning 27 0x2c010a 0x800842002010000 :=
  nodePacked 32 0 false
    [(0xf7f47bd0f9d25ef5, .force 33 48 (.fork 35 34 51)),
    (0x4008000, .force 35 51 (.fork 33 34 48)),
    (0x9000e00000000, .force 0 2 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002001ca_802842002000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002001ca_800842002002010,
     True.intro⟩

public theorem win_2c010a_802042002010000 : Winning 27 0x2c010a 0x802042002010000 :=
  nodePacked 13 0 false
    [(0x10d5, .force 41 61 (.force 22 60 (.force 26 30 (.force 9 5 (.fork 11 10 56))))),
    (0x220, .force 0 2 (.force 4 12 (.force 38 55 (.force 41 61 (.fork 35 44 51))))),
    (0xf7fd7bdefdd2cc00, .force 9 5 (.force 12 6 (.fork 0 2 4)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c210a_802042102010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c210a_802842002010000,
     True.intro⟩

public theorem win_2c1009_72420000 : Winning 27 0x2c1009 0x72420000 :=
  nodePacked 31 1 false
    [(0x3000304010002, .force 63 42 (.fork 23 27 43)),
    (0xfffcfffc0990eff4, .force 48 33 (.fork 16 26 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c1009_b2420000 : Winning 27 0x2c1009 0xb2420000 :=
  nodePacked 30 1 false
    [(0x7000700000006, .force 4 8 (.force 55 38 (.force 51 35 (.fork 63 42 59)))),
    (0xfff0fff00d91eff0, .force 2 1 (.force 51 35 (.force 50 34 (.fork 48 33 49)))),
    (0x8000800000000, .force 2 1 (.force 34 50 (.force 42 63 (.force 38 46 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c200a_2042002010100 : Winning 27 0x2c200a 0x2042002010100 :=
  nodePacked 59 0 false
    [(0x455571d6fd02def5, .force 51 35 (.force 63 55 (.force 41 61 (.force 22 60 (.fork 23 20 43))))),
    (0xb2a0020000d00000, .force 9 5 (.force 12 6 (.force 15 14 (.force 2 0 (.force 51 35 (.force 27 39 (.fork 11 7 43))))))),
    (0x8080800000000, .force 9 5 (.force 12 6 (.force 15 14 (.force 41 61 (.force 22 60 (.force 26 30 (.fork 11 7 56)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20a808300_8401080000040408,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20a808300_8021080000040408,
     True.intro⟩

public theorem win_2c200a_2042102010000 : Winning 27 0x2c200a 0x2042102010000 :=
  nodePacked 47 0 false
    [(0x8000000088808001, .force 48 33 (.force 9 5 (.force 6 12 (.force 41 61 (.force 35 51 (.force 38 44 (.fork 22 54 60))))))),
    (0x5dc70de64025ef4, .force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 31 15 27))))),
    (0x72200b0011500000, .force 9 5 (.force 12 6 (.force 15 14 (.force 7 11 (.force 31 63 (.force 27 23 (.fork 51 35 39))))))),
    (0x1000000000000, .force 0 2 (.force 9 5 (.force 6 12 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 35 44 51)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104880908_800842082002000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104880908_802842082000000,
     True.intro⟩

public theorem win_2c200a_2842002010000 : Winning 27 0x2c200a 0x2842002010000 :=
  nodePacked 32 0 false
    [(0xf7f07b90fdd2cef5, .force 35 51 (.fork 33 34 48)),
    (0xd004e00001000, .force 0 2 (.force 5 9 (.force 41 61 (.force 22 60 (.force 15 10 (.force 11 7 (.fork 26 30 56)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c200a_2842002010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c200a_802842002010000,
     True.intro⟩

public theorem win_2c200a_802042002010000 : Winning 27 0x2c200a 0x802042002010000 :=
  nodePacked 8 0 false
    [(0x10d5, .force 41 61 (.force 22 60 (.force 26 30 (.force 9 5 (.fork 11 10 56))))),
    (0x220, .force 0 2 (.force 4 12 (.force 38 55 (.force 41 61 (.fork 35 44 51))))),
    (0xf7fd7bdefdd2cc00, .force 9 5 (.force 12 6 (.fork 0 2 4)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c210a_802042102010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c210a_802842002010000,
     True.intro⟩

public theorem win_2c2108_802042002010000 : Winning 27 0x2c2108 0x802042002010000 :=
  nodePacked 1 0 false
    [(0x10d5, .force 41 61 (.force 22 60 (.force 26 30 (.force 9 5 (.fork 11 10 56))))),
    (0x220, .force 0 2 (.force 4 12 (.force 38 55 (.force 41 61 (.fork 35 44 51))))),
    (0xf7fd7bdefdd2cc00, .force 9 5 (.force 12 6 (.fork 0 2 4)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c210a_802042102010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c210a_802842002010000,
     True.intro⟩

public theorem win_2c2108_802042002020000 : Winning 27 0x2c2108 0x802042002020000 :=
  nodePacked 41 0 false
    [(0x22200000000012f7, .force 33 48 (.force 22 60 (.force 20 23 (.force 26 30 (.force 16 31 (.force 56 11 (.fork 24 28 40))))))),
    (0xd5dd79defdd1cc00, .force 1 61 (.force 9 5 (.force 12 6 (.fork 0 2 4))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2088408012_2080024800a00000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2088408012_2080124000a00000,
     True.intro⟩

public theorem win_2c2108_802042102000000 : Winning 27 0x2c2108 0x802042102000000 :=
  nodePacked 47 0 false
    [(0x777573540900def5, .force 16 17 (.force 26 31 (.force 22 30 (.force 23 20 (.force 43 63 (.fork 35 39 51)))))),
    (0x204030002, .force 35 51 (.force 43 39 (.force 63 23 (.force 15 31 (.force 12 14 (.force 9 6 (.fork 11 7 10))))))),
    (0x80800880f0d00000, .force 17 16 (.force 51 35 (.force 0 34 (.force 33 48 (.force 12 4 (.force 9 6 (.fork 1 2 5))))))),
    (0x8000800000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c2108_802042202000000 : Winning 27 0x2c2108 0x802042202000000 :=
  nodePacked 41 0 false
    [(0xe7fd59dc39905ef5, .force 22 60 (.force 26 30 (.fork 16 17 31))),
    (0x2, .force 17 16 (.force 22 60 (.force 26 30 (.force 11 56 (.force 9 10 (.force 15 7 (.fork 12 6 14))))))),
    (0x10002000c4438000, .force 1 61 (.force 9 5 (.force 12 6 (.fork 0 2 4))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2088408012_208002c800200000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2088408012_208012c000200000,
     True.intro⟩

public theorem win_2c2108_802842002000000 : Winning 27 0x2c2108 0x802842002000000 :=
  nodePacked 32 0 false
    [(0x30003, .force 33 48 (.fork 35 34 51)),
    (0xf7fc7bdcfdd0def4, .force 16 17 (.fork 48 0 33)),
    (0x1000200000000, .force 17 16 (.force 51 35 (.force 0 34 (.force 12 4 (.force 9 6 (.fork 1 2 5))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c3001_9000b00000008 : Winning 27 0x2c3001 0x9000b00000008 :=
  nodePacked 34 1 false
    [(0x7ff0bbf0ddd0cff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8002440022030000, .force 50 2 (.force 4 8 (.force 14 15 (.fork 38 26 55))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20043c008_b000d00000001,
     True.intro⟩

public theorem win_2c3001_9000e00000008 : Winning 27 0x2c3001 0x9000e00000008 :=
  nodePacked 32 1 false
    [(0x7bd07bd0ffd30b92, .force 15 14 (.force 5 10 (.force 37 53 (.fork 42 47 63)))),
    (0x842084200000c464, .force 16 17 (.force 26 31 (.force 22 30 (.force 28 25 (.fork 20 23 24)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c3001_b000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c3001_d000e00000008,
     True.intro⟩

public theorem win_2c3001_b000a00000008 : Winning 27 0x2c3001 0xb000a00000008 :=
  nodePacked 50 1 false
    [(0x7ff0bbf0ddd0cff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8000440122010000, .force 34 2 (.force 14 15 (.force 4 8 (.fork 38 26 55))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_246001022_2020222000202000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_246001022_2022222000200000,
     True.intro⟩

public theorem win_2c3001_d000a00000008 : Winning 27 0x2c3001 0xd000a00000008 :=
  nodePacked 49 1 false
    [(0x7ff0bbf0ddd0cff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022030000, .force 15 14 (.force 5 10 (.force 1 9 (.force 53 37 (.fork 61 41 57)))))]
    [32, 34] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200642201_222222002000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200642201_2202222002000000,
     True.intro⟩

public theorem win_2c8009_212420002 : Winning 27 0x2c8009 0x212420002 :=
  nodePacked 49 2 false
    [(0xc8008f0088800104, .force 5 10 (.force 51 35 (.force 48 50 (.fork 37 26 53)))),
    (0x37fd70fd65117ef0, .force 63 42 (.force 23 43 (.fork 31 27 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c80a0_57400000 : Winning 27 0x2c80a0 0x57400000 :=
  nodePacked 27 0 false
    [(0xfff7ff7700907757, .force 16 17 (.force 51 39 (.fork 3 11 35))),
    (0x8008820020808, .force 31 23 (.force 63 47 (.fork 0 10 42)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1431050_ae280000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1431050_be200000,
     True.intro⟩

public theorem win_2c80a0_5e400000 : Winning 27 0x2c80a0 0x5e400000 :=
  nodePacked 24 0 false
    [(0x408040c00030401, .force 3 11 (.force 6 4 (.force 48 33 (.fork 12 9 36)))),
    (0xfbf7fbf300907356, .force 17 16 (.force 0 10 (.force 51 34 (.fork 3 11 35)))),
    (0x808, .force 0 10 (.force 16 17 (.force 37 53 (.force 42 63 (.fork 32 47 48)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c80a0_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c80a0_de400000,
     True.intro⟩

public theorem win_2c80a0_76400000 : Winning 27 0x2c80a0 0x76400000 :=
  nodePacked 31 0 false
    [(0x8000840001000401, .force 27 23 (.force 51 39 (.fork 3 11 35))),
    (0x7fff7bff00937b5e, .force 63 47 (.fork 0 10 42))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_20a0238_bd01,
     True.intro⟩

public theorem win_2c80a0_d6400000 : Winning 27 0x2c80a0 0xd6400000 :=
  nodePacked 29 0 false
    [(0x8400040000000401, .force 16 17 (.force 37 53 (.force 4 6 (.force 38 55 (.force 39 36 (.force 3 11 (.fork 51 27 35))))))),
    (0x73bfbbbf0093200a, .force 4 6 (.force 0 10 (.force 12 8 (.fork 63 42 46)))),
    (0x840404000005b54, .force 16 17 (.force 37 53 (.force 0 10 (.force 32 48 (.fork 42 47 63)))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_20a0838_d701,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_20a0838_b701,
     True.intro⟩

public theorem win_2c9008_72420000 : Winning 27 0x2c9008 0x72420000 :=
  nodePacked 31 0 false
    [(0x7fff77ff05116ff7, .force 63 47 (.fork 23 27 43)),
    (0x8000880008800000, .force 48 33 (.fork 26 16 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c9008_b2420000 : Winning 27 0x2c9008 0xb2420000 :=
  nodePacked 30 0 false
    [(0x208000400006505, .force 48 33 (.force 37 26 (.force 5 53 (.force 7 11 (.fork 6 4 9))))),
    (0xfdf7fdfb0d910002, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13))))),
    (0x200000008d0, .force 14 13 (.force 62 46 (.force 48 33 (.force 37 26 (.force 53 5 (.force 63 58 (.fork 60 45 61))))))),
    (0x20, .force 14 13 (.force 62 46 (.force 60 45 (.force 61 63 (.force 1 41 (.force 2 0 (.fork 6 9 10))))))),
    (0x200, .force 14 13 (.force 7 11 (.force 48 33 (.force 37 26 (.force 5 53 (.force 10 0 (.fork 6 2 4)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2ca020_57400000 : Winning 27 0x2ca020 0x57400000 :=
  nodePacked 27 0 false
    [(0x8000840000800401, .force 9 1 (.force 12 14 (.force 51 39 (.fork 3 6 35)))),
    (0x7fff7bff20025bde, .force 31 23 (.force 63 47 (.fork 0 10 42))),
    (0x100000, .force 16 17 (.force 31 23 (.force 63 47 (.fork 0 10 42))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1435040_ae280000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1435040_be200000,
     True.intro⟩

public theorem win_2ca020_5e400000 : Winning 27 0x2ca020 0x5e400000 :=
  nodePacked 24 0 false
    [(0x400040100030401, .force 9 1 (.force 12 14 (.force 48 36 (.fork 3 6 33)))),
    (0xfbfefbee00900bde, .force 0 10 (.force 16 17 (.force 48 32 (.fork 12 14 36)))),
    (0x1001000005000, .force 1 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 17 16 49)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ca020_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ca020_de400000,
     True.intro⟩

public theorem win_2ca020_76400000 : Winning 27 0x2ca020 0x76400000 :=
  nodePacked 31 0 false
    [(0x8000840001000401, .force 27 23 (.force 9 1 (.force 12 14 (.force 51 39 (.fork 3 6 35))))),
    (0x7fff7bff00935bde, .force 63 47 (.fork 0 10 42))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a4608_b123,
     True.intro⟩

public theorem win_2ca020_d6400000 : Winning 27 0x2ca020 0xd6400000 :=
  nodePacked 29 0 false
    [(0xdfffddff00935ddd, .force 61 45 (.fork 1 9 41)),
    (0x2000220000000202, .force 12 14 (.force 0 10 (.fork 63 42 46)))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a440a_b231,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a440a_b321,
     True.intro⟩

public theorem win_341003_7000200020008 : Winning 27 0x341003 0x7000200020008 :=
  nodePacked 51 2 false
    [(0xff70ffbdfdc9eee4, .force 4 8 (.fork 38 25 55)),
    (0x80004002000110, .force 60 40 (.force 63 42 (.fork 61 41 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_341003_b000200020008 : Winning 27 0x341003 0xb000200020008 :=
  nodePacked 50 2 false
    [(0xc0000c0500c00004, .force 4 8 (.force 60 40 (.force 44 28 (.force 41 61 (.fork 38 35 55))))),
    (0x3ff0f3f0ff01eff0, .force 22 23 (.force 2 34 (.fork 42 62 63)))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_226001102_2000222000202020,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_226001102_2020222000202000,
     True.intro⟩

public theorem win_3880a0_17410000 : Winning 27 0x3880a0 0x17410000 :=
  nodePacked 27 0 false
    [(0xfff7ff77a0827757, .force 51 39 (.fork 3 11 35)),
    (0x8008800000808, .force 0 10 (.force 31 23 (.fork 63 42 47)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1c11050_8e2a0000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1c11050_ae280000,
     True.intro⟩

public theorem win_3880a0_1b410000 : Winning 27 0x3880a0 0x1b410000 :=
  nodePacked 26 0 false
    [(0xffdeffdfe0867f5f, .fork 37 48 53),
    (0x21002000000000, .force 6 4 (.force 3 11 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_38a020_17410000 : Winning 27 0x38a020 0x17410000 :=
  nodePacked 27 0 false
    [(0x8000840080800401, .force 9 1 (.force 12 14 (.force 51 39 (.fork 3 6 35)))),
    (0x7fff7bff20025bde, .force 31 23 (.force 63 47 (.fork 0 10 42)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1c15040_8e2a0000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1c15040_ae280000,
     True.intro⟩

public theorem win_38a020_1b410000 : Winning 27 0x38a020 0x1b410000 :=
  nodePacked 26 0 false
    [(0xffdeffdfe0865fdf, .fork 37 48 53),
    (0x21002000000000, .force 9 1 (.force 12 14 (.force 0 10 (.force 6 3 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3c1001_9000b00000008 : Winning 27 0x3c1001 0x9000b00000008 :=
  nodePacked 34 1 false
    [(0x7770bbb0ffc3eee6, .force 4 8 (.force 38 55 (.fork 42 46 63))),
    (0x8882444000000110, .force 50 2 (.force 17 16 (.force 25 29 (.fork 22 23 28))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200c38008_b000d00000001,
     True.intro⟩

public theorem win_3c1001_9000e00000008 : Winning 27 0x3c1001 0x9000e00000008 :=
  nodePacked 32 1 false
    [(0xfff0fff0cd00eff6, .force 17 16 (.force 25 29 (.fork 22 23 28))),
    (0x32c30000, .force 4 8 (.force 36 52 (.fork 40 44 60)))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1003c1001_b000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1003c1001_d000e00000008,
     True.intro⟩

public theorem win_3c1001_b000a00000008 : Winning 27 0x3c1001 0xb000a00000008 :=
  nodePacked 50 1 false
    [(0xfff0fff0cd00eff6, .force 17 16 (.force 25 29 (.fork 22 23 28))),
    (0x132c10000, .force 34 2 (.force 4 8 (.force 38 55 (.fork 42 46 63))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206001122_2020222000202000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206001122_2022222000200000,
     True.intro⟩

public theorem win_3c1001_d000a00000008 : Winning 27 0x3c1001 0xd000a00000008 :=
  nodePacked 49 1 false
    [(0x7ff0bbf0ddc0eff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x30000, .force 22 23 (.force 28 25 (.fork 60 40 44))),
    (0x8000440022000000, .force 16 17 (.force 28 24 (.fork 60 40 44)))]
    [32, 34] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200602211_222222002000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200602211_2202222002000000,
     True.intro⟩

public theorem win_500415_1400044004004000 : Winning 27 0x500415 0x1400044004004000 :=
  nodePacked 50 1 false
    [(0x3b0a, .force 52 36 (.force 21 23 (.force 37 7 (.fork 5 15 53)))),
    (0x4000000080a0, .force 34 18 (.force 12 8 (.force 51 17 (.force 36 52 (.fork 48 24 49))))),
    (0xebfbbbbbfbaf0040, .force 15 5 (.force 3 1 (.force 11 7 (.fork 8 9 12))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2608_40d121,
     True.intro⟩

public theorem win_500415_1400044404000000 : Winning 27 0x500415 0x1400044404000000 :=
  nodePacked 46 1 false
    [(0xebfa9b9bbbaf3b0a, .force 5 15 (.fork 6 7 14)),
    (0x8060, .force 23 21 (.force 3 1 (.force 63 43 (.fork 12 8 29)))),
    (0x5202040000080, .force 14 6 (.force 15 5 (.fork 12 8 13)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2218_40d121,
     True.intro⟩

public theorem win_500415_1400444004000000 : Winning 27 0x500415 0x1400444004000000 :=
  nodePacked 34 1 false
    [(0xebfa9b9bbbaf3b0a, .force 5 15 (.fork 6 7 14)),
    (0xc060, .force 50 18 (.force 36 52 (.force 12 8 (.force 51 17 (.fork 48 24 49))))),
    (0x5202040000080, .force 14 6 (.force 15 5 (.fork 12 8 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5010c1_44002008108 : Winning 27 0x5010c1 0x44002008108 :=
  nodePacked 59 1 false
    [(0xf7cfbb9bfd0f6e06, .force 37 52 (.force 5 4 (.fork 21 23 53))),
    (0x20000000a00030, .force 60 40 (.force 28 44 (.force 24 16 (.force 52 37 (.fork 48 36 56))))),
    (0x2000000000, .force 4 5 (.force 40 60 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))]
    [34, 46, 52] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_234405000_1101000002240008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_234405000_1011000002240008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_234405000_1001400002240008,
     True.intro⟩

public theorem win_5010c1_10004002008108 : Winning 27 0x5010c1 0x10004002008108 :=
  nodePacked 42 1 false
    [(0x7feffbbffd0f6e36, .fork 21 23 63),
    (0x200000, .force 62 2 (.force 4 5 (.force 60 40 (.force 28 44 (.force 24 16 (.force 63 61 (.force 29 46 (.force 30 31 (.force 26 18 (.force 58 10 (.fork 48 36 53))))))))))),
    (0x8000000000800000, .force 2 62 (.force 10 14 (.force 26 58 (.force 30 18 (.force 4 5 (.force 60 40 (.force 28 44 (.force 31 29 (.fork 16 21 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5010c1_800004002008108 : Winning 27 0x5010c1 0x800004002008108 :=
  nodePacked 42 1 false
    [(0x77fffbbffd0f6e36, .fork 21 23 63),
    (0x8000000000a00000, .force 4 5 (.fork 52 36 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_501188_1110010001000001 : Winning 27 0x501188 0x1110010001000001 :=
  nodePacked 48 1 false
    [(0xeeeefeddbaab6676, .force 18 33 (.force 26 30 (.fork 15 11 37))),
    (0x2244048800, .force 21 23 (.force 6 9 (.force 38 54 (.fork 4 5 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501441_10007000000090 : Winning 27 0x501441 0x10007000000090 :=
  nodePacked 39 1 false
    [(0xef6ffc0fff8fe926, .force 3 9 (.fork 60 40 41)),
    (0x1080030000000208, .force 21 23 (.force 14 2 (.fork 15 5 13)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_10228200a_9000200070001,
     True.intro⟩

public theorem win_501841_4002008188 : Winning 27 0x501841 0x4002008188 :=
  nodePacked 42 1 false
    [(0x7ffffbbffd0f6636, .fork 21 23 63),
    (0x8000000000a00000, .force 2 62 (.force 10 14 (.force 26 58 (.force 41 56 (.fork 40 43 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504015_1004044004000400 : Winning 27 0x504015 0x1004044004000400 :=
  nodePacked 58 1 false
    [(0x200000002a, .force 36 52 (.force 12 8 (.force 48 24 (.force 32 16 (.force 15 13 (.force 63 53 (.force 46 29 (.force 30 62 (.force 47 31 (.force 21 23 (.fork 44 40 45))))))))))),
    (0xe3ebbb0bf9af0040, .force 52 36 (.force 12 8 (.force 15 13 (.force 3 1 (.fork 7 11 37))))),
    (0x80000800200aa80, .force 36 52 (.force 23 21 (.force 3 1 (.force 63 43 (.force 48 53 (.fork 12 8 24)))))),
    (0x10001000001100, .force 23 21 (.force 3 1 (.force 63 43 (.force 48 53 (.force 18 33 (.force 16 32 (.force 28 24 (.fork 19 17 25))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a4228_40b501,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a4228_40b411,
     True.intro⟩

end TicTacToe.Qubic
