module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_609018_8000444000000021 : Winning 27 0x609018 0x8000444000000021 :=
  nodePacked 34 1 false
    [(0x7fefbb8bff0f6746, .force 7 11 (.force 20 23 (.fork 52 36 37))),
    (0x10001000900880, .force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))),
    (0x2000000000, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609028_8000042100000081 : Winning 27 0x609028 0x8000042100000081 :=
  nodePacked 47 1 false
    [(0x6242, .force 60 41 (.force 45 30 (.fork 44 28 46))),
    (0x7ffe7bdeff9e0d14, .force 13 14 (.fork 9 1 6))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104401409_1842080008004,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104401409_8001842000008004,
     True.intro⟩

public theorem win_609028_8000842000000081 : Winning 27 0x609028 0x8000842000000081 :=
  nodePacked 32 1 false
    [(0x6242, .force 60 41 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 30 31 45))))),
    (0x7fff7bdeff9f0d14, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_609028_d000040000000005 : Winning 27 0x609028 0xd000040000000005 :=
  nodePacked 61 1 false
    [(0xfcffadfff8f6752, .force 7 11 (.fork 37 52 53)),
    (0x30012000000880, .force 20 23 (.force 9 6 (.fork 13 1 14)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_206288008_1000222040400080,
     True.intro⟩

public theorem win_609140_8808040002000001 : Winning 27 0x609140 0x8808040002000001 :=
  nodePacked 55 1 false
    [(0x7737fbbbfd9d6eae, .fork 38 4 54),
    (0x40004000000010, .force 23 20 (.force 7 39 (.fork 3 9 11)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_184501001_8401842000008000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_184501001_8021842000008000,
     True.intro⟩

public theorem win_609140_8880040002000001 : Winning 27 0x609140 0x8880040002000001 :=
  nodePacked 51 1 false
    [(0x6537b9bbfd9f6cb6, .force 3 9 (.force 54 38 (.fork 60 41 57))),
    (0x208, .force 39 27 (.force 38 54 (.force 14 13 (.force 37 36 (.fork 26 48 50))))),
    (0x1240424400000000, .force 14 13 (.force 10 2 (.fork 9 3 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609201_812080408 : Winning 27 0x609201 0x812080408 :=
  nodePacked 51 1 false
    [(0x7777fb77e0066976, .force 23 20 (.force 39 27 (.force 55 7 (.fork 63 42 59)))),
    (0x800040000000080, .force 20 23 (.force 60 40 (.force 54 57 (.force 38 6 (.fork 4 8 55))))),
    (0x808000800d910000, .force 4 8 (.force 13 14 (.force 5 1 (.force 37 53 (.fork 7 6 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609201_8000012080408 : Winning 27 0x609201 0x8000012080408 :=
  nodePacked 35 1 false
    [(0x2080104000004176, .force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 48 37 (.fork 16 31 32)))))),
    (0xdf77edb7ed970880, .force 13 14 (.force 1 5 (.force 41 61 (.force 38 44 (.fork 4 8 55))))),
    (0x20000002000, .force 4 8 (.force 23 20 (.force 55 38 (.force 39 7 (.force 47 43 (.fork 63 31 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609201_9000020000800408 : Winning 27 0x609201 0x9000020000800408 :=
  nodePacked 43 1 false
    [(0x401000000006006, .force 4 8 (.force 38 55 (.force 51 25 (.force 6 54 (.force 7 5 (.force 39 27 (.fork 37 36 52))))))),
    (0x10000000000190, .force 13 14 (.force 5 1 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x20002000000060, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 31 16 (.force 30 18 (.force 29 28 (.fork 25 17 51)))))))),
    (0xbcef5dfff1f0800, .force 13 14 (.force 5 1 (.force 4 8 (.force 37 53 (.fork 7 6 52)))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204409201_1101020000040028,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204409201_1011020000040028,
     True.intro⟩

public theorem win_609201_b000020000000408 : Winning 27 0x609201 0xb000020000000408 :=
  nodePacked 62 1 false
    [(0xc00040000001f6, .force 14 13 (.force 30 46 (.force 26 18 (.force 16 31 (.fork 48 32 37))))),
    (0xf3ff5bfff1f0800, .force 13 14 (.force 4 8 (.force 5 1 (.force 6 7 (.fork 38 54 55))))),
    (0x80000006000, .force 23 20 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 2 46))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_216208008_1000222000410080,
     True.intro⟩

public theorem win_609201_d000020000000408 : Winning 27 0x609201 0xd000020000000408 :=
  nodePacked 61 1 false
    [(0x2680262026006, .force 23 20 (.force 4 8 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))),
    (0xfdd95dd9d1d0990, .force 13 14 (.force 29 45 (.force 25 17 (.force 5 1 (.fork 37 49 53))))),
    (0x20002000000060, .force 23 20 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 18 30 (.force 17 19 (.fork 25 29 51)))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_202618008_1222014000800,
     True.intro⟩

public theorem win_609210_70000000e0 : Winning 27 0x609210 0x70000000e0 :=
  nodePacked 39 0 false
    [(0x8000040000000101, .force 14 13 (.force 23 20 (.force 27 51 (.force 19 31 (.force 25 28 (.force 41 57 (.force 60 3 (.force 30 45 (.fork 26 18 24))))))))),
    (0x7ff77b0777076c06, .force 0 8 (.force 23 20 (.force 27 51 (.force 31 19 (.fork 63 42 47))))),
    (0x800880980008, .force 0 8 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0x8000008000000, .force 23 20 (.force 0 8 (.force 63 42 (.force 47 31 (.fork 43 3 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609210_7000000860 : Winning 27 0x609210 0x7000000860 :=
  nodePacked 39 0 false
    [(0x2440427022101, .force 23 20 (.force 55 7 (.force 51 27 (.force 63 59 (.force 43 3 (.fork 47 31 35)))))),
    (0x77f5b30bd09d448e, .force 0 8 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0x8808080008000000, .force 13 14 (.force 0 8 (.force 20 23 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609210_e0000000e0 : Winning 27 0x609210 0xe0000000e0 :=
  nodePacked 36 0 false
    [(0xff6fff0fff0f6d0f, .fork 20 23 52),
    (0x10000000100000, .force 0 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x80000000000000, .force 23 20 (.force 0 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20220804a_222020002220,
     True.intro⟩

public theorem win_609210_e000000860 : Winning 27 0x609210 0xe000000860 :=
  nodePacked 36 0 false
    [(0xffefff0fff0f658f, .fork 20 23 52),
    (0x10000000900000, .force 0 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609210_20007000000060 : Winning 27 0x609210 0x20007000000060 :=
  nodePacked 39 0 false
    [(0x101, .force 23 20 (.force 7 55 (.force 3 11 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0xff0fff0fff0f6006, .force 23 20 (.force 7 55 (.force 11 3 (.fork 8 0 10)))),
    (0xd0000000900c88, .force 0 8 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609210_2000e000000060 : Winning 27 0x609210 0x2000e000000060 :=
  nodePacked 36 0 false
    [(0xffcfff0fff0f6d8f, .fork 20 23 52),
    (0x10000000900000, .force 0 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609220_8000c000800050 : Winning 27 0x609220 0x8000c000800050 :=
  nodePacked 7 0 false
    [(0xff4fff1fff1f6d0f, .fork 37 52 53),
    (0x30000000000000, .fork 13 1 14)]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092a0_8000e000800050,
     True.intro⟩

public theorem win_609220_8000e000000050 : Winning 27 0x609220 0x8000e000000050 :=
  nodePacked 36 0 false
    [(0xff7fff0fff1f0d0d, .fork 13 1 14),
    (0x2082, .force 23 20 (.force 0 10 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))),
    (0x4000, .force 1 13 (.force 0 10 (.force 2 3 (.fork 42 62 63))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202208068_2000222020000202,
     True.intro⟩

public theorem win_609280_208024802000000 : Winning 27 0x609280 0x208024802000000 :=
  nodePacked 44 0 false
    [(0xedb7edb7fd9f6537, .fork 3 6 11),
    (0x40000000000840, .force 60 28 (.force 30 45 (.force 37 52 (.fork 26 18 48))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104405021_8020842000208000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104405021_8021842000200000,
     True.intro⟩

public theorem win_609280_208124002000000 : Winning 27 0x609280 0x208124002000000 :=
  nodePacked 35 0 false
    [(0xedb7edb7fd9f6537, .fork 3 6 11),
    (0x848, .force 13 14 (.force 5 1 (.fork 37 52 53)))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100609410_421842004000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100609410_8401842004000000,
     True.intro⟩

public theorem win_609280_248024002000000 : Winning 27 0x609280 0x248024002000000 :=
  nodePacked 60 0 false
    [(0xedb7edb7fd9f6537, .fork 3 6 11),
    (0x800000848, .force 44 28 (.force 30 45 (.force 37 52 (.fork 26 18 48))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_206018009_1000222040400080,
     True.intro⟩

public theorem win_609280_1208024002000000 : Winning 27 0x609280 0x1208024002000000 :=
  nodePacked 54 0 false
    [(0xedb7edb7fd9f6537, .fork 3 6 11),
    (0x848, .force 13 14 (.force 5 1 (.fork 37 52 53)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_184501001_8021842000008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_184501001_8401842000008000,
     True.intro⟩

public theorem win_611009_8024802080000 : Winning 27 0x611009 0x8024802080000 :=
  nodePacked 44 1 false
    [(0xc200040000000006, .force 9 6 (.force 60 28 (.fork 20 23 40))),
    (0x3df7e9b7fd96edf0, .force 2 1 (.fork 42 62 63))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104488009_8000842080200020,
     True.intro⟩

public theorem win_611018_8021004100000001 : Winning 27 0x611018 0x8021004100000001 :=
  nodePacked 58 1 false
    [(0x6bdeedbeee0eefe6, .force 20 23 (.force 28 24 (.fork 60 41 44))),
    (0x1000120011900000, .force 26 31 (.force 30 18 (.force 10 42 (.force 6 9 (.force 14 2 (.force 15 13 (.fork 7 5 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_611018_8401004100000001 : Winning 27 0x611018 0x8401004100000001 :=
  nodePacked 53 1 false
    [(0x7bdeff9eff9eed06, .force 6 9 (.fork 5 7 37)),
    (0x20000002e0, .force 20 23 (.force 28 24 (.fork 60 41 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_611201_208024802000000 : Winning 27 0x611201 0x208024802000000 :=
  nodePacked 44 1 false
    [(0xedf7ecb7ed06edf6, .force 60 28 (.fork 20 23 40)),
    (0x10010980000, .force 3 6 (.force 2 1 (.fork 42 62 63)))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104480029_8020842000208000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104480029_8021842000200000,
     True.intro⟩

public theorem win_611201_208124002000000 : Winning 27 0x611201 0x208124002000000 :=
  nodePacked 35 1 false
    [(0xc00004000000004e, .force 20 23 (.force 24 28 (.fork 48 32 36))),
    (0x2db7e9b7fd9eedb0, .force 3 6 (.force 2 1 (.fork 42 62 63)))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100688408_421842004000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100688408_8401842004000000,
     True.intro⟩

public theorem win_611201_248024002000000 : Winning 27 0x611201 0x248024002000000 :=
  nodePacked 60 1 false
    [(0xedb7ecb7fd0eedfe, .fork 20 23 40),
    (0x10800900000, .force 44 28 (.force 3 6 (.force 2 1 (.fork 42 62 63))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2000248019_1000220044400800,
     True.intro⟩

public theorem win_611201_1208024002000000 : Winning 27 0x611201 0x1208024002000000 :=
  nodePacked 54 1 false
    [(0xc00004000000004e, .force 20 23 (.force 24 28 (.fork 48 32 36))),
    (0x2db7e9b7fd9eedb0, .force 3 6 (.force 2 1 (.fork 42 62 63)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_184400049_8021842000008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_184400049_8401842000008000,
     True.intro⟩

public theorem win_614005_4044404040000 : Winning 27 0x614005 0x4044404040000 :=
  nodePacked 46 1 false
    [(0xbbbbbbbb0000bbfa, .force 30 62 (.force 20 23 (.force 28 24 (.force 29 31 (.fork 25 17 19))))),
    (0x44400000fb9a0000, .force 10 6 (.force 5 15 (.force 3 1 (.force 37 53 (.force 60 41 (.force 52 7 (.fork 48 32 56)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28600a002_2000222020200020,
     True.intro⟩

public theorem win_614005_4044004004100000 : Winning 27 0x614005 0x4044004004100000 :=
  nodePacked 58 1 false
    [(0x3b9afbbefb8ebffa, .force 48 32 (.fork 63 42 53)),
    (0x8021000100000000, .force 10 6 (.force 15 5 (.force 3 1 (.force 13 12 (.force 60 41 (.force 45 30 (.force 29 61 (.force 17 25 (.force 51 34 (.fork 19 18 35)))))))))),
    (0x40000000000, .force 10 6 (.force 5 15 (.force 48 32 (.fork 53 37 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614005_4044004004800000 : Winning 27 0x614005 0x4044004004800000 :=
  nodePacked 58 1 false
    [(0x3b9afbbefb1ebffa, .force 48 32 (.fork 63 42 53)),
    (0x8021000100000000, .force 6 10 (.force 3 1 (.force 60 41 (.force 20 40 (.force 28 24 (.fork 12 9 44)))))),
    (0x40000000000, .force 10 6 (.force 5 15 (.force 48 32 (.fork 53 37 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618009_8000802104800000 : Winning 27 0x618009 0x8000802104800000 :=
  nodePacked 42 1 false
    [(0x4000000000000006, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 34 46 (.force 51 17 (.fork 12 9 25))))))),
    (0x3fff7bdefb1e7ff0, .fork 2 1 62)]
    [] (by decide +kernel)
    True.intro

public theorem win_618009_8000820004800800 : Winning 27 0x618009 0x8000820004800800 :=
  nodePacked 56 1 false
    [(0x6ace79defb1e7056, .force 5 10 (.force 48 32 (.force 37 53 (.fork 52 7 60)))),
    (0x14300000000007a0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x1042100000000, .force 10 5 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618009_b000002080100000 : Winning 27 0x618009 0xb000002080100000 :=
  nodePacked 62 1 false
    [(0x2, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 14 42))))),
    (0x4, .force 10 5 (.force 11 7 (.force 8 9 (.force 48 32 (.force 18 33 (.force 30 26 (.force 14 46 (.fork 12 4 13)))))))),
    (0xffffbdf7f8e7ff0, .fork 2 1 42),
    (0x40000000000, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618009_d000002080100000 : Winning 27 0x618009 0xd000002080100000 :=
  nodePacked 61 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 19 35 (.fork 17 18 34)))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 13 41))))),
    (0xffffddf7f8e7ff0, .fork 1 2 41),
    (0x20000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_619001_b004002000010 : Winning 27 0x619001 0xb004002000010 :=
  nodePacked 50 1 false
    [(0x77f03b9b799e4eee, .force 63 42 (.fork 31 26 47)),
    (0x8800c42484000100, .force 13 14 (.force 20 23 (.force 60 40 (.fork 28 24 44))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206401201_1222041008000,
     True.intro⟩

public theorem win_619001_b004002000040 : Winning 27 0x619001 0xb004002000040 :=
  nodePacked 50 1 false
    [(0x77f03b9b799e4ebe, .force 63 42 (.fork 31 26 47)),
    (0x8800c42484000100, .force 13 14 (.force 20 23 (.force 60 40 (.fork 28 24 44))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206401201_1222040018000,
     True.intro⟩

public theorem win_619001_d004002000010 : Winning 27 0x619001 0xd004002000010 :=
  nodePacked 49 1 false
    [(0x7bf0fbbf799e6b0e, .force 26 31 (.force 10 5 (.fork 42 58 63))),
    (0x84000400840004e0, .force 14 13 (.force 20 23 (.force 60 40 (.fork 28 24 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_619001_d004002000040 : Winning 27 0x619001 0xd004002000040 :=
  nodePacked 49 1 false
    [(0x7bf0fbbf799e6b0e, .force 26 31 (.force 10 5 (.fork 42 58 63))),
    (0x84000400840004b0, .force 14 13 (.force 20 23 (.force 60 40 (.fork 28 24 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_619008_8000020084000801 : Winning 27 0x619008 0x8000020084000801 :=
  nodePacked 56 1 false
    [(0x6437fdbf099060b6, .force 6 9 (.force 38 54 (.force 25 51 (.force 17 29 (.fork 19 18 28))))),
    (0x1200000000060740, .force 20 23 (.force 24 28 (.force 36 48 (.force 4 52 (.force 38 55 (.force 39 37 (.fork 51 25 27))))))),
    (0x8c8000070080000, .force 9 6 (.force 13 14 (.force 5 1 (.force 37 53 (.force 52 7 (.force 48 60 (.force 36 24 (.fork 20 4 23)))))))),
    (0x4002000000, .force 20 23 (.force 24 28 (.force 9 6 (.force 48 36 (.force 52 60 (.force 37 7 (.force 5 53 (.fork 13 1 14))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_621009_8040002004102 : Winning 27 0x621009 0x8040002004102 :=
  nodePacked 59 2 false
    [(0xe7f7f8fffd0daef4, .force 20 23 (.fork 60 40 41)),
    (0x800000, .force 60 41 (.force 40 20 (.force 44 28 (.force 32 36 (.force 16 48 (.force 18 19 (.fork 26 30 31))))))),
    (0x1000010000000000, .force 23 20 (.force 6 9 (.force 43 63 (.force 11 27 (.force 7 15 (.force 39 55 (.force 5 4 (.fork 37 52 53)))))))),
    (0x20000000000, .force 23 20 (.force 43 63 (.force 27 11 (.force 31 19 (.force 26 16 (.force 30 18 (.force 28 29 (.force 60 44 (.force 15 45 (.force 37 48 (.fork 5 10 53)))))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206409800_1020008144008,
     True.intro⟩

public theorem win_621088_8044402000001 : Winning 27 0x621088 0x8044402000001 :=
  nodePacked 46 1 false
    [(0x77f7b3bbdd0dee76, .force 63 29 (.fork 23 20 43)),
    (0x8000080020900000, .force 37 52 (.force 5 53 (.fork 6 4 9)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_246001108_1000222000408080,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_246001108_1010222000408000,
     True.intro⟩

public theorem win_621088_8404402000001 : Winning 27 0x621088 0x8404402000001 :=
  nodePacked 42 1 false
    [(0xff07bb9bfd9ded06, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0xf0002000000270, .force 62 2 (.force 23 20 (.force 63 43 (.fork 60 41 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_622041_2022202000002 : Winning 27 0x622041 0x2022202000002 :=
  nodePacked 45 2 false
    [(0x7db59999fd9dddbc, .force 42 63 (.force 38 54 (.fork 34 46 51))),
    (0x48404400000000, .force 20 23 (.force 60 40 (.force 61 29 (.fork 63 42 62)))),
    (0x8000040000000000, .force 38 54 (.force 4 55 (.force 5 7 (.force 15 10 (.fork 12 8 14)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_226001402_2000222000202020,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_226001402_2020222000202000,
     True.intro⟩

public theorem win_622041_2202202000002 : Winning 27 0x622041 0x2202202000002 :=
  nodePacked 41 2 false
    [(0xeffddcddfd0ddfb4, .force 20 23 (.fork 60 3 40)),
    (0x1000010000900008, .force 42 63 (.force 38 54 (.fork 34 46 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_622088_2022202000002 : Winning 27 0x622088 0x2022202000002 :=
  nodePacked 45 0 false
    [(0xc0000d0000900005, .force 15 11 (.force 30 60 (.force 26 18 (.force 31 16 (.fork 29 28 61))))),
    (0xdfdd0dddd0ddd70, .force 23 20 (.force 61 29 (.force 63 43 (.force 42 0 (.fork 62 2 60))))),
    (0x3000000020000000, .force 23 20 (.force 63 43 (.force 55 39 (.force 51 59 (.fork 0 34 42)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_226008802_2000222000202020,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_226008802_2020222000202000,
     True.intro⟩

public theorem win_624003_4000440440000004 : Winning 27 0x624003 0x4000440440000004 :=
  nodePacked 38 3 false
    [(0xbf73bbbb9d99aee8, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x88000022041110, .force 50 26 (.force 20 23 (.force 60 40 (.fork 41 3 61))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_232001009_8000d000e0000,
     True.intro⟩

public theorem win_629040_8008044400000001 : Winning 27 0x629040 0x8008044400000001 :=
  nodePacked 46 1 false
    [(0x7747bb9bff9d6006, .force 3 9 (.force 7 11 (.force 5 4 (.fork 37 52 53)))),
    (0x30002000000fb8, .force 23 20 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_184405001_8000842000208020,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_184405001_8020842000208000,
     True.intro⟩

public theorem win_629040_8088040400000001 : Winning 27 0x629040 0x8088040400000001 :=
  nodePacked 59 1 false
    [(0x6777a9bbcd956db6, .force 25 29 (.force 28 19 (.force 3 9 (.fork 60 41 44)))),
    (0x400000000208, .force 38 54 (.force 14 13 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x1000120032080000, .force 3 9 (.force 7 11 (.force 5 4 (.fork 37 52 53))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_210609800_1101222004000000,
     True.intro⟩

public theorem win_629040_8808040400000001 : Winning 27 0x629040 0x8808040400000001 :=
  nodePacked 55 1 false
    [(0x7737fbbbfd9d6eae, .fork 38 4 54),
    (0x40000000000110, .force 25 29 (.force 28 19 (.force 3 9 (.fork 60 41 44))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_104405021_8021842000200000,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_104405021_8020842000208000,
     True.intro⟩

public theorem win_630401_444040004100000 : Winning 27 0x630401 0x444040004100000 :=
  nodePacked 62 1 false
    [(0xbbbbfbbfc980bbfe, .force 25 29 (.fork 19 18 28)),
    (0x320c0000, .force 5 15 (.force 48 32 (.force 37 53 (.force 52 7 (.force 60 56 (.force 61 63 (.fork 41 1 3)))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20401c408_1000d00020801,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20401c408_9000d00000801,
     True.intro⟩

public theorem win_630401_444040004800000 : Winning 27 0x630401 0x444040004800000 :=
  nodePacked 62 1 false
    [(0xbbbbfbbfc910bbfe, .force 25 29 (.fork 19 18 28)),
    (0x320c0000, .force 5 15 (.force 48 32 (.force 37 53 (.force 52 7 (.force 60 56 (.force 61 63 (.fork 41 1 3)))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20401c408_1000d00020081,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20401c408_9000d00000081,
     True.intro⟩

public theorem win_630401_4440040004100000 : Winning 27 0x630401 0x4440040004100000 :=
  nodePacked 50 1 false
    [(0xbbbbfbffc980fbfe, .force 19 18 (.fork 25 28 29)),
    (0x320c0000, .force 48 32 (.fork 51 34 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_630401_4440040004800000 : Winning 27 0x630401 0x4440040004800000 :=
  nodePacked 50 1 false
    [(0xbbbbfbffc910fbfe, .force 19 18 (.fork 25 28 29)),
    (0x320c0000, .force 51 34 (.fork 48 32 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_650108_1000041001011 : Winning 27 0x650108 0x1000041001011 :=
  nodePacked 36 1 false
    [(0xeff6feeb3200eee6, .force 19 17 (.force 23 20 (.fork 31 26 27))),
    (0xa0000, .force 23 20 (.force 31 26 (.force 63 43 (.force 15 47 (.force 7 11 (.force 37 52 (.fork 39 38 55))))))),
    (0x900000, .force 17 19 (.force 25 29 (.force 42 59 (.force 41 60 (.force 40 43 (.force 9 57 (.force 11 10 (.fork 26 31 56)))))))),
    (0x800048c000000, .force 17 19 (.force 23 20 (.force 60 41 (.force 63 43 (.force 62 61 (.force 42 2 (.fork 25 29 59))))))),
    (0x1000010000000000, .force 19 17 (.force 31 26 (.fork 23 20 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_650108_1001040001011 : Winning 27 0x650108 0x1001040001011 :=
  nodePacked 24 1 false
    [(0xfffeffefae0aeee6, .fork 20 23 28),
    (0x800000, .force 19 17 (.fork 28 20 25)),
    (0x10000000, .force 31 26 (.force 19 17 (.fork 23 20 27)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_140850c_80004000e000802,
     True.intro⟩

public theorem win_654001_4044404000004 : Winning 27 0x654001 0x4044404000004 :=
  nodePacked 46 1 false
    [(0xfbfbbbbbe800bbfa, .force 20 23 (.force 19 17 (.fork 28 24 25))),
    (0x130a0000, .force 20 23 (.force 60 40 (.force 48 32 (.fork 3 33 41)))),
    (0x900000, .force 17 19 (.force 30 62 (.force 29 25 (.force 12 63 (.force 15 13 (.force 60 45 (.fork 28 31 44)))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2a6008002_2000222000202020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2a6008002_2020222000202000,
     True.intro⟩

public theorem win_660208_2000202002022 : Winning 27 0x660208 0x2000202002022 :=
  nodePacked 37 0 false
    [(0xfffdffdd3990ddd5, .force 16 19 (.fork 26 30 31)),
    (0xc4090000, .force 23 20 (.force 60 41 (.force 63 43 (.force 42 0 (.fork 62 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_690108_1000081001011 : Winning 27 0x690108 0x1000081001011 :=
  nodePacked 36 1 false
    [(0xfffeffef4c90eee6, .force 17 18 (.fork 25 28 29)),
    (0x2060000, .force 23 20 (.force 43 63 (.force 41 60 (.force 40 42 (.force 44 32 (.fork 35 38 51)))))),
    (0x30000000, .force 51 35 (.force 23 20 (.force 60 41 (.force 63 43 (.force 59 55 (.force 62 61 (.fork 42 2 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_690108_1001080001011 : Winning 27 0x690108 0x1001080001011 :=
  nodePacked 24 1 false
    [(0xfffeffef6e06eee6, .fork 20 23 28),
    (0x800000, .force 17 18 (.force 51 35 (.force 56 40 (.force 60 41 (.force 57 54 (.force 59 58 (.fork 25 28 29))))))),
    (0x10000000, .force 17 18 (.force 51 35 (.force 56 40 (.force 60 41 (.force 57 54 (.force 59 58 (.fork 25 29 42)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1408548_80004000e000820,
     True.intro⟩

public theorem win_700418_1000000000808025 : Winning 27 0x700418 0x1000000000808025 :=
  nodePacked 26 1 false
    [(0xab3bdb3fbb0f3b02, .force 58 42 (.force 38 55 (.force 54 6 (.fork 50 14 62)))),
    (0x44c404c0000040c0, .force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30)))),
    (0x200000000000, .force 30 18 (.force 58 42 (.force 38 55 (.force 54 6 (.fork 50 14 62)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1281109_40012420014,
     True.intro⟩

public theorem win_700421_20040004808200 : Winning 27 0x700421 0x20040004808200 :=
  nodePacked 48 1 false
    [(0xeecee0cefa0f700e, .force 60 40 (.force 52 56 (.force 4 36 (.fork 7 6 37)))),
    (0x100000000008d0, .force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 51 34 (.force 60 40 (.fork 12 38 44))))))),
    (0x1000a2001000100, .force 32 16 (.force 40 60 (.force 36 44 (.force 4 52 (.force 6 7 (.fork 38 54 55)))))),
    (0x100000000, .force 60 40 (.force 52 56 (.force 37 7 (.force 36 4 (.force 24 12 (.force 28 16 (.force 25 19 (.force 17 29 (.force 51 34 (.fork 49 13 50)))))))))),
    (0x1000111000000000, .force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 51 34 (.force 38 12 (.force 6 54 (.fork 4 7 55))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
