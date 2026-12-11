module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208003_2000200020000008 : Winning 29 0x208003 0x2000200020000008 :=
  nodePacked 13 2 false
    [(0xdfffdfffdfdf59d4, .fork 5 9 10),
    (0x620, .force 12 14 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_3000200000002000 : Winning 29 0x208003 0x3000200000002000 :=
  nodePacked 29 2 false
    [(0x4f770bbbdddd4eec, .force 63 42 (.force 12 46 (.force 4 8 (.force 25 17 (.fork 38 51 55))))),
    (0x88504402021110, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x840000000000, .force 5 10 (.force 17 25 (.force 37 53 (.force 49 33 (.force 51 34 (.fork 48 26 50))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1011001000000010,
     True.intro⟩

public theorem win_208003_4008000000080008 : Winning 29 0x208003 0x4008000000080008 :=
  nodePacked 35 2 false
    [(0x424, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 14 13 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))))),
    (0x3bd67bd77b967bd0, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x21002000010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 63 42 (.force 61 41 (.fork 29 45 46))))))),
    (0x8400840084400000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_4008000800000008 : Winning 29 0x208003 0x4008000800000008 :=
  nodePacked 19 2 false
    [(0x3bd67bd6fbd67bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000420, .force 63 42 (.force 31 47 (.force 23 27 (.force 22 20 (.force 25 28 (.force 17 29 (.fork 16 18 26))))))),
    (0x8401840104010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x2000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_6000000000000028 : Winning 29 0x208003 0x6000000000000028 :=
  nodePacked 51 2 false
    [(0x445022984050004, .force 17 34 (.force 33 49 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))),
    (0xbb0ddd07bd87fd0, .force 17 34 (.force 49 33 (.force 48 50 (.force 26 37 (.fork 16 31 32))))),
    (0x1002200600020000, .force 63 42 (.force 39 27 (.force 55 59 (.force 31 47 (.force 38 4 (.force 26 16 (.fork 37 36 48)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2002408020_400000004200480,
     True.intro⟩

public theorem win_208003_6000000000800020 : Winning 29 0x208003 0x6000000000800020 :=
  nodePacked 60 2 false
    [(0x4, .force 45 30 (.force 40 20 (.force 42 63 (.force 41 43 (.force 3 22 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x20000000008, .force 40 20 (.force 63 42 (.force 31 47 (.force 16 26 (.force 32 48 (.force 44 36 (.force 30 45 (.fork 28 12 29)))))))),
    (0xffff0ffff0f7fd0, .force 40 20 (.force 3 2 (.force 41 22 (.fork 42 43 63)))),
    (0x8000090000100000, .force 30 45 (.force 3 2 (.force 11 7 (.force 22 41 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))),
    (0x400000, .force 45 30 (.force 40 20 (.force 42 63 (.force 41 43 (.force 3 2 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x40000000000, .force 40 20 (.force 3 2 (.force 22 41 (.force 7 11 (.force 37 52 (.force 26 48 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_6000000020002000 : Winning 29 0x208003 0x6000000020002000 :=
  nodePacked 45 2 false
    [(0x4300d0d0400c, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8fff9cff0f0f1ff0, .force 60 30 (.force 3 2 (.force 22 41 (.fork 20 23 40)))),
    (0x1000000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_6000000080000020 : Winning 29 0x208003 0x6000000080000020 :=
  nodePacked 51 2 false
    [(0x8800c8008c0088c, .force 17 34 (.force 25 29 (.force 49 33 (.force 13 37 (.fork 12 14 38))))),
    (0x1777f37f771f7750, .force 63 42 (.force 59 55 (.force 27 39 (.force 43 11 (.fork 3 2 23)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_40000000c002400,
     True.intro⟩

public theorem win_208003_6000000080000400 : Winning 29 0x208003 0x6000000080000400 :=
  nodePacked 37 2 false
    [(0x40000400004, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))),
    (0x1bdefbdf7b9f7bd8, .force 63 42 (.force 53 5 (.fork 48 26 58))),
    (0x421000004000020, .force 3 2 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000208003_e000000080000400,
     True.intro⟩

public theorem win_208003_6000002000000008 : Winning 29 0x208003 0x6000002000000008 :=
  nodePacked 60 2 false
    [(0xffe50dc1b0a5ff4, .force 20 40 (.force 22 23 (.force 63 42 (.force 30 45 (.force 26 18 (.fork 31 16 47)))))),
    (0x40002000, .force 20 40 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))))),
    (0x10b0300950000, .force 5 10 (.force 13 9 (.force 45 30 (.force 63 42 (.force 47 31 (.force 12 14 (.fork 46 29 44))))))),
    (0x8000a400a4400000, .force 5 10 (.force 13 9 (.force 20 40 (.force 12 14 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000000020003000 : Winning 29 0x208003 0x8000000020003000 :=
  nodePacked 46 2 false
    [(0x9dc09dcdbde4bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 41 61 (.force 45 33 (.fork 47 42 44))))))),
    (0x5202960304010000, .force 5 10 (.force 3 2 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x200000000000, .force 61 41 (.force 5 10 (.force 3 2 (.force 37 53 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))]
    [5, 10, 37, 48, 53, 58, 61] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_100000004040c,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_100000004002c,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400d001_104000004200c),
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_800100000004000c,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_40100000004000c,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_2100000004000c,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_500000004000c,
     True.intro⟩

public theorem win_208003_8000000080880000 : Winning 29 0x208003 0x8000000080880000 :=
  nodePacked 27 2 false
    [(0x424, .force 51 39 (.force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 49 33 37)))))),
    (0x7ad0, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x7fffffff77570100, .force 3 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_140100c_1000000010110001,
     True.intro⟩

public theorem win_208003_8000000088080000 : Winning 29 0x208003 0x8000000088080000 :=
  nodePacked 23 2 false
    [(0xc, .force 22 20 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x4ffffdff77077ff0, .force 3 2 (.force 22 20 (.fork 41 60 61))),
    (0x3000020000500000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000000088800000 : Winning 29 0x208003 0x8000000088800000 :=
  nodePacked 19 2 false
    [(0x4, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x7ff0fff177507ff0, .force 3 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0xf000e00070000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288003_8000000088800008,
     True.intro⟩

public theorem win_208003_80000000a0001000 : Winning 29 0x208003 0x80000000a0001000 :=
  nodePacked 46 2 false
    [(0x40000c, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 41 61 (.force 45 33 (.fork 47 42 44))))))),
    (0x9dc9ddd0f9f2b90, .force 5 10 (.force 3 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x622000000004460, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x2200000000, .force 10 5 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56)))))))),
    (0x7000220000000000, .force 5 10 (.force 13 9 (.force 3 2 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x1000000000000, .force 10 5 (.force 3 2 (.force 11 7 (.force 8 9 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 56 24 26))))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_10000000d0008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_1000000070008,
     True.intro⟩

public theorem win_208003_8000002080000004 : Winning 29 0x208003 0x8000002080000004 :=
  nodePacked 12 3 false
    [(0x7fffffdf7fdf0998, .force 5 10 (.fork 13 9 14)),
    (0x6660, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000080008000008 : Winning 29 0x208003 0x8000080008000008 :=
  nodePacked 23 2 false
    [(0x734e7707f70f7304, .force 22 20 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x4b180f800000090, .force 5 10 (.force 13 9 (.force 20 22 (.force 60 40 (.force 45 30 (.fork 61 29 41)))))),
    (0x420, .force 20 22 (.force 41 61 (.force 60 40 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))))),
    (0x500040, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1000010001000101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1100010001000001,
     True.intro⟩

public theorem win_208003_8000080080000008 : Winning 29 0x208003 0x8000080080000008 :=
  nodePacked 23 2 false
    [(0x7b4e77077f0f7b04, .force 22 20 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x4b180f800000090, .force 5 10 (.force 13 9 (.force 20 22 (.force 60 40 (.force 45 30 (.fork 61 29 41)))))),
    (0x420, .force 20 22 (.force 41 61 (.force 60 40 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))))),
    (0x500040, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000088000000008 : Winning 29 0x208003 0x8000088000000008 :=
  nodePacked 23 2 false
    [(0x4fdf5455bb0b7bd4, .force 20 22 (.force 60 40 (.force 41 61 (.force 5 10 (.force 45 30 (.fork 37 33 53)))))),
    (0x420, .force 20 22 (.force 41 61 (.force 60 40 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))))),
    (0x1000010044540000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x20002200000000, .force 5 10 (.force 13 9 (.force 20 22 (.force 60 40 (.force 45 30 (.fork 61 29 41)))))),
    (0x2000220000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 4 6 8)))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1000011100000001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1000111000000001,
     True.intro⟩

public theorem win_208003_8000088800000000 : Winning 29 0x208003 0x8000088800000000 :=
  nodePacked 47 2 false
    [(0x7bde7356fb5e7bd4, .force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 42)))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x421042104810000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_1000e00000008,
     True.intro⟩

public theorem win_208003_8000400000003000 : Winning 29 0x208003 0x8000400000003000 :=
  nodePacked 29 2 false
    [(0x200002000000088c, .force 5 10 (.force 17 25 (.force 49 33 (.force 51 34 (.force 27 39 (.force 37 53 (.fork 48 26 50))))))),
    (0x200000002020770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x5dffbdffdddd4000, .force 10 5 (.force 3 2 (.force 11 7 (.force 9 8 (.force 25 17 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000400080001000 : Winning 29 0x208003 0x8000400080001000 :=
  nodePacked 29 2 false
    [(0x5fff9dff5fdf49dc, .force 5 10 (.force 61 41 (.fork 13 9 45))),
    (0x2000220000002620, .force 3 2 (.force 11 7 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000808800000000 : Winning 29 0x208003 0x8000808800000000 :=
  nodePacked 43 2 false
    [(0xc, .force 10 5 (.force 41 61 (.force 42 40 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0xfff7077ff8f7ff0, .force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 42)))),
    (0x7000070000500000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000888000000000 : Winning 29 0x208003 0x8000888000000000 :=
  nodePacked 35 2 false
    [(0x1004, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x800000008006ef0, .force 41 61 (.force 38 44 (.force 3 2 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x77ff7777f7df0100, .force 3 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_1000111000000001,
     True.intro⟩

public theorem win_208003_8002000000000028 : Winning 29 0x208003 0x8002000000000028 :=
  nodePacked 12 2 false
    [(0x7770f79e795e0ec4, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x880000000000110, .force 13 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 51 38 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37))))))))),
    (0x5000186016000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.fork 45 30 33))))))))),
    (0x8002000000000, .force 4 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))))),
    (0x4000000000, .force 4 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8010000020001020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8010400000001020,
     True.intro⟩

public theorem win_208003_8002000000000208 : Winning 29 0x208003 0x8002000000000208 :=
  nodePacked 12 2 false
    [(0x7770f79e795e00e4, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x510, .force 13 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 51 38 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37))))))))),
    (0x88004002006800, .force 8 4 (.force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x805000184010000, .force 4 8 (.force 13 14 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 38 51 55)))))),
    (0x2000000000, .force 4 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8010000020001040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8010400000001040,
     True.intro⟩

public theorem win_208003_8002000000000408 : Winning 29 0x208003 0x8002000000000408 :=
  nodePacked 12 2 false
    [(0x7770f79e795e00e4, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x80000000000b10, .force 13 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 51 38 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37))))))))),
    (0x5000006006000, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 45 30 (.fork 37 33 39))))))))),
    (0x808000180010000, .force 13 14 (.force 5 9 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))),
    (0x6000000000, .force 4 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8010000020001400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8010400000001400,
     True.intro⟩

public theorem win_208003_8002000000002008 : Winning 29 0x208003 0x8002000000002008 :=
  nodePacked 26 2 false
    [(0x7ffcf7de795e5ff4, .force 16 31 (.fork 48 32 37)),
    (0x182010000, .force 37 48 (.fork 5 10 53)),
    (0x1000000000000, .force 10 5 (.force 41 61 (.force 58 42 (.force 56 11 (.force 57 59 (.force 25 9 (.force 27 24 (.force 51 39 (.fork 17 29 34)))))))))]
    [23, 37, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240100c_1004000000104001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240100c_1004004000004001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240100c_1004010000004001,
     True.intro⟩

public theorem win_208003_8002000000800008 : Winning 29 0x208003 0x8002000000800008 :=
  nodePacked 43 2 false
    [(0xdcf0fff15f6094, .force 10 5 (.force 41 61 (.force 42 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27))))))),
    (0x2001b60, .force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.force 37 33 (.force 48 26 (.force 32 16 (.force 44 36 (.force 35 38 (.fork 47 39 46)))))))))),
    (0x452005000c000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))),
    (0x1800020000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))),
    (0x201000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 41 61 (.force 53 37 (.force 42 40 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))))]
    [10, 61] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008801_801000000040028,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2802227220_22124020008442))))),
     True.intro⟩

