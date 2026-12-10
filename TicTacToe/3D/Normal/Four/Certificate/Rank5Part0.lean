module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_79_2000982 : Winning 28 0x79 0x2000982 :=
  nodePacked 42 2 false
    [(0x7bde7bde79de7004, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x21802184010200, .force 10 15 (.force 2 14 (.force 22 62 (.force 38 54 (.fork 21 55 63))))),
    (0x400000000008400, .force 9 12 (.force 21 63 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x200000, .force 10 15 (.force 2 14 (.force 12 9 (.force 22 62 (.force 41 60 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))),
    (0x8000000000000000, .force 10 15 (.force 2 14 (.force 22 62 (.force 38 54 (.force 60 41 (.force 20 40 (.fork 21 23 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_79_2000a82 : Winning 28 0x79 0x2000a82 :=
  nodePacked 41 2 false
    [(0x6d07e1bfed0fe404, .force 8 12 (.force 22 60 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))),
    (0x2f8104010100100, .force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))),
    (0x80000c0000a01000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 37 45 (.fork 15 10 26)))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200e09_42000000132,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200e09_8000002000000132,
     True.intro⟩

public theorem win_79_20000000004680 : Winning 28 0x79 0x20000000004680 :=
  nodePacked 22 1 false
    [(0xc404440040200006, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 8 25))))),
    (0xd0004000000800, .force 8 12 (.force 2 1 (.force 42 62 (.force 21 63 (.force 60 41 (.fork 20 23 40)))))),
    (0x3b0bbbbfbf9fb000, .force 2 1 (.force 38 54 (.force 42 62 (.fork 21 55 63))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000e9_40000000002e10,
     True.intro⟩

public theorem win_22b_222014 : Winning 28 0x22b 0x222014 :=
  nodePacked 25 6 false
    [(0x48100810080040, .force 10 15 (.force 8 11 (.force 41 57 (.force 42 59 (.force 60 22 (.fork 40 20 43)))))),
    (0xed37edb7ed95cd80, .force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))),
    (0x1000, .force 15 10 (.force 11 7 (.force 41 57 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x1000000000400000, .force 15 10 (.force 11 7 (.force 41 57 (.force 26 56 (.force 27 24 (.force 51 39 (.fork 12 6 38))))))),
    (0x200000000000000, .force 12 6 (.force 10 15 (.force 8 11 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28)))))))))))]
    [38, 41, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2080e8_40000c00814,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2090e8_2000c00a14),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2080e8_4000000000c00814,
     True.intro⟩

public theorem win_24b_20002001084 : Winning 28 0x24b 0x20002001084 :=
  nodePacked 48 4 false
    [(0xfff4edb0fdf0ed30, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 33 18 (.force 5 13 (.force 15 10 (.force 17 49 (.force 37 26 (.force 21 53 (.force 42 63 (.force 32 47 (.fork 34 35 51))))))))),
    (0x100e000e0000, .force 32 16 (.force 5 13 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 42 47 63))))))]
    [32, 38, 49, 51] (by decide +kernel)
    ⟨moveForcesPacked 5 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2014790000_1020000083841000)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20004100b_1022004080004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20004100b_1022000082004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20004100b_1022000088004,
     True.intro⟩

