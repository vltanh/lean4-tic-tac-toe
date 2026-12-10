module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21c8009_8000004e11000 : Winning 26 0x21c8009 0x8000004e11000 :=
  nodePacked 31 1 false
    [(0x4002002001022002, .force 60 40 (.force 5 10 (.force 7 11 (.force 4 6 (.force 48 33 (.fork 52 36 56)))))),
    (0x4, .force 10 5 (.force 11 7 (.force 9 8 (.force 60 40 (.force 33 48 (.force 45 30 (.fork 41 37 57))))))),
    (0xbbf4fbcd78000090, .force 5 10 (.force 1 2 (.force 13 9 (.force 33 48 (.fork 49 17 37))))),
    (0x400000000004f60, .force 60 40 (.force 1 2 (.force 45 30 (.force 33 48 (.force 49 17 (.fork 37 13 41)))))),
    (0x1041200000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 63 47 (.force 60 40 (.force 30 45 (.fork 62 46 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2288049_248004000401010 : Winning 26 0x2288049 0x248004000401010 :=
  nodePacked 60 1 false
    [(0x4426, .force 29 17 (.force 30 45 (.force 31 28 (.fork 63 42 47)))),
    (0xedb7ffbffd972b80, .force 10 5 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2288049_1048004000401010 : Winning 26 0x2288049 0x1048004000401010 :=
  nodePacked 57 1 false
    [(0x2000020000000206, .force 17 29 (.force 16 18 (.force 26 31 (.fork 48 32 37)))),
    (0xcdb7edbfed976da0, .force 41 9 (.fork 1 2 61))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_186400409_8000842000a08020,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_186400409_8020842000a08000,
     True.intro⟩

public theorem win_2289005_8042010002018 : Winning 26 0x2289005 0x8042010002018 :=
  nodePacked 47 1 false
    [(0x777773df60464fe2, .force 31 63 (.force 26 16 (.fork 27 23 24))),
    (0x8d110000, .force 10 5 (.force 29 17 (.force 46 63 (.force 45 44 (.force 30 60 (.fork 14 6 62)))))),
    (0x8880080000800000, .force 17 29 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289005_8042010004108 : Winning 26 0x2289005 0x8042010004108 :=
  nodePacked 16 1 false
    [(0xfff77bdecdd02ef2, .fork 17 18 29),
    (0x60000, .force 26 31 (.force 24 27 (.fork 48 32 36))),
    (0x20000000, .force 18 17 (.force 26 31 (.force 30 22 (.force 24 27 (.fork 48 32 36))))),
    (0x800000000000, .force 32 48 (.fork 17 18 29))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2299005_8042110004108,
     True.intro⟩

public theorem win_2289005_8042100004108 : Winning 26 0x2289005 0x8042100004108 :=
  nodePacked 47 1 false
    [(0x7ff73bde5dd52ef2, .force 29 17 (.fork 63 31 46)),
    (0x400020020000, .force 31 63 (.force 23 27 (.fork 22 20 28))),
    (0x8000000080000000, .force 17 29 (.force 16 18 (.force 28 22 (.force 60 44 (.fork 20 24 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289005_8042110002008 : Winning 26 0x2289005 0x8042110002008 :=
  nodePacked 47 1 false
    [(0x7ff73bde4dd54ff2, .force 29 17 (.fork 63 31 46)),
    (0x400020020000, .force 31 63 (.force 26 16 (.fork 27 23 24))),
    (0x80000000, .force 10 5 (.force 14 6 (.force 29 17 (.force 46 63 (.force 30 62 (.fork 45 44 60)))))),
    (0x8000000000000000, .force 10 5 (.force 14 6 (.force 4 8 (.force 17 29 (.force 18 16 (.force 50 34 (.fork 38 26 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289005_8842000004108 : Winning 26 0x2289005 0x8842000004108 :=
  nodePacked 32 1 false
    [(0xfff67bdeddd02ef2, .force 17 29 (.fork 16 18 48)),
    (0x1000000010000, .force 28 22 (.force 29 17 (.force 30 31 (.fork 60 44 45)))),
    (0x20060000, .force 22 28 (.force 23 20 (.force 31 27 (.fork 16 26 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289005_8842010002008 : Winning 26 0x2289005 0x8842010002008 :=
  nodePacked 32 1 false
    [(0xfff07bdccdd04ff2, .force 16 48 (.fork 17 18 29)),
    (0x10000, .force 4 8 (.force 10 5 (.force 6 14 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 24 27 (.fork 36 48 52))))))))))),
    (0x6000220060000, .force 4 8 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x1000000000000, .force 4 8 (.force 10 5 (.force 14 6 (.force 38 55 (.force 50 26 (.force 18 34 (.fork 17 16 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289081_800280000202a : Winning 26 0x2289081 0x800280000202a :=
  nodePacked 9 2 false
    [(0x77f7fbd7fdd74c44, .force 8 4 (.fork 42 59 63)),
    (0x8800040000000110, .force 28 22 (.force 29 17 (.force 30 31 (.fork 60 44 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289081_8002800002228 : Winning 26 0x2289081 0x8002800002228 :=
  nodePacked 1 2 false
    [(0x77f7fbd7fdd74c44, .force 8 4 (.fork 42 59 63)),
    (0x8800040000000110, .force 28 22 (.force 29 17 (.force 30 31 (.fork 60 44 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2289081_804200000202a : Winning 26 0x2289081 0x804200000202a :=
  nodePacked 9 2 false
    [(0xff777b1eec064c44, .force 4 8 (.force 22 28 (.force 23 20 (.fork 55 38 39)))),
    (0x8000c001910110, .force 29 17 (.force 28 22 (.force 60 44 (.fork 30 31 45)))),
    (0x10400000, .force 8 4 (.force 11 10 (.force 17 29 (.force 41 57 (.force 26 56 (.fork 16 18 31))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2289281_804210000202a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2289281_884200000202a,
     True.intro⟩

public theorem win_2289081_8042000002228 : Winning 26 0x2289081 0x8042000002228 :=
  nodePacked 1 2 false
    [(0xff773b0aed074044, .force 4 8 (.force 22 28 (.force 55 38 (.fork 23 20 39)))),
    (0x8040c400d00d10, .force 17 29 (.force 16 18 (.force 26 31 (.force 24 27 (.fork 48 32 36))))),
    (0x1010000000, .force 4 8 (.force 17 29 (.force 16 18 (.force 31 26 (.force 23 27 (.fork 55 38 39))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2289083_8042100002228,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2289083_8842000002228,
     True.intro⟩

public theorem win_2289081_8042100002028 : Winning 26 0x2289081 0x8042100002028 :=
  nodePacked 47 1 false
    [(0x7ff73bde5dd54d54, .force 29 17 (.fork 63 31 46)),
    (0x80004000a0020000, .force 4 8 (.force 22 28 (.force 23 20 (.fork 55 38 39))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_106089005_8842000000d08,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_106089005_8842000000708,
     True.intro⟩

public theorem win_2289081_8842000002028 : Winning 26 0x2289081 0x8842000002028 :=
  nodePacked 32 1 false
    [(0xdff65bdeddd04d54, .force 17 29 (.fork 16 18 48)),
    (0x2001200020070000, .force 4 8 (.force 22 28 (.force 55 38 (.fork 23 20 39))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102289081_884200000202a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102289081_8842000002228,
     True.intro⟩

public theorem win_240180b_8020000228104 : Winning 26 0x240180b 0x8020000228104 :=
  nodePacked 27 4 false
    [(0x7777f5ff651566f0, .force 19 28 (.force 43 59 (.fork 23 31 63))),
    (0x10080000, .force 6 9 (.force 26 24 (.force 43 59 (.force 38 54 (.force 14 50 (.force 63 23 (.force 46 29 (.fork 30 18 62)))))))),
    (0x8880080080800000, .force 28 19 (.force 24 26 (.force 16 20 (.fork 48 32 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240804d_8004004001222 : Winning 26 0x240804d 0x8004004001222 :=
  nodePacked 13 4 false
    [(0xffe0ff9df9bd0510, .force 37 49 (.fork 7 11 52)),
    (0x13002200020880, .force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0x4000000000000, .force 14 10 (.force 60 41 (.force 30 45 (.fork 62 42 46))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24081c9_8004000201e10,
     True.intro⟩

public theorem win_240804d_8004004003022 : Winning 26 0x240804d 0x8004004003022 :=
  nodePacked 9 4 false
    [(0xedf3fdbff9bf0d90, .fork 41 57 60),
    (0x1200020000000000, .force 11 7 (.fork 10 8 14)),
    (0x4000000000000, .force 14 10 (.fork 41 57 60))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240824d_8004004007022,
     True.intro⟩

public theorem win_240804d_8004004005022 : Winning 26 0x240804d 0x8004004005022 :=
  nodePacked 50 4 false
    [(0xeff0abb8e9b00d90, .force 18 34 (.force 19 28 (.force 16 17 (.fork 48 32 33)))),
    (0x10031007100f0000, .force 11 7 (.force 42 62 (.force 59 8 (.force 43 27 (.fork 63 21 23))))),
    (0x440000000000, .force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.fork 18 34 48)))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202638001_10020b4040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202638001_1002074040008,
     True.intro⟩

public theorem win_2408819_22200000780 : Winning 26 0x2408819 0x22200000780 :=
  nodePacked 45 1 false
    [(0xedb7dd900db76026, .force 19 28 (.force 60 30 (.force 51 35 (.force 38 12 (.fork 54 6 57))))),
    (0x248004db0081040, .force 60 30 (.force 20 40 (.force 21 23 (.force 42 63 (.fork 2 1 62))))),
    (0x1000000040000000, .force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408819_22204000380 : Winning 26 0x2408819 0x22204000380 :=
  nodePacked 45 1 false
    [(0xedb7cd90a9b76426, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.fork 60 30 57))))),
    (0x248104d10081040, .force 60 30 (.force 20 40 (.force 21 23 (.force 42 63 (.fork 2 1 62))))),
    (0x1000000040000000, .force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408819_222000000780 : Winning 26 0x2408819 0x222000000780 :=
  nodePacked 33 1 false
    [(0xfff6ddd0edb27066, .force 19 28 (.force 35 51 (.force 32 34 (.fork 48 16 18)))),
    (0x9000d100d0000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408819_222004000380 : Winning 26 0x2408819 0x222004000380 :=
  nodePacked 33 1 false
    [(0xfff6ddd0e9b27466, .force 19 28 (.force 35 51 (.force 32 34 (.fork 48 16 18)))),
    (0x9000d100d0000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240900b_2042100002084 : Winning 26 0x240900b 0x2042100002084 :=
  nodePacked 47 4 false
    [(0xfff57b96edb74f70, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 41 60 (.fork 9 6 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_240900b_2842000002084 : Winning 26 0x240900b 0x2842000002084 :=
  nodePacked 32 4 false
    [(0xeffd69deedb74f70, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 6 9 (.fork 38 51 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_2429041_1000044004000428 : Winning 26 0x2429041 0x1000044004000428 :=
  nodePacked 58 1 false
    [(0x288008d0080002, .force 21 29 (.force 20 23 (.force 4 8 (.force 52 36 (.force 37 7 (.fork 13 14 49)))))),
    (0x6b573b9309950984, .force 14 13 (.force 28 19 (.force 29 21 (.force 31 30 (.fork 63 46 47))))),
    (0x8080400020200210, .force 34 51 (.force 19 28 (.force 16 18 (.force 32 48 (.force 33 35 (.force 49 1 (.fork 13 14 37))))))),
    (0x2000002000, .force 19 28 (.force 16 18 (.force 21 29 (.force 20 23 (.force 4 8 (.force 36 52 (.fork 48 24 32)))))))]
    [14, 34] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_106285008_9020080430001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_106285008_d020080410001,
     True.intro⟩

public theorem win_2429041_1000044004004028 : Winning 26 0x2429041 0x1000044004004028 :=
  nodePacked 50 1 false
    [(0xe9b3fbbbe9b02b92, .force 34 51 (.force 19 28 (.fork 18 2 16))),
    (0x2400000100d0004, .force 21 29 (.force 20 23 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 51 34 49)))))),
    (0x8000000000000, .force 19 28 (.force 16 18 (.force 21 29 (.force 20 23 (.force 4 8 (.force 36 52 (.fork 48 24 32)))))))]
    [10, 34, 58] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20641a001_90400102c0008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20641a001_b040010240008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20641a001_9040810240008,
     True.intro⟩

public theorem win_2429041_1000044404000028 : Winning 26 0x2429041 0x1000044404000028 :=
  nodePacked 46 1 false
    [(0x6bfbbbbbd99d2b96, .fork 29 21 63),
    (0x8000000020200000, .force 4 8 (.force 19 28 (.force 16 18 (.force 48 32 (.force 36 24 (.force 52 20 (.force 37 7 (.fork 13 14 49)))))))),
    (0x4000000000000, .force 14 13 (.fork 29 21 63))]
    [10, 14, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_242408209_8222000201420,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_242408209_8222000201402,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_242408209_28222000201400,
     True.intro⟩

public theorem win_2429041_1400044004000028 : Winning 26 0x2429041 0x1400044004000028 :=
  nodePacked 10 1 false
    [(0xebffbbbbf9bd0b92, .fork 14 2 13),
    (0x400000002004, .force 34 51 (.force 4 8 (.force 19 28 (.force 16 18 (.force 21 29 (.force 20 23 (.force 36 52 (.fork 48 24 32))))))))]
    [14, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2429441_1400044004004028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2429441_1400044404000028,
     True.intro⟩

public theorem win_2489005_1008042010002008 : Winning 26 0x2489005 0x1008042010002008 :=
  nodePacked 38 1 false
    [(0x20000000204002, .force 5 10 (.force 4 8 (.fork 6 7 54))),
    (0xed977b9eed970990, .force 10 5 (.fork 6 14 54)),
    (0x660, .force 4 8 (.force 21 55 (.force 17 29 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))),
    (0x200000000000000, .force 54 6 (.force 4 8 (.force 21 55 (.force 29 17 (.force 63 46 (.force 23 20 (.fork 31 27 47)))))))]
    [32, 47, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200421900a_8001024880004001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200421900a_8001124080004001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200421900a_8021024080004001,
     True.intro⟩

public theorem win_2498009_1008000014241000 : Winning 26 0x2498009 0x1008000014241000 :=
  nodePacked 44 1 false
    [(0xc000040000000006, .force 7 11 (.force 52 37 (.force 32 48 (.force 36 40 (.force 4 20 (.fork 5 6 10)))))),
    (0x537e9ffe9926050, .force 2 1 (.force 11 7 (.force 42 62 (.force 8 59 (.fork 10 5 9))))),
    (0x880000000000720, .force 7 11 (.force 37 52 (.force 2 1 (.force 42 62 (.fork 32 47 48))))),
    (0x880, .force 2 1 (.force 32 48 (.force 42 62 (.force 47 37 (.force 63 31 (.force 43 23 (.fork 40 36 41))))))),
    (0x2000020000000000, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.fork 2 1 62)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_184289008_840100000a410001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_184289008_802100000a410001,
     True.intro⟩

public theorem win_2608062_2004001219 : Winning 26 0x2608062 0x2004001219 :=
  nodePacked 8 2 false
    [(0xcef7ddd301104484, .force 28 19 (.force 29 17 (.force 30 31 (.force 61 41 (.fork 45 13 60))))),
    (0x1000200460002800, .force 42 59 (.force 28 19 (.force 20 23 (.force 24 16 (.force 41 61 (.fork 40 43 56)))))),
    (0x8988d0000, .force 42 59 (.force 29 17 (.force 62 2 (.force 61 41 (.force 45 13 (.fork 60 30 63)))))),
    (0x20000, .force 19 28 (.force 23 20 (.force 31 27 (.force 42 59 (.force 61 41 (.force 62 2 (.fork 63 47 60))))))),
    (0x2108020000000000, .force 17 29 (.force 19 28 (.force 18 16 (.force 38 54 (.force 42 59 (.force 2 62 (.fork 34 46 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2909005_80000d0000002108 : Winning 26 0x2909005 0x80000d0000002108 :=
  nodePacked 41 1 false
    [(0x5ef7d0bbdc0d4ef2, .force 21 22 (.force 17 29 (.fork 51 34 38))),
    (0x8204420020000, .force 5 10 (.force 21 22 (.force 61 1 (.force 53 37 (.fork 57 9 49))))),
    (0x2000000000600000, .force 51 38 (.force 27 39 (.force 24 26 (.force 16 28 (.fork 48 32 36)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2009205009_800d000108012,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2009205009_1800d000008012,
     True.intro⟩

public theorem win_290d001_80000d0000002108 : Winning 26 0x290d001 0x80000d0000002108 :=
  nodePacked 41 1 false
    [(0x1ef7d0bbdc0d0ef2, .force 21 22 (.force 17 29 (.fork 51 34 38))),
    (0x6000200420620004, .force 38 51 (.force 26 50 (.force 48 37 (.fork 24 27 36)))),
    (0x8004000000000, .force 5 10 (.force 21 22 (.force 61 1 (.force 53 37 (.fork 57 9 49)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_200920100d_800d000108012,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_200920100d_1800d000008012,
     True.intro⟩

public theorem win_2a09081_800800200000202a : Winning 26 0x2a09081 0x800800200000202a :=
  nodePacked 9 2 false
    [(0x7f77ff07fd574c44, .force 55 39 (.fork 4 8 38)),
    (0xd000000110, .force 17 29 (.force 22 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [19, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a09281_800800200008202a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a09281_800800280000202a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a09281_808800200000202a,
     True.intro⟩

public theorem win_2a09081_8008002000002228 : Winning 26 0x2a09081 0x8008002000002228 :=
  nodePacked 1 2 false
    [(0x7f77ff07fd574c44, .force 55 39 (.fork 4 8 38)),
    (0xd000000110, .force 20 22 (.force 29 17 (.force 60 40 (.force 30 45 (.fork 28 31 44)))))]
    [19, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a09083_8008002000082228,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a09083_8008002800002228,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a09083_8088002000002228,
     True.intro⟩

public theorem win_2a09081_8008002000082028 : Winning 26 0x2a09081 0x8008002000082028 :=
  nodePacked 35 1 false
    [(0x7f77ff07fd574c44, .force 55 39 (.fork 4 8 38)),
    (0xd000000110, .force 20 22 (.force 29 17 (.force 60 40 (.force 30 45 (.fork 28 31 44)))))]
    [1, 9, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104509018_1001004000014045,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104509018_1001004000014441,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104509018_1011004000014041,
     True.intro⟩

public theorem win_2a09081_8008002800002028 : Winning 26 0x2a09081 0x8008002800002028 :=
  nodePacked 19 1 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x800000010500000, .force 55 39 (.fork 4 8 38))]
    [1, 9, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89081_800800280000202a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89081_8008002800002228,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a89081_8088002800002028,
     True.intro⟩

public theorem win_2a09081_8088002000002028 : Winning 26 0x2a09081 0x8088002000002028 :=
  nodePacked 59 1 false
    [(0x7777fbd7fd574c44, .fork 8 4 42),
    (0x40000000110, .force 22 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [1, 9, 19, 35] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22460a008_800022208a800000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22460a008_8000222082880000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22460a008_8000222082800200,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_22460a008_8200222082800000,
     True.intro⟩

public theorem win_6600160_400004b011 : Winning 26 0x6600160 0x400004b011 :=
  nodePacked 14 1 false
    [(0xf3fffbbff99b0a8a, .force 42 59 (.fork 10 2 58)),
    (0xc00040000000404, .force 20 23 (.force 28 19 (.fork 16 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6600160_400004d011 : Winning 26 0x6600160 0x400004d011 :=
  nodePacked 13 1 false
    [(0xffddff9ff99b0e8e, .fork 37 49 53),
    (0x22002000000000, .force 9 1 (.force 42 59 (.fork 10 11 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201c09_100070004010020 : Winning 26 0x100201c09 0x100070004010020 :=
  nodePacked 43 1 false
    [(0xfefff0fefbdee0c6, .fork 8 4 9),
    (0x210, .force 23 63 (.force 27 59 (.force 19 31 (.force 51 35 (.fork 15 7 39)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208004940c_4000840044404020,
     True.intro⟩

public theorem win_100201c09_1000e0004010020 : Winning 26 0x100201c09 0x1000e0004010020 :=
  nodePacked 40 1 false
    [(0xfefff0fefbdee0c6, .fork 8 4 9),
    (0x310, .force 44 36 (.fork 60 20 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_100209083_842000400034 : Winning 26 0x100209083 0x842000400034 :=
  nodePacked 62 3 false
    [(0x101000084010808, .force 14 13 (.force 61 41 (.force 60 63 (.fork 30 45 46)))),
    (0x9efe79de7b9e6740, .force 16 48 (.force 41 61 (.force 26 31 (.fork 11 3 56)))),
    (0x2000020000000000, .force 3 11 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100209083_10842000400024 : Winning 26 0x100209083 0x10842000400024 :=
  nodePacked 62 3 false
    [(0x3101020084010808, .force 4 8 (.force 38 55 (.force 14 13 (.force 25 51 (.force 29 17 (.fork 46 30 63)))))),
    (0x8eee79de7b9e6750, .force 16 48 (.force 41 61 (.force 26 31 (.fork 11 3 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10022100b_8001024800000014 : Winning 26 0x10022100b 0x8001024800000014 :=
  nodePacked 44 5 false
    [(0x6bdeeca6efcdefe0, .force 60 28 (.fork 40 20 36)),
    (0x1000011010100000, .force 9 6 (.force 25 29 (.force 49 33 (.fork 13 5 37))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900301019_8021124000000102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900301019_8401124000000102,
     True.intro⟩

public theorem win_10022100b_8001124000000014 : Winning 26 0x10022100b 0x8001124000000014 :=
  nodePacked 35 5 false
    [(0x7bd6edb2ffd5efe0, .fork 51 19 34),
    (0x8000400080000, .force 9 6 (.force 25 29 (.force 49 33 (.fork 13 5 37))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90022100b_8021124000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90022100b_8401124000000014,
     True.intro⟩

public theorem win_10022100b_8021024000000014 : Winning 26 0x10022100b 0x8021024000000014 :=
  nodePacked 58 5 false
    [(0x7350edb0ffddefe0, .force 34 51 (.fork 33 35 49)),
    (0xe000600000000, .force 25 29 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 26 59)))))),
    (0x880000000000000, .force 33 49 (.fork 34 35 51))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_102a300204000_8024284004000008,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_102a300204000_8024204004800008,
     True.intro⟩

public theorem win_10022100b_8401024000000014 : Winning 26 0x10022100b 0x8401024000000014 :=
  nodePacked 53 5 false
    [(0x7bd0edb0ffddefe0, .force 33 49 (.fork 34 35 51)),
    (0xe000600000000, .force 9 6 (.fork 5 13 37))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002a00035_4028048000428000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002a00035_4028040008428000,
     True.intro⟩

public theorem win_1002c1021_b000e00000008 : Winning 26 0x1002c1021 0xb000e00000008 :=
  nodePacked 50 1 false
    [(0x2620802000000002, .force 17 16 (.force 63 42 (.fork 29 25 46))),
    (0x59d07bd0ffd1efd4, .force 37 53 (.fork 42 47 63)),
    (0x8000040000000000, .force 4 8 (.force 15 10 (.force 14 13 (.fork 38 26 55))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20282c0011_d7410000,
     True.intro⟩

public theorem win_1002c1021_d000e00000008 : Winning 26 0x1002c1021 0xd000e00000008 :=
  nodePacked 49 1 false
    [(0x7bd07bd0ffd3efd6, .force 37 53 (.fork 42 47 63)),
    (0x8420842000000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 28 25 (.fork 20 23 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040900b_842002002084 : Winning 26 0x10040900b 0x842002002084 :=
  nodePacked 49 4 false
    [(0x1000200070070, .force 60 41 (.force 45 30 (.force 40 20 (.fork 44 28 36)))),
    (0xfffc7bdcfdb84e00, .force 8 4 (.force 48 16 (.fork 33 17 18)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_6021700008_8021401000801040,
     True.intro⟩

public theorem win_10040900b_2842000002084 : Winning 26 0x10040900b 0x2842000002084 :=
  nodePacked 25 4 false
    [(0xeffd69deedb74f70, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 6 9 (.fork 38 51 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_100409809_842002000184 : Winning 26 0x100409809 0x842002000184 :=
  nodePacked 59 1 false
    [(0xe5fd40ceadaf4472, .force 60 41 (.force 45 30 (.force 40 20 (.fork 44 28 36)))),
    (0x1200331010100200, .force 10 5 (.force 48 16 (.force 43 27 (.force 63 23 (.force 33 18 (.force 34 35 (.fork 51 17 55))))))),
    (0x2080040000000, .force 13 14 (.force 60 41 (.force 40 20 (.fork 44 28 36))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_17000628000_1048008400100021,
     True.intro⟩

public theorem win_100409809_800842000000184 : Winning 26 0x100409809 0x800842000000184 :=
  nodePacked 25 1 false
    [(0xf7f77b96edb76672, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 41 60 (.fork 9 6 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040c109_800042002002084 : Winning 26 0x10040c109 0x800042002002084 :=
  nodePacked 49 1 false
    [(0xf7ddf3def59f0002, .force 10 5 (.force 9 11 (.fork 12 4 6))),
    (0x20080008201e70, .force 48 16 (.force 51 50 (.force 35 19 (.fork 34 17 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004e8008_b000000e00010000 : Winning 26 0x1004e8008 0xb000000e00010000 :=
  nodePacked 62 0 false
    [(0xfeeffd0bbb07777, .force 7 11 (.force 26 30 (.fork 37 48 52))),
    (0x11002044000880, .force 2 42 (.force 0 1 (.force 10 5 (.force 6 14 (.force 38 54 (.force 25 28 (.fork 12 9 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004e8008_d000000e00010000 : Winning 26 0x1004e8008 0xd000000e00010000 :=
  nodePacked 61 0 false
    [(0xeeeffd0bbb07777, .force 7 11 (.force 37 52 (.fork 26 30 48))),
    (0x110000000000880, .force 25 28 (.force 29 21 (.force 13 45 (.force 37 49 (.fork 26 30 48))))),
    (0x44000000, .force 7 11 (.force 37 52 (.force 25 28 (.force 13 49 (.fork 29 21 45))))),
    (0x1002000000000, .force 25 28 (.force 21 29 (.force 11 7 (.force 41 1 (.fork 26 30 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100600c09_100070004010004 : Winning 26 0x100600c09 0x100070004010004 :=
  nodePacked 43 1 false
    [(0xfefff0fefa9e7252, .fork 15 5 7),
    (0x10080a0, .force 8 9 (.fork 23 20 63))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1502205001_d46000002010,
     True.intro⟩

public theorem win_100600c09_1000e0004010004 : Winning 26 0x100600c09 0x1000e0004010004 :=
  nodePacked 40 1 false
    [(0xfefff0fefb9e7352, .fork 15 5 7),
    (0x80a0, .fork 20 23 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_100601029_1064400000042 : Winning 26 0x100601029 0x1064400000042 :=
  nodePacked 46 2 false
    [(0x7ffea0b2df0fef94, .force 23 20 (.fork 63 29 43)),
    (0x8000000020900000, .force 15 10 (.force 7 11 (.fork 37 52 53)))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6010029041_10000000a6204020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6010029041_1000000027204020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6010029041_100000002e204020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6010029041_1000000026214020,
     True.intro⟩

public theorem win_100601029_1064800000042 : Winning 26 0x100601029 0x1064800000042 :=
  nodePacked 44 2 false
    [(0xeffea0b2ef0fef94, .force 20 23 (.fork 60 28 40)),
    (0x1000080010900000, .force 40 36 (.force 37 53 (.force 15 10 (.fork 7 11 52))))]
    [34, 40, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_902201029_1174000000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_902201029_1164400000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_902201029_11e4000000210,
     True.intro⟩

public theorem win_100601029_1074000000042 : Winning 26 0x100601029 0x1074000000042 :=
  nodePacked 43 2 false
    [(0x7ffea0b2ff0fef94, .fork 23 20 63),
    (0x8000000000900000, .force 15 10 (.force 7 11 (.fork 37 52 53)))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6018009041_1000000027204020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6018009041_1000000087204020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6018009041_1000000007214020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6018009041_1000000007224020,
     True.intro⟩

public theorem win_100601029_10e4000000042 : Winning 26 0x100601029 0x10e4000000042 :=
  nodePacked 40 2 false
    [(0xeffea0b2ff0fef94, .fork 20 23 60),
    (0x1000000800900000, .force 44 36 (.force 37 53 (.force 15 10 (.fork 7 11 52))))]
    [34, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_502201029_1474000000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_502201029_1464800000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_502201029_14e4000000210,
     True.intro⟩

end TicTacToe.Qubic
