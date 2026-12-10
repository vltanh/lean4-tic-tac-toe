module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_600019_b0040000000004 : Winning 28 0x600019 0xb0040000000004 :=
  nodePacked 54 1 false
    [(0xef0ff0ffff0fffe2, .force 60 41 (.fork 20 23 40)),
    (0x10000b0000900000, .force 6 38 (.fork 12 8 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_d0002000000080 : Winning 28 0x600019 0xd0002000000080 :=
  nodePacked 53 1 false
    [(0x7f0ff3dfff0fff66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000100000, .force 1 2 (.fork 41 60 61))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600129_1e44,
     True.intro⟩

public theorem win_600019_d0040000000004 : Winning 28 0x600019 0xd0040000000004 :=
  nodePacked 53 1 false
    [(0xef0ff0ffff0fffe2, .force 60 41 (.fork 20 23 40)),
    (0x10000b0000900000, .force 5 37 (.force 7 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_e0040000000002 : Winning 28 0x600019 0xe0040000000002 :=
  nodePacked 52 2 false
    [(0xff0ffbefff0fffe4, .fork 20 23 36),
    (0x1000900000, .force 7 37 (.force 5 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_e0040000000004 : Winning 28 0x600019 0xe0040000000004 :=
  nodePacked 52 1 false
    [(0xff0ffbefff0fffe2, .fork 20 23 36),
    (0x1000900000, .force 7 37 (.force 15 11 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1000000040008880 : Winning 28 0x600019 0x1000000040008880 :=
  nodePacked 45 1 false
    [(0xc000040000000006, .force 38 55 (.force 12 8 (.fork 6 9 54))),
    (0x2fffdbffbf9f7760, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1000004040808000 : Winning 28 0x600019 0x1000004040808000 :=
  nodePacked 45 1 false
    [(0xc000040000000006, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 33 41 (.force 48 18 (.force 16 32 (.force 24 36 (.force 28 20 (.force 25 19 (.fork 26 27 31))))))))))),
    (0x2fffdbbfbf1f7fe0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1000200000008880 : Winning 28 0x600019 0x1000200000008880 :=
  nodePacked 30 1 false
    [(0xc000040000000006, .force 12 8 (.force 38 55 (.fork 6 9 54))),
    (0x2fffdbffbf9f7760, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_1000204000808000 : Winning 28 0x600019 0x1000204000808000 :=
  nodePacked 30 1 false
    [(0xc000040000000006, .force 18 26 (.force 12 8 (.force 6 9 (.force 48 33 (.force 36 24 (.force 52 20 (.fork 7 5 37))))))),
    (0x2fffdbbfbf1f7fe0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8000002020001002 : Winning 28 0x600019 0x8000002020001002 :=
  nodePacked 46 2 false
    [(0x6fffbcdfdf0fefe4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 55 (.force 54 6 (.force 42 34 (.force 62 2 (.force 50 58 (.fork 14 26 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8000002820001000 : Winning 28 0x600019 0x8000002820001000 :=
  nodePacked 46 1 false
    [(0x6fffbcd7df0fefe6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 55 (.force 2 1 (.fork 42 34 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8000402000001002 : Winning 28 0x600019 0x8000402000001002 :=
  nodePacked 29 2 false
    [(0x6fffbcdfdf0fefe4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 17 25 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 38 55 (.force 6 54 (.force 50 14 (.fork 48 32 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8000402800001000 : Winning 28 0x600019 0x8000402800001000 :=
  nodePacked 29 1 false
    [(0x6fffbcd7df0fefe6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 2 1 (.force 38 55 (.force 6 54 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8010002020001000 : Winning 28 0x600019 0x8010002020001000 :=
  nodePacked 46 1 false
    [(0x6fefbcdfdf0fefe6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 55 (.force 2 1 (.fork 42 34 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_8010402000001000 : Winning 28 0x600019 0x8010402000001000 :=
  nodePacked 29 1 false
    [(0x3000020000000006, .force 20 23 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))),
    (0x4fefbddfdf9fefe0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_600111_810040002001000 : Winning 28 0x600111 0x810040002001000 :=
  nodePacked 51 1 false
    [(0xe527f03ffd0fee2e, .force 20 23 (.force 60 40 (.force 38 55 (.fork 54 6 57)))),
    (0x240090000000040, .force 34 17 (.force 23 20 (.force 55 38 (.force 39 7 (.force 27 15 (.force 19 31 (.force 3 35 (.force 1 2 (.fork 41 60 61))))))))),
    (0xc000000080, .force 20 23 (.force 60 40 (.force 41 3 (.force 57 54 (.force 61 1 (.force 53 49 (.force 37 5 (.force 33 45 (.force 34 17 (.force 32 35 (.force 48 16 (.fork 63 58 62)))))))))))),
    (0x1000020000000000, .force 34 17 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.force 37 53 (.force 15 10 (.force 3 11 (.force 2 1 (.force 18 50 (.fork 48 26 33))))))))))),
    (0x80000000000000, .force 17 34 (.force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.force 57 54 (.force 53 49 (.force 37 5 (.force 45 33 (.force 13 29 (.force 15 30 (.force 48 26 (.fork 63 58 62)))))))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100618001_1842010100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100618001_1842010800000,
     True.intro⟩

public theorem win_600128_e44 : Winning 28 0x600128 0xe44 :=
  nodePacked 14 0 false
    [(0xeccefdddb99b3013, .force 37 53 (.force 52 7 (.force 60 41 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))),
    (0x30002000000080, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 46 30 (.force 12 29 (.fork 0 4 42))))))),
    (0x1301020246048000, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.force 4 38 (.force 63 43 (.fork 0 12 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600128_4e40 : Winning 28 0x600128 0x4e40 :=
  nodePacked 2 0 false
    [(0x3000020000000003, .force 20 23 (.force 42 62 (.force 25 59 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))),
    (0xcffffdffff9fb090, .force 1 0 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_600141_e22 : Winning 28 0x600141 0xe22 :=
  nodePacked 13 2 false
    [(0xff3fffbfff9fc08c, .force 4 12 (.fork 38 54 55)),
    (0xc0004000001010, .force 20 23 (.force 40 60 (.force 24 56 (.force 28 16 (.force 42 63 (.fork 25 19 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600141_2e20 : Winning 28 0x600141 0x2e20 :=
  nodePacked 1 2 false
    [(0xff3fffbfff9fc08c, .force 38 54 (.fork 4 12 55)),
    (0xc0004000001010, .force 3 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_600148_e21 : Winning 28 0x600148 0xe21 :=
  nodePacked 15 1 false
    [(0x6727f62ff70f5004, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 51 27 (.fork 63 43 59)))))),
    (0x8d801d008000090, .force 60 41 (.force 23 20 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 63 43 47)))))),
    (0x8000080000900000, .force 38 54 (.force 60 41 (.force 30 45 (.force 26 18 (.force 14 50 (.force 31 16 (.force 28 29 (.fork 12 13 44))))))))]
    [1, 13, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601821_74c,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601821_4748,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601821_8000000000000748,
     True.intro⟩

public theorem win_600148_e22 : Winning 28 0x600148 0xe22 :=
  nodePacked 13 0 false
    [(0x7f0ff3bfff0f4084, .force 23 20 (.force 38 54 (.force 4 55 (.force 0 12 (.fork 63 42 43))))),
    (0xf0004000001010, .force 23 20 (.force 60 41 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x80000c0000900000, .force 41 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 12 25 (.fork 4 0 55))))))]
    [0, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602148_e23,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602148_8e22,
     True.intro⟩

public theorem win_600148_2e02 : Winning 28 0x600148 0x2e02 :=
  nodePacked 5 0 false
    [(0xffcfffdfff9fd005, .force 7 4 (.fork 37 52 53)),
    (0x30002000000090, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600148_2e20 : Winning 28 0x600148 0x2e20 :=
  nodePacked 1 0 false
    [(0xcffffdffff9f5094, .fork 41 60 61),
    (0x3000020000008000, .force 0 2 (.force 38 54 (.fork 4 12 55)))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60014a_2e21,
     True.intro⟩

public theorem win_600148_8e20 : Winning 28 0x600148 0x8e20 :=
  nodePacked 0 1 false
    [(0x3000020000000004, .force 23 20 (.fork 63 42 43)),
    (0xcffffdffff9f7090, .force 1 2 (.fork 41 60 61))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600149_8e22,
     True.intro⟩

public theorem win_600148_4000000e01 : Winning 28 0x600148 0x4000000e01 :=
  nodePacked 37 1 false
    [(0xffcfff9fff9ff006, .force 5 53 (.fork 7 4 52)),
    (0x30000000000090, .force 20 23 (.force 41 60 (.force 1 61 (.force 33 45 (.force 48 18 (.force 49 17 (.force 51 50 (.force 19 35 (.fork 25 13 28)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_102640008_e04020001,
     True.intro⟩

public theorem win_600148_24000000e00 : Winning 28 0x600148 0x24000000e00 :=
  nodePacked 26 0 false
    [(0xfdffedb70100f0b7, .force 30 18 (.force 31 16 (.force 23 20 (.force 28 29 (.fork 19 25 27))))),
    (0xb89b0000, .force 18 30 (.force 48 33 (.force 37 15 (.force 5 53 (.fork 7 4 52))))),
    (0x40040000, .force 23 20 (.force 63 43 (.force 42 0 (.force 25 59 (.force 27 24 (.fork 31 16 19))))))]
    [25, 35, 44, 57] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1488009_1008000010111000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1488009_1048000010110000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1488009_1208000010110000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1488009_1008100010110000,
     True.intro⟩

public theorem win_600188_8000000020001011 : Winning 28 0x600188 0x8000000020001011 :=
  nodePacked 46 1 false
    [(0x4eee9ddd9b9b4666, .force 15 11 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52))))),
    (0x220000008800, .force 23 20 (.force 55 39 (.force 52 37 (.force 54 53 (.force 38 6 (.force 42 34 (.force 62 2 (.force 14 30 (.fork 50 26 58))))))))),
    (0x100000040002000, .force 15 11 (.force 41 60 (.force 37 52 (.force 48 26 (.fork 33 18 45))))),
    (0x204040000, .force 11 15 (.force 20 23 (.force 41 60 (.force 37 52 (.force 9 10 (.force 5 53 (.fork 1 13 61))))))),
    (0x2001002000000000, .force 15 11 (.force 23 20 (.force 39 55 (.force 60 41 (.force 45 30 (.force 47 44 (.force 35 43 (.fork 51 19 27)))))))),
    (0x10000000000000, .force 11 15 (.force 41 60 (.force 56 26 (.force 40 24 (.force 42 43 (.force 25 59 (.fork 9 10 57))))))),
    (0x1000000000000000, .force 15 11 (.force 37 52 (.force 53 5 (.force 48 26 (.force 33 18 (.force 41 45 (.force 61 1 (.force 49 57 (.force 51 50 (.force 19 35 (.fork 25 13 28)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600188_8000400000001011 : Winning 28 0x600188 0x8000400000001011 :=
  nodePacked 29 1 false
    [(0x3111333200002002, .force 20 23 (.force 25 17 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x4eee8ccdcf8fce64, .force 37 52 (.force 41 60 (.force 61 1 (.fork 45 13 33)))),
    (0x10100000, .force 15 11 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_840000000100042 : Winning 28 0x600209 0x840000000100042 :=
  nodePacked 25 2 false
    [(0xe5bffdfffd8ffdb4, .fork 41 57 60),
    (0x1200020000000000, .force 17 29 (.force 51 34 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_840000000800042 : Winning 28 0x600209 0x840000000800042 :=
  nodePacked 25 2 false
    [(0xe5bffdfffd1ffdb4, .fork 41 57 60),
    (0x1200020000000000, .force 17 29 (.force 51 34 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60020c_2202020002000000 : Winning 28 0x60020c 0x2202020002000000 :=
  nodePacked 53 0 false
    [(0xd000040000002003, .force 37 5 (.force 6 12 (.force 52 7 (.fork 54 38 55)))),
    (0xdddf9dffd9fddf0, .force 42 62 (.fork 0 1 63))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_110c00009_1001111000001000,
     True.intro⟩

public theorem win_60020c_2220020002000000 : Winning 28 0x60020c 0x2220020002000000 :=
  nodePacked 49 0 false
    [(0xc000040000000003, .force 6 12 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))),
    (0x1dddf9fffd9ffdf0, .force 0 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600228_22200020400 : Winning 28 0x600228 0x22200020400 :=
  nodePacked 45 0 false
    [(0xff3ddd9dff9de905, .force 6 12 (.force 4 7 (.fork 38 54 55))),
    (0xc00040000010d0, .force 1 13 (.force 23 20 (.force 63 43 (.fork 0 2 42))))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206008220_222020002040,
     moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20600a220_2000222020000042),
     True.intro⟩

public theorem win_600228_222000020400 : Winning 28 0x600228 0x222000020400 :=
  nodePacked 33 0 false
    [(0xff3fdd9dff9de907, .force 6 12 (.force 4 7 (.fork 38 54 55))),
    (0xc00040000010d0, .force 1 13 (.force 23 20 (.force 63 43 (.fork 0 2 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600248_40020000001c00 : Winning 28 0x600248 0x40020000001c00 :=
  nodePacked 26 0 false
    [(0xffbffdff0800e1b7, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0xb39b0000, .force 18 30 (.force 48 33 (.force 37 15 (.force 5 53 (.fork 7 4 52))))),
    (0x40040000, .force 23 20 (.force 31 16 (.force 63 43 (.force 15 47 (.force 37 48 (.force 5 53 (.fork 7 4 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600288_248020002000000 : Winning 28 0x600288 0x248020002000000 :=
  nodePacked 60 0 false
    [(0xeca6dd9db99b6577, .force 15 11 (.force 30 45 (.force 26 18 (.fork 37 48 52)))),
    (0x111206244048800, .force 12 6 (.force 20 23 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200c018008_1840100200001,
     True.intro⟩

public theorem win_600288_1240020002000000 : Winning 28 0x600288 0x1240020002000000 :=
  nodePacked 51 0 false
    [(0x30102010001171, .force 15 11 (.force 39 27 (.fork 23 20 55))),
    (0xed87eddfed9fec06, .force 6 12 (.force 5 4 (.fork 37 52 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_6000004000100004 : Winning 28 0x601003 0x6000004000100004 :=
  nodePacked 60 3 false
    [(0xfffa9b3cd85eff8, .force 63 42 (.force 28 44 (.force 25 19 (.fork 29 17 46)))),
    (0x420c20020000, .force 8 4 (.force 42 63 (.force 25 59 (.fork 28 19 44)))),
    (0x8000040012080000, .force 3 41 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x100000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 57 54 (.fork 41 3 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_6000004000800004 : Winning 28 0x601003 0x6000004000800004 :=
  nodePacked 60 3 false
    [(0x80000e0000000008, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0xffff0bfff0feff0, .force 40 20 (.force 41 3 (.fork 42 43 63))),
    (0x10000100000, .force 8 4 (.force 28 44 (.force 42 63 (.fork 25 19 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_7000040000000004 : Winning 28 0x601003 0x7000040000000004 :=
  nodePacked 63 3 false
    [(0xf77bbbb9d9daee8, .force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))),
    (0x110, .force 20 23 (.force 29 46 (.force 25 17 (.force 28 19 (.force 16 24 (.fork 31 26 30)))))),
    (0x88404462024000, .force 23 20 (.force 8 4 (.force 3 43 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_e000000000000104 : Winning 28 0x601003 0xe000000000000104 :=
  nodePacked 60 3 false
    [(0xffffeffff0feef8, .fork 20 23 40),
    (0x10000900000, .force 28 44 (.force 25 19 (.force 51 38 (.fork 17 29 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_e000004000000004 : Winning 28 0x601003 0xe000004000000004 :=
  nodePacked 60 3 false
    [(0xffffebfff0feff8, .fork 20 23 40),
    (0x10000900000, .force 8 4 (.force 3 41 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_e000040000000004 : Winning 28 0x601003 0xe000040000000004 :=
  nodePacked 60 3 false
    [(0xffffaffff0feff8, .fork 20 23 40),
    (0x10000900000, .force 28 44 (.force 4 8 (.force 25 19 (.fork 38 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601005_1000024800000002 : Winning 28 0x601005 0x1000024800000002 :=
  nodePacked 44 3 false
    [(0x2fffe9b7ff9feff8, .fork 42 62 63),
    (0xc000040000000000, .force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.fork 32 16 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601005_1000124000000002 : Winning 28 0x601005 0x1000124000000002 :=
  nodePacked 35 3 false
    [(0x2fffe9b7ff9feff8, .fork 42 62 63),
    (0xc000040000000000, .force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.force 32 16 (.force 34 33 (.force 50 18 (.fork 51 17 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601005_1008000004080008 : Winning 28 0x601005 0x1008000004080008 :=
  nodePacked 35 1 false
    [(0x2db7fbf7fb97eff2, .fork 42 62 63),
    (0xc000040000000000, .force 4 8 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10060800a_8021000002010001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10060800a_8401000002010001,
     True.intro⟩

public theorem win_601005_1008000804000008 : Winning 28 0x601005 0x1008000804000008 :=
  nodePacked 19 1 false
    [(0x2db7fbf7fb97eff2, .fork 42 62 63),
    (0xc000040000000000, .force 4 8 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61800a_8021000102000001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61800a_8401000102000001,
     True.intro⟩

public theorem win_601005_1048000004000008 : Winning 28 0x601005 0x1048000004000008 :=
  nodePacked 57 1 false
    [(0x2db7fbf7fb97eff2, .fork 42 62 63),
    (0xc000040000000000, .force 23 20 (.force 4 8 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_10a209000_842004000408,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_10a209000_400842004000008,
     True.intro⟩

public theorem win_601005_1208000004000008 : Winning 28 0x601005 0x1208000004000008 :=
  nodePacked 54 1 false
    [(0x2db7fbf7fb97eff2, .fork 42 62 63),
    (0xc000040000000000, .force 4 8 (.fork 38 6 55))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104500009_842000201020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104500009_20842000201000,
     True.intro⟩

public theorem win_60100c_7000000011 : Winning 28 0x60100c 0x7000000011 :=
  nodePacked 39 1 false
    [(0xfef0000ff0fefe2, .force 62 42 (.force 60 41 (.force 63 61 (.fork 23 20 43)))),
    (0x390e00800000, .force 6 9 (.force 14 10 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61)))))),
    (0x7000c60100000000, .force 6 9 (.force 14 10 (.force 15 13 (.force 11 7 (.force 27 51 (.force 43 59 (.fork 23 20 63))))))),
    (0x8010000000000000, .force 20 23 (.force 6 9 (.force 14 10 (.force 15 13 (.force 62 42 (.force 60 41 (.fork 30 45 46)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208011_222020003000,
     True.intro⟩

public theorem win_60100c_7000000012 : Winning 28 0x60100c 0x7000000012 :=
  nodePacked 39 0 false
    [(0xc000040000800001, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 17 29 (.force 18 16 (.force 51 35 (.force 27 15 (.fork 26 24 30))))))))),
    (0x3feff30fff0fefe0, .force 42 62 (.force 63 0 (.fork 23 20 43))),
    (0x10080000000000, .force 20 23 (.force 42 62 (.force 0 63 (.fork 60 40 41))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208011_222020002100,
     True.intro⟩

public theorem win_60100c_e000000011 : Winning 28 0x60100c 0xe000000011 :=
  nodePacked 36 1 false
    [(0xffff00fff0fefe2, .force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60)))),
    (0x4000040000900000, .force 48 24 (.force 18 33 (.force 26 30 (.force 16 31 (.force 19 17 (.force 51 35 (.fork 50 34 49))))))),
    (0xb0000b0000000000, .force 20 23 (.force 42 62 (.force 48 24 (.force 6 9 (.force 10 14 (.force 26 58 (.fork 18 30 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_e000000012 : Winning 28 0x60100c 0xe000000012 :=
  nodePacked 36 0 false
    [(0xc0000c0000900001, .force 9 6 (.force 41 60 (.force 25 57 (.force 17 29 (.force 48 24 (.force 18 33 (.fork 19 16 28))))))),
    (0x3ffff30fff0fefe0, .force 23 20 (.force 42 62 (.fork 63 0 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_20007000000020 : Winning 28 0x60100c 0x20007000000020 :=
  nodePacked 39 0 false
    [(0x3000020000000003, .force 9 6 (.force 23 20 (.force 7 55 (.force 15 11 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))),
    (0xcfdffd0fff9fefd0, .force 41 60 (.fork 1 0 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_2000e000000020 : Winning 28 0x60100c 0x2000e000000020 :=
  nodePacked 36 0 false
    [(0xc000040000000003, .force 20 23 (.force 48 24 (.force 52 4 (.fork 60 41 56)))),
    (0x3fdffb0fff9fefd0, .force 42 62 (.fork 0 1 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_40012000104 : Winning 28 0x601011 0x40012000104 :=
  nodePacked 59 1 false
    [(0xe6eeeaeeec0eeeea, .force 20 23 (.force 40 60 (.force 36 52 (.force 32 44 (.fork 48 16 24))))),
    (0x1101111101110000, .force 38 55 (.force 6 54 (.force 9 3 (.force 5 7 (.force 13 1 (.fork 15 10 14)))))),
    (0x800000, .force 38 55 (.force 6 54 (.force 3 9 (.force 7 5 (.force 52 37 (.force 20 36 (.fork 60 40 41))))))),
    (0x10000000000000, .force 20 23 (.force 60 40 (.force 55 38 (.force 63 51 (.force 61 62 (.fork 41 1 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_400040044100 : Winning 28 0x601011 0x400040044100 :=
  nodePacked 62 1 false
    [(0x3fffbbffbf9baeea, .fork 42 2 63),
    (0x8000040000000004, .force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_b0002000000100 : Winning 28 0x601011 0xb0002000000100 :=
  nodePacked 54 1 false
    [(0x7707bb9fdd9deeae, .force 38 6 (.force 25 51 (.force 29 17 (.fork 63 42 46)))),
    (0x4000000040, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x8808440022020000, .force 20 23 (.force 6 38 (.force 3 9 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_e0002000000100 : Winning 28 0x601011 0xe0002000000100 :=
  nodePacked 52 1 false
    [(0xff0fffcfff0feeee, .fork 20 23 36),
    (0x1000900000, .force 42 63 (.force 2 62 (.force 3 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_800040010000104 : Winning 28 0x601011 0x800040010000104 :=
  nodePacked 25 1 false
    [(0xf777fbbfed9feeea, .fork 38 51 55),
    (0x88004000000000, .force 20 23 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_4000400040040100 : Winning 28 0x601011 0x4000400040040100 :=
  nodePacked 14 1 false
    [(0xc000400000a666, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0xbf3fbfbfbf9b0888, .force 15 13 (.force 38 55 (.force 10 5 (.fork 6 2 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000004080808000 : Winning 28 0x601018 0x8000004080808000 :=
  nodePacked 47 0 false
    [(0x1, .force 6 9 (.force 5 7 (.force 41 60 (.force 37 53 (.force 42 32 (.force 45 33 (.force 46 44 (.force 40 43 (.force 62 2 (.force 30 14 (.force 26 18 (.force 58 10 (.force 56 11 (.force 8 24 (.fork 59 25 57))))))))))))))),
    (0x2, .force 0 8 (.force 60 41 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x104, .force 6 9 (.force 7 5 (.force 52 37 (.force 36 20 (.force 48 24 (.fork 60 41 56)))))),
    (0x4fff7dbf77176ee0, .force 0 8 (.force 1 2 (.fork 41 60 61))),
    (0x3000020000000000, .force 6 9 (.force 7 5 (.force 0 8 (.force 37 52 (.force 42 32 (.fork 2 1 62))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405008_10040000d0001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405008_1004000070001,
     True.intro⟩

public theorem win_601018_8000804000808000 : Winning 28 0x601018 0x8000804000808000 :=
  nodePacked 31 0 false
    [(0x2000000000000107, .force 26 16 (.force 30 18 (.force 28 29 (.fork 60 41 44)))),
    (0x4fff7dbf7f1f6ee0, .force 0 8 (.force 1 2 (.fork 41 60 61))),
    (0x1000020000000000, .force 0 8 (.force 2 1 (.force 6 9 (.force 10 14 (.force 26 16 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