public theorem win_208003_8002080000000008 : Winning 29 0x208003 0x8002080000000008 :=
  nodePacked 23 2 false
    [(0x4dddd4ddbb0b7bd4, .force 20 22 (.force 5 10 (.force 41 61 (.force 60 40 (.force 45 30 (.fork 37 33 53)))))),
    (0x1000230240540000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))),
    (0x2220002004000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 29 31 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1004010000000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1004010000000201,
     True.intro⟩

public theorem win_208003_8021000080000000 : Winning 29 0x208003 0x8021000080000000 :=
  nodePacked 58 2 false
    [(0xc, .force 10 5 (.force 26 42 (.force 41 61 (.force 56 11 (.force 57 59 (.force 25 9 (.force 27 24 (.force 51 39 (.fork 17 29 34))))))))),
    (0x7ad0, .force 10 5 (.force 42 26 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))),
    (0x420, .force 41 61 (.force 3 2 (.force 11 7 (.force 56 26 (.force 57 59 (.force 25 9 (.force 60 22 (.force 51 54 (.fork 17 29 34))))))))),
    (0x7bdeffff7fdf0100, .force 3 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8088000080000000 : Winning 29 0x208003 0x8088000080000000 :=
  nodePacked 59 2 false
    [(0x88c, .force 5 10 (.force 41 61 (.force 37 53 (.force 48 26 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x7670, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 11 7 (.fork 43 27 42)))))),
    (0x7777ffff7fdf0100, .force 3 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8088800000000000 : Winning 29 0x208003 0x8088800000000000 :=
  nodePacked 59 2 false
    [(0x88c, .force 5 10 (.force 41 61 (.force 37 53 (.force 48 26 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x3770, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x77777fffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8401000080000000 : Winning 29 0x208003 0x8401000080000000 :=
  nodePacked 53 2 false
    [(0x7bdeffdf7fdf7bdc, .fork 5 10 37),
    (0x20, .force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 12 38 (.fork 13 14 37))))))),
    (0x400, .force 5 37 (.force 9 13 (.force 3 2 (.force 7 11 (.fork 6 4 12))))),
    (0x2000000000, .force 5 10 (.force 9 13 (.force 3 2 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8420000080000000 : Winning 29 0x208003 0x8420000080000000 :=
  nodePacked 48 2 false
    [(0xc, .force 5 10 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 26 49)))))),
    (0x5acefddf7b9f7770, .force 26 37 (.force 3 2 (.force 11 7 (.fork 41 56 61)))),
    (0x2110022004400880, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8808000080000000 : Winning 29 0x208003 0x8808000080000000 :=
  nodePacked 55 2 false
    [(0x7773fbbf79df08cc, .force 4 38 (.force 12 8 (.force 13 14 (.fork 5 9 10)))),
    (0x4044006007730, .force 3 2 (.force 7 11 (.force 23 39 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8808800000000000 : Winning 29 0x208003 0x8808800000000000 :=
  nodePacked 55 2 false
    [(0x77737bbff9df08cc, .force 4 38 (.force 12 8 (.force 13 14 (.fork 5 9 10)))),
    (0x4044006007730, .force 3 2 (.force 7 11 (.force 23 39 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8880000080000000 : Winning 29 0x208003 0x8880000080000000 :=
  nodePacked 51 2 false
    [(0xc, .force 61 41 (.force 5 10 (.force 53 37 (.force 17 34 (.fork 49 33 57))))),
    (0x7770fff17fd07ff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x7000e000f0000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_a000000080000020 : Winning 29 0x208003 0xa000000080000020 :=
  nodePacked 51 2 false
    [(0x10009000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 49 33 37))))),
    (0xff4fff07fd07fd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x2000600020000, .force 3 2 (.force 19 35 (.force 39 27 (.force 7 11 (.force 55 23 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 37 36 52)))))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_4000c002400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_40000000c002400,
     True.intro⟩

public theorem win_208003_a000000080000400 : Winning 29 0x208003 0xa000000080000400 :=
  nodePacked 37 2 false
    [(0x10010008d840cc, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))),
    (0xfeffcdf77073030, .force 3 2 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0x20000000b00, .force 48 26 (.force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000208003_b000000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000208003_e000000080000400,
     True.intro⟩

public theorem win_208003_b000000080000000 : Winning 29 0x208003 0xb000000080000000 :=
  nodePacked 62 2 false
    [(0xc, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x3bd0, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 2 3 22)))))),
    (0xfffffff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244208000_222080000020,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244208000_222000010020,
     True.intro⟩

public theorem win_208003_c000000080000020 : Winning 29 0x208003 0xc000000080000020 :=
  nodePacked 60 2 false
    [(0x4, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 37 48 (.force 7 52 (.fork 3 11 41))))))),
    (0x400008, .force 61 41 (.force 45 30 (.force 29 13 (.force 17 25 (.force 49 33 (.force 57 53 (.fork 51 34 54))))))),
    (0xffffdff7f9f7fd0, .force 41 61 (.fork 3 2 22)),
    (0x2000020000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 37 48 (.force 7 52 (.fork 3 2 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_c000000080000400 : Winning 29 0x208003 0xc000000080000400 :=
  nodePacked 37 2 false
    [(0x1010040000404bcc, .force 61 41 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0xfeff9df7f9f3030, .force 3 2 (.force 7 11 (.force 22 52 (.fork 41 60 61)))),
    (0x20000000000, .force 3 2 (.force 5 53 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000208003_e000000080000400,
     True.intro⟩

public theorem win_208003_e000000000000008 : Winning 29 0x208003 0xe000000000000008 :=
  nodePacked 60 2 false
    [(0x8ccf0dffb0f7354, .force 5 10 (.force 37 53 (.force 48 26 (.force 52 56 (.force 22 7 (.fork 20 23 40)))))),
    (0x110050004500880, .force 5 10 (.force 45 30 (.force 37 53 (.force 33 41 (.force 49 17 (.fork 13 9 25)))))),
    (0x623022000000000, .force 5 10 (.force 30 45 (.force 13 9 (.force 12 14 (.force 28 44 (.force 29 31 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))))]
    [5, 10, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_200024000000280,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_210024000000200,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_200024800000200,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_200124000000200,
     True.intro⟩

public theorem win_208003_e000000000800000 : Winning 29 0x208003 0xe000000000800000 :=
  nodePacked 60 2 false
    [(0x402004, .force 40 20 (.force 5 10 (.force 37 53 (.force 48 26 (.force 56 52 (.force 24 8 (.force 32 16 (.fork 36 12 44)))))))),
    (0x40000001ff0, .force 30 45 (.force 3 2 (.force 22 41 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0xffffbffff1f4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_200024800000200,
     True.intro⟩

public theorem win_208003_e000000080000000 : Winning 29 0x208003 0xe000000080000000 :=
  nodePacked 60 2 false
    [(0x40000c, .force 5 10 (.force 13 9 (.force 45 30 (.force 37 53 (.force 49 25 (.fork 33 17 41)))))),
    (0xffffcff7f0f7ff0, .force 20 40 (.force 3 2 (.fork 22 23 41))),
    (0x30000900000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_2480020 : Winning 29 0x20800a 0x2480020 :=
  nodePacked 28 0 false
    [(0x4000040108800005, .force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 30 29 (.force 45 60 (.force 63 47 (.fork 37 33 48)))))))),
    (0x1110020840108d0, .force 41 61 (.force 0 2 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 12 (.force 38 35 (.force 46 34 (.fork 45 30 47))))))))),
    (0x9eeef9de61167700, .force 0 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_4012400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_80000012400020,
     True.intro⟩

public theorem win_20800a_2480040 : Winning 29 0x20800a 0x2480040 :=
  nodePacked 28 0 false
    [(0x40000004405, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 30 29 (.force 45 60 (.fork 37 33 48))))))),
    (0x11002000000030, .force 41 61 (.force 0 2 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 12 (.force 38 35 (.force 45 30 (.fork 46 34 47))))))))),
    (0x4000080, .force 0 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 12 (.force 32 36 (.force 37 47 (.fork 5 10 53))))))))),
    (0x8e8ef99fe9973300, .force 11 7 (.force 0 2 (.force 41 61 (.force 26 56 (.force 37 48 (.fork 5 10 53)))))),
    (0x7120020000000800, .force 0 2 (.force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_20012400200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_200000012400200,
     True.intro⟩

public theorem win_20800a_2480400 : Winning 29 0x20800a 0x2480400 :=
  nodePacked 28 0 false
    [(0x4000040108804045, .force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 30 29 (.force 45 60 (.force 63 47 (.fork 37 33 48)))))))),
    (0x9eeef9de61163330, .force 0 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x111002084010880, .force 0 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 12 (.force 38 35 (.force 46 34 (.fork 45 30 47)))))))))]
    [41, 61] (by decide +kernel)
    ⟨moveForcesPacked 2 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289110_4012400401),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_80000012400400,
     True.intro⟩