public theorem win_269_201c04 : Winning 28 0x269 0x201c04 :=
  nodePacked 41 1 false
    [(0x2000002002002, .force 7 4 (.force 22 60 (.force 37 52 (.force 33 45 (.force 38 54 (.force 48 18 (.force 32 16 (.fork 35 34 44)))))))),
    (0x90104000000090, .force 1 13 (.force 60 22 (.force 20 40 (.force 57 25 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0xed25ed9fed9fc100, .force 7 4 (.force 13 1 (.force 25 57 (.force 22 60 (.fork 37 49 52))))),
    (0x1008000000400000, .force 7 4 (.force 13 1 (.force 25 57 (.force 37 49 (.force 33 45 (.force 48 18 (.force 32 16 (.force 42 47 (.force 40 43 (.force 44 36 (.fork 35 34 38))))))))))),
    (0x240002010000000, .force 60 22 (.force 20 40 (.force 4 7 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 13 49))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_269_200020000001014 : Winning 28 0x269 0x200020000001014 :=
  nodePacked 21 1 false
    [(0x20377137711f6002, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x59c000000ec00d80, .force 1 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 13 49))))))))),
    (0x840880c880000000, .force 1 13 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0xc0000000000, .force 1 13 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_269_4000000000201404 : Winning 28 0x269 0x4000000000201404 :=
  nodePacked 22 1 false
    [(0xa26a100212022002, .force 7 4 (.force 15 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))),
    (0x10, .force 13 1 (.force 41 60 (.force 25 57 (.force 37 49 (.force 7 52 (.force 15 11 (.force 33 45 (.fork 48 18 26)))))))),
    (0x10000000000080, .force 1 13 (.force 54 38 (.force 60 41 (.force 51 57 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))),
    (0xd85eddded9dc900, .force 13 1 (.force 41 60 (.force 25 57 (.force 37 49 (.fork 7 4 52))))),
    (0x2000000000, .force 1 13 (.force 4 7 (.force 38 54 (.force 60 41 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x20000000000, .force 1 13 (.force 7 4 (.force 15 11 (.force 52 37 (.force 54 38 (.force 55 53 (.force 39 23 (.force 51 27 (.force 17 34 (.force 60 57 (.force 45 30 (.force 49 33 (.fork 48 50 56))))))))))))),
    (0x1000000000000000, .force 1 13 (.force 7 4 (.force 15 11 (.force 37 52 (.force 48 26 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101b_8000000000800184 : Winning 28 0x101b 0x8000000000800184 :=
  nodePacked 51 5 false
    [(0x7f74ff70ff70ee60, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000f000f0000, .force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 21 55 61)))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700020_20040000804044,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700020_20040000800444,
     True.intro⟩

public theorem win_101b_8000002000000124 : Winning 28 0x101b 0x8000002000000124 :=
  nodePacked 21 6 false
    [(0x4678c879cc78cc0, .force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))),
    (0x310611063186200, .force 41 61 (.force 38 55 (.force 44 35 (.fork 60 28 22)))),
    (0x888004800000000, .force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x7000120000000000, .force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101b_8000002000000184 : Winning 28 0x101b 0x8000002000000184 :=
  nodePacked 22 5 false
    [(0xd37fd9fff9fe020, .force 6 9 (.force 38 54 (.force 41 60 (.fork 21 55 61)))),
    (0x62c8004000200e40, .force 60 41 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 21 23 55))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 21 55 (.force 23 20 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101b_8002000000002104 : Winning 28 0x101b 0x8002000000002104 :=
  nodePacked 25 5 false
    [(0x4510fdbffddf88a0, .force 9 6 (.force 41 57 (.force 38 51 (.fork 21 55 61)))),
    (0xae1000000004640, .force 51 38 (.force 17 34 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 21 29 61)))))),
    (0xc000000200000, .force 9 6 (.force 41 57 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 61))))))),
    (0x3000020000000000, .force 6 9 (.force 7 5 (.force 38 51 (.force 55 21 (.force 39 23 (.force 37 36 (.fork 22 52 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102b_2208204 : Winning 28 0x102b 0x2208204 :=
  nodePacked 48 4 false
    [(0xfdf4fdf059d06dd0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 4 8 (.force 33 18 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51)))))))),
    (0xa000e840c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x100000000, .force 4 8 (.force 7 6 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56))))))]
    [17, 29, 41, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600022_20020000003011,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600022_20020000003101,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600022_2002000000b001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600022_20020000007001,
     True.intro⟩

public theorem win_102b_20000200214 : Winning 28 0x102b 0x20000200214 :=
  nodePacked 51 6 false
    [(0xfd70fdb1fdd0edc0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x90000, .force 17 34 (.force 49 33 (.force 50 48 (.force 15 10 (.force 14 13 (.fork 38 25 26)))))),
    (0x7000600060000, .force 15 10 (.force 39 27 (.force 14 13 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 15 10 (.force 27 39 (.force 11 7 (.force 43 59 (.fork 23 31 63)))))))))]
    [25, 38, 55, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700010_1011000000800021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700010_1010000000808021,
     moveForcesPacked 38 25 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004708010_1011000000800421),
     moveForcesPacked 25 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004e88000_8001800080140008),
     True.intro⟩

