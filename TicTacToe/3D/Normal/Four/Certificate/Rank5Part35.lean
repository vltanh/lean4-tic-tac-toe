module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_202200009_201024000000002 : Winning 28 0x202200009 0x201024000000002 :=
  nodePacked 35 2 false
    [(0xfdf6fdb0ddddfff4, .force 17 29 (.fork 34 32 51)),
    (0x520020000, .force 19 51 (.force 22 28 (.force 23 20 (.fork 63 42 43)))),
    (0x8000000000000, .force 29 17 (.force 63 42 (.force 43 23 (.force 47 39 (.force 15 31 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 12 9 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202400009_20005040800 : Winning 28 0x202400009 0x20005040800 :=
  nodePacked 56 1 false
    [(0x6, .force 19 28 (.force 51 35 (.force 34 17 (.force 38 12 (.force 42 46 (.force 59 8 (.fork 63 21 55))))))),
    (0xfef1fdf1e8a0f7f0, .force 19 28 (.force 1 2 (.force 17 49 (.fork 51 34 35)))),
    (0x6000410130000, .force 2 1 (.force 42 62 (.force 8 59 (.force 12 4 (.force 6 9 (.fork 38 51 54)))))),
    (0x8000800080000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202400009_2000c040800 : Winning 28 0x202400009 0x2000c040800 :=
  nodePacked 56 1 false
    [(0x6000400020006, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.force 60 57 (.force 52 48 (.force 20 40 (.force 21 23 (.fork 55 4 53))))))))),
    (0xf6f1f5f1e1b1f7f0, .force 1 2 (.force 17 49 (.force 19 28 (.fork 51 34 35)))),
    (0x8000810080000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2000419400_8ca00020,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2000419400_84a80020,
     True.intro⟩

public theorem win_202400009_100020005040000 : Winning 28 0x202400009 0x100020005040000 :=
  nodePacked 11 1 false
    [(0x2000000020006, .force 15 7 (.force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfef1fcf1e8a0f6f0, .force 1 2 (.force 17 49 (.force 19 28 (.fork 51 34 35)))),
    (0xc000c10190000, .force 7 15 (.force 37 52 (.force 49 13 (.fork 1 2 17))))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202400809_100020005040100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202400809_100030005040000,
     True.intro⟩

public theorem win_202400009_10002000c040000 : Winning 28 0x202400009 0x10002000c040000 :=
  nodePacked 11 1 false
    [(0x80060c0420b20006, .force 15 7 (.force 10 5 (.force 9 8 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))),
    (0x7ef9f1f9d109f7f0, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202400009_200020004040800 : Winning 28 0x202400009 0x200020004040800 :=
  nodePacked 56 1 false
    [(0x6, .force 19 28 (.force 51 35 (.force 34 17 (.force 38 12 (.force 42 46 (.force 59 8 (.fork 63 21 55))))))),
    (0xfcf1edb1e9b1f7f0, .force 19 28 (.force 51 35 (.force 17 34 (.fork 1 2 49)))),
    (0x6000400020000, .force 2 1 (.force 42 62 (.force 8 59 (.force 40 24 (.force 21 63 (.fork 20 23 60)))))),
    (0x8104810080000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202400009_300020004040000 : Winning 28 0x202400009 0x300020004040000 :=
  nodePacked 11 1 false
    [(0x6000400020006, .force 15 7 (.force 10 5 (.force 9 8 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))),
    (0xd0d1fdf1e9b1f7f0, .force 1 2 (.force 17 49 (.force 19 28 (.fork 51 34 35)))),
    (0x2028000810080000, .force 1 2 (.force 7 15 (.force 37 52 (.fork 49 13 17))))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202400809_700020004040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202400809_b00020004040000,
     True.intro⟩

public theorem win_20240000a_4004220010 : Winning 28 0x20240000a 0x4004220010 :=
  nodePacked 55 0 false
    [(0xed79dd9d399c1dc5, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0x120222204000a220, .force 0 2 (.force 19 28 (.force 35 51 (.force 48 18 (.fork 32 16 34)))))]
    [14, 16, 31, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208040020a_4004004210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208040020a_4004210030,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208040020a_80004004210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208040020a_4004214020,
     True.intro⟩

public theorem win_20240000a_4004224000 : Winning 28 0x20240000a 0x4004224000 :=
  nodePacked 50 0 false
    [(0x8009040400040005, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0x7f72fbb97998bfe0, .force 2 0 (.fork 18 34 48))]
    [4, 16, 31, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420a_4004004210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420a_4004004200030,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420a_84004004200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420a_4004084200020,
     True.intro⟩

public theorem win_20240000a_4004230000 : Winning 28 0x20240000a 0x4004230000 :=
  nodePacked 31 0 false
    [(0xed79cd9d28840dc5, .force 19 28 (.force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57))))),
    (0x120222200000a220, .force 2 0 (.force 19 28 (.force 23 27 (.force 42 62 (.force 59 8 (.force 63 43 (.fork 51 35 55))))))),
    (0x100051181000, .force 18 48 (.force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))))]
    [4, 14, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000a_4004230010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000a_4004234000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000a_4004004230000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000a_80004004230000,
     True.intro⟩

public theorem win_20240000a_4084220000 : Winning 28 0x20240000a 0x4084220000 :=
  nodePacked 16 0 false
    [(0x1000100040005, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0xff7affbc7998bfe0, .force 0 2 (.fork 48 18 32))]
    [4, 14, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000a_4084220010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000a_4084224000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000a_4004084220000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000a_80004084220000,
     True.intro⟩

public theorem win_20240000a_4004004220000 : Winning 28 0x20240000a 0x4004004220000 :=
  nodePacked 14 0 false
    [(0xed31dd9d799c9dc5, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0x2202000002020, .force 41 60 (.force 9 57 (.force 6 12 (.fork 2 0 10)))),
    (0x248000000000200, .force 41 60 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 13 12 49))))),
    (0x20000000000, .force 2 0 (.force 42 62 (.force 6 10 (.force 8 59 (.force 12 9 (.force 48 18 (.force 24 36 (.force 56 40 (.force 60 52 (.fork 28 19 44)))))))))),
    (0x1000000000000000, .force 2 0 (.force 6 10 (.force 9 12 (.force 5 13 (.force 41 57 (.force 37 45 (.fork 7 4 52)))))))]
    [4, 16, 31, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240400a_4004004220010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240400a_4004004230000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240400a_4004084220000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240400a_84004004220000,
     True.intro⟩

public theorem win_20240000a_80004004220000 : Winning 28 0x20240000a 0x80004004220000 :=
  nodePacked 4 0 false
    [(0xed79dd9d399c1dc5, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0x120222204000a220, .force 0 2 (.force 19 28 (.force 35 51 (.force 48 18 (.fork 32 16 34)))))]
    [14, 16, 31, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240001a_80004004224000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240001a_80004004230000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240001a_80004084220000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240001a_84004004220000,
     True.intro⟩

public theorem win_20240000c_222020002000 : Winning 28 0x20240000c 0x222020002000 :=
  nodePacked 61 0 false
    [(0x2000000030003, .force 19 28 (.force 35 51 (.force 34 32 (.fork 18 48 50)))),
    (0xdffcdddd0db0dff0, .force 19 28 (.force 1 0 (.force 17 49 (.fork 18 16 48)))),
    (0x10000d00c0000, .force 42 62 (.force 8 59 (.force 0 1 (.force 12 4 (.force 38 51 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240000c_2000000022022 : Winning 28 0x20240000c 0x2000000022022 :=
  nodePacked 9 0 false
    [(0xedfdfdfdfdbdddd1, .fork 41 57 60),
    (0x1200020000000000, .force 19 28 (.force 51 35 (.fork 12 6 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240000c_2000000022202 : Winning 28 0x20240000c 0x2000000022202 :=
  nodePacked 5 0 false
    [(0xfff0fff0edb1ddd1, .force 19 28 (.force 35 51 (.force 34 32 (.fork 18 48 50)))),
    (0xd000d100c0000, .force 41 60 (.force 37 45 (.force 21 53 (.force 23 20 (.force 42 62 (.fork 43 40 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240000c_2000222000002000 : Winning 28 0x20240000c 0x2000222000002000 :=
  nodePacked 29 0 false
    [(0xdffedddd09935ff1, .force 18 48 (.force 28 19 (.fork 30 26 31))),
    (0x10000d40c8002, .force 21 17 (.force 23 20 (.force 42 62 (.fork 63 0 43)))),
    (0x200000, .force 1 0 (.force 18 48 (.force 19 28 (.fork 17 16 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202410001_222004000800 : Winning 28 0x202410001 0x222004000800 :=
  nodePacked 56 1 false
    [(0xfefedddce9b077f6, .force 19 28 (.force 18 17 (.fork 48 3 32))),
    (0x100e8008, .force 48 32 (.force 60 52 (.force 40 20 (.force 8 24 (.force 42 59 (.force 63 21 (.fork 62 2 61))))))),
    (0x100000000, .force 19 28 (.force 17 18 (.force 51 34 (.force 1 49 (.fork 3 2 35)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2000411410_400040084200001,
     True.intro⟩

public theorem win_202410001_1222004000000 : Winning 28 0x202410001 0x1222004000000 :=
  nodePacked 15 1 false
    [(0xe000c0004000e, .force 28 19 (.force 20 24 (.force 21 23 (.force 29 17 (.force 31 30 (.fork 63 42 47)))))),
    (0xfef0ddd1e9b077f0, .force 19 28 (.force 17 18 (.force 1 49 (.force 3 2 (.fork 51 34 35))))),
    (0x20000, .force 28 19 (.force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 42 59 (.fork 21 23 63)))))))]
    [11, 19, 28, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418001_1222004000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418001_1222004080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418001_1222014000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418001_101222004000000,
     True.intro⟩

public theorem win_202410001_100222004000000 : Winning 28 0x202410001 0x100222004000000 :=
  nodePacked 11 1 false
    [(0xfefedddce9b077f6, .force 19 28 (.force 18 17 (.fork 48 3 32))),
    (0x100040008, .force 28 19 (.force 20 24 (.force 21 23 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 60 40 44))))))),
    (0x100a8000, .force 48 32 (.force 3 18 (.force 2 1 (.force 42 62 (.force 8 59 (.force 9 10 (.fork 12 4 6)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202410801_101222004000000,
     True.intro⟩

public theorem win_202501000_1000222000008000 : Winning 28 0x202501000 0x1000222000008000 :=
  nodePacked 30 0 false
    [(0xefffdddda0a06fff, .force 26 18 (.force 28 19 (.fork 24 16 27))),
    (0x9050000, .force 21 23 (.force 29 17 (.fork 28 19 31))),
    (0x100a0000, .force 21 23 (.force 26 18 (.force 38 51 (.force 4 55 (.force 36 52 (.fork 24 27 48))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242501000_1000222004008000,
     True.intro⟩

public theorem win_202501000_1000222040000000 : Winning 28 0x202501000 0x1000222040000000 :=
  nodePacked 15 0 false
    [(0xeff7cd05a0a06fff, .force 28 19 (.force 24 16 (.force 51 38 (.fork 27 26 39)))),
    (0x150b0000, .force 13 14 (.force 21 23 (.force 38 51 (.force 4 55 (.force 0 8 (.force 5 10 (.fork 6 7 54))))))),
    (0x810d808040000, .force 28 19 (.force 16 24 (.force 21 23 (.force 31 26 (.force 29 17 (.fork 63 46 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600002_222000020001 : Winning 28 0x202600002 0x222000020001 :=
  nodePacked 51 2 false
    [(0x6f764c1d00040a4c, .force 38 12 (.force 19 28 (.force 23 20 (.force 27 31 (.force 39 15 (.fork 55 4 7)))))),
    (0x81000004007530, .force 19 28 (.force 23 20 (.force 27 31 (.force 15 39 (.force 3 35 (.force 11 7 (.fork 43 59 63))))))),
    (0x80008180e9918080, .force 19 28 (.force 3 35 (.force 48 18 (.force 38 12 (.force 54 6 (.force 60 57 (.force 52 56 (.fork 55 4 53)))))))),
    (0x10080000, .force 20 23 (.force 38 12 (.force 4 55 (.force 52 36 (.force 54 6 (.force 60 57 (.force 48 56 (.force 50 49 (.force 26 14 (.fork 18 3 30)))))))))),
    (0x104000000000, .force 19 28 (.force 23 20 (.force 27 31 (.force 39 15 (.force 55 7 (.force 63 59 (.fork 3 35 43)))))))]
    [60] (by decide +kernel)
    ⟨moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000708202_1200020002800021),
     True.intro⟩

public theorem win_202600004_7000000040008 : Winning 28 0x202600004 0x7000000040008 :=
  nodePacked 51 0 false
    [(0x4440040000000001, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x3330fbfdfd9bfef2, .force 42 62 (.force 59 8 (.fork 63 0 55))),
    (0x8880000000000100, .force 17 29 (.force 34 0 (.force 42 62 (.fork 38 12 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600004_d000000040008 : Winning 28 0x202600004 0xd000000040008 :=
  nodePacked 49 0 false
    [(0xfff0fffdcd91fff1, .force 19 28 (.fork 17 1 29)),
    (0x30020002, .force 37 13 (.force 5 53 (.force 7 52 (.force 4 6 (.force 42 62 (.force 8 59 (.fork 0 12 63)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000602204_d0c8,
     True.intro⟩

public theorem win_202610000_d90000000 : Winning 28 0x202610000 0xd90000000 :=
  nodePacked 37 0 false
    [(0x200a220000022001, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0xdff5ddd04d9cdffe, .force 29 17 (.force 13 49 (.fork 45 41 61)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002600042_2022000000004404,
     True.intro⟩

public theorem win_202610000_222004000800 : Winning 28 0x202610000 0x222004000800 :=
  nodePacked 56 0 false
    [(0xfefeddddc99077ff, .force 19 28 (.fork 17 18 29)),
    (0x200e0000, .force 20 23 (.force 24 28 (.force 8 40 (.force 42 59 (.force 0 63 (.force 12 4 (.fork 48 32 36))))))),
    (0x10000000, .force 17 29 (.force 49 1 (.force 18 19 (.force 48 3 (.force 0 32 (.fork 51 34 50))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280080_1010222000400000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280080_10222000400008,
     True.intro⟩

public theorem win_202610000_222004008000 : Winning 28 0x202610000 0x222004008000 :=
  nodePacked 48 0 false
    [(0xeefedddda80677ff, .force 20 23 (.fork 28 19 24)),
    (0x11980000, .force 3 18 (.force 0 32 (.force 42 63 (.fork 2 1 62))))]
    [11, 30, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280008_1010222000400000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280008_1000222040400000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280008_1000222000400080,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280008_1000222000408000,
     True.intro⟩

public theorem win_202610000_222004080000 : Winning 28 0x202610000 0x222004080000 :=
  nodePacked 48 0 false
    [(0x8000040100040009, .force 17 29 (.force 49 1 (.force 51 50 (.force 20 23 (.force 24 28 (.fork 12 36 38)))))),
    (0x4000000000000006, .force 23 20 (.force 3 18 (.force 0 32 (.fork 63 42 43)))),
    (0x3efed9dcf992f7f0, .force 3 18 (.force 0 32 (.force 42 63 (.fork 2 1 62))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280008_10222000410000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_206280008_222000410080,
     True.intro⟩

public theorem win_202610000_1222004000000 : Winning 28 0x202610000 0x1222004000000 :=
  nodePacked 15 0 false
    [(0xfefedddde80677ff, .force 20 23 (.fork 28 19 24)),
    (0x80000, .force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 63 47 (.force 42 0 (.force 59 8 (.force 51 55 (.fork 12 38 46))))))))),
    (0x1900000, .force 19 28 (.fork 17 18 29)),
    (0x10000000, .force 17 29 (.force 1 49 (.force 19 18 (.force 23 20 (.force 31 27 (.force 63 47 (.force 3 43 (.fork 0 2 42))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618000_1222004000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618000_101222004000000,
     True.intro⟩

public theorem win_202610000_2000010028002 : Winning 28 0x202610000 0x2000010028002 :=
  nodePacked 3 0 false
    [(0xfff0fffd29987ff5, .force 18 48 (.fork 26 30 31)),
    (0xd0000c4040000, .force 23 20 (.force 60 41 (.force 63 43 (.force 62 61 (.fork 42 0 2)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202610000_100222004000000 : Winning 28 0x202610000 0x100222004000000 :=
  nodePacked 11 0 false
    [(0xfefedddde80677ff, .force 20 23 (.fork 28 19 24)),
    (0x11900000, .force 17 29 (.force 18 19 (.force 48 3 (.force 0 32 (.force 49 1 (.fork 51 34 50))))))]
    [15, 19, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202610800_100222004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202610800_100222004080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202610800_101222004000000,
     True.intro⟩

public theorem win_202680000_3000010040008 : Winning 28 0x202680000 0x3000010040008 :=
  nodePacked 51 0 false
    [(0x101, .force 23 20 (.force 27 31 (.force 39 15 (.force 38 12 (.fork 55 4 7))))),
    (0x7774bbb9cd91eef6, .force 29 17 (.force 12 38 (.force 63 46 (.force 59 55 (.fork 42 0 8))))),
    (0x1000, .force 17 29 (.force 23 20 (.force 0 34 (.force 63 42 (.force 55 59 (.force 39 7 (.fork 27 15 31))))))),
    (0x8800440420020000, .force 23 20 (.force 38 12 (.force 55 4 (.force 39 7 (.fork 27 15 31))))),
    (0x80004000000000, .force 17 29 (.force 20 23 (.force 0 34 (.force 60 40 (.force 57 54 (.force 41 9 (.force 61 1 (.fork 63 42 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203401000_222040008000 : Winning 28 0x203401000 0x222040008000 :=
  nodePacked 60 0 false
    [(0xeffecddda8b76fff, .fork 28 19 44),
    (0x100014080000, .force 48 36 (.force 3 18 (.force 6 9 (.fork 38 51 54)))),
    (0x1000000000000, .force 26 27 (.fork 28 19 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_203401000_1000222000008000 : Winning 28 0x203401000 0x1000222000008000 :=
  nodePacked 30 0 false
    [(0xefffddddb0bb6fff, .fork 26 18 27),
    (0x40000, .force 28 19 (.force 16 20 (.force 31 29 (.fork 26 21 27)))),
    (0xc000000, .force 48 36 (.force 3 18 (.force 6 9 (.fork 38 51 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203401000_1000222040000000 : Winning 28 0x203401000 0x1000222040000000 :=
  nodePacked 15 0 false
    [(0xeef7dd1db0bf67ff, .force 27 26 (.fork 51 38 39)),
    (0x10000800c000800, .force 38 51 (.force 48 36 (.force 3 18 (.fork 6 9 54)))),
    (0x8004000000000, .force 13 14 (.force 28 19 (.force 20 16 (.force 21 23 (.force 17 29 (.force 1 49 (.force 9 5 (.force 3 6 (.fork 48 18 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204000029_2000640080 : Winning 28 0x204000029 0x2000640080 :=
  nodePacked 52 1 false
    [(0x2000002003b10, .force 2 1 (.force 10 15 (.force 42 58 (.force 14 6 (.force 38 50 (.force 34 46 (.force 35 32 (.fork 51 17 19)))))))),
    (0x4040, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 10 15 (.force 56 60 (.force 11 41 (.fork 9 8 13))))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 17 49 (.force 25 59 (.fork 51 34 38))))))))),
    (0xbfe9fbd9f90b0000, .force 1 2 (.force 10 15 (.force 9 13 (.force 8 11 (.fork 12 4 6))))),
    (0x4004000400000000, .force 2 1 (.force 10 15 (.force 42 58 (.force 6 14 (.force 12 9 (.force 8 4 (.force 25 59 (.force 24 27 (.force 48 36 (.fork 56 40 60))))))))))]
    [1, 2, 10, 20, 23, 42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080040409_4610024,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_7081001401_1008006210030)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080040409_204610020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080040409_4e10020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080040409_4710020,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_208004040b_20004610024),
     True.intro⟩

public theorem win_204000029_2000640400 : Winning 28 0x204000029 0x2000640400 :=
  nodePacked 51 1 false
    [(0x6000000000006, .force 35 19 (.fork 34 17 32)),
    (0xffe1ffd9fb09fb50, .force 17 34 (.fork 1 2 49))]
    [7, 17, 20, 23, 34, 52] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204001029_62100040400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204001029_62000040600,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204001029_e2000040400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204001029_72000040400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204001029_62000040440,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_204001029_862000040400,
     True.intro⟩

public theorem win_204000029_2000740000 : Winning 28 0x204000029 0x2000740000 :=
  nodePacked 23 1 false
    [(0x2000020000005356, .force 63 43 (.force 15 10 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0x400, .force 1 2 (.force 63 43 (.force 9 13 (.force 6 12 (.force 7 4 (.force 55 39 (.force 51 59 (.fork 17 34 49)))))))),
    (0xdfeffdddfb0b2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 17 49 (.force 25 59 (.fork 51 34 38)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204800029_2000740080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204800029_10002000740000,
     True.intro⟩

public theorem win_204000029_2000e40000 : Winning 28 0x204000029 0x2000e40000 :=
  nodePacked 20 1 false
    [(0x2206, .force 10 15 (.force 40 60 (.force 42 58 (.force 41 43 (.force 56 11 (.force 24 8 (.force 16 28 (.force 32 48 (.force 44 36 (.fork 35 34 38)))))))))),
    (0x80004000001050, .force 10 15 (.force 40 60 (.force 42 58 (.force 41 43 (.force 11 56 (.force 9 8 (.fork 1 2 13))))))),
    (0x8d00, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 40 60 (.force 36 44 (.force 12 24 (.fork 9 6 13))))))))),
    (0xff6fff9dfb0b4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204100029_2000e40080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204100029_10002000e40000,
     True.intro⟩

public theorem win_204000029_862000000400 : Winning 28 0x204000029 0x862000000400 :=
  nodePacked 32 1 false
    [(0xfffe70dcfbfafbd6, .fork 48 16 18),
    (0x1000000050000, .force 34 35 (.force 17 51 (.fork 1 2 49)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2040000a9_10002000e40000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2040000a9_10002000740000,
     True.intro⟩

public theorem win_204001009_2080440080 : Winning 28 0x204001009 0x2080440080 :=
  nodePacked 52 1 false
    [(0x400604000000ee26, .force 4 8 (.force 36 20 (.force 24 48 (.force 25 27 (.force 51 38 (.force 34 17 (.fork 35 19 32))))))),
    (0x40004000080150, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 60 56 (.fork 40 20 44)))))))),
    (0x400030000, .force 8 4 (.force 2 1 (.force 6 9 (.force 10 14 (.force 42 58 (.force 25 59 (.force 24 27 (.force 48 36 (.fork 56 40 60))))))))),
    (0xbfa9fb997bb00000, .force 8 4 (.force 1 2 (.force 49 17 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001009_10002080440000 : Winning 28 0x204001009 0x10002080440000 :=
  nodePacked 7 1 false
    [(0xffefffdd7bbbec06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 11 15 (.force 17 49 (.force 41 56 (.force 21 61 (.force 25 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_70440000 : Winning 28 0x204008009 0x70440000 :=
  nodePacked 31 1 false
    [(0x7fff7bfd09927ff6, .force 63 47 (.fork 21 16 42)),
    (0x8000840000210000, .force 11 7 (.force 37 48 (.fork 41 45 56)))]
    [19, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284008009_704c0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284008009_72440000,
     True.intro⟩

public theorem win_204008009_e0440000 : Winning 28 0x204008009 0xe0440000 :=
  nodePacked 28 1 false
    [(0xfefedddd0bbb7776, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x880, .force 37 48 (.force 41 45 (.force 5 10 (.force 21 53 (.fork 1 2 61))))),
    (0x101222000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_100740000 : Winning 28 0x204008009 0x100740000 :=
  nodePacked 23 1 false
    [(0xfefedddcfb0b7776, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x100200000000880, .force 10 5 (.force 58 42 (.force 63 43 (.fork 48 37 53)))),
    (0x1022000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_100e40000 : Winning 28 0x204008009 0x100e40000 :=
  nodePacked 20 1 false
    [(0xeffeccccbb0b7ff6, .force 37 48 (.force 60 40 (.fork 45 30 41))),
    (0x1001333040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_401440004 : Winning 28 0x204008009 0x401440004 :=
  nodePacked 50 1 false
    [(0xbefad9c9fabb6772, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x100221000001880, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.fork 48 32 37))))),
    (0x1002000000000, .force 5 10 (.force 14 38 (.force 12 13 (.force 6 9 (.fork 4 7 8)))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008618000_8000000080884008,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008618000_8000080080884000,
     True.intro⟩

public theorem win_204008009_800740000 : Winning 28 0x204008009 0x800740000 :=
  nodePacked 23 1 false
    [(0xfefeddd5fb0b7776, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x100200000000880, .force 10 5 (.force 58 42 (.force 63 43 (.fork 48 37 53)))),
    (0x1022000000000, .force 7 11 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_800e40000 : Winning 28 0x204008009 0x800e40000 :=
  nodePacked 20 1 false
    [(0xeffedcd5bb0b7ff6, .force 37 48 (.force 60 40 (.fork 45 30 41))),
    (0x1001232040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_2001440400 : Winning 28 0x204008009 0x2001440400 :=
  nodePacked 63 1 false
    [(0x7fef7bdc7a9a7b76, .force 31 47 (.fork 21 16 42)),
    (0x10040100210000, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x800080000000, .force 7 11 (.force 1 2 (.force 17 49 (.force 23 43 (.force 39 55 (.fork 51 27 34))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002218000_8021000080002800,
     True.intro⟩

public theorem win_204008009_2020440400 : Winning 28 0x204008009 0x2020440400 :=
  nodePacked 51 1 false
    [(0x16000400020006, .force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0xffe1ffd9dbb97b70, .force 17 34 (.fork 1 2 49))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002618000_8021000880002000,
     True.intro⟩

public theorem win_204008009_4100440040 : Winning 28 0x204008009 0x4100440040 :=
  nodePacked 54 1 false
    [(0xfebedd9cfbbb7736, .force 37 48 (.force 41 45 (.fork 11 7 56))),
    (0x100220000000880, .force 5 10 (.force 37 48 (.force 21 53 (.force 63 42 (.fork 31 16 47))))),
    (0x2000000000, .force 10 5 (.force 42 58 (.force 1 2 (.force 21 63 (.force 41 61 (.fork 11 7 56)))))),
    (0x1000000000000, .force 1 2 (.force 11 7 (.force 41 56 (.force 21 61 (.force 31 16 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_20000070800 : Winning 28 0x204008009 0x20000070800 :=
  nodePacked 19 1 false
    [(0x7bde79dc7bd073d6, .force 10 5 (.force 37 48 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0x8420840180200420, .force 51 35 (.force 39 27 (.force 37 48 (.force 38 36 (.force 14 50 (.fork 12 13 25)))))),
    (0x1002000000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 38 50 (.force 51 35 (.fork 12 13 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_200000e0800 : Winning 28 0x204008009 0x200000e0800 :=
  nodePacked 16 1 false
    [(0xfffefddcfbf077f6, .fork 48 32 37),
    (0x1002100000000, .force 10 5 (.force 42 58 (.fork 21 31 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_20400040804 : Winning 28 0x204008009 0x20400040804 :=
  nodePacked 50 1 false
    [(0x7bfaf9d87bda73d2, .force 10 5 (.force 42 58 (.force 48 37 (.force 21 63 (.fork 16 31 32))))),
    (0x8400040180210420, .force 48 37 (.force 51 49 (.force 27 39 (.force 25 24 (.fork 38 12 14))))),
    (0x2000000000, .force 10 5 (.force 42 58 (.force 38 14 (.force 21 63 (.force 16 31 (.force 4 55 (.force 12 8 (.force 51 25 (.fork 48 32 49))))))))),
    (0x1000000000000, .force 10 5 (.force 42 58 (.force 63 21 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 14 (.fork 37 32 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_24800040800 : Winning 28 0x204008009 0x24800040800 :=
  nodePacked 44 1 false
    [(0x7bdee9947bda73d6, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 1 2 (.force 48 37 (.force 16 32 (.force 21 31 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39)))))))),
    (0x2000010000, .force 1 2 (.force 10 5 (.force 17 49 (.force 42 58 (.force 21 63 (.force 25 29 (.force 27 24 (.fork 51 34 39)))))))),
    (0x8420040180200000, .force 1 2 (.force 5 10 (.force 37 48 (.force 49 17 (.fork 13 9 25))))),
    (0x1000000000000, .force 2 1 (.force 10 5 (.force 42 58 (.force 62 22 (.force 63 21 (.force 61 60 (.force 47 31 (.force 46 45 (.fork 14 6 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_40001440004 : Winning 28 0x204008009 0x40001440004 :=
  nodePacked 62 1 false
    [(0xbeead8d9fabb7672, .force 11 7 (.force 41 56 (.fork 37 45 48))),
    (0x10000000980, .force 5 10 (.force 37 48 (.force 41 45 (.force 21 53 (.force 61 1 (.force 63 60 (.fork 31 16 47))))))),
    (0x110020000000000, .force 7 11 (.force 48 37 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))))),
    (0x200000000000, .force 11 7 (.force 41 56 (.force 37 48 (.force 5 10 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))))),
    (0x1000000000000, .force 11 7 (.force 41 56 (.force 37 45 (.force 5 10 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25))))))))]
    [34, 37, 50] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_14000681000_1000000010112001,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_14000681000_1008000010102001,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_14000681000_1000000011102001,
     True.intro⟩

public theorem win_204008009_124000040800 : Winning 28 0x204008009 0x124000040800 :=
  nodePacked 35 1 false
    [(0xfff7edb0fbf077f6, .force 51 19 (.fork 34 17 32)),
    (0x80005000b0000, .force 10 5 (.force 42 58 (.force 63 21 (.force 43 23 (.fork 47 31 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_1000000740000 : Winning 28 0x204008009 0x1000000740000 :=
  nodePacked 23 1 false
    [(0x73c6f75573037776, .force 43 63 (.force 11 7 (.force 27 59 (.force 51 39 (.fork 19 31 35))))),
    (0x880, .force 1 2 (.force 17 49 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 51 34 39)))))),
    (0x8c3808a888080000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_1000000d40000 : Winning 28 0x204008009 0x1000000d40000 :=
  nodePacked 21 1 false
    [(0x7bfefbfdfb0b7bd6, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 11 7 (.force 41 56 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_1000000e40000 : Winning 28 0x204008009 0x1000000e40000 :=
  nodePacked 20 1 false
    [(0xee6edc5dbb0b7776, .force 11 7 (.force 60 40 (.force 45 30 (.fork 41 37 56)))),
    (0x880, .force 1 2 (.force 5 10 (.force 49 17 (.force 60 40 (.force 45 30 (.force 37 41 (.fork 13 9 25))))))),
    (0x119023a040000000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008009_1020000020802 : Winning 28 0x204008009 0x1020000020802 :=
  nodePacked 21 2 false
    [(0x7bdef9fdfbdd73d4, .force 42 63 (.fork 10 5 58)),
    (0x420000000000420, .force 31 16 (.fork 63 42 47))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204208009_1060000020802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204208009_8001020000020802,
     True.intro⟩

public theorem win_204008009_1020000020820 : Winning 28 0x204008009 0x1020000020820 :=
  nodePacked 51 1 false
    [(0x7f76613573547756, .force 27 39 (.force 19 35 (.force 31 23 (.force 21 16 (.fork 63 42 47))))),
    (0x8080040000200080, .force 27 39 (.force 25 24 (.force 1 2 (.force 19 35 (.force 22 28 (.force 30 18 (.force 60 45 (.force 54 57 (.fork 38 6 12))))))))),
    (0x880080890000, .force 27 39 (.force 25 24 (.force 12 38 (.force 8 4 (.force 42 59 (.force 10 58 (.force 14 13 (.fork 2 1 6)))))))),
    (0x8008000000, .force 35 19 (.force 34 32 (.force 2 1 (.force 18 50 (.force 22 30 (.force 42 62 (.force 58 10 (.force 21 63 (.force 31 16 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 46))))))))))))),
    (0x104000000000, .force 35 19 (.force 34 32 (.force 2 1 (.force 18 50 (.force 39 27 (.force 43 47 (.force 22 30 (.force 42 62 (.fork 63 21 23)))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002618000_2000004180021,
     True.intro⟩

end TicTacToe.Qubic
