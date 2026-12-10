module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_601809_80002202000000a0 : Winning 27 0x601809 0x80002202000000a0 :=
  nodePacked 37 1 false
    [(0x7f6fdd0dff0fe646, .force 4 8 (.force 20 23 (.force 36 52 (.fork 38 39 55)))),
    (0x10001000900110, .force 6 9 (.force 38 54 (.force 25 51 (.force 13 49 (.force 14 15 (.fork 2 1 10)))))),
    (0x8000c000000000, .force 4 8 (.force 2 1 (.force 42 62 (.force 32 47 (.force 48 16 (.force 36 24 (.fork 20 23 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601809_8000820000008102 : Winning 27 0x601809 0x8000820000008102 :=
  nodePacked 31 2 false
    [(0x7ffe7dce6a0e66f4, .force 16 26 (.force 20 23 (.force 24 28 (.fork 48 32 36)))),
    (0x1003105910000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 29 17 30))))),
    (0x10000000, .force 6 9 (.force 23 20 (.force 38 54 (.force 19 27 (.fork 51 25 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601821_74c : Winning 27 0x601821 0x74c :=
  nodePacked 14 1 false
    [(0x7bde7bdefb9e0092, .force 15 13 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x2000200000a000, .force 20 23 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 40 61))))),
    (0x8401840104010000, .force 13 15 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601821_4748 : Winning 27 0x601821 0x4748 :=
  nodePacked 2 1 false
    [(0x3ffffbffff9fa092, .fork 42 62 63),
    (0x4000040000000000, .force 37 53 (.force 52 7 (.force 20 23 (.force 36 4 (.force 48 24 (.fork 60 40 56)))))),
    (0x8000000000000000, .force 37 53 (.force 42 62 (.force 32 47 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 23 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601821_8000000000000748 : Winning 27 0x601821 0x8000000000000748 :=
  nodePacked 26 1 false
    [(0x7fde77de7b1e2092, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21082000008000, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x800180010000, .force 56 41 (.force 37 53 (.force 52 7 (.fork 48 15 60))))]
    [2, 14, 23] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1689008_200d4110000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1689008_200b4110000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1689008_20094110800,
     True.intro⟩

public theorem win_602019_10d044 : Winning 27 0x602019 0x10d044 :=
  nodePacked 10 1 false
    [(0x2bde1bfc1b8a0ba2, .force 42 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))),
    (0x401c401a4050000, .force 41 60 (.force 1 61 (.force 5 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x5020200240000000, .force 55 38 (.force 63 42 (.force 23 43 (.force 7 39 (.force 37 52 (.force 25 49 (.force 17 29 (.fork 51 34 59))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602419_800000000010d044,
     True.intro⟩

public theorem win_602049_8722 : Winning 27 0x602049 0x8722 :=
  nodePacked 11 2 false
    [(0xeffffcffff0f5094, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 19 35 (.fork 25 12 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602049_8e22 : Winning 27 0x602049 0x8e22 :=
  nodePacked 8 2 false
    [(0x7ffff3ffff0f5094, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 4 12 (.fork 38 54 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_602049_20002008222 : Winning 27 0x602049 0x20002008222 :=
  nodePacked 57 2 false
    [(0x7dfff1fffd0f5d94, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 38 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 50 18 (.fork 14 10 26)))))),
    (0x80000c0000000000, .force 20 23 (.force 54 38 (.fork 60 40 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_602049_200020000008222 : Winning 27 0x602049 0x200020000008222 :=
  nodePacked 25 2 false
    [(0x7dfff1fffd0f5d94, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 17 29 (.force 51 34 (.fork 38 12 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60208c_d441 : Winning 27 0x60208c 0xd441 :=
  nodePacked 5 1 false
    [(0xffcfffdfff9f0a02, .fork 37 52 53),
    (0x30002000000000, .force 1 9 (.fork 41 60 61))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6020ac_d451,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6020ac_d541,
     True.intro⟩

public theorem win_602148_e23 : Winning 27 0x602148 0xe23 :=
  nodePacked 15 2 false
    [(0xedb7edb7fd970094, .force 12 14 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x40004000005000, .force 23 20 (.force 60 41 (.force 45 30 (.force 61 29 (.fork 63 43 62))))),
    (0x1208120802080000, .force 14 12 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602148_8e22 : Winning 27 0x602148 0x8e22 :=
  nodePacked 0 2 false
    [(0x7ffff3ffff0f5094, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 4 12 (.fork 38 54 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_602848_8722 : Winning 27 0x602848 0x8722 :=
  nodePacked 0 2 false
    [(0xeffffcffff0f5094, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 19 35 (.fork 25 12 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_603009_20012004202 : Winning 27 0x603009 0x20012004202 :=
  nodePacked 57 2 false
    [(0x7dfff1ffec0e8df4, .force 23 20 (.fork 63 42 43)),
    (0x80001910000, .force 4 8 (.force 38 55 (.force 54 6 (.force 51 60 (.force 42 63 (.fork 34 17 46)))))),
    (0x8000040000000000, .force 20 23 (.force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.force 16 32 (.force 26 31 (.fork 18 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_603009_20012008204 : Winning 27 0x603009 0x20012008204 :=
  nodePacked 57 1 false
    [(0x7dfff1ffec0e4df2, .force 23 20 (.fork 63 42 43)),
    (0x80001910000, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 54 6 60)))))),
    (0x8000040000000000, .force 20 23 (.force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.force 16 32 (.force 18 33 (.fork 26 30 31))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605005_80004004000070 : Winning 27 0x605005 0x80004004000070 :=
  nodePacked 7 1 false
    [(0x3f7ffbbffb9faf0a, .fork 42 62 63),
    (0xc000040000000000, .force 3 1 (.fork 15 11 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_605005_800040040000d0 : Winning 27 0x605005 0x800040040000d0 :=
  nodePacked 5 1 false
    [(0xff7fff3ffb1f0b0a, .fork 15 10 13),
    (0x800000a400, .force 23 20 (.fork 42 62 63))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605025_800040048000d0,
     True.intro⟩

public theorem win_605009_44400008014 : Winning 27 0x605009 0x44400008014 :=
  nodePacked 46 1 false
    [(0xeffbb8bbff0b2fe2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 29 63 (.force 25 17 (.force 28 19 (.fork 30 31 62))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600900a_222020002801,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600900a_2000222000002801,
     True.intro⟩

public theorem win_605009_444000008014 : Winning 27 0x605009 0x444000008014 :=
  nodePacked 34 1 false
    [(0xefffb8bbff0f2fe2, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 17 51 (.force 25 29 (.force 28 19 (.fork 60 41 44)))),
    (0x1000020000000000, .force 17 51 (.force 23 20 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605009_8000004000002070 : Winning 27 0x605009 0x8000004000002070 :=
  nodePacked 7 1 false
    [(0x2000000000000004, .force 20 23 (.fork 60 40 41)),
    (0x4ffffdbfff9f8f00, .force 1 2 (.fork 41 60 61)),
    (0x1000020000000000, .force 15 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.fork 19 28 35)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605089_8000004000002072,
     True.intro⟩

public theorem win_605009_80000040000020d0 : Winning 27 0x605009 0x80000040000020d0 :=
  nodePacked 5 1 false
    [(0x3000020000000006, .force 37 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 24 36 (.fork 20 23 28)))))),
    (0x4ffffdbfff9f8f00, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_605009_8000004000008070 : Winning 27 0x605009 0x8000004000008070 :=
  nodePacked 7 1 false
    [(0x2000000000000006, .force 20 23 (.fork 60 40 41)),
    (0x4fff7dbf7f9f2f00, .force 1 2 (.fork 41 60 61)),
    (0x20000000000, .force 20 23 (.force 52 37 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))]
    [31, 47, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605089_8000004080008070,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605089_8000804000008070,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605089_9000004000008070,
     True.intro⟩

public theorem win_605009_80000040000080d0 : Winning 27 0x605009 0x80000040000080d0 :=
  nodePacked 5 1 false
    [(0x6f7f7c3f7f0f2f06, .force 20 23 (.fork 60 40 41)),
    (0x1080038000900000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 19 28 (.fork 51 34 35)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605029_80000040800080d0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605029_80008040000080d0,
     True.intro⟩

public theorem win_605009_8000004080008050 : Winning 27 0x605009 0x8000004080008050 :=
  nodePacked 47 1 false
    [(0x2000000000000006, .force 60 41 (.fork 20 23 40)),
    (0x4fff7dbf7f9f2f00, .force 1 2 (.fork 41 60 61)),
    (0x20000000000, .force 2 1 (.force 20 23 (.force 62 42 (.force 46 30 (.force 44 45 (.fork 60 28 40))))))]
    [5, 7, 60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104409018_1004000014441,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104409018_1004000014045,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104409018_1001004000014041,
     True.intro⟩

public theorem win_605009_8000024000002050 : Winning 27 0x605009 0x8000024000002050 :=
  nodePacked 5 1 false
    [(0x7bceed97ff9f0306, .force 15 10 (.force 37 53 (.fork 7 11 52))),
    (0x431000000000880, .force 2 1 (.force 20 23 (.force 60 40 (.force 15 10 (.force 30 45 (.fork 62 42 46)))))),
    (0x8400, .force 20 23 (.force 60 40 (.force 37 53 (.force 52 7 (.force 48 56 (.force 24 36 (.fork 16 28 32))))))),
    (0x2000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.fork 19 28 35)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605029_8000024800002050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605029_8000124000002050,
     True.intro⟩

public theorem win_605009_8000024000008050 : Winning 27 0x605009 0x8000024000008050 :=
  nodePacked 31 1 false
    [(0x40004d0044040006, .force 23 20 (.force 19 27 (.force 25 28 (.force 17 29 (.fork 51 34 35))))),
    (0x3fffa0b33b9a2f00, .force 2 1 (.force 26 16 (.force 62 42 (.fork 30 18 46)))),
    (0x400010000, .force 23 20 (.force 19 27 (.force 28 25 (.force 2 1 (.force 30 29 (.fork 62 42 46))))))]
    [5, 7, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289081_8042000002228,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289081_804200000202a,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289081_8042100002028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289081_8842000002028,
     True.intro⟩

public theorem win_605009_8000804000008050 : Winning 27 0x605009 0x8000804000008050 :=
  nodePacked 31 1 false
    [(0x3000020000000006, .force 16 26 (.force 20 23 (.force 24 28 (.fork 48 32 36)))),
    (0x4fff7dbf7f9f2f00, .force 1 2 (.fork 41 60 61))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289081_8002800002228,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2289081_800280000202a,
     True.intro⟩

public theorem win_605009_9000004000002050 : Winning 27 0x605009 0x9000004000002050 :=
  nodePacked 5 1 false
    [(0xbceff9fff9f0306, .force 15 10 (.force 37 53 (.fork 7 11 52))),
    (0x10000000008c80, .force 1 2 (.force 20 23 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 24 28 36))))))))),
    (0x421002000000000, .force 15 10 (.force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605029_b000004000002050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605029_d000004000002050,
     True.intro⟩

public theorem win_605009_9000004000008050 : Winning 27 0x605009 0x9000004000008050 :=
  nodePacked 30 1 false
    [(0x440400000006, .force 18 26 (.force 20 23 (.force 48 33 (.force 24 36 (.fork 16 28 32))))),
    (0x2fff3bbb3f9f2f00, .force 62 46 (.fork 2 1 42))]
    [5, 7, 31, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a09081_8008002000002228,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a09081_800800200000202a,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a09081_8008002000082028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a09081_8008002800002028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a09081_8088002000002028,
     True.intro⟩

public theorem win_605018_70000000e0 : Winning 27 0x605018 0x70000000e0 :=
  nodePacked 39 0 false
    [(0x3000020000000107, .force 23 20 (.force 43 63 (.force 35 47 (.force 51 19 (.fork 15 13 27))))),
    (0xcffffd0fff9fae00, .force 0 8 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_605018_e0000000e0 : Winning 27 0x605018 0xe0000000e0 :=
  nodePacked 36 0 false
    [(0x80000c0000100101, .force 15 13 (.force 48 24 (.force 18 33 (.force 30 26 (.fork 60 41 45))))),
    (0x7ffff30fff0fae06, .force 23 20 (.force 0 8 (.fork 63 42 43)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20220180a_222020002220,
     True.intro⟩

public theorem win_605021_74c : Winning 27 0x605021 0x74c :=
  nodePacked 11 1 false
    [(0x7bde7bdefb9e0092, .force 15 13 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x2000200000a000, .force 20 23 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 40 61))))),
    (0x8401840104010000, .force 13 15 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605021_40000080d8 : Winning 27 0x605021 0x40000080d8 :=
  nodePacked 11 1 false
    [(0xfff9abf0f0f0706, .force 63 42 (.force 46 29 (.force 62 30 (.force 60 61 (.fork 20 23 40))))),
    (0x3000210010902000, .force 53 37 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.force 16 31 (.fork 48 32 58))))))),
    (0x40004000e0000000, .force 37 53 (.force 20 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 32 48 (.fork 42 47 63))))))),
    (0x40000000000, .force 20 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 19 25 (.force 18 17 (.fork 26 30 31)))))))]
    [63] (by decide +kernel)
    ⟨moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_70a148_10000020008010b1),
     True.intro⟩

public theorem win_605021_40000088d0 : Winning 27 0x605021 0x40000088d0 :=
  nodePacked 3 1 false
    [(0xc000040000000006, .force 20 23 (.fork 60 40 41)),
    (0x3ffffbbfff9f2700, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_605028_70000000d0 : Winning 27 0x605028 0x70000000d0 :=
  nodePacked 39 0 false
    [(0xcfeefd0ffb8f0d05, .force 13 15 (.force 1 9 (.fork 41 60 61))),
    (0x3001020000000202, .force 15 13 (.force 0 10 (.force 63 42 (.fork 23 20 43)))),
    (0x1000000400a000, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208281_222020002022,
     True.intro⟩

public theorem win_605028_e0000000d0 : Winning 27 0x605028 0xe0000000d0 :=
  nodePacked 36 0 false
    [(0xf7ffd0fff1f0d05, .force 41 60 (.force 1 61 (.fork 13 9 15))),
    (0x7080020000000202, .force 23 20 (.force 15 13 (.force 0 10 (.fork 63 42 43)))),
    (0x800000000000a000, .force 60 41 (.force 44 28 (.force 40 32 (.fork 20 0 23))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202201828_222020002202,
     True.intro⟩

public theorem win_605088_7000000070 : Winning 27 0x605088 0x7000000070 :=
  nodePacked 39 0 false
    [(0xff6fff0fff0faf07, .fork 23 20 55),
    (0x80000000800000, .fork 15 11 13),
    (0x10000000000000, .force 20 23 (.fork 15 11 13))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208083_222020002220,
     True.intro⟩

public theorem win_605088_e000000070 : Winning 27 0x605088 0xe000000070 :=
  nodePacked 36 0 false
    [(0xffffff0fff9f0707, .fork 15 11 13),
    (0xa800, .force 20 23 (.force 60 41 (.force 44 28 (.fork 40 0 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_6000000074 : Winning 27 0x609003 0x6000000074 :=
  nodePacked 7 3 false
    [(0x3002020002002808, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47))))),
    (0xcffdfd0ffd9f0700, .force 14 13 (.force 3 11 (.fork 41 60 61)))]
    [14, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60901c_60000020e2,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60901c_e0000000e2,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60901c_70000000e2,
     True.intro⟩

public theorem win_609003_6000004064 : Winning 27 0x609003 0x6000004064 :=
  nodePacked 10 3 false
    [(0x10000900008, .force 42 63 (.force 26 58 (.force 41 61 (.force 11 56 (.fork 8 4 9))))),
    (0x3000020000000080, .force 4 8 (.force 20 23 (.force 36 52 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 24 28 48))))))),
    (0xcffbfc0ffb0f2b00, .force 20 23 (.force 41 61 (.fork 60 3 40)))]
    [4, 26, 36, 39, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60920c_60000020e2,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60920c_6002002062,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60920c_e000002062,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60920c_7000002062,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60920c_2006000002062,
     True.intro⟩

public theorem win_609003_7000000054 : Winning 27 0x609003 0x7000000054 :=
  nodePacked 39 3 false
    [(0x3000030000800008, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x80, .force 5 10 (.force 14 13 (.force 20 23 (.force 60 40 (.fork 41 3 61))))),
    (0xcffffc0fff0f2b00, .force 20 23 (.force 41 61 (.fork 60 3 40))),
    (0x400, .force 14 13 (.force 20 23 (.force 60 40 (.fork 41 3 61))))]
    [5, 14, 20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_222000002230,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209148_2220000022b0),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_222020002030,
     True.intro⟩

public theorem win_609003_7000000064 : Winning 27 0x609003 0x7000000064 :=
  nodePacked 39 3 false
    [(0x3000030000900088, .force 4 8 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0xcffffc0fff0f2b00, .force 20 23 (.force 41 61 (.fork 60 3 40))),
    (0x400, .force 14 13 (.force 20 23 (.force 60 40 (.fork 41 3 61))))]
    [4, 14] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_222000002230,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_2220000002b0,
     True.intro⟩

public theorem win_609003_7000100044 : Winning 27 0x609003 0x7000100044 :=
  nodePacked 39 3 false
    [(0x70800a0000804808, .force 10 5 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0xf6ff10fff0f2320, .force 41 61 (.force 3 60 (.force 7 11 (.force 23 55 (.fork 63 42 43))))),
    (0x480, .force 14 13 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 61 41 60))))),
    (0x8010040000000000, .force 4 8 (.force 41 61 (.force 60 3 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 25 17 19)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_222020002030,
     True.intro⟩

public theorem win_609003_7000800044 : Winning 27 0x609003 0x7000800044 :=
  nodePacked 39 3 false
    [(0x7ff1bb0b50110bb8, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x40000000400, .force 14 13 (.force 41 61 (.force 3 60 (.force 51 27 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))),
    (0xe4004af0e6000, .force 10 5 (.force 41 61 (.force 60 3 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000000000, .force 61 41 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 13 14 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_7010000044 : Winning 27 0x609003 0x7010000044 :=
  nodePacked 39 3 false
    [(0x30000300009000b8, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0xcffffc0fef0f6b00, .force 10 5 (.force 20 23 (.force 41 61 (.fork 60 3 40)))),
    (0x400, .force 14 13 (.force 20 23 (.force 60 40 (.fork 41 3 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_e000000054 : Winning 27 0x609003 0xe000000054 :=
  nodePacked 36 3 false
    [(0x3000030000900408, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x80, .force 5 10 (.force 14 13 (.force 41 61 (.force 60 3 (.fork 20 23 40))))),
    (0xcffffc0fff0f2b00, .force 41 61 (.force 60 3 (.fork 20 23 40)))]
    [5, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208019_222000000322,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208419_222000000b22),
     True.intro⟩

public theorem win_609003_e000000064 : Winning 27 0x609003 0xe000000064 :=
  nodePacked 36 3 false
    [(0xffefff0fff0f2a88, .force 4 8 (.fork 20 23 52)),
    (0x10000000900500, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [4, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208019_222000000322,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208019_222000000b20,
     True.intro⟩

public theorem win_609003_e000100044 : Winning 27 0x609003 0xe000100044 :=
  nodePacked 36 3 false
    [(0x7bfefb0e7a8e6b08, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 24 (.fork 16 31 32))))),
    (0x84010401850104b0, .force 14 13 (.force 41 61 (.force 60 3 (.force 28 44 (.force 25 19 (.force 17 29 (.force 45 30 (.force 57 9 (.fork 51 34 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_e000800044 : Winning 27 0x609003 0xe000800044 :=
  nodePacked 36 3 false
    [(0x3010030000100538, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0xcf6ffc0fff0f6a00, .force 10 5 (.force 4 8 (.force 20 52 (.force 41 61 (.fork 60 3 40)))))]
    [7, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208019_222020002300,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208019_2000222020000300,
     True.intro⟩

public theorem win_609003_e010000044 : Winning 27 0x609003 0xe010000044 :=
  nodePacked 36 3 false
    [(0xffefff0fef0f6a88, .force 10 5 (.force 4 8 (.fork 20 23 52))),
    (0x10000000900530, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_17000000044 : Winning 27 0x609003 0x17000000044 :=
  nodePacked 39 3 false
    [(0x90000000900fb8, .force 14 13 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 61 41 60))))),
    (0xff6fee0eff0f6000, .force 10 5 (.force 23 20 (.force 7 55 (.force 11 3 (.fork 8 4 9)))))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_722000000030,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209108_e22000000030,
     True.intro⟩

public theorem win_609003_1e000000044 : Winning 27 0x609003 0x1e000000044 :=
  nodePacked 36 3 false
    [(0xfeeffe0ffe0f6a88, .force 10 5 (.force 4 8 (.fork 20 23 52))),
    (0x110000001900530, .force 14 13 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 61 41 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_20007000000044 : Winning 27 0x609003 0x20007000000044 :=
  nodePacked 39 3 false
    [(0x30001301009000b8, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0xcfdfec0eff0f6b00, .force 10 5 (.force 20 23 (.force 60 40 (.fork 41 3 61)))),
    (0x400, .force 14 13 (.force 20 23 (.force 60 40 (.fork 41 3 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_2000e000000044 : Winning 27 0x609003 0x2000e000000044 :=
  nodePacked 36 3 false
    [(0xffcfff0fff0f6a88, .force 10 5 (.force 4 8 (.fork 20 23 52))),
    (0x10000000900530, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_80007000000044 : Winning 27 0x609003 0x80007000000044 :=
  nodePacked 39 3 false
    [(0x30000300009000b8, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0xcf7ffc0fff0f6b00, .force 10 5 (.force 20 23 (.force 41 61 (.fork 60 3 40)))),
    (0x400, .force 14 13 (.force 20 23 (.force 60 40 (.fork 41 3 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_8000e000000044 : Winning 27 0x609003 0x8000e000000044 :=
  nodePacked 36 3 false
    [(0xff6fff0fff0f6a08, .force 10 5 (.force 4 8 (.fork 20 23 52))),
    (0x100000000001b0, .force 23 20 (.force 41 61 (.force 3 60 (.fork 63 42 43)))),
    (0x100400, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208019_2000222020000300,
     True.intro⟩

public theorem win_609003_1000007000000044 : Winning 27 0x609003 0x1000007000000044 :=
  nodePacked 39 3 false
    [(0x90000000900fb8, .force 14 13 (.force 27 51 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47))))))),
    (0xef6fff0fff0f6000, .force 10 5 (.force 23 20 (.force 7 55 (.force 11 3 (.fork 8 4 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_100000e000000044 : Winning 27 0x609003 0x100000e000000044 :=
  nodePacked 36 3 false
    [(0xefefff0fff0f6a88, .force 10 5 (.force 4 8 (.fork 20 23 52))),
    (0x10000000900530, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_1000022200000018 : Winning 27 0x609003 0x1000022200000018 :=
  nodePacked 45 2 false
    [(0xeffeddddff9b09c4, .force 13 14 (.fork 5 9 10)),
    (0x6620, .force 63 42 (.force 47 31 (.fork 46 29 44)))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206003009_1222040008100,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206003009_1001222000008100,
     True.intro⟩

public theorem win_609003_1000046000000044 : Winning 27 0x609003 0x1000046000000044 :=
  nodePacked 46 3 false
    [(0x4fff0004df9f0bb8, .force 29 63 (.force 61 41 (.fork 13 14 45))),
    (0x3b0a20000400, .force 14 13 (.force 30 62 (.force 26 18 (.force 20 23 (.force 16 31 (.force 24 28 (.fork 48 32 36))))))),
    (0x2000000000002000, .force 23 20 (.force 63 29 (.force 3 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x4000, .force 10 5 (.force 29 63 (.force 25 17 (.force 28 19 (.force 31 30 (.force 20 23 (.fork 16 24 26))))))),
    (0x8000000000000000, .force 14 13 (.force 10 5 (.force 30 62 (.force 61 41 (.force 26 18 (.force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27)))))))))]
    [32, 36, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600c009_8862000002200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600c009_80e2000002200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600c009_8072000002200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20600c009_8062100002200,
     True.intro⟩

public theorem win_609003_1000222000000018 : Winning 27 0x609003 0x1000222000000018 :=
  nodePacked 33 2 false
    [(0xefffddddff9f09c4, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 63 42 (.force 29 46 (.fork 17 25 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_2000007000000044 : Winning 27 0x609003 0x2000007000000044 :=
  nodePacked 39 3 false
    [(0x90000000900fb8, .force 14 13 (.force 27 51 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0xdf6fff0fff0f6000, .force 10 5 (.force 23 20 (.force 7 55 (.force 11 3 (.fork 8 4 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609003_200000e000000044 : Winning 27 0x609003 0x200000e000000044 :=
  nodePacked 36 3 false
    [(0xdfefff0fff0f6a88, .force 10 5 (.force 4 8 (.fork 20 23 52))),
    (0x10000000900530, .force 14 13 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