public theorem win_102d_300442 : Winning 28 0x102d 0x300442 :=
  nodePacked 22 4 false
    [(0x890000011010110, .force 42 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25)))))))),
    (0x9767f9a7ec86ea80, .force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))),
    (0x8001800080000, .force 42 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 34 38 (.force 18 50 (.force 26 30 (.force 11 56 (.force 15 7 (.fork 48 33 37))))))))))),
    (0x2000000, .force 8 4 (.force 41 60 (.force 42 62 (.force 40 43 (.force 56 24 (.force 26 11 (.force 18 30 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32)))))))))))]
    [38, 41, 42, 61, 62] (by decide +kernel)
    ⟨moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200400828b_1020200200864)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_40000c00224,
     moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2004008289_1020200400860),
     moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2004008289_101020200000860),
     moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2004008289_11020200000860),
     True.intro⟩

public theorem win_102d_4002052 : Winning 28 0x102d 0x4002052 :=
  nodePacked 51 7 false
    [(0xfff2fff0fbf0cf80, .force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))),
    (0x5000700070000, .force 15 10 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_4002412 : Winning 28 0x102d 0x4002412 :=
  nodePacked 42 6 false
    [(0xffff8fffb0fcbc0, .force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))),
    (0xb000030000b00000, .force 6 9 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 51 17 25))))),
    (0x4000000000400000, .force 9 6 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_400c042 : Winning 28 0x102d 0x400c042 :=
  nodePacked 38 4 false
    [(0x8880448000000110, .force 51 25 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x7776bb1bd1df2e80, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x200000, .force 8 4 (.force 25 51 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x42a000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8000000000000, .force 4 8 (.force 21 55 (.force 37 53 (.force 63 42 (.force 23 43 (.force 20 22 (.fork 36 39 52)))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208289_4002001830,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208289_8004000001830,
     True.intro⟩

public theorem win_102d_40800000442 : Winning 28 0x102d 0x40800000442 :=
  nodePacked 48 4 false
    [(0xfbf0fbf0fbf0eb90, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8080000040120080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8088000040100080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8880000040100080,
     True.intro⟩

public theorem win_102d_44000008042 : Winning 28 0x102d 0x44000008042 :=
  nodePacked 48 4 false
    [(0xffb23b90ffb06f90, .force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))),
    (0xc802a000e0000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16, 22, 34, 46, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8000004000128080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8000004000108088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8000004080108080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8000804000108080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8000004000108880,
     True.intro⟩

public theorem win_102d_140000000442 : Winning 28 0x102d 0x140000000442 :=
  nodePacked 48 4 false
    [(0xfbf0ebf8fbf0eb90, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 8 4 (.force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8080200000120080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8088200000100080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8880200000100080,
     True.intro⟩

public theorem win_102d_440000000302 : Winning 28 0x102d 0x440000000302 :=
  nodePacked 25 4 false
    [(0xfff03b90fdf0e0d0, .force 51 38 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))),
    (0x7802b00070800, .force 10 15 (.force 6 14 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))))),
    (0x400080000, .force 38 51 (.force 15 10 (.force 11 7 (.force 14 13 (.force 26 50 (.force 48 37 (.fork 24 27 36))))))),
    (0x8000000000000, .force 15 10 (.force 11 7 (.force 13 14 (.force 37 49 (.force 53 21 (.force 48 26 (.force 58 63 (.force 24 36 (.force 16 32 (.force 28 20 (.force 22 19 (.fork 60 41 44))))))))))))]
    [10, 38] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208849_300000002a2,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208849_700000000a2,
     True.intro⟩

public theorem win_102d_8000004000442 : Winning 28 0x102d 0x8000004000442 :=
  nodePacked 42 4 false
    [(0xdb7f0fffb1feb90, .force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0x2240090000a00000, .force 8 4 (.force 25 59 (.force 22 62 (.force 28 19 (.fork 60 41 44))))),
    (0x5000020000400000, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))),
    (0x8000000000000000, .force 8 4 (.force 22 62 (.force 60 41 (.force 28 44 (.fork 25 19 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_20000000002442 : Winning 28 0x102d 0x20000000002442 :=
  nodePacked 60 4 false
    [(0x2fdff0ffff0fcb90, .force 20 40 (.force 22 41 (.force 21 23 (.fork 42 62 63)))),
    (0x10000100000, .force 8 4 (.force 22 41 (.force 42 62 (.force 25 59 (.fork 28 19 44))))),
    (0xc0000e0000e00000, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_20000000400442 : Winning 28 0x102d 0x20000000400442 :=
  nodePacked 38 4 false
    [(0x880440000000110, .force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x7757bbbbdd9fea80, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x200000, .force 8 4 (.force 25 51 (.force 42 59 (.force 34 46 (.force 18 50 (.force 48 33 (.force 36 24 (.force 32 16 (.fork 37 39 47))))))))),
    (0x22000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51)))))))),
    (0x400000000, .force 4 8 (.force 21 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8000000000000000, .force 4 8 (.force 21 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208289_8200002000000860,
     True.intro⟩

public theorem win_102d_20000002000442 : Winning 28 0x102d 0x20000002000442 :=
  nodePacked 60 4 false
    [(0xddff8fffd0fe990, .force 22 41 (.force 42 62 (.force 20 40 (.fork 21 23 63)))),
    (0x6200060000e00200, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 22 41 (.force 42 62 (.force 21 63 (.force 38 55 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))))))))),
    (0x8000000000000000, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_20040000000442 : Winning 28 0x102d 0x20040000000442 :=
  nodePacked 48 4 false
    [(0xfbd0fbf8fbf0eb90, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8080000000120180,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8088000000100180,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8880000000100180,
     True.intro⟩

public theorem win_102d_30000000000442 : Winning 28 0x102d 0x30000000000442 :=
  nodePacked 22 4 false
    [(0xf0ff0ffff1feb90, .force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60)))),
    (0xb0000b0000a00000, .force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))),
    (0x4000040000000000, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_e0000000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_d0000000000224,
     True.intro⟩

public theorem win_102d_60000000000442 : Winning 28 0x102d 0x60000000000442 :=
  nodePacked 22 4 false
    [(0xf0ff0ffff0feb90, .force 60 41 (.force 20 40 (.force 21 23 (.fork 42 62 63)))),
    (0xb0000b0000b00000, .force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))),
    (0x4000040000000000, .force 8 4 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 24 48 56))))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_e0000000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_70000000000224,
     True.intro⟩

public theorem win_102d_80002000000442 : Winning 28 0x102d 0x80002000000442 :=
  nodePacked 51 4 false
    [(0xff70ffd0fff1eb90, .force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))),
    (0x400020000, .force 19 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59))))),
    (0x7000b000c0000, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_a0000000000442 : Winning 28 0x102d 0xa0000000000442 :=
  nodePacked 22 4 false
    [(0xf0ff0ffff1feb90, .force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))),
    (0x200000, .force 41 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.force 8 4 (.force 38 34 (.fork 25 51 59)))))))),
    (0x30000b0000800000, .force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))),
    (0xc000040000000000, .force 60 41 (.force 40 20 (.force 44 28 (.force 8 4 (.force 36 32 (.fork 24 48 56))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_d0000000000224,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_70000000000224,
     True.intro⟩

public theorem win_102d_8000040000000442 : Winning 28 0x102d 0x8000040000000442 :=
  nodePacked 48 4 false
    [(0x7370fbf8fbf0eb90, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x88e0006000e0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8080040000120080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8088040000100080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00010_8880040000100080,
     True.intro⟩

public theorem win_104b_200a204 : Winning 28 0x104b 0x200a204 :=
  nodePacked 41 4 false
    [(0xffdf0dfed074db0, .force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))),
    (0xd0010980000, .force 21 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))),
    (0xa000000000200000, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x5000000000400000, .force 4 8 (.force 7 5 (.force 21 61 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20840b_2002003024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20840b_2002000003024,
     True.intro⟩

public theorem win_104b_2200224 : Winning 28 0x104b 0x2200224 :=
  nodePacked 48 4 false
    [(0xfdd0fdd0ddd8cd90, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0xe000e00042000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x10000, .force 36 24 (.force 33 18 (.force 4 8 (.force 20 52 (.force 40 60 (.force 17 49 (.force 34 51 (.fork 32 35 44))))))))]
    [17, 29, 32, 37, 41, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_3000020010003,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_3000120000003,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_3000020800003,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_300002000000b,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_b000020000003,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_3000020000007,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_7000020000003,
     True.intro⟩

public theorem win_104b_800a204 : Winning 28 0x104b 0x800a204 :=
  nodePacked 51 4 false
    [(0xfff4fff0f7f04db0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000f000f0000, .force 25 38 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104b_20000200224 : Winning 28 0x104b 0x20000200224 :=
  nodePacked 48 4 false
    [(0xfdd0fdd0fdd8ed90, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 17 49 (.force 34 51 (.force 40 60 (.fork 32 35 44)))))))),
    (0xe000e00060000, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [25, 32, 37, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_b000020000003,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_a000020800003,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_a00002000000b,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_a000020000007,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002622000_e000020000003,
     True.intro⟩

public theorem win_104b_20100000224 : Winning 28 0x104b 0x20100000224 :=
  nodePacked 25 4 false
    [(0x8880000020200110, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x7777f9baddddec80, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x40400020000, .force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 4 8 (.force 21 55 (.fork 20 23 40))))))),
    (0x4000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x8000000000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104b_20004000000224 : Winning 28 0x104b 0x20004000000224 :=
  nodePacked 21 4 false
    [(0xfdfb0bbff0fed90, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x5000030000500000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))))),
    (0x8000480400800000, .force 4 8 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 16 32 (.force 18 33 (.fork 26 30 31))))))))),
    (0x2000000000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104b_4000000000a204 : Winning 28 0x104b 0x4000000000a204 :=
  nodePacked 51 4 false
    [(0xffb4fff0fff04db0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000f000f0000, .force 25 38 (.force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104b_8008000000000224 : Winning 28 0x104b 0x8008000000000224 :=
  nodePacked 60 4 false
    [(0x110, .force 44 28 (.force 40 20 (.force 36 32 (.force 41 22 (.force 38 35 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))),
    (0x6676eeeeeeeeec80, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x101011101110000, .force 41 22 (.force 44 28 (.force 38 35 (.force 21 61 (.fork 4 8 55))))),
    (0x100010000000, .force 22 41 (.force 38 54 (.force 20 40 (.force 21 23 (.fork 4 8 55)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_200e210000_44481080000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_200e210000_444081080000,
     True.intro⟩

public theorem win_104d_40000408202 : Winning 28 0x104d 0x40000408202 :=
  nodePacked 48 4 false
    [(0xfff07bd8ffb04d90, .force 18 33 (.force 34 50 (.force 16 32 (.fork 17 19 51)))),
    (0xe8026000e0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100000000, .force 10 14 (.force 18 33 (.force 34 50 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51)))))))))]
    [5, 13, 16] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_20026000a0_b0004000008001,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_20026000a0_70004000008001,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_20026000a0_30004020008001,
     True.intro⟩

public theorem win_1069_40000002214 : Winning 28 0x1069 0x40000002214 :=
  nodePacked 22 1 false
    [(0xedb7e9b7fdb7cd82, .force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25)))),
    (0x248104802080000, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x20000000000, .force 15 10 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 30 45 (.force 26 18 (.force 24 27 (.fork 20 16 40))))))))),
    (0x1000000000000000, .force 15 10 (.force 38 54 (.force 51 25 (.force 39 27 (.force 37 36 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1069_200020000000284 : Winning 28 0x1069 0x200020000000284 :=
  nodePacked 25 1 false
    [(0x7077f9bbddddec02, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x8d00040420220010, .force 38 51 (.force 15 10 (.force 13 14 (.force 37 49 (.force 36 39 (.fork 48 24 26)))))),
    (0x100, .force 51 38 (.force 17 34 (.force 21 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 50))))))),
    (0x88004000000000, .force 8 4 (.force 15 10 (.force 13 14 (.force 37 49 (.force 42 59 (.fork 21 53 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108d_8000000000400442 : Winning 28 0x108d 0x8000000000400442 :=
  nodePacked 38 4 false
    [(0x7bd0ffb0cd91eb30, .force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x427000f20060000, .force 15 11 (.force 51 25 (.force 39 27 (.force 55 23 (.fork 4 8 21))))),
    (0x12080000, .force 15 11 (.force 14 13 (.force 26 50 (.force 37 48 (.force 39 36 (.force 55 23 (.fork 4 8 21))))))),
    (0x8000000200000, .force 15 11 (.force 14 13 (.force 26 50 (.force 48 37 (.force 36 24 (.force 32 16 (.force 44 40 (.force 33 18 (.fork 35 34 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10b1_20000000008148 : Winning 28 0x10b1 0x20000000008148 :=
  nodePacked 48 1 false
    [(0xefceeeeeeeee6e06, .force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))),
    (0x10000000, .force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))),
    (0x100100000000, .force 36 24 (.force 52 20 (.force 37 22 (.force 38 39 (.force 21 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))))]
    [16, 20, 24, 36, 40, 52, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202620002_2022020100004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202620002_2022020010004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202620002_2022030000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202620002_2022020080004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202620002_20220a0000004,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202720002_2022020840004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_202620002_2022024000004,
     True.intro⟩

public theorem win_1429_4008a10 : Winning 28 0x1429 0x4008a10 :=
  nodePacked 41 1 false
    [(0x24c204800004046, .force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 21 63 (.force 37 53 (.fork 32 36 47))))))),
    (0xedb2cd97b9b72180, .force 2 1 (.force 6 14 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))),
    (0x1000100040080000, .force 1 2 (.force 21 61 (.force 37 53 (.force 63 42 (.force 29 46 (.force 17 25 (.fork 33 45 49))))))),
    (0x2400000, .force 1 2 (.force 21 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 47 32 (.force 35 39 (.force 45 33 (.fork 44 38 46)))))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208249_4002001830,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208249_8004000001830,
     True.intro⟩

public theorem win_1429_4048300 : Winning 28 0x1429 0x4048300 :=
  nodePacked 22 1 false
    [(0x4040004046, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.fork 48 24 56))))))),
    (0xedb6cd97b9b32890, .force 41 60 (.force 2 1 (.force 6 14 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))),
    (0x1248320802080000, .force 2 1 (.force 6 14 (.force 7 4 (.force 37 52 (.force 42 62 (.fork 21 53 63))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208249_4002021c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208249_8000002021c00,
     True.intro⟩

public theorem win_1429_4088300 : Winning 28 0x1429 0x4088300 :=
  nodePacked 37 1 false
    [(0x7005220040400006, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.force 55 4 (.fork 23 7 43)))))))),
    (0xdd859d81b9048d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47))))))),
    (0x2228007a0072000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))))),
    (0x8000040000200000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 38 54 (.force 36 39 (.force 48 24 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_4808044 : Winning 28 0x1429 0x4808044 :=
  nodePacked 37 1 false
    [(0x3757bb9bd91d6a82, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x800000000000110, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))),
    (0x4088404420420000, .force 8 4 (.force 9 11 (.force 13 1 (.force 21 53 (.force 42 63 (.fork 25 49 59)))))),
    (0x8000040000200000, .force 8 4 (.force 9 11 (.force 13 1 (.force 25 49 (.force 41 57 (.force 33 45 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))))),
    (0x2000000, .force 4 8 (.force 21 53 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.fork 32 33 47)))))))),
    (0x20000000000000, .force 8 4 (.force 9 11 (.force 13 1 (.force 25 49 (.force 38 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_4808300 : Winning 28 0x1429 0x4808300 :=
  nodePacked 37 1 false
    [(0x20000000002, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 7 6 (.force 52 22 (.fork 36 20 39))))))))),
    (0x4, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 22 41 (.fork 28 19 44))))))))),
    (0x9dc70df7b0f68d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))),
    (0x4601090080500000, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.fork 1 2 41))))))),
    (0xa000040000200000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x1022800000000000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 42 62 (.force 63 21 (.force 46 29 (.fork 38 34 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_104008044 : Winning 28 0x1429 0x104008044 :=
  nodePacked 37 1 false
    [(0x7707bb1ed1dd6a82, .force 4 8 (.force 21 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x800000002000110, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 45 33 (.force 29 46 (.fork 61 1 13)))))))),
    (0xd840c028020000, .force 8 4 (.force 9 11 (.force 13 1 (.force 21 53 (.force 42 63 (.fork 25 49 59)))))),
    (0x8000040000200000, .force 8 4 (.force 9 11 (.force 13 1 (.force 25 49 (.force 41 57 (.force 33 45 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))))),
    (0x20000000000000, .force 8 4 (.force 9 11 (.force 13 1 (.force 25 49 (.force 38 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_204008300 : Winning 28 0x1429 0x204008300 :=
  nodePacked 37 1 false
    [(0x7202200040000006, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdddd1ddbb0f68d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x20000500000, .force 2 1 (.force 6 14 (.force 4 7 (.force 21 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 63 42 (.fork 29 17 46))))))))),
    (0x80000c0000a00000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x20000000000000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_404008300 : Winning 28 0x1429 0x404008300 :=
  nodePacked 37 1 false
    [(0x7401800080000006, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbde78db7b0f68d0, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000500000, .force 2 1 (.force 6 14 (.force 4 7 (.force 21 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))),
    (0x8000050000a00000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x20000000000000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_804008044 : Winning 28 0x1429 0x804008044 :=
  nodePacked 37 1 false
    [(0x7707bb17d1dd6a82, .force 4 8 (.force 21 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x800000002000110, .force 21 53 (.force 63 42 (.force 23 43 (.force 29 46 (.force 22 20 (.force 41 60 (.force 61 1 (.fork 45 13 33)))))))),
    (0xd840c028020000, .force 8 4 (.force 9 11 (.force 13 1 (.force 21 53 (.force 42 63 (.fork 25 49 59)))))),
    (0x8000040000200000, .force 8 4 (.force 9 11 (.force 13 1 (.force 25 49 (.force 41 57 (.force 33 45 (.force 38 51 (.force 48 18 (.fork 36 24 39))))))))),
    (0x20000000000000, .force 8 4 (.force 9 11 (.force 13 1 (.force 25 49 (.force 38 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_804008300 : Winning 28 0x1429 0x804008300 :=
  nodePacked 37 1 false
    [(0x7005220040400006, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.force 55 4 (.fork 23 7 43)))))))),
    (0xdd859d01b9a48d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47))))))),
    (0x2228007a0052000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))))),
    (0x8000040000200000, .force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 38 54 (.force 25 51 (.force 13 49 (.force 28 19 (.fork 60 41 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_2000208042 : Winning 28 0x1429 0x2000208042 :=
  nodePacked 41 2 false
    [(0xf07ef09ff1df6084, .force 8 4 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27)))))),
    (0x10, .force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 8 11 (.force 42 59 (.fork 40 20 43)))))))),
    (0xf800c000a000a00, .force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))),
    (0x10000000000, .force 22 60 (.force 8 4 (.force 9 11 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))]
    [8, 26, 38, 48] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208249_20002001482,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208249_24002001402,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2004008249_1020002201820),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208249_8020002001402,
     True.intro⟩

