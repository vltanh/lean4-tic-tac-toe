module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20002b_8000000020001044 : Winning 28 0x20002b 0x8000000020001044 :=
  nodePacked 46 4 false
    [(0xbd49d9ddddd8990, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x8000002022200, .force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))),
    (0x4000004000, .force 10 15 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x423002200000000, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 34 (.force 35 44 (.force 51 19 (.force 57 54 (.fork 9 13 25))))))))),
    (0x7000200000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26))))))]
    [10, 41] (by decide +kernel)
    ⟨transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10e008800_100842001000100,
     transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10e008800_8842001000100,
     True.intro⟩

public theorem win_20002b_8000020000001044 : Winning 28 0x20002b 0x8000020000001044 :=
  nodePacked 48 4 false
    [(0x7fdebddfdbdf2b90, .force 37 53 (.fork 15 10 26)),
    (0x4000, .force 10 15 (.force 13 9 (.force 33 18 (.force 37 53 (.fork 49 17 25))))),
    (0x20002004008000, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))]
    [10, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100b_8001020400040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100b_8021020000040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100b_8401020000040004,
     True.intro⟩

public theorem win_20002b_8000400000001044 : Winning 28 0x20002b 0x8000400000001044 :=
  nodePacked 29 4 false
    [(0x5fff1dff5fdf4990, .force 10 15 (.force 13 9 (.fork 61 41 45))),
    (0x2000a2008000a200, .force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5080c8_1000010000000e01,
     True.intro⟩

public theorem win_20002b_8000804000008004 : Winning 28 0x20002b 0x8000804000008004 :=
  nodePacked 31 4 false
    [(0x59dc5d9f5ddd5dd0, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x602000022022200, .force 16 26 (.force 48 32 (.force 37 53 (.force 33 18 (.fork 41 45 61))))),
    (0x21002000000000, .force 41 61 (.force 26 16 (.force 11 56 (.force 9 13 (.force 8 10 (.fork 12 4 6)))))),
    (0x2000220000000000, .force 16 26 (.force 13 9 (.force 48 32 (.force 37 53 (.force 33 18 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_8020000000001044 : Winning 28 0x20002b 0x8020000000001044 :=
  nodePacked 48 4 false
    [(0x7fdebfde5bde2b90, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x4000, .force 10 15 (.force 13 9 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))),
    (0x2184018000, .force 33 18 (.force 17 49 (.force 13 9 (.force 61 41 (.fork 29 25 45)))))]
    [10, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100b_8001000420040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100b_8021000020040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100b_8401000020040004,
     True.intro⟩

public theorem win_20002b_b000000000800004 : Winning 28 0x20002b 0xb000000000800004 :=
  nodePacked 62 4 false
    [(0x5dd0, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x2200, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0xfffffffff5f0000, .force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_c000000000c00004 : Winning 28 0x20002b 0xc000000000c00004 :=
  nodePacked 42 4 false
    [(0x7ad0, .force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))),
    (0xffffbffff1f0100, .force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))),
    (0x1000000000008400, .force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20040080a8_111020200000800,
     True.intro⟩

public theorem win_20002b_c000040000800004 : Winning 28 0x20002b 0xc000040000800004 :=
  nodePacked 22 4 false
    [(0xffff9ffff1fffd0, .fork 41 60 61),
    (0x20000000000, .force 37 53 (.force 7 52 (.fork 15 10 11))),
    (0x1000000000000000, .force 61 41 (.force 37 53 (.force 7 52 (.fork 15 10 11)))),
    (0x2000000000000000, .force 60 41 (.force 37 53 (.force 7 52 (.fork 15 10 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_e000000000800004 : Winning 28 0x20002b 0xe000000000800004 :=
  nodePacked 60 4 false
    [(0x40000007350, .force 22 41 (.force 37 53 (.force 7 52 (.fork 15 10 11)))),
    (0x8c80, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 22 45))))),
    (0xffffbffff1f0000, .force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200023_421040100000400,
     True.intro⟩

public theorem win_20002d_40000001442 : Winning 28 0x20002d 0x40000001442 :=
  nodePacked 48 4 false
    [(0xfbdefbde7bde6b90, .force 16 32 (.force 37 53 (.fork 26 15 31))),
    (0x20002080008000, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x100010000, .force 33 18 (.force 37 53 (.force 41 45 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100d_1044400040002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22100d_1440400040002,
     True.intro⟩

public theorem win_200035_400040000004440 : Winning 28 0x200035 0x400040000004440 :=
  nodePacked 26 1 false
    [(0xfbdefbde7bde3b8a, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21002180018000, .force 12 8 (.force 38 55 (.force 25 51 (.force 1 3 (.force 41 61 (.fork 9 13 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200035_4000040000000482 : Winning 28 0x200035 0x4000040000000482 :=
  nodePacked 26 3 false
    [(0xbfdefbde7bde7b48, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21002180018000, .force 12 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200035_4000040004000402 : Winning 28 0x200035 0x4000040004000402 :=
  nodePacked 58 3 false
    [(0xbb0ffb0ffb8ffb08, .force 38 55 (.force 7 6 (.force 37 53 (.force 36 39 (.fork 52 20 22))))),
    (0x500090005000c0, .force 12 8 (.force 53 37 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 46 48)))))),
    (0x2000000000, .force 6 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))))),
    (0x80004000000000, .force 12 8 (.force 53 37 (.force 48 63 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_18c048000_1800240010001,
     True.intro⟩

public theorem win_200035_4020040000000402 : Winning 28 0x200035 0x4020040000000402 :=
  nodePacked 26 3 false
    [(0xbf0bbb3bbb1bbb08, .force 6 7 (.force 38 55 (.force 50 14 (.force 18 34 (.fork 22 30 54))))),
    (0x54400440c440c0, .force 16 31 (.force 12 8 (.force 48 32 (.force 36 24 (.force 37 15 (.fork 38 39 55)))))),
    (0x8000c000000000, .force 16 31 (.force 7 6 (.force 12 8 (.force 48 32 (.force 36 24 (.force 52 20 (.fork 37 15 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200035_4400040000000402 : Winning 28 0x200035 0x4400040000000402 :=
  nodePacked 26 3 false
    [(0xbb9afbde7bde7bc8, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21002180018000, .force 6 7 (.force 38 55 (.force 50 14 (.force 18 34 (.fork 22 30 54)))))]
    [50, 54] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_5c1008_1000111010800000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_5c1008_1000110110800000,
     True.intro⟩

public theorem win_200035_e000000000000402 : Winning 28 0x200035 0xe000000000000402 :=
  nodePacked 60 3 false
    [(0x30092000d000c8, .force 12 8 (.force 28 44 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))),
    (0xfcff6dfff0ffb00, .force 7 6 (.force 20 40 (.force 22 23 (.fork 37 52 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_4000401240 : Winning 28 0x200039 0x4000401240 :=
  nodePacked 54 1 false
    [(0x7b963b9e599e6986, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 53 37 (.force 52 55 (.force 63 42 (.force 58 48 (.force 62 50 (.force 60 61 (.fork 20 36 40))))))),
    (0x2004008000, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 51 57 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x8400c00180010000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))),
    (0x21000020000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.fork 1 2 61))))))),
    (0x40000000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 16 31 (.force 11 7 (.force 41 56 (.fork 1 2 61)))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6001c8_88004000001011,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_6001c8_80004002001011,
     True.intro⟩

public theorem win_200039_1020001001400 : Winning 28 0x200039 0x1020001001400 :=
  nodePacked 36 1 false
    [(0xff5efd0ffedfebc6, .force 38 55 (.fork 37 39 53)),
    (0xa000e000000000, .force 20 52 (.force 63 42 (.fork 23 22 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_1021000001400 : Winning 28 0x200039 0x1021000001400 :=
  nodePacked 24 1 false
    [(0x7f0ef12ffe0feb06, .force 6 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))),
    (0x40, .force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 38 (.force 7 39 (.fork 37 52 53))))))),
    (0x8004c000800080, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 27 (.force 16 31 (.force 19 18 (.fork 28 20 22))))))))),
    (0x70000000500000, .force 2 1 (.force 7 6 (.force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))))),
    (0x80000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 38 (.fork 7 6 39)))))),
    (0x8000000000000000, .force 2 1 (.force 7 6 (.force 15 11 (.force 53 37 (.force 55 38 (.force 39 23 (.force 54 52 (.force 51 27 (.force 17 34 (.force 60 57 (.force 20 40 (.force 16 28 (.fork 19 18 35)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_80000001000444 : Winning 28 0x200039 0x80000001000444 :=
  nodePacked 14 1 false
    [(0xdc05fe9bdcdd0082, .force 12 8 (.force 13 15 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x2001100, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x2302014420020a00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 12 8 13)))))),
    (0x7800200000a000, .force 12 8 (.force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 62 30 (.fork 60 41 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_b0040000001000 : Winning 28 0x200039 0xb0040000001000 :=
  nodePacked 54 1 false
    [(0xff0ffbffffdf6306, .force 7 6 (.fork 15 10 11)),
    (0xc0, .force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.fork 60 22 51))))),
    (0x8c00, .force 1 2 (.force 41 61 (.force 6 7 (.fork 22 38 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000000480008080 : Winning 28 0x200039 0x8000000480008080 :=
  nodePacked 47 1 false
    [(0x3346, .force 37 53 (.force 32 42 (.force 38 55 (.force 39 36 (.force 35 43 (.force 41 44 (.force 48 16 (.fork 33 18 45)))))))),
    (0x7fff7ffb7fdf4c00, .force 12 8 (.force 9 6 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000020020801000 : Winning 28 0x200039 0x8000020020801000 :=
  nodePacked 46 1 false
    [(0x7fffbdffdf5f6306, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 37 53 (.force 38 55 (.force 39 36 (.force 34 42 (.force 2 1 (.force 18 50 (.force 51 17 (.force 35 19 (.fork 33 32 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000402000801000 : Winning 28 0x200039 0x8000402000801000 :=
  nodePacked 29 1 false
    [(0x7fffbfdfdf5f6306, .force 15 10 (.fork 7 6 11)),
    (0x8cc0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000420000801000 : Winning 28 0x200039 0x8000420000801000 :=
  nodePacked 29 1 false
    [(0x7fffbdffdf5f6306, .force 15 10 (.fork 7 6 11)),
    (0x8cc0, .force 1 2 (.force 13 9 (.force 25 17 (.fork 37 49 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200039_8000800400008080 : Winning 28 0x200039 0x8000800400008080 :=
  nodePacked 31 1 false
    [(0x2246, .force 16 26 (.force 12 8 (.force 48 32 (.force 37 53 (.force 36 24 (.fork 38 39 55)))))),
    (0x1100, .force 1 2 (.force 13 9 (.force 41 61 (.force 60 22 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x7fff7ffb7fdf4c00, .force 12 8 (.force 9 6 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200059_1000020002400200 : Winning 28 0x200059 0x1000020002400200 :=
  nodePacked 57 1 false
    [(0x2022, .force 12 8 (.force 55 38 (.force 63 42 (.force 59 51 (.force 58 56 (.force 48 53 (.force 16 32 (.force 43 23 (.force 11 27 (.force 15 7 (.fork 31 26 47))))))))))),
    (0xc404, .force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x80, .force 8 12 (.force 2 1 (.force 14 10 (.force 42 63 (.force 38 55 (.force 50 26 (.fork 34 18 46))))))),
    (0xedfffdffed971900, .force 2 1 (.force 10 14 (.fork 5 7 15)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_184c00008_1002000018401,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_184c00008_1002000018021,
     True.intro⟩

public theorem win_200059_1200020000400200 : Winning 28 0x200059 0x1200020000400200 :=
  nodePacked 25 1 false
    [(0xed37fdbffd9feca6, .force 38 55 (.fork 12 8 51)),
    (0x80004000001100, .force 2 1 (.force 10 14 (.fork 5 7 15)))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601203_1048004002000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601203_248004002000040,
     True.intro⟩

public theorem win_200069_24800000404 : Winning 28 0x200069 0x24800000404 :=
  nodePacked 44 1 false
    [(0xffffedb7ffdfe802, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 37 53 (.force 42 63 (.force 32 47 (.force 40 36 (.force 20 60 (.force 22 23 (.force 48 16 (.force 18 33 (.fork 26 15 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_124000000404 : Winning 28 0x200069 0x124000000404 :=
  nodePacked 35 1 false
    [(0xffffedb7ffdfe802, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 51 19 (.force 34 17 (.force 32 33 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200071_9000000000000680 : Winning 28 0x200071 0x9000000000000680 :=
  nodePacked 48 1 false
    [(0xfdeffde7bde700e, .force 16 32 (.force 37 53 (.fork 26 15 31))),
    (0x800, .force 8 12 (.force 16 32 (.force 37 53 (.fork 26 15 31)))),
    (0x184018000, .force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.fork 12 8 24))))),
    (0x20002000000000, .force 16 32 (.force 38 55 (.force 26 31 (.force 50 14 (.force 51 49 (.fork 12 8 25))))))]
    [8, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_271001_9000000700080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_271001_b000000600080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_271001_d000000600080000,
     True.intro⟩

public theorem win_200099_2000400b00 : Winning 28 0x200099 0x2000400b00 :=
  nodePacked 10 1 false
    [(0xffffffdfff9f7006, .fork 5 6 15),
    (0x8060, .force 63 42 (.force 23 43 (.fork 55 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_2000400d00 : Winning 28 0x200099 0x2000400d00 :=
  nodePacked 9 1 false
    [(0xffffffdfff9fe006, .fork 6 5 12),
    (0x1060, .force 63 42 (.force 23 43 (.fork 55 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_2004408100 : Winning 28 0x200099 0x2004408100 :=
  nodePacked 48 1 false
    [(0x337e701eb91b7a62, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x8080064000000004, .force 32 16 (.force 6 5 (.force 12 9 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))),
    (0x4c00898142800400, .force 18 33 (.force 2 1 (.force 34 50 (.force 38 55 (.fork 42 46 63)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_291009_8004102400040,
     True.intro⟩

public theorem win_200099_1002000408100 : Winning 28 0x200099 0x1002000408100 :=
  nodePacked 26 1 false
    [(0x377e701ef91f7e62, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x4, .force 31 16 (.force 38 55 (.force 6 5 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 9 25))))))),
    (0xc8008f8102800000, .force 38 55 (.force 14 50 (.force 6 5 (.fork 2 1 10)))),
    (0x80004000000000, .force 6 5 (.force 2 1 (.force 10 14 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_80088800800000 : Winning 28 0x200099 0x80088800800000 :=
  nodePacked 47 1 false
    [(0xff7f7777ff5fec06, .force 12 8 (.fork 6 5 9)),
    (0x1360, .force 15 11 (.fork 63 31 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_80808800800000 : Winning 28 0x200099 0x80808800800000 :=
  nodePacked 43 1 false
    [(0xff7f7777ff5f7306, .force 15 11 (.fork 5 6 10)),
    (0x8c60, .force 1 2 (.force 41 61 (.fork 42 40 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_80888000800000 : Winning 28 0x200099 0x80888000800000 :=
  nodePacked 35 1 false
    [(0xff7f7777ff5f7306, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 51 19 (.force 17 34 (.force 25 29 (.fork 12 8 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_b0008000800000 : Winning 28 0x200099 0xb0008000800000 :=
  nodePacked 54 1 false
    [(0xff0fff7fff5f7306, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_d0008000800000 : Winning 28 0x200099 0xd0008000800000 :=
  nodePacked 53 1 false
    [(0xff0fff5fff5fff06, .fork 5 6 37),
    (0x2000000060, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_e0008000800000 : Winning 28 0x200099 0xe0008000800000 :=
  nodePacked 52 1 false
    [(0xff0fff7fff5fec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 41 61 (.fork 22 37 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_8088008000800000 : Winning 28 0x200099 0x8088008000800000 :=
  nodePacked 59 1 false
    [(0x7777ff7fff5f7306, .force 15 11 (.fork 5 6 10)),
    (0xc60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 8 12 25))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_184088008_9000000070001,
     True.intro⟩

public theorem win_200099_8880008000800000 : Winning 28 0x200099 0x8880008000800000 :=
  nodePacked 51 1 false
    [(0x7777ff7fff5f7306, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 17 34 (.force 25 29 (.fork 12 8 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a3_20400000008048 : Winning 28 0x2000a3 0x20400000008048 :=
  nodePacked 12 2 false
    [(0xdd059dbfdddf4c04, .force 4 8 (.force 9 13 (.force 38 55 (.force 41 61 (.fork 25 51 57))))),
    (0x110, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 63 42 62))))))))),
    (0x2252220000002200, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x88000002000000, .force 9 13 (.force 42 63 (.force 41 61 (.force 8 4 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x4020000000, .force 8 4 (.force 9 13 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c9_80020004000810 : Winning 28 0x2000c9 0x80020004000810 :=
  nodePacked 56 1 false
    [(0x4801002000000006, .force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x666f8dffb0ff720, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 52 37 48)))))),
    (0x3000010000900000, .force 2 1 (.force 42 63 (.force 10 14 (.force 5 15 (.force 37 53 (.fork 22 52 62)))))),
    (0x8000000400000, .force 2 1 (.force 10 14 (.force 5 15 (.force 12 9 (.force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 60 20 52))))))))))),
    (0x8000040000000000, .force 2 1 (.force 10 14 (.force 5 15 (.force 37 53 (.force 52 22 (.force 48 60 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))))),
    (0x10000000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 12 9 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c9_180020000000810 : Winning 28 0x2000c9 0x180020000000810 :=
  nodePacked 26 1 false
    [(0x8400040000004406, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.fork 37 15 52))))),
    (0x7a7ff9fffbdfb320, .force 2 1 (.force 10 14 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200129_1020002000600 : Winning 28 0x200129 0x1020002000600 :=
  nodePacked 57 1 false
    [(0xd040c6, .force 4 12 (.force 53 37 (.force 49 61 (.force 63 42 (.force 55 38 (.force 51 59 (.fork 54 52 60))))))),
    (0x7d0ef12ffc0fa800, .force 1 2 (.force 4 12 (.force 38 55 (.force 6 7 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0x9001001000, .force 2 1 (.force 53 37 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 54 51 (.force 38 6 (.fork 55 4 52))))))))),
    (0x80004000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 4 12 (.force 51 54 (.force 7 6 (.fork 52 36 37))))))))),
    (0xc0000000000, .force 1 2 (.force 4 12 (.force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))))),
    (0x70000000000000, .force 4 12 (.force 7 6 (.force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))))),
    (0x8000000000000000, .force 1 2 (.force 4 12 (.force 6 7 (.force 38 55 (.force 54 22 (.force 51 60 (.force 17 34 (.force 49 33 (.fork 53 37 61)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104580008_1004010810001,
     True.intro⟩

public theorem win_200129_201020000000600 : Winning 28 0x200129 0x201020000000600 :=
  nodePacked 25 1 false
    [(0x75fef9fffddff8d6, .fork 42 59 63),
    (0x8800040000000000, .force 12 4 (.force 17 29 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200129_b00040000000010 : Winning 28 0x200129 0xb00040000000010 :=
  nodePacked 58 1 false
    [(0x7246, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xf0fffbffffdf0080, .force 10 15 (.force 2 1 (.force 6 14 (.fork 9 11 12)))),
    (0x8c00, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200129_d00040000000010 : Winning 28 0x200129 0xd00040000000010 :=
  nodePacked 57 1 false
    [(0x2, .force 10 15 (.force 9 11 (.force 41 25 (.force 60 22 (.force 51 54 (.force 37 53 (.force 33 45 (.force 34 17 (.fork 35 19 32))))))))),
    (0x4, .force 10 15 (.force 9 11 (.force 41 25 (.fork 1 13 61)))),
    (0xb0fffbffff9f50c0, .force 10 15 (.force 1 2 (.fork 9 11 13))),
    (0x4000000000408a00, .force 53 37 (.force 61 49 (.fork 1 2 41))),
    (0x2000, .force 10 15 (.force 9 11 (.force 41 25 (.fork 1 2 61))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104580008_1000111010800000,
     True.intro⟩

public theorem win_20020b_20802000024 : Winning 28 0x20020b 0x20802000024 :=
  nodePacked 38 4 false
    [(0x80000000000110, .force 6 12 (.force 22 54 (.force 23 20 (.fork 63 42 43)))),
    (0x40, .force 42 63 (.force 34 46 (.force 17 51 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 10 58 (.force 8 11 (.fork 4 12 55)))))))))),
    (0xff7ffdb7fddfec80, .force 4 55 (.fork 12 6 8))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20420000b_1022000020804,
     True.intro⟩

public theorem win_20020b_24802000004 : Winning 28 0x20020b 0x24802000004 :=
  nodePacked 44 4 false
    [(0x7bd6611679de49d0, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0x84288ca08400a020, .force 12 6 (.force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x1000100010400, .force 13 5 (.force 63 42 (.force 12 6 (.force 14 15 (.force 46 29 (.force 62 30 (.fork 60 28 61)))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1004080a8_842000200801,
     True.intro⟩

public theorem win_20020b_120802000004 : Winning 28 0x20020b 0x120802000004 :=
  nodePacked 38 4 false
    [(0x80000000001150, .force 5 13 (.force 37 53 (.force 39 36 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0xff7fedb7fddfeca0, .force 4 55 (.fork 12 6 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020b_8020002000024 : Winning 28 0x20020b 0x8020002000024 :=
  nodePacked 48 4 false
    [(0x550, .force 16 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))),
    (0x140011011d04080, .force 16 32 (.force 33 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 8 11 (.fork 12 4 6))))))),
    (0x36a6f08fe007a800, .force 12 6 (.force 36 24 (.force 4 8 (.force 20 52 (.force 23 22 (.fork 63 42 43)))))),
    (0xc8100c600c080000, .force 12 6 (.force 24 36 (.force 16 32 (.force 20 28 (.force 22 23 (.force 40 60 (.fork 8 4 56)))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020100b_1022000028004,
     True.intro⟩

public theorem win_20020b_8020002001004 : Winning 28 0x20020b 0x8020002001004 :=
  nodePacked 38 4 false
    [(0x80000000000090, .force 5 13 (.force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x102000004000c40, .force 55 4 (.force 5 13 (.force 37 53 (.force 39 36 (.force 23 7 (.fork 63 42 43)))))),
    (0xfe75fd9ff9df0100, .force 5 13 (.force 15 10 (.force 7 11 (.fork 4 6 55)))),
    (0x4000, .force 4 55 (.force 5 13 (.force 15 10 (.force 6 7 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [5, 13, 15, 37] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20420000b_1022000028004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20420000b_3022000008004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20420000b_9022000008004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20420000b_1022002008004,
     True.intro⟩

public theorem win_20020b_8024800000004 : Winning 28 0x20020b 0x8024800000004 :=
  nodePacked 44 4 false
    [(0x7356611679de49d0, .force 42 63 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0x8ca08ca08600a020, .force 12 6 (.force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x1000100010400, .force 13 5 (.force 12 6 (.force 14 15 (.force 60 28 (.force 63 42 (.force 46 29 (.fork 62 30 61)))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1004080a8_8000842000000801,
     True.intro⟩

public theorem win_20020b_8120800000004 : Winning 28 0x20020b 0x8120800000004 :=
  nodePacked 38 4 false
    [(0x18000000400ecb0, .force 6 12 (.force 22 54 (.force 23 20 (.fork 63 42 43)))),
    (0x40, .force 5 13 (.force 4 55 (.force 10 15 (.fork 8 11 12)))),
    (0xfe77edb7fbdf1100, .force 5 13 (.force 15 10 (.force 7 11 (.fork 4 6 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020b_20020002008004 : Winning 28 0x20020b 0x20020002008004 :=
  nodePacked 48 4 false
    [(0xddd0fdf0fdd85dd0, .force 32 16 (.force 33 18 (.force 17 49 (.force 13 5 (.fork 34 35 51))))),
    (0x220e000f00072020, .force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 23 22 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020b_1000000000000544 : Winning 28 0x20020b 0x1000000000000544 :=
  nodePacked 14 4 false
    [(0x22000020b0, .force 41 61 (.force 25 57 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0xdb5fddddddd9800, .force 41 61 (.force 13 5 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2242000020020000, .force 13 5 (.force 15 12 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0x8020002000000, .force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.fork 26 15 50))))))))),
    (0xc000000000000000, .force 13 5 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020b_1000000000004144 : Winning 28 0x20020b 0x1000000000004144 :=
  nodePacked 10 4 false
    [(0xefffffffffdf1890, .fork 5 13 15),
    (0xa020, .force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 35 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020d_1008000000000442 : Winning 28 0x20020d 0x1008000000000442 :=
  nodePacked 48 4 false
    [(0x69967bde7bde7990, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842000000020, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x8000, .force 16 32 (.force 18 33 (.force 17 19 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 26 30 31))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))),
    (0x4000000, .force 18 33 (.force 32 16 (.force 34 50 (.force 42 63 (.force 37 47 (.force 38 46 (.force 36 39 (.force 12 24 (.fork 4 8 55)))))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020100d_1000000440048002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020100d_1000200400048002,
     True.intro⟩

public theorem win_200229_20002000444 : Winning 28 0x200229 0x20002000444 :=
  nodePacked 14 1 false
    [(0x8000000002002, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.fork 26 15 50)))))))),
    (0x59d079d07dd81990, .force 1 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x2227002700070000, .force 13 1 (.force 15 12 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))))),
    (0x840880000000, .force 13 1 (.force 15 12 (.force 7 11 (.force 37 53 (.force 26 48 (.force 38 50 (.force 55 4 (.fork 39 23 36)))))))),
    (0x8400000000000000, .force 13 1 (.force 12 15 (.force 4 8 (.force 37 53 (.force 38 55 (.force 26 50 (.force 36 39 (.force 48 24 (.fork 16 31 32)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201861_4000408700,
     True.intro⟩

public theorem win_200229_20002001402 : Winning 28 0x200229 0x20002001402 :=
  nodePacked 51 2 false
    [(0x7bd439d0cd90e9d4, .force 34 17 (.force 35 19 (.force 37 53 (.force 42 63 (.fork 32 33 47))))),
    (0x23402720070000, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))),
    (0x800080000, .force 53 37 (.force 63 42 (.force 59 55 (.force 58 48 (.force 57 56 (.force 60 54 (.fork 61 49 62))))))),
    (0x8400840010400000, .force 17 34 (.force 19 35 (.force 16 18 (.force 37 53 (.force 26 31 (.fork 48 15 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_24002001004 : Winning 28 0x200229 0x24002001004 :=
  nodePacked 51 1 false
    [(0x228027104f0002, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.fork 63 42 43))))),
    (0x7fd57990ed90edd0, .force 35 19 (.force 34 17 (.force 32 33 (.force 37 53 (.fork 42 47 63))))),
    (0x8000040000000000, .force 1 13 (.force 34 17 (.force 35 19 (.force 32 33 (.force 37 53 (.force 15 10 (.fork 48 16 26)))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200228009_1022004000804,
     True.intro⟩

end TicTacToe.Qubic
