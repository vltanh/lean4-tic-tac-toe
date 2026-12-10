module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_105408000_1111008000000 : Winning 28 0x105408000 0x1111008000000 :=
  nodePacked 21 0 false
    [(0xfffeeeee62067fff, .force 16 31 (.fork 20 23 28)),
    (0x90090000, .force 30 18 (.force 60 45 (.force 3 41 (.force 23 20 (.force 63 43 (.force 42 0 (.fork 62 2 61))))))),
    (0x900000, .force 30 18 (.force 31 16 (.force 29 28 (.force 60 45 (.force 63 47 (.force 46 12 (.fork 62 14 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108001009_4007004000 : Winning 28 0x108001009 0x4007004000 :=
  nodePacked 50 1 false
    [(0x440000000006, .force 48 16 (.force 51 49 (.force 35 19 (.fork 34 17 33)))),
    (0xfffabbb8f0faaff0, .force 2 1 (.force 18 34 (.fork 48 16 33))),
    (0x1000600050000, .force 8 4 (.force 9 6 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108001009_4004007000000 : Winning 28 0x108001009 0x4004007000000 :=
  nodePacked 14 1 false
    [(0x646, .force 15 13 (.force 51 39 (.force 34 17 (.fork 35 19 33)))),
    (0xfffbffbef0ffa9b0, .force 2 1 (.fork 6 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008009_4004210010 : Winning 28 0x180008009 0x4004210010 :=
  nodePacked 55 1 false
    [(0x7e7b753e7b5e3766, .force 7 11 (.force 63 47 (.fork 23 39 43))),
    (0x1000a8000800880, .force 63 47 (.force 51 59 (.force 35 19 (.fork 34 17 33)))),
    (0x8000800000000000, .force 7 11 (.force 39 23 (.force 51 27 (.force 35 19 (.fork 34 17 33)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2240600200_1001000041048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2240600200_1000001041048,
     True.intro⟩

public theorem win_180008009_4004210800 : Winning 28 0x180008009 0x4004210800 :=
  nodePacked 41 1 false
    [(0x4f338cae090c07a6, .force 60 22 (.force 30 45 (.force 28 29 (.force 44 12 (.fork 40 20 36))))),
    (0x3048111072d23040, .force 2 1 (.force 47 63 (.force 37 42 (.force 33 45 (.force 34 35 (.fork 18 48 50)))))),
    (0x8000600000000000, .force 22 60 (.force 5 10 (.force 1 2 (.force 9 13 (.force 25 57 (.force 19 28 (.force 27 23 (.fork 51 35 39))))))))]
    [4, 14, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180408009_842002002004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180408009_842002000104,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180408009_800842002000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180408009_2842002000004,
     True.intro⟩

public theorem win_180008009_4004214000 : Winning 28 0x180008009 0x4004214000 :=
  nodePacked 50 1 false
    [(0x2002020640400006, .force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))),
    (0xdf71fdb03b903fe0, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19)))),
    (0x800060000, .force 7 11 (.force 5 10 (.force 4 6 (.force 2 1 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))),
    (0x80000, .force 7 11 (.force 2 1 (.force 34 18 (.force 17 51 (.force 33 35 (.force 47 63 (.force 37 42 (.force 22 52 (.fork 41 45 60))))))))),
    (0x8000000000000, .force 7 11 (.force 2 1 (.force 34 18 (.force 33 35 (.force 47 63 (.force 37 42 (.force 22 52 (.fork 41 45 60))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2241600000_1001000041048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2241600000_1001000041208,
     True.intro⟩

public theorem win_180008009_800004210002 : Winning 28 0x180008009 0x800004210002 :=
  nodePacked 60 2 false
    [(0x4fff0cee09cc4ff4, .force 30 45 (.force 28 29 (.force 44 12 (.fork 40 20 36)))),
    (0x2000000000001000, .force 41 22 (.force 11 7 (.force 10 5 (.force 9 8 (.force 57 25 (.force 51 54 (.force 19 35 (.fork 27 23 39)))))))),
    (0x700072022000, .force 5 10 (.force 20 40 (.force 7 11 (.force 4 6 (.force 8 12 (.force 52 36 (.fork 22 37 41))))))),
    (0x8000011000100000, .force 11 7 (.force 30 45 (.force 28 29 (.force 10 5 (.force 9 8 (.fork 12 6 44))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_6242400000_1200000041048,
     True.intro⟩

public theorem win_180008009_800004210004 : Winning 28 0x180008009 0x800004210004 :=
  nodePacked 60 1 false
    [(0x4fff0eee09cc4ff2, .force 30 45 (.force 28 29 (.force 44 12 (.fork 40 20 36)))),
    (0x700000003000, .force 41 22 (.force 20 40 (.force 11 7 (.force 10 5 (.force 9 8 (.force 57 25 (.force 51 54 (.force 27 39 (.fork 19 23 35))))))))),
    (0x2000000072020000, .force 11 7 (.force 10 5 (.force 8 9 (.force 40 20 (.force 24 56 (.force 36 44 (.fork 12 4 48))))))),
    (0x8000011000100000, .force 11 7 (.force 30 45 (.force 28 29 (.force 10 5 (.force 9 8 (.fork 12 6 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008009_800004210020 : Winning 28 0x180008009 0x800004210020 :=
  nodePacked 51 1 false
    [(0x7757775e73567706, .force 11 7 (.force 27 39 (.force 43 59 (.fork 23 19 63)))),
    (0x88800880088808d0, .force 2 1 (.force 34 17 (.force 18 50 (.fork 33 35 48))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2242600000_1200000048088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2242600000_1200000040888,
     True.intro⟩

public theorem win_180008009_800004210040 : Winning 28 0x180008009 0x800004210040 :=
  nodePacked 51 1 false
    [(0x7777777e73567706, .force 11 7 (.force 27 39 (.force 43 59 (.fork 23 19 63)))),
    (0x88800880088808b0, .force 2 1 (.force 34 17 (.force 18 50 (.fork 33 35 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008009_800004210080 : Winning 28 0x180008009 0x800004210080 :=
  nodePacked 51 1 false
    [(0xfff7777673567f76, .force 19 35 (.fork 27 23 39)),
    (0x88808880000, .force 5 10 (.force 17 34 (.force 1 2 (.force 49 33 (.force 13 9 (.force 25 37 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008009_800004210200 : Winning 28 0x180008009 0x800004210200 :=
  nodePacked 51 1 false
    [(0x7777777e73567576, .force 11 7 (.force 27 39 (.force 43 59 (.fork 23 19 63)))),
    (0x8880088008880880, .force 2 1 (.force 34 17 (.force 18 50 (.fork 33 35 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008009_800004210400 : Winning 28 0x180008009 0x800004210400 :=
  nodePacked 51 1 false
    [(0x7377737e73567376, .force 11 7 (.force 27 39 (.force 43 59 (.fork 23 19 63)))),
    (0x8880088008880880, .force 2 1 (.force 34 17 (.force 18 50 (.fork 33 35 48))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2242600000_1011200000040008,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2242600000_111200000040008,
     True.intro⟩

public theorem win_180008009_800004210800 : Winning 28 0x180008009 0x800004210800 :=
  nodePacked 60 1 false
    [(0xeeef4cee0a0e67e6, .force 40 20 (.force 44 36 (.force 30 45 (.fork 28 12 29)))),
    (0x10011001d00010, .force 10 5 (.force 30 45 (.force 2 1 (.force 6 14 (.force 28 29 (.fork 12 9 44)))))),
    (0x100100000001000, .force 41 22 (.force 1 2 (.force 5 10 (.force 9 13 (.force 57 25 (.force 20 40 (.force 51 54 (.force 27 39 (.fork 19 23 35))))))))),
    (0x10000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 41 22 (.force 20 40 (.force 30 45 (.force 6 12 (.force 4 7 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))))))),
    (0x200060000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 40 20 (.force 44 36 (.fork 12 6 28))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_6242400000_1201000041008,
     True.intro⟩

public theorem win_180008009_800004211000 : Winning 28 0x180008009 0x800004211000 :=
  nodePacked 51 1 false
    [(0x7777777e73566776, .force 11 7 (.force 27 39 (.force 43 59 (.fork 23 19 63)))),
    (0x8880088008880880, .force 2 1 (.force 34 17 (.force 18 50 (.fork 33 35 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008009_2842002000000 : Winning 28 0x180008009 0x2842002000000 :=
  nodePacked 13 1 false
    [(0x4000000000400626, .force 7 11 (.force 12 14 (.force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))),
    (0xb7fd7bde7dbf58d0, .force 1 2 (.fork 5 9 10))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180008019_80004004214000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180008019_84004004210000,
     True.intro⟩

public theorem win_180008009_4004004210000 : Winning 28 0x180008009 0x4004004210000 :=
  nodePacked 14 1 false
    [(0x20002000000466, .force 7 11 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0xff5bff9e7bde3b80, .force 10 5 (.fork 2 1 6))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180008109_800842002002000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_180008109_802842002000000,
     True.intro⟩

public theorem win_180c00008_1002000018001 : Winning 28 0x180c00008 0x1002000018001 :=
  nodePacked 26 1 false
    [(0xfffeffde01307bd6, .force 30 18 (.force 28 29 (.fork 19 25 27))),
    (0xe0000, .force 21 20 (.force 43 63 (.force 41 60 (.force 40 42 (.force 44 36 (.force 38 35 (.force 6 54 (.force 56 11 (.force 24 8 (.force 25 27 (.fork 9 12 57))))))))))),
    (0x72000000, .force 27 19 (.force 43 63 (.force 11 59 (.fork 41 56 60)))),
    (0x8000000, .force 20 21 (.force 30 18 (.force 29 28 (.force 60 41 (.force 63 43 (.force 46 12 (.fork 62 14 61)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184c00008_1002000018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184c00008_1002000018401,
     True.intro⟩

public theorem win_180c00008_1002004010001 : Winning 28 0x180c00008 0x1002004010001 :=
  nodePacked 15 1 false
    [(0x7ffe77de7b3e7ff6, .fork 63 43 47),
    (0x8000880000000000, .force 7 11 (.force 39 55 (.fork 27 19 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_182600000_842010080000 : Winning 28 0x182600000 0x842010080000 :=
  nodePacked 0 1 false
    [(0xfffe7bde6996fffe, .fork 16 26 48),
    (0x1000004010000, .force 17 29 (.force 20 23 (.force 51 34 (.force 60 40 (.force 41 3 (.fork 57 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182600000_842010800000 : Winning 28 0x182600000 0x842010800000 :=
  nodePacked 3 0 false
    [(0x1000004010001, .force 17 29 (.force 41 60 (.force 1 61 (.force 33 49 (.force 35 34 (.force 51 19 (.fork 38 12 44))))))),
    (0xfbfe7bdc4910fbf6, .force 16 26 (.force 48 0 (.force 17 29 (.fork 18 19 33)))),
    (0x4000002200e0400, .force 41 60 (.force 1 61 (.force 0 2 (.fork 16 26 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008008_842000090000 : Winning 28 0x188008008 0x842000090000 :=
  nodePacked 12 0 false
    [(0xcb5, .force 6 9 (.force 51 39 (.force 38 25 (.force 22 54 (.force 41 60 (.force 35 44 (.force 33 34 (.force 18 48 (.force 26 30 (.fork 14 13 50)))))))))),
    (0x7fff7bde77d00002, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13))))),
    (0x2240, .force 11 7 (.force 43 59 (.force 63 23 (.force 29 46 (.force 28 30 (.force 44 60 (.force 36 40 (.force 24 48 (.force 25 26 (.fork 51 38 39)))))))))),
    (0x8000000000200100, .force 6 9 (.force 14 13 (.force 7 11 (.force 10 2 (.fork 5 0 4))))),
    (0x4000, .force 6 9 (.force 7 11 (.force 4 5 (.force 51 39 (.force 38 25 (.force 21 55 (.force 22 54 (.force 20 23 (.force 41 60 (.force 1 61 (.fork 0 2 8)))))))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_188009008_8420000b0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_188009008_8420000d0000,
     True.intro⟩

public theorem win_188008008_842010080000 : Winning 28 0x188008008 0x842010080000 :=
  nodePacked 22 0 false
    [(0x100100000200881, .force 51 39 (.force 60 41 (.force 54 57 (.force 38 6 (.force 25 12 (.force 26 24 (.fork 30 18 45))))))),
    (0xeeee69dc23926776, .force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.force 48 33 (.fork 16 0 21)))))),
    (0x4001000, .force 11 7 (.force 43 59 (.force 23 63 (.force 51 39 (.force 60 41 (.force 20 21 (.force 0 40 (.force 1 2 (.force 17 34 (.force 33 49 (.fork 48 16 18))))))))))),
    (0x10000, .force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.force 48 33 (.force 51 39 (.force 50 49 (.force 38 14 (.fork 25 12 24))))))))),
    (0x11000240040000, .force 11 7 (.force 41 60 (.force 43 59 (.force 23 63 (.force 21 20 (.fork 26 16 56)))))),
    (0x1000020000000000, .force 11 7 (.force 43 59 (.force 23 63 (.force 21 20 (.force 16 26 (.force 0 48 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200021009_8022000000012 : Winning 28 0x200021009 0x8022000000012 :=
  nodePacked 21 2 false
    [(0x7ff730dcddddefe4, .force 63 42 (.fork 29 25 46)),
    (0x102000000, .force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x20000000, .force 48 18 (.force 24 36 (.force 16 32 (.force 20 28 (.force 23 22 (.fork 63 42 43)))))),
    (0x8000cd0000000000, .force 25 29 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200021009_8022000000102 : Winning 28 0x200021009 0x8022000000102 :=
  nodePacked 21 2 false
    [(0x77f730dcddddeef4, .force 63 42 (.fork 29 25 46)),
    (0x102000000, .force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x20000000, .force 48 18 (.force 24 36 (.force 16 32 (.force 20 28 (.force 23 22 (.fork 63 42 43)))))),
    (0x8800cd0000000000, .force 25 29 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201108_222000000003 : Winning 28 0x200201108 0x222000000003 :=
  nodePacked 25 2 false
    [(0x77779999ddddeef4, .force 29 17 (.force 42 59 (.force 46 63 (.fork 38 34 51)))),
    (0x800040020020000, .force 48 18 (.force 24 36 (.force 26 27 (.force 16 31 (.force 28 20 (.force 60 44 (.fork 56 40 52))))))),
    (0x8088404400000000, .force 17 29 (.force 42 59 (.force 48 18 (.force 9 6 (.force 10 11 (.force 26 58 (.fork 24 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201108_222000000012 : Winning 28 0x200201108 0x222000000012 :=
  nodePacked 25 0 false
    [(0x8800440020020001, .force 6 9 (.force 38 51 (.force 22 54 (.force 20 23 (.force 48 18 (.force 24 36 (.fork 28 16 19))))))),
    (0x77ff99ddddddeee4, .force 29 17 (.force 42 59 (.fork 63 0 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_222000000024 : Winning 28 0x200201808 0x222000000024 :=
  nodePacked 0 1 false
    [(0xffffddddffdfe002, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 42 63 (.force 48 18 (.force 32 16 (.force 34 35 (.force 38 46 (.fork 51 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_222000000030 : Winning 28 0x200201808 0x222000000030 :=
  nodePacked 63 0 false
    [(0x1040044400081, .force 6 9 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))),
    (0x7bded9ddbb9be006, .force 48 18 (.force 58 53 (.force 42 0 (.force 10 26 (.fork 9 6 8))))),
    (0x420000000040740, .force 7 15 (.force 0 42 (.force 1 2 (.force 17 49 (.fork 29 25 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_222000000060 : Winning 28 0x200201808 0x222000000060 :=
  nodePacked 0 1 false
    [(0x7777999ddddde686, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8000000020010, .force 7 15 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 23 22 (.fork 63 42 43))))))),
    (0x8880444022000100, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_2220000000a0 : Winning 28 0x200201808 0x2220000000a0 :=
  nodePacked 0 1 false
    [(0x220a004422022246, .force 4 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 22 23 (.force 40 60 (.fork 32 16 44))))))),
    (0xdde5dd99dd9dc510, .force 6 9 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201809_2220004000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201809_102220000000a0,
     True.intro⟩

public theorem win_200201808_222000000120 : Winning 28 0x200201808 0x222000000120 :=
  nodePacked 0 1 false
    [(0x200a004422022006, .force 15 7 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0xdff5dd99ddddc6d0, .force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_222000000220 : Winning 28 0x200201808 0x222000000220 :=
  nodePacked 25 0 false
    [(0x2002000420020005, .force 15 7 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0xdff5dd99ddddc5d0, .force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38)))),
    (0x8004000000000, .force 17 29 (.force 1 49 (.force 0 2 (.force 42 63 (.fork 8 4 59)))))]
    [1, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202201808_222000000222,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202201808_222000002220,
     True.intro⟩

public theorem win_200201808_222000000420 : Winning 28 0x200201808 0x222000000420 :=
  nodePacked 0 1 false
    [(0x2004422022006, .force 15 7 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0xdff5dd99dddd8390, .force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))),
    (0x2008000000004040, .force 63 42 (.force 29 46 (.force 17 25 (.fork 1 2 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_222000004020 : Winning 28 0x200201808 0x222000004020 :=
  nodePacked 0 1 false
    [(0xffffddddffdfa006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 42 63 (.force 48 18 (.force 32 16 (.force 34 35 (.force 38 46 (.fork 51 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201808_222000008020 : Winning 28 0x200201808 0x222000008020 :=
  nodePacked 0 1 false
    [(0xeffeddddbbdf6006, .force 8 4 (.fork 9 6 10)),
    (0x40007d0, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))]
    [30, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201809_222040008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201809_1222000008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201809_1000222000008020,
     True.intro⟩

public theorem win_200208011_222000400008 : Winning 28 0x200208011 0x222000400008 :=
  nodePacked 60 1 false
    [(0xefee0084ee8e6e66, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x800001100, .force 20 40 (.force 52 36 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 56))))))),
    (0x1dd1111110000, .force 5 10 (.force 12 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.fork 1 9 49))))))),
    (0x4000000000, .force 42 63 (.force 20 40 (.force 12 8 (.force 14 13 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 28 24 44))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002c04008_800c00000b000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002c04008_800400800b000,
     True.intro⟩

public theorem win_200208011_222000400080 : Winning 28 0x200208011 0x222000400080 :=
  nodePacked 52 1 false
    [(0x6767991ddd1d6e66, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x1100, .force 20 36 (.force 60 40 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 56))))))),
    (0x888844c022820000, .force 5 10 (.force 12 8 (.force 13 14 (.force 9 1 (.force 36 20 (.force 48 24 (.fork 3 6 18)))))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2008c04008_800c00000b000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2008c04008_800800200b000,
     True.intro⟩

public theorem win_200208011_222002000200 : Winning 28 0x200208011 0x222002000200 :=
  nodePacked 57 1 false
    [(0xc2c000000000002, .force 5 10 (.force 8 12 (.force 38 55 (.force 7 6 (.force 3 11 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 42 46 63))))))))),
    (0x7150d99df9df08cc, .force 12 8 (.force 10 5 (.force 42 63 (.force 26 58 (.force 38 55 (.fork 14 13 50)))))),
    (0x1000004004420, .force 8 12 (.force 63 42 (.force 55 38 (.force 51 59 (.force 60 54 (.force 61 62 (.force 49 53 (.fork 17 1 34)))))))),
    (0x1100, .force 38 55 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 3 18 (.force 14 50 (.fork 2 1 6))))))))),
    (0x4000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 3 (.force 17 19 (.force 51 34 (.fork 49 1 50))))))))),
    (0x8080040000000000, .force 5 10 (.force 8 12 (.force 7 6 (.force 3 11 (.force 18 48 (.force 2 1 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000c04108_b031,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000c04108_b411,
     True.intro⟩

public theorem win_200208011_226000000020 : Winning 28 0x200208011 0x226000000020 :=
  nodePacked 36 1 false
    [(0xefeecc84fe8e6e46, .force 12 8 (.force 20 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1010000000500088, .force 12 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x1100, .force 42 63 (.force 20 52 (.force 22 23 (.force 2 62 (.force 3 1 (.force 48 18 (.force 32 16 (.fork 40 44 60)))))))),
    (0x1010101010000, .force 12 8 (.force 14 13 (.force 20 52 (.force 22 23 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 3 1 9))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200208003_12e000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200208003_2e800000020,
     True.intro⟩

public theorem win_200208011_226000000400 : Winning 28 0x200208011 0x226000000400 :=
  nodePacked 36 1 false
    [(0xefeecc84fe8e6066, .force 12 8 (.force 20 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1010000000500088, .force 12 8 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x1001b00, .force 42 63 (.force 20 52 (.force 22 23 (.force 2 62 (.force 3 1 (.force 48 18 (.force 32 16 (.fork 40 44 60)))))))),
    (0x1010100010000, .force 20 52 (.force 22 23 (.force 42 63 (.force 2 62 (.force 3 1 (.force 7 11 (.force 6 5 (.fork 12 8 9))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200208003_12e000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200208003_2e800000400,
     True.intro⟩

public theorem win_200208011_10222000000080 : Winning 28 0x200208011 0x10222000000080 :=
  nodePacked 22 1 false
    [(0x40004000006e66, .force 8 12 (.force 20 23 (.force 40 60 (.force 42 63 (.force 25 59 (.force 28 19 (.fork 24 16 56))))))),
    (0x80000000001108, .force 10 5 (.force 42 63 (.force 26 58 (.force 18 30 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))),
    (0xff2fdd9dff9f0000, .force 5 10 (.force 12 8 (.force 13 14 (.force 9 1 (.force 6 3 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208011_200222000000200 : Winning 28 0x200208011 0x200222000000200 :=
  nodePacked 25 1 false
    [(0x75ffd9ddfddf6cee, .force 42 63 (.fork 8 12 59)),
    (0x8800040000001100, .force 10 5 (.force 17 29 (.force 1 49 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208011_1000222000000008 : Winning 28 0x200208011 0x1000222000000008 :=
  nodePacked 22 1 false
    [(0xef3fdd9dff9f7b06, .force 5 10 (.force 6 7 (.fork 38 54 55))),
    (0xc00040000004e0, .force 12 8 (.force 20 23 (.force 36 52 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208081_222000000028 : Winning 28 0x200208081 0x222000000028 :=
  nodePacked 12 1 false
    [(0x67779995dd956e46, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000000110, .force 63 42 (.force 14 13 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x400022020000, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x808000800080000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x4000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 1 (.force 51 34 (.force 48 50 (.force 16 32 (.force 13 14 (.force 26 31 (.fork 24 27 36))))))))))),
    (0x8000040000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 48 (.force 34 35 (.fork 51 17 25))))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222000400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_1000222000000028,
     True.intro⟩

public theorem win_200208081_222000000820 : Winning 28 0x200208081 0x222000000820 :=
  nodePacked 12 1 false
    [(0x7677c1157357604e, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x80000000000510, .force 63 42 (.force 14 13 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x4080000200, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 49 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x808188808880000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000040000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 32 48 (.force 34 35 (.fork 51 17 25))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222004000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_100222000000820,
     True.intro⟩

public theorem win_200208081_222002002000 : Winning 28 0x200208081 0x222002002000 :=
  nodePacked 49 1 false
    [(0x2080a, .force 5 10 (.force 63 42 (.force 4 6 (.force 55 38 (.force 39 23 (.fork 51 27 59)))))),
    (0x4, .force 17 1 (.force 3 11 (.force 51 34 (.fork 48 18 50)))),
    (0xddfddddddddd5570, .force 1 17 (.fork 3 2 11))]
    [9, 29, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08202_105d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08202_504d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08202_114d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08202_144d,
     True.intro⟩

public theorem win_200208081_222004000020 : Winning 28 0x200208081 0x222004000020 :=
  nodePacked 12 1 false
    [(0x7677999dd9dd664e, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x88000000000010, .force 13 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 1 49 (.fork 3 2 11)))))),
    (0x100, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.force 23 39 (.fork 3 11 43))))))),
    (0x22020000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 32 35 (.force 48 16 (.fork 3 11 18))))))),
    (0x404000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 49 (.fork 3 2 11)))))),
    (0x40000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.force 1 49 (.fork 3 2 11))))))),
    (0x900000000000000, .force 11 3 (.force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))),
    (0x8000000000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.fork 3 2 11)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_222004000820,
     True.intro⟩

public theorem win_200208081_222020002000 : Winning 28 0x200208081 0x222020002000 :=
  nodePacked 61 1 false
    [(0x10100050407080a, .force 5 10 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0x8104800080004, .force 42 63 (.force 3 11 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 10 5 58)))))),
    (0xdef4cd90d9d05770, .force 3 11 (.force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08402_504d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c08402_424d,
     True.intro⟩

public theorem win_200208081_2222000002000 : Winning 28 0x200208081 0x2222000002000 :=
  nodePacked 25 1 false
    [(0xdf75dd9ddddf0a0a, .force 5 10 (.force 4 6 (.force 38 55 (.fork 12 8 51)))),
    (0x2088004000005574, .force 29 17 (.force 3 11 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 20 28 (.force 23 22 (.fork 63 42 43)))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208081_2222020002000,
     True.intro⟩

public theorem win_200208081_100222000000020 : Winning 28 0x200208081 0x100222000000020 :=
  nodePacked 26 1 false
    [(0x7eff59dd7bde7f5e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 3 11 (.force 1 2 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208081_2000222000002000 : Winning 28 0x200208081 0x2000222000002000 :=
  nodePacked 29 1 false
    [(0x10000000402080e, .force 63 42 (.force 12 46 (.force 4 8 (.fork 5 6 10)))),
    (0xdefdddddd9dd5770, .force 3 11 (.force 1 2 (.fork 17 25 49))),
    (0x2000000000000, .force 25 17 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 12 8 51)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220208081_2000222002002000,
     True.intro⟩

public theorem win_200401005_1000004040018 : Winning 28 0x200401005 0x1000004040018 :=
  nodePacked 15 1 false
    [(0xfffefffdfbbb0b82, .force 14 13 (.fork 10 5 6)),
    (0x460, .force 13 14 (.force 42 62 (.force 63 21 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))))),
    (0x2000, .force 10 5 (.force 6 14 (.force 38 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))),
    (0x4000, .force 10 5 (.force 42 62 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 8 59 (.force 9 11 (.force 41 57 (.force 37 45 (.fork 47 31 32)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401005_1000004040108 : Winning 28 0x200401005 0x1000004040108 :=
  nodePacked 15 1 false
    [(0xfffefffdfbbb0a92, .force 10 5 (.fork 14 6 13)),
    (0x2460, .force 42 62 (.force 63 21 (.force 46 29 (.force 34 38 (.force 32 35 (.fork 47 31 37)))))),
    (0x4000, .force 5 10 (.force 42 62 (.force 63 21 (.force 46 29 (.force 38 34 (.force 6 54 (.force 7 4 (.force 37 52 (.fork 47 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401005_1000004048008 : Winning 28 0x200401005 0x1000004048008 :=
  nodePacked 37 1 false
    [(0x2ecefbddfb9b6e02, .force 7 52 (.force 4 8 (.force 5 6 (.force 42 62 (.fork 21 53 63))))),
    (0x1130000000200170, .force 42 62 (.force 32 47 (.force 34 35 (.force 51 17 (.fork 38 25 46))))),
    (0xc000040000000000, .force 7 52 (.force 4 8 (.force 6 5 (.force 38 54 (.force 39 36 (.fork 55 21 23))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200a000089_800c00000b000,
     True.intro⟩

public theorem win_200401005_1002004040008 : Winning 28 0x200401005 0x1002004040008 :=
  nodePacked 15 1 false
    [(0xffdeffddfb9b0b92, .force 10 5 (.fork 14 6 13)),
    (0x20000000206460, .force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.force 44 60 (.force 38 51 (.force 35 41 (.fork 34 32 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401005_1040004040008 : Winning 28 0x200401005 0x1040004040008 :=
  nodePacked 10 1 false
    [(0xfffefbfdfbbb0b92, .force 15 5 (.fork 14 6 13)),
    (0x2020, .force 4 8 (.force 6 14 (.force 38 54 (.force 21 55 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))))]
    [6, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200401405_1040004040048,
     moveForcesPacked 15 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409405_1040004044028),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200401405_1040004048008,
     True.intro⟩

public theorem win_200401005_4001000004040008 : Winning 28 0x200401005 0x4001000004040008 :=
  nodePacked 38 1 false
    [(0xbbbaff9dfbbb2202, .force 4 8 (.force 6 54 (.force 5 7 (.fork 10 14 15)))),
    (0x110, .force 51 25 (.force 34 17 (.force 35 32 (.force 54 6 (.force 60 57 (.fork 44 28 41)))))),
    (0x444000000004ce0, .force 51 25 (.force 4 8 (.force 34 17 (.force 21 55 (.fork 42 46 63)))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_206011001_1001000080440008,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_206011001_1020080440008,
     True.intro⟩

public theorem win_20040400c_4044004004000000 : Winning 28 0x20040400c 0x4044004004000000 :=
  nodePacked 58 0 false
    [(0xc0000b40003, .force 6 10 (.force 41 60 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 12 9 13)))))),
    (0x3b0af3bdfb0bbff0, .force 48 18 (.force 63 53 (.force 23 43 (.force 21 20 (.fork 0 1 42))))),
    (0xb1000000000000, .force 6 10 (.force 1 0 (.force 49 17 (.force 41 60 (.force 37 45 (.force 25 13 (.fork 9 12 57))))))),
    (0x8000000000000000, .force 18 48 (.force 10 6 (.force 0 1 (.force 15 5 (.force 7 11 (.force 37 52 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408009_1002040000084 : Winning 28 0x200408009 0x1002040000084 :=
  nodePacked 21 1 false
    [(0xeffefcddbf0f7f72, .force 60 41 (.fork 20 23 40)),
    (0x900000, .force 5 10 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.fork 17 29 49)))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408009_1044400000004 : Winning 28 0x200408009 0x1044400000004 :=
  nodePacked 46 1 false
    [(0xeeea9999ffbb7772, .force 7 11 (.force 37 52 (.fork 41 45 60))),
    (0x110002000000880, .force 60 41 (.force 30 45 (.force 14 62 (.force 12 13 (.force 29 63 (.fork 28 31 44)))))),
    (0x220000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 37 52 (.force 21 53 (.force 20 23 (.force 25 49 (.force 28 19 (.force 29 17 (.force 31 30 (.fork 16 24 26)))))))))))))]
    [18, 50, 60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2008109008_8008000e00080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2008109008_88000000e00080,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2008109048_9000000e00280),
     True.intro⟩

public theorem win_200408009_1044400000040 : Winning 28 0x200408009 0x1044400000040 :=
  nodePacked 46 1 false
    [(0xeeee9999ffbf7736, .force 7 11 (.force 37 52 (.fork 41 45 60))),
    (0x110002000000880, .force 5 10 (.force 60 41 (.force 30 45 (.force 14 62 (.force 1 2 (.fork 13 9 12)))))),
    (0x220000000000, .force 1 2 (.force 7 11 (.force 37 52 (.force 49 17 (.force 13 25 (.fork 5 9 10))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2008109008_9000000e00020,
     True.intro⟩

public theorem win_200408009_1444000000004 : Winning 28 0x200408009 0x1444000000004 :=
  nodePacked 34 1 false
    [(0xfff6bbb0ffb57ff2, .force 51 17 (.fork 35 19 32)),
    (0x80009000a0000, .force 7 11 (.force 37 52 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408009_1444000000040 : Winning 28 0x200408009 0x1444000000040 :=
  nodePacked 34 1 false
    [(0xfff6bbb0ffb57fb6, .force 51 17 (.fork 35 19 32)),
    (0x80009000a0000, .force 7 11 (.force 37 52 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
