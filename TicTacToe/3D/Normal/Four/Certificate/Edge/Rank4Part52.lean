module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208081_80120800000000 : Winning 29 0x208081 0x80120800000000 :=
  nodePacked 38 1 false
    [(0xff0fed97ff9f7b0e, .force 5 10 (.force 6 4 (.force 22 54 (.fork 37 52 53)))),
    (0x70002000400470, .force 3 11 (.force 2 1 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 27 39 (.force 50 18 (.fork 14 13 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_80124000000000 : Winning 29 0x208081 0x80124000000000 :=
  nodePacked 35 1 false
    [(0x7f7f20037f5f7776, .force 63 42 (.force 47 31 (.force 43 39 (.fork 3 11 23)))),
    (0x808, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x8000cdb480800000, .force 3 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_80222000000000 : Winning 29 0x208081 0x80222000000000 :=
  nodePacked 33 1 false
    [(0x3676, .force 63 42 (.force 47 31 (.force 3 11 (.force 43 23 (.force 35 39 (.force 32 34 (.fork 48 16 18))))))),
    (0x8, .force 63 42 (.force 5 10 (.force 4 6 (.force 12 8 (.force 29 46 (.force 25 17 (.force 38 51 (.force 14 13 (.force 26 50 (.fork 31 16 47)))))))))),
    (0xfe7fddddfbdf4100, .force 5 10 (.force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13))))),
    (0x800, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 3 (.force 17 19 (.force 51 34 (.fork 49 1 50))))))))),
    (0x100000004000000, .force 10 5 (.force 11 3 (.force 8 9 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_b0020000000000 : Winning 29 0x208081 0xb0020000000000 :=
  nodePacked 54 1 false
    [(0x100000000007a5e, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 51 57 (.force 38 6 (.fork 34 17 46))))))))),
    (0xfe0ffdfffbdf0100, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x4000000, .force 42 63 (.force 5 10 (.force 6 4 (.force 22 38 (.force 2 62 (.fork 3 1 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_d0020000000000 : Winning 29 0x208081 0xd0020000000000 :=
  nodePacked 53 1 false
    [(0xff0ffddfffdf7b5e, .fork 5 10 37),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.fork 48 37 58)))),
    (0x2000000000, .force 5 10 (.force 6 4 (.force 3 11 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_e0020000000000 : Winning 29 0x208081 0xe0020000000000 :=
  nodePacked 52 1 false
    [(0xff0fddcdff0f7b0e, .force 22 37 (.force 20 23 (.force 5 10 (.fork 4 6 36)))),
    (0x201200900470, .force 63 42 (.force 31 47 (.force 26 16 (.fork 37 22 48)))),
    (0x2000400000, .force 5 10 (.force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_100022000000020 : Winning 29 0x208081 0x100022000000020 :=
  nodePacked 12 1 false
    [(0x7077d999d9dd664e, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x888004004000110, .force 11 3 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))),
    (0x600000422020000, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x40000000000, .force 4 8 (.force 11 3 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0x8000000000000000, .force 4 8 (.force 11 3 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51)))))))))]
    [11, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_100022000000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_100022200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_100222000000020,
     True.intro⟩

public theorem win_208081_280020000000200 : Winning 29 0x208081 0x280020000000200 :=
  nodePacked 25 1 false
    [(0x7577e9b3dddd6c6e, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x808104c20021110, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x8000040000000000, .force 17 29 (.force 51 34 (.force 5 10 (.force 4 6 (.fork 12 8 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_280020002000000 : Winning 29 0x208081 0x280020002000000 :=
  nodePacked 9 1 false
    [(0xfd7ffdfffddf7056, .force 10 5 (.fork 11 3 8)),
    (0x808, .force 5 10 (.force 4 6 (.force 13 1 (.fork 12 8 14)))),
    (0x520, .force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1080020000000008 : Winning 29 0x208081 0x1080020000000008 :=
  nodePacked 22 1 false
    [(0xef4ffddfff9f7b56, .force 5 10 (.fork 37 52 53)),
    (0x20000000000420, .force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 52)))),
    (0x10002000000000, .force 5 10 (.force 4 6 (.force 12 8 (.force 14 13 (.force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_1080020000000020 : Winning 29 0x208081 0x1080020000000020 :=
  nodePacked 22 1 false
    [(0x6f7ff0ffff0f7756, .force 23 20 (.force 63 42 (.fork 3 11 43))),
    (0x90000900808, .force 37 52 (.force 42 63 (.force 32 47 (.fork 48 16 26)))),
    (0x8000040000000000, .force 20 23 (.force 37 52 (.force 48 26 (.force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 51 34 (.fork 49 13 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_2000022000000020 : Winning 29 0x208081 0x2000022000000020 :=
  nodePacked 25 1 false
    [(0x5777d95955555f5e, .force 17 29 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59))))),
    (0x800008488882000, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 11 3 (.force 42 63 (.force 8 59 (.force 12 4 (.force 10 9 (.force 26 58 (.force 27 24 (.fork 51 38 39)))))))),
    (0x8000040000000000, .force 17 29 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 38 4 12))))),
    (0x8000000000000, .force 11 3 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 31 16 47))))))))),
    (0x80000000000000, .force 11 3 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 14 13 (.force 38 51 (.force 26 50 (.fork 31 16 47)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605008_1000e000000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605008_10007000000040,
     True.intro⟩

public theorem win_208081_4000022000000020 : Winning 29 0x208081 0x4000022000000020 :=
  nodePacked 51 1 false
    [(0x3777d95d77577f5e, .force 39 27 (.force 55 23 (.fork 63 42 59))),
    (0x80008088880000, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800040000000000, .force 39 27 (.force 55 23 (.force 38 4 (.force 17 34 (.fork 25 12 29)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_8000010080008080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_8000810000008080,
     True.intro⟩

public theorem win_208081_8000022000000020 : Winning 29 0x208081 0x8000022000000020 :=
  nodePacked 51 1 false
    [(0x7f77d51955556f46, .force 39 27 (.force 55 23 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x80008, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.force 48 32 (.force 50 49 (.fork 38 12 14)))))))),
    (0x8008c0aa801010, .force 34 17 (.force 3 11 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))),
    (0x400020000, .force 3 11 (.force 19 35 (.force 2 1 (.force 27 39 (.force 23 31 (.force 22 20 (.force 25 28 (.force 42 62 (.force 8 59 (.fork 12 4 38))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_8000020080008080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400028_8000820000008080,
     True.intro⟩

public theorem win_208081_8010020000000004 : Winning 29 0x208081 0x8010020000000004 :=
  nodePacked 48 1 false
    [(0x7feefdde7bde7f7a, .force 16 32 (.fork 26 31 37)),
    (0x180010000, .force 37 26 (.fork 5 10 53)),
    (0x2004000000, .force 16 32 (.force 11 3 (.force 10 5 (.force 8 9 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8010020000000010 : Winning 29 0x208081 0x8010020000000010 :=
  nodePacked 20 1 false
    [(0x6feed0dc33027f66, .force 22 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0x2902c80c0008, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.force 39 38 (.fork 23 22 55)))))))),
    (0x1000100010000, .force 5 10 (.force 23 22 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 37 49 53))))))))),
    (0x1000000000c00000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 12 36 (.force 13 14 (.force 1 9 (.fork 3 2 11))))))))),
    (0x4000000, .force 5 10 (.force 11 3 (.force 23 22 (.force 60 40 (.force 39 55 (.force 51 27 (.force 17 34 (.force 25 29 (.force 37 53 (.force 54 57 (.fork 38 12 36))))))))))),
    (0x42000000000, .force 3 11 (.force 2 1 (.force 23 22 (.force 39 55 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8010020000000020 : Winning 29 0x208081 0x8010020000000020 :=
  nodePacked 51 1 false
    [(0x7f67b53b55556f46, .force 39 27 (.force 55 23 (.force 17 34 (.force 25 29 (.fork 38 4 12))))),
    (0x80008, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x8048c0aa801010, .force 34 17 (.force 3 11 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))),
    (0x400020000, .force 39 27 (.force 55 23 (.force 38 4 (.force 12 25 (.force 14 13 (.force 26 50 (.fork 37 36 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8010020000000040 : Winning 29 0x208081 0x8010020000000040 :=
  nodePacked 12 1 false
    [(0x7feffdefffcf6006, .force 8 4 (.force 10 5 (.fork 11 3 9))),
    (0x1000100e28, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x110, .force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.force 25 51 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8010020000000400 : Winning 29 0x208081 0x8010020000000400 :=
  nodePacked 51 1 false
    [(0x7fe6bd5a00dc6b7e, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x8088001000, .force 34 17 (.force 3 11 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))),
    (0x1402577030000, .force 39 27 (.force 55 23 (.force 4 38 (.force 6 5 (.force 12 8 (.fork 3 9 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8080020000000020 : Winning 29 0x208081 0x8080020000000020 :=
  nodePacked 51 1 false
    [(0x7f76bd5a00dc6f5e, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x40a0fb011000, .force 34 17 (.force 3 11 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))),
    (0x400020000, .force 27 39 (.force 3 11 (.force 19 35 (.force 31 23 (.force 26 16 (.force 25 24 (.force 37 48 (.fork 22 28 52)))))))),
    (0x1000104000000, .force 17 34 (.force 27 39 (.force 25 29 (.force 12 38 (.force 11 3 (.force 8 4 (.fork 59 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8080020000000400 : Winning 29 0x208081 0x8080020000000400 :=
  nodePacked 51 1 false
    [(0x7f76bd5a00dc6b7e, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x40a0fb011000, .force 34 17 (.force 3 11 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))),
    (0x400020000, .force 3 11 (.force 19 35 (.force 27 39 (.force 31 23 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 25 24 28)))))))),
    (0x1000104000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 6 5 (.fork 3 9 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208081_8088020000000000 : Winning 29 0x208081 0x8088020000000000 :=
  nodePacked 59 1 false
    [(0x3a02, .force 5 10 (.force 4 6 (.force 37 53 (.force 52 22 (.force 20 36 (.force 60 40 (.fork 48 26 56))))))),
    (0x400c, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 25 (.fork 4 6 12))))))),
    (0x50, .force 5 10 (.force 37 53 (.force 48 26 (.force 52 22 (.force 32 16 (.force 42 47 (.force 25 8 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 3 2 11))))))))))),
    (0x7677fdfffbdf0100, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x4000000, .force 5 10 (.force 4 6 (.force 37 53 (.force 52 22 (.force 20 36 (.force 11 3 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 47 (.fork 8 12 25))))))))))),
    (0x100000000000000, .force 5 10 (.force 4 6 (.force 37 53 (.force 52 22 (.force 20 36 (.force 11 3 (.force 60 40 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 8 12 25)))))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_224208000_8222080000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_224208000_8222000010000,
     True.intro⟩

public theorem win_208081_8880020000000000 : Winning 29 0x208081 0x8880020000000000 :=
  nodePacked 51 1 false
    [(0x7777a9b3dddd6a0e, .force 5 10 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 4 6 8))))),
    (0x1570, .force 17 34 (.force 3 11 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))),
    (0x544c22020000, .force 5 10 (.force 6 4 (.force 3 11 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208401_2004010020 : Winning 29 0x208401 0x2004010020 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xfffbff9ffbde0010, .force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8)))),
    (0x4004000007bc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208401_1000004010020 : Winning 29 0x208401 0x1000004010020 :=
  nodePacked 3 1 false
    [(0x6, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))),
    (0x5bd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xfffefffffbde2000, .force 11 7 (.force 2 1 (.force 9 8 (.fork 6 12 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_80004000000011 : Winning 29 0x208408 0x80004000000011 :=
  nodePacked 12 1 false
    [(0xff7fffbfffdf09a2, .force 6 9 (.fork 14 2 13)),
    (0x6004, .force 11 7 (.fork 9 6 8))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209488_80004000000851),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_80004000000211,
     True.intro⟩

public theorem win_208408_80004000000030 : Winning 29 0x208408 0x80004000000030 :=
  nodePacked 6 0 false
    [(0xff7fff3fff5f6007, .force 11 7 (.fork 9 8 12)),
    (0x8000801980, .force 2 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))),
    (0x200, .force 2 14 (.force 1 0 (.force 11 7 (.force 41 61 (.force 26 56 (.force 42 58 (.fork 22 60 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_8400000a : Winning 29 0x208801 0x8400000a :=
  nodePacked 12 2 false
    [(0xffffffff7bdf60c4, .force 8 4 (.fork 10 5 9)),
    (0x110, .force 13 14 (.force 5 10 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x620, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_84000022 : Winning 29 0x208801 0x84000022 :=
  nodePacked 51 2 false
    [(0x7377f37f73df51dc, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x400040000000400, .force 17 34 (.force 25 29 (.force 27 39 (.force 38 12 (.force 55 4 (.fork 59 43 63)))))),
    (0x8880088008000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 9 10 (.fork 3 6 7))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_8000008002022,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_8000008002220,
     True.intro⟩

public theorem win_208801_84000024 : Winning 29 0x208801 0x84000024 :=
  nodePacked 51 1 false
    [(0x7777737773df77da, .force 27 39 (.force 59 43 (.fork 63 42 55))),
    (0x8880888808000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 9 10 (.fork 3 6 7)))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 27 39 (.force 38 12 (.force 55 4 (.fork 59 43 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_84000028 : Winning 29 0x208801 0x84000028 :=
  nodePacked 51 1 false
    [(0x7377f37f73df73d6, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x400040000000400, .force 17 34 (.force 25 29 (.force 27 39 (.force 38 12 (.force 55 4 (.fork 59 43 63)))))),
    (0x8880088008000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 9 10 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 14 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_84000030 : Winning 29 0x208801 0x84000030 :=
  nodePacked 51 1 false
    [(0x7377f37f73df730e, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x40, .force 7 3 (.force 27 39 (.force 63 42 (.fork 59 43 55)))),
    (0x8c80088008000400, .force 17 34 (.force 25 29 (.force 12 38 (.force 3 7 (.force 6 9 (.force 1 2 (.force 49 33 (.fork 13 14 37)))))))),
    (0x40000000000, .force 39 27 (.force 17 34 (.force 7 3 (.force 23 55 (.force 22 20 (.force 25 29 (.force 38 12 (.fork 37 36 52))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_8200028002000,
     True.intro⟩

public theorem win_208801_84000060 : Winning 29 0x208801 0x84000060 :=
  nodePacked 51 1 false
    [(0x7377f37f73df730e, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x10, .force 7 3 (.force 27 39 (.force 63 42 (.fork 59 43 55)))),
    (0x480088008000400, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800040000000000, .force 7 3 (.force 39 27 (.force 23 55 (.force 22 20 (.force 37 52 (.force 17 34 (.force 25 29 (.fork 38 12 36))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_2008000028002000,
     True.intro⟩

public theorem win_208801_84000082 : Winning 29 0x208801 0x84000082 :=
  nodePacked 12 2 false
    [(0xffffffff7bdf600c, .force 8 4 (.fork 10 5 9)),
    (0x110, .force 13 14 (.force 5 10 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x660, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_840000a0 : Winning 29 0x208801 0x840000a0 :=
  nodePacked 51 1 false
    [(0x7377f37f735f730e, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x480088008800400, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 27 39 (.force 59 43 (.force 55 63 (.fork 38 4 12)))))),
    (0x800000000000000, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8000000000000000, .force 17 34 (.force 25 29 (.force 27 39 (.force 59 43 (.force 12 38 (.fork 8 4 42))))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_8200028002000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_2008000028002000,
     True.intro⟩

public theorem win_208801_84000402 : Winning 29 0x208801 0x84000402 :=
  nodePacked 51 2 false
    [(0x7377737773df73fc, .force 27 39 (.force 59 43 (.fork 63 42 55))),
    (0xc00888808000000, .force 42 63 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080000000000000, .force 17 34 (.force 25 29 (.force 27 39 (.force 12 38 (.force 8 4 (.fork 59 42 43))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_b000008000020,
     True.intro⟩

public theorem win_208801_4084004000 : Winning 29 0x208801 0x4084004000 :=
  nodePacked 50 1 false
    [(0x2000000008a, .force 5 10 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 27 39 (.force 17 34 (.force 25 29 (.fork 59 8 43)))))))))),
    (0x4, .force 10 5 (.force 3 7 (.force 8 9 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 48 33 49)))))))))),
    (0xffbf0bf7b8f3330, .force 42 63 (.force 3 7 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))),
    (0x2000080000000440, .force 3 7 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0xd000050000500000, .force 10 5 (.force 3 7 (.force 1 2 (.force 9 8 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 51 34 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_20084000020 : Winning 29 0x208801 0x20084000020 :=
  nodePacked 51 1 false
    [(0x7377f07f73df73de, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x8c800d8008000400, .force 17 34 (.force 25 29 (.force 3 7 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_40084000002 : Winning 29 0x208801 0x40084000002 :=
  nodePacked 51 2 false
    [(0x7377b33b01dd63ec, .force 17 34 (.force 25 29 (.force 27 39 (.force 38 12 (.force 55 4 (.fork 59 43 63)))))),
    (0x10, .force 17 34 (.force 25 29 (.force 3 7 (.force 39 27 (.force 38 12 (.force 37 36 (.fork 5 10 53))))))),
    (0x8800484470021000, .force 39 27 (.force 7 3 (.force 23 55 (.force 22 20 (.force 37 52 (.fork 5 10 53)))))),
    (0x400000002000000, .force 10 5 (.force 27 39 (.force 59 43 (.force 55 63 (.force 4 38 (.fork 8 9 12)))))),
    (0x80008008000000, .force 3 7 (.force 17 34 (.force 25 29 (.force 10 5 (.force 9 8 (.fork 12 6 38))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_b000008000020,
     True.intro⟩

public theorem win_208801_40084000020 : Winning 29 0x208801 0x40084000020 :=
  nodePacked 51 1 false
    [(0x70003000c62ce, .force 17 34 (.force 25 29 (.force 27 39 (.force 59 43 (.force 38 12 (.fork 55 4 63)))))),
    (0x10, .force 39 27 (.force 17 34 (.force 7 3 (.force 23 55 (.force 22 20 (.force 25 29 (.force 38 12 (.fork 37 36 52)))))))),
    (0xfbf0fbb07bd11100, .force 34 17 (.force 3 7 (.force 2 1 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))),
    (0x4c00020000, .force 3 7 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 39 (.fork 43 59 63)))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_b000008002000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002428000_d000008002000,
     True.intro⟩

public theorem win_208801_4000084004000 : Winning 29 0x208801 0x4000084004000 :=
  nodePacked 38 1 false
    [(0xff7bffbf7bdf20ce, .force 4 55 (.force 10 5 (.fork 8 9 12))),
    (0x80000000001730, .force 3 7 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_1000000084000020 : Winning 29 0x208801 0x1000000084000020 :=
  nodePacked 51 1 false
    [(0x6377f37f73df73de, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x8c800c8008000400, .force 3 7 (.force 1 2 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801_8000000084000020 : Winning 29 0x208801 0x8000000084000020 :=
  nodePacked 51 1 false
    [(0x70002000d00c6, .force 17 34 (.force 25 29 (.force 27 39 (.force 59 43 (.force 8 42 (.fork 12 4 38)))))),
    (0x800000008, .force 17 34 (.force 25 29 (.force 27 39 (.force 12 38 (.force 8 4 (.fork 59 42 43)))))),
    (0x10, .force 17 34 (.force 25 29 (.force 12 38 (.force 3 7 (.force 6 9 (.force 1 2 (.force 49 33 (.fork 13 14 37)))))))),
    (0x7ff0fff17bd07700, .force 3 7 (.force 1 2 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x400020000, .force 27 39 (.force 43 59 (.force 3 7 (.force 1 2 (.force 41 61 (.force 40 42 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_200000002c : Winning 29 0x209080 0x200000002c :=
  nodePacked 0 1 false
    [(0x7777bb97ddd56e42, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880048020a0110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x8000400020000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51)))))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.force 25 51 (.force 29 17 (.fork 63 46 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000000038 : Winning 29 0x209080 0x2000000038 :=
  nodePacked 63 0 false
    [(0x7777bb1bd55d6f47, .force 29 46 (.force 25 17 (.force 51 38 (.force 39 27 (.fork 55 23 59))))),
    (0x88804c40a820000, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x400020000000, .force 31 47 (.force 26 16 (.force 14 13 (.force 42 0 (.force 58 10 (.force 48 53 (.force 24 36 (.force 38 50 (.fork 25 27 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000000068 : Winning 29 0x209080 0x2000000068 :=
  nodePacked 63 0 false
    [(0x2fff0ddf0f9f0f17, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000b200d0406000, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 31 47 (.force 26 16 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000000128 : Winning 29 0x209080 0x2000000128 :=
  nodePacked 63 0 false
    [(0x7777bb1bd55d6e57, .force 29 46 (.force 25 17 (.force 51 38 (.force 39 27 (.fork 55 23 59))))),
    (0x88804c40a820000, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000000228 : Winning 29 0x209080 0x2000000228 :=
  nodePacked 25 0 false
    [(0x7777bf1f55554d55, .force 51 38 (.force 39 27 (.force 29 17 (.force 55 23 (.fork 63 46 59))))),
    (0x88800c088880002, .force 13 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63)))))),
    (0x20000, .force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 19 28 (.force 31 27 (.force 63 47 (.force 46 29 (.fork 42 0 34))))))))),
    (0x20000000, .force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 6 54 (.force 19 28 (.force 31 27 (.force 63 47 (.force 42 0 (.force 2 62 (.fork 14 10 13))))))))))),
    (0x8000400000000000, .force 13 14 (.force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_4000008070,
     True.intro⟩

public theorem win_209080_2000000428 : Winning 29 0x209080 0x2000000428 :=
  nodePacked 63 0 false
    [(0x888044402020017, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x7777bb9bdddd6b40, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 31 47 (.force 26 16 (.force 14 13 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000000828 : Winning 29 0x209080 0x2000000828 :=
  nodePacked 63 0 false
    [(0xfff1ddf0f9f0757, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7000a200d0406000, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000002028 : Winning 29 0x209080 0x2000002028 :=
  nodePacked 25 0 false
    [(0x888004400000105, .force 29 17 (.force 63 46 (.force 31 47 (.force 28 30 (.force 16 26 (.force 20 24 (.fork 22 19 23))))))),
    (0x7777bb9bdddd4c50, .force 29 17 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55))))),
    (0x20000, .force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 19 28 (.force 31 27 (.force 63 47 (.force 46 29 (.fork 42 0 34))))))))),
    (0x20000000, .force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 6 54 (.force 19 28 (.force 31 27 (.force 16 26 (.force 18 17 (.force 63 47 (.force 42 0 (.force 34 46 (.fork 2 50 62))))))))))))),
    (0x8000440000000000, .force 29 17 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.force 28 19 (.force 30 31 (.fork 60 44 45))))))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_40000080d0,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605001_4000008070,
     True.intro⟩

public theorem win_209080_2000004028 : Winning 29 0x209080 0x2000004028 :=
  nodePacked 63 0 false
    [(0x888004400000017, .force 31 47 (.force 29 46 (.force 25 17 (.force 26 16 (.force 27 24 (.force 19 23 (.fork 28 22 30))))))),
    (0x7777bb9bdddd2f40, .force 46 29 (.force 42 0 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020020000, .force 31 47 (.force 26 16 (.force 42 0 (.force 58 10 (.force 48 53 (.force 24 36 (.force 25 27 (.force 59 8 (.fork 51 38 55))))))))),
    (0x2000000, .force 31 47 (.force 46 29 (.force 42 0 (.force 38 34 (.force 55 4 (.force 39 23 (.fork 51 27 59))))))),
    (0x40000000000, .force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 19 28 (.fork 31 27 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000010028 : Winning 29 0x209080 0x2000010028 :=
  nodePacked 25 0 false
    [(0x80804d400000111, .force 13 14 (.force 29 17 (.force 45 61 (.force 30 60 (.force 63 46 (.fork 31 28 47)))))),
    (0x77f7bb0bdddc6e46, .force 17 29 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63))))),
    (0x8000400020020000, .force 14 13 (.force 38 51 (.force 26 50 (.force 27 24 (.force 55 4 (.force 23 39 (.force 19 31 (.fork 22 20 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000020028 : Winning 29 0x209080 0x2000020028 :=
  nodePacked 63 0 false
    [(0x2fff0ddf0f9d0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x50003200f0406000, .force 0 42 (.force 4 8 (.force 55 38 (.force 39 23 (.fork 51 27 59))))),
    (0x400000000000, .force 14 13 (.force 0 42 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 31 16 47))))))]
    [47] (by decide +kernel)
    ⟨moveForcesPacked 0 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004608040_1804000040088),
     True.intro⟩

public theorem win_209080_2000040028 : Winning 29 0x209080 0x2000040028 :=
  nodePacked 0 1 false
    [(0x7776f399dd596e46, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x888084402820110, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x40020000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 25 51 (.force 24 27 (.force 48 36 (.fork 16 31 32)))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))))]
    [33, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_2200040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1002000040028,
     True.intro⟩

public theorem win_209080_2000080028 : Winning 29 0x209080 0x2000080028 :=
  nodePacked 63 0 false
    [(0x880044402020017, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7777bb93ddd56f40, .force 46 29 (.force 42 0 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x400020000000, .force 14 13 (.force 0 42 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 31 16 47))))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_e000000c00000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_288009_b000000c00000,
     True.intro⟩

public theorem win_209080_2000100028 : Winning 29 0x209080 0x2000100028 :=
  nodePacked 63 0 false
    [(0x400020000001, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59)))))),
    (0x7f77bb93ddc56e46, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42))))),
    (0x88044c020a0110, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2000400028 : Winning 29 0x209080 0x2000400028 :=
  nodePacked 0 1 false
    [(0x6737f11f77176e06, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x8c808c008880150, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x40080000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 46 47 63))))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_22000400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209081_1000002000400028,
     True.intro⟩

public theorem win_209080_2000800028 : Winning 29 0x209080 0x2000800028 :=
  nodePacked 63 0 false
    [(0xfff1ddf0f1f0f57, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7000a200d0406000, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42))))),
    (0x400020000000, .force 31 47 (.force 26 16 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 0 8 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2001000028 : Winning 29 0x209080 0x2001000028 :=
  nodePacked 63 0 false
    [(0xfff1ddf0e9f0f57, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7000a200d0406000, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2004000028 : Winning 29 0x209080 0x2004000028 :=
  nodePacked 63 0 false
    [(0x2fff0ddf0b9f0f57, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x5000b200d0406000, .force 42 0 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 25 59))))),
    (0x20000000, .force 0 42 (.force 4 8 (.force 55 38 (.force 39 23 (.fork 51 27 59))))),
    (0x400000000000, .force 13 14 (.force 0 42 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2008000028 : Winning 29 0x209080 0x2008000028 :=
  nodePacked 63 0 false
    [(0xfff1ddf079f0f57, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x7000a200d0406000, .force 42 0 (.force 29 46 (.force 25 17 (.force 59 8 (.fork 51 38 55))))),
    (0x400020000000, .force 31 47 (.force 14 13 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2010000028 : Winning 29 0x209080 0x2010000028 :=
  nodePacked 63 0 false
    [(0x7777bb1bc55d6f57, .force 29 46 (.force 25 17 (.force 51 38 (.force 39 27 (.fork 55 23 59))))),
    (0x88804c408820000, .force 47 31 (.force 14 13 (.force 46 29 (.force 30 62 (.fork 45 44 60))))),
    (0x2000000, .force 31 47 (.force 46 29 (.force 26 16 (.force 42 0 (.force 38 34 (.fork 14 13 50)))))),
    (0x400020000000, .force 14 13 (.force 0 42 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_2020000028 : Winning 29 0x209080 0x2020000028 :=
  nodePacked 38 0 false
    [(0x7f77f71fd55f6f47, .force 55 4 (.force 39 23 (.fork 51 25 27))),
    (0x88008000800010, .force 14 13 (.force 26 50 (.force 31 16 (.force 63 47 (.force 42 0 (.force 10 58 (.force 2 6 (.force 62 22 (.fork 46 30 34))))))))),
    (0x2000000, .force 55 4 (.force 39 23 (.force 51 27 (.force 63 59 (.force 31 47 (.force 26 16 (.fork 14 13 50))))))),
    (0x8000000, .force 55 4 (.force 39 23 (.force 51 25 (.force 63 59 (.force 31 47 (.force 26 16 (.fork 14 13 50))))))),
    (0x8000080000000000, .force 55 4 (.force 51 25 (.fork 39 23 27)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