public theorem win_1429_2000208044 : Winning 28 0x1429 0x2000208044 :=
  nodePacked 48 1 false
    [(0xeeeececebe8e6a02, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110311041500080, .force 8 4 (.force 9 11 (.force 1 13 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x10000, .force 24 36 (.force 8 4 (.force 11 9 (.force 56 40 (.force 26 41 (.force 42 58 (.fork 25 27 59)))))))]
    [4, 8, 32] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082610000_10000048a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082610000_1000024880001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082610000_21000004880001,
     True.intro⟩

public theorem win_1429_2000208050 : Winning 28 0x1429 0x2000208050 :=
  nodePacked 38 1 false
    [(0xfff4ff9079d04b80, .force 51 25 (.force 17 34 (.force 19 35 (.force 1 2 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000f800f0000, .force 1 2 (.force 9 13 (.force 25 51 (.force 8 11 (.force 42 59 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))))]
    [1, 2, 13, 25, 26, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208249_20002001822,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208249_200020010a2,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208a49_200020011a2),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208a49_600020010a2),
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208249_24002001022,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208249_8020002001022,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208249_8000020002001022,
     True.intro⟩

public theorem win_1429_2000208140 : Winning 28 0x1429 0x2000208140 :=
  nodePacked 51 1 false
    [(0x6, .force 19 35 (.force 17 34 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))),
    (0xfff4ffd07bd06a90, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x2000780070000, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60)))))),
    (0x800000000, .force 17 34 (.force 25 38 (.force 1 2 (.force 9 13 (.force 33 49 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))))))]
    [19, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2014680000_8000042010028,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2014680000_8000042011008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2014680000_8004042010008,
     True.intro⟩

public theorem win_1429_2000208240 : Winning 28 0x1429 0x2000208240 :=
  nodePacked 48 1 false
    [(0x8cee8cce08ce0886, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0x7310731073106110, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 4 8 (.force 1 2 (.force 36 24 (.force 20 52 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x84000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x100000000, .force 18 33 (.force 24 36 (.force 2 1 (.force 8 4 (.force 34 50 (.force 17 51 (.force 16 19 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_2000208840 : Winning 28 0x1429 0x2000208840 :=
  nodePacked 48 1 false
    [(0xe000e840e0006, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xfff0ffd07bd06390, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 4 8 (.force 33 18 (.force 17 49 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 8 4 (.force 2 1 (.force 40 56 (.force 20 60 (.force 16 28 (.force 17 19 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_2000808202 : Winning 28 0x1429 0x2000808202 :=
  nodePacked 26 2 false
    [(0x7077bb1bd15f68c4, .force 8 4 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))),
    (0x80008000000110, .force 42 58 (.force 63 21 (.force 46 29 (.force 38 34 (.force 14 50 (.force 2 6 (.fork 62 22 30))))))),
    (0x8000040000200000, .force 4 8 (.force 6 7 (.force 14 2 (.force 38 50 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))))),
    (0xb0840042a000000, .force 4 8 (.force 6 7 (.force 14 2 (.force 42 58 (.force 21 63 (.fork 38 50 55)))))),
    (0x4000000000, .force 8 4 (.force 42 58 (.force 25 59 (.force 21 63 (.force 17 29 (.force 51 34 (.force 19 35 (.fork 16 18 31)))))))),
    (0x400000000000000, .force 4 8 (.force 6 7 (.force 14 2 (.force 38 50 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1429_2004208040 : Winning 28 0x1429 0x2004208040 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x80004080002b10, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0xff7eff9f7bde4080, .force 1 2 (.force 8 4 (.fork 9 11 13)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082610000_1000004088021,
     True.intro⟩

public theorem win_1429_1000000008282 : Winning 28 0x1429 0x1000000008282 :=
  nodePacked 42 2 false
    [(0x7776fb9bd9dd6844, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.fork 21 29 63))))),
    (0x808000002000110, .force 26 58 (.force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 30 18 (.force 62 2 (.fork 46 14 29)))))))),
    (0x6420020000, .force 26 58 (.force 63 21 (.force 43 23 (.force 41 40 (.force 11 56 (.force 59 27 (.fork 8 4 25))))))),
    (0x200000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x80000000000000, .force 63 21 (.force 46 29 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x8000000000000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 19 35 (.force 16 18 (.force 21 29 (.fork 26 31 58))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201429_1002000008844,
     True.intro⟩

end TicTacToe.Qubic