public theorem win_20800a_12400020 : Winning 29 0x20800a 0x12400020 :=
  nodePacked 19 0 false
    [(0x77f7777705177755, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x88008880e8800880, .force 0 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x8000800000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 18 17 (.fork 48 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_12400040 : Winning 29 0x20800a 0x12400040 :=
  nodePacked 19 0 false
    [(0x77b7773705177735, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x88008880e8800880, .force 0 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x8000800000000, .force 41 61 (.force 11 7 (.force 26 56 (.force 16 31 (.force 18 17 (.fork 48 33 37))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28800a_4012400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28800a_40000012400040,
     True.intro⟩

public theorem win_20800a_12400400 : Winning 29 0x20800a 0x12400400 :=
  nodePacked 19 0 false
    [(0x77f7777705177375, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x88008880e8800880, .force 0 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x8000800000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 18 17 (.fork 48 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_22002001 : Winning 29 0x20800a 0x22002001 :=
  nodePacked 37 2 false
    [(0xcfffdddd9d9f5ff4, .force 41 61 (.force 45 33 (.fork 60 22 30))),
    (0x20000400000, .force 53 5 (.force 11 7 (.force 48 26 (.force 63 58 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))),
    (0x1000200240000000, .force 61 41 (.force 5 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_400000a220,
     True.intro⟩

public theorem win_20800a_402020001 : Winning 29 0x20800a 0x402020001 :=
  nodePacked 51 2 false
    [(0x7777f37375557674, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0x8880040000000980, .force 19 35 (.force 27 39 (.force 23 31 (.force 41 61 (.fork 22 20 60))))),
    (0x880080000, .force 39 27 (.force 7 11 (.force 23 55 (.force 41 61 (.fork 22 20 60))))),
    (0x88008800000, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 49 50 (.force 18 33 (.fork 22 30 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_2002002020 : Winning 29 0x20800a 0x2002002020 :=
  nodePacked 49 0 false
    [(0xc0000d0000100005, .force 33 17 (.force 41 61 (.force 18 48 (.force 11 7 (.force 26 56 (.fork 22 30 60)))))),
    (0xffdd0dfdd8f5fd0, .force 0 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x3000220020400000, .force 33 17 (.force 7 11 (.force 48 18 (.force 51 50 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_4002400040 : Winning 29 0x20800a 0x4002400040 :=
  nodePacked 54 0 false
    [(0x1, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 42 40 (.force 58 10 (.fork 48 37 53))))))))),
    (0x21000000000404, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 0 40))))))),
    (0x90, .force 0 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 58 50 (.force 53 48 (.fork 5 10 37))))))),
    (0x2004000020, .force 7 11 (.force 0 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 51 57 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))),
    (0x3b96fb9e69966b00, .force 0 2 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x8400000180010000, .force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 0 2 (.fork 5 10 53)))))),
    (0x4000040000000000, .force 41 61 (.force 11 7 (.force 26 56 (.force 37 48 (.force 5 53 (.fork 0 2 10))))))]
    [12, 19, 28, 51] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102a00008_1000004018001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102a00008_1000000018021,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102a00008_1000000018401,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102a00008_1002000018001,
     True.intro⟩

public theorem win_20800a_20002020001 : Winning 29 0x20800a 0x20002020001 :=
  nodePacked 9 2 false
    [(0xfff7fdfbfddd0d94, .force 12 6 (.fork 13 5 14)),
    (0x1040, .force 7 11 (.force 5 13 (.force 37 53 (.force 22 52 (.force 23 20 (.force 26 48 (.force 63 43 (.fork 31 16 47)))))))),
    (0x6000, .force 7 11 (.force 6 12 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))]
    [5, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820a_20002020021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820a_20402020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820a_8020002020001,
     True.intro⟩

public theorem win_20800a_20002400020 : Winning 29 0x20800a 0x20002400020 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 11 7 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0x7dfff9ffed977dd0, .fork 0 2 42)]
    [9, 19, 28, 57] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_20004460000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_20004420800,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_100020004420000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_20044420000,
     True.intro⟩

public theorem win_20800a_20002400400 : Winning 29 0x20800a 0x20002400400 :=
  nodePacked 9 0 false
    [(0xfffffdffed970995, .force 13 5 (.fork 12 6 14)),
    (0x20, .force 0 2 (.force 12 6 (.force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))),
    (0x5040, .force 5 13 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 2 42)))))),
    (0x2000, .force 6 12 (.force 7 11 (.force 5 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 2 42))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820a_20002480400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820a_20012400400,
     True.intro⟩

public theorem win_20800a_20022000001 : Winning 29 0x20800a 0x20022000001 :=
  nodePacked 48 2 false
    [(0x5cd69d9fd0df4404, .force 37 26 (.force 5 53 (.force 9 13 (.force 6 12 (.fork 7 4 11))))),
    (0x21284040080019f0, .force 26 37 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.fork 18 30 33)))))),
    (0x8000200001002000, .force 33 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 26 37 (.force 31 16 (.fork 27 23 39))))))),
    (0x2004000000, .force 33 18 (.force 49 17 (.force 11 7 (.force 51 50 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_2004401040_400000010d,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_2004401040_400000010b,
     True.intro⟩

public theorem win_20800a_40002020100 : Winning 29 0x20800a 0x40002020100 :=
  nodePacked 59 0 false
    [(0x4402002000407675, .force 41 61 (.force 11 7 (.force 43 27 (.force 63 23 (.force 26 56 (.fork 31 16 47)))))),
    (0x4000880, .force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 51 55 (.force 27 39 (.fork 19 31 35))))))),
    (0xb3fdfbdff99d0000, .force 7 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_40022000100 : Winning 29 0x20800a 0x40022000100 :=
  nodePacked 59 0 false
    [(0x5000000000400001, .force 41 61 (.force 11 7 (.force 43 27 (.force 63 23 (.force 31 47 (.fork 26 16 56)))))),
    (0x7ffd0ffd50f5674, .force 41 61 (.force 11 7 (.force 22 60 (.force 23 20 (.fork 43 27 63))))),
    (0x8000090008900880, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 5 53 (.fork 0 2 10)))))),
    (0x2000220000002000, .force 11 7 (.force 43 27 (.force 63 23 (.force 31 47 (.force 0 2 (.force 5 10 (.force 37 53 (.fork 26 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_200022000001 : Winning 29 0x20800a 0x200022000001 :=
  nodePacked 13 2 false
    [(0xffffdfffdddf0d94, .force 12 14 (.fork 9 5 6)),
    (0x5260, .force 11 7 (.force 41 61 (.force 22 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_2002002000020 : Winning 29 0x20800a 0x2002002000020 :=
  nodePacked 13 0 false
    [(0x40000000005, .force 12 14 (.force 6 9 (.force 7 11 (.force 41 61 (.force 22 60 (.force 38 54 (.force 55 4 (.fork 23 20 39)))))))),
    (0xdddf1dffd0f5fd0, .force 0 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc000080000900000, .force 0 2 (.force 12 14 (.force 4 8 (.force 6 9 (.force 41 61 (.force 38 55 (.fork 22 54 60))))))),
    (0x3220020000400000, .force 0 2 (.force 12 14 (.force 4 8 (.force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
