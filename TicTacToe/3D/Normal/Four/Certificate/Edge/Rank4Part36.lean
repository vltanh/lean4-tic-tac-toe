module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_1e00 : Winning 29 0x200029 0x1e00 :=
  nodePacked 8 1 false
    [(0x2000020000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 25 29 59)))))))),
    (0xffff0ffff8fa090, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8b00 : Winning 29 0x200029 0x8b00 :=
  nodePacked 10 1 false
    [(0x7000c000c0007006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x80c00440004000d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0xf3f3bbf3f9f0000, .force 2 1 (.force 6 14 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8d00 : Winning 29 0x200029 0x8d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 6 4 12)))))),
    (0xffffffffffdf50d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8e00 : Winning 29 0x200029 0x8e00 :=
  nodePacked 8 1 false
    [(0x7000030000504046, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xffff0ffff8f3090, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 4 12 (.force 6 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b080 : Winning 29 0x200029 0xb080 :=
  nodePacked 14 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 53 37 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x4ffff0ffff0f0f50, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0xb0000900000, .force 2 1 (.force 6 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46))))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 53 37 (.force 63 43 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x1000000000000000, .force 1 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x8000000000000000, .force 1 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 50 51 (.fork 26 31 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b200 : Winning 29 0x200029 0xb200 :=
  nodePacked 14 1 false
    [(0x20000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfffd0ffdf8f0dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x70002b0000500000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 42 63 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000040000000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b800 : Winning 29 0x200029 0xb800 :=
  nodePacked 14 1 false
    [(0x2000000000000206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x50c0c040a04005d0, .force 1 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0xf3f3bbf5f9f0000, .force 2 1 (.force 6 10 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55)))))),
    (0x8000040000000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d080 : Winning 29 0x200029 0xd080 :=
  nodePacked 13 1 false
    [(0x206, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 53 (.force 45 33 (.force 29 61 (.fork 25 17 49)))))))),
    (0xffffffffffdf0d50, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d200 : Winning 29 0x200029 0xd200 :=
  nodePacked 13 1 false
    [(0x20000000006, .force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 63 42 (.fork 23 20 43)))))))),
    (0xdfdddddfdddd0990, .force 1 2 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2022202000020440, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x22000000, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d800 : Winning 29 0x200029 0xd800 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffffffffffdf05d0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1b000 : Winning 29 0x200029 0x1b000 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfffd0ffce8e0fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x70002b0011500000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 42 63 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000040020000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1d000 : Winning 29 0x200029 0x1d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffffffffffde0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1e000 : Winning 29 0x200029 0x1e000 :=
  nodePacked 12 1 false
    [(0xffffffffffde0c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7800000 : Winning 29 0x200029 0x7800000 :=
  nodePacked 27 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 39 51 (.force 38 36 (.fork 4 6 55)))))),
    (0xffff0fff00fffd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000500000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e800000 : Winning 29 0x200029 0xe800000 :=
  nodePacked 24 1 false
    [(0x6, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 12 36 (.force 4 8 (.fork 6 7 9))))))),
    (0x200200000ff50, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xfffdffdf70570080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_74400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_e4400000,
     True.intro⟩

public theorem win_200029_27000000 : Winning 29 0x200029 0x27000000 :=
  nodePacked 27 1 false
    [(0x73fff3ffd05f7256, .force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42)))),
    (0x8c000c0000808d80, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2e000000 : Winning 29 0x200029 0x2e000000 :=
  nodePacked 24 1 false
    [(0x2006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffd1ffd00fdfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0002e0000d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000400 : Winning 29 0x200029 0x70000400 :=
  nodePacked 31 1 false
    [(0x7bde7bdf0bde7bd6, .force 63 42 (.force 15 47 (.force 37 53 (.fork 26 16 48)))),
    (0x421802004018000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000700 : Winning 29 0x200029 0x80000700 :=
  nodePacked 11 1 false
    [(0x7fde7bde7bde7056, .force 15 7 (.force 37 53 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x21802104018080, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 15 7 (.force 1 2 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000d00 : Winning 29 0x200029 0x80000d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xffffffff7fdfd0d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000400 : Winning 29 0x200029 0xb0000400 :=
  nodePacked 30 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 18 (.force 37 53 (.force 15 48 (.fork 60 41 45))))))),
    (0x2fff38ff0f0f6bd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000c50000d09000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 18 26 (.force 48 33 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000400 : Winning 29 0x200029 0xe0000400 :=
  nodePacked 28 1 false
    [(0x3000200000008006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4bffd0ff0b0f7bd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x84000d0004d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 22 19 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100008082 : Winning 29 0x200029 0x100008082 :=
  nodePacked 38 2 false
    [(0x77777b9adddd0f44, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))),
    (0x2001000, .force 4 55 (.force 37 53 (.force 63 42 (.force 23 43 (.force 20 22 (.fork 36 39 52)))))),
    (0x8808842420026000, .force 4 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000b000 : Winning 29 0x200029 0x10000b000 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x50c04040a04004d0, .force 1 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0xf3f3bbe5f9f0b00, .force 2 1 (.force 6 10 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55)))))),
    (0xa000840000000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000d000 : Winning 29 0x200029 0x10000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xfffffffeffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_180880000 : Winning 29 0x200029 0x180880000 :=
  nodePacked 27 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 63 42 (.force 59 43 (.fork 51 39 55))))),
    (0xbed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xfffffffe77574100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_188800000 : Winning 29 0x200029 0x188800000 :=
  nodePacked 19 1 false
    [(0x6, .force 51 35 (.force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55)))))),
    (0xbed0, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0xfffffffe77574100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_700008000 : Winning 29 0x200029 0x700008000 :=
  nodePacked 35 1 false
    [(0x3004000080540006, .force 51 19 (.force 63 42 (.force 55 59 (.force 23 43 (.force 7 39 (.fork 4 6 38)))))),
    (0x4ffb70f07f8b7fd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x80008f0000000000, .force 1 2 (.force 51 19 (.force 37 53 (.force 9 13 (.force 12 6 (.force 4 8 (.fork 38 25 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_700010000 : Winning 29 0x200029 0x700010000 :=
  nodePacked 35 1 false
    [(0x7bff33307b5e7bd6, .force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 39)))),
    (0x8400ccc084808400, .force 1 2 (.force 19 51 (.force 37 53 (.force 13 9 (.force 25 49 (.force 22 28 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_780000000 : Winning 29 0x200029 0x780000000 :=
  nodePacked 35 1 false
    [(0x6, .force 19 51 (.force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xfffffff07fdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000d000 : Winning 29 0x200029 0x80000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 53 (.force 45 33 (.force 29 61 (.fork 25 17 49)))))))),
    (0xfffffff7ffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000e000 : Winning 29 0x200029 0x80000e000 :=
  nodePacked 12 1 false
    [(0xfffffff7ffdf0c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_807000000 : Winning 29 0x200029 0x807000000 :=
  nodePacked 27 1 false
    [(0x73fff3f7f05f7256, .force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42)))),
    (0xc00080000008d80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80e000000 : Winning 29 0x200029 0x80e000000 :=
  nodePacked 24 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0xffff1f7f00fffd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b00008000 : Winning 29 0x200029 0xb00008000 :=
  nodePacked 34 1 false
    [(0x6, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0x4fff70f07f8f7fd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xb0008f0080500000, .force 1 2 (.force 17 51 (.force 37 53 (.force 25 29 (.fork 13 9 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d00008000 : Winning 29 0x200029 0xd00008000 :=
  nodePacked 33 1 false
    [(0x7bda7bd0ffdb7fd2, .force 48 18 (.force 53 37 (.fork 63 42 58))),
    (0x4000000040004, .force 37 53 (.force 41 45 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8421842000000000, .force 1 2 (.force 17 49 (.force 13 9 (.force 29 25 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d00010000 : Winning 29 0x200029 0xd00010000 :=
  nodePacked 33 1 false
    [(0xffdeffd0fbda7bd6, .force 37 53 (.force 15 10 (.fork 48 18 26))),
    (0x21002004048400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d80000000 : Winning 29 0x200029 0xd80000000 :=
  nodePacked 33 1 false
    [(0xffdeffd07bdb7bd6, .force 37 53 (.force 15 10 (.fork 48 18 26))),
    (0x1000004048400, .force 37 53 (.force 41 45 (.fork 1 2 61))),
    (0x20002000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e00008000 : Winning 29 0x200029 0xe00008000 :=
  nodePacked 32 1 false
    [(0x7fdf7bd0ffdf7fd6, .force 37 53 (.fork 42 47 63)),
    (0x8020842000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e00010000 : Winning 29 0x200029 0xe00010000 :=
  nodePacked 32 1 false
    [(0x7fdf7bd0ffdeffd6, .force 37 53 (.fork 42 47 63)),
    (0x8020842000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000008102 : Winning 29 0x200029 0x2000008102 :=
  nodePacked 51 2 false
    [(0x7776bb9bd9dd0ec4, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000007010, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x420020000, .force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))),
    (0x2000000, .force 19 35 (.force 63 42 (.force 59 55 (.force 23 43 (.force 31 27 (.force 17 34 (.fork 16 18 26)))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8004102000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000102001002,
     True.intro⟩

public theorem win_200029_2000010402 : Winning 29 0x200029 0x2000010402 :=
  nodePacked 12 2 false
    [(0xffffffdfffdee004, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 41 60 (.fork 25 17 57))))))),
    (0xac0, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000018002 : Winning 29 0x200029 0x2000018002 :=
  nodePacked 12 2 false
    [(0xfffeffdffbde6c04, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51))))))),
    (0x2c0, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_2004018002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000018002,
     True.intro⟩

public theorem win_200029_2004000102 : Winning 29 0x200029 0x2004000102 :=
  nodePacked 51 2 false
    [(0x7776bb9bd9dd6ec4, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x881400422021010, .force 15 10 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x8000044000000000, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8004102000002,
     True.intro⟩

public theorem win_200029_2022002000 : Winning 29 0x200029 0x2022002000 :=
  nodePacked 49 1 false
    [(0x20000001006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffd98dfdd0fcfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000450000d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_222002002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2022002002000000,
     True.intro⟩

public theorem win_200029_2070000000 : Winning 29 0x200029 0x2070000000 :=
  nodePacked 31 1 false
    [(0x7fff7bdf0fdf7bd6, .force 15 10 (.fork 63 42 47)),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000840000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2080000102 : Winning 29 0x200029 0x2080000102 :=
  nodePacked 38 2 false
    [(0xff7fff9f7fdf7204, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x80000000008cd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20b0000000 : Winning 29 0x200029 0x20b0000000 :=
  nodePacked 30 1 false
    [(0xcfffdcdd0f0f5bd6, .force 15 10 (.force 60 45 (.force 20 40 (.fork 22 23 41)))),
    (0xa400, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x3000230200d00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20e0000000 : Winning 29 0x200029 0x20e0000000 :=
  nodePacked 28 1 false
    [(0x6, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xffffffdf0fdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2400008002 : Winning 29 0x200029 0x2400008002 :=
  nodePacked 12 2 false
    [(0xfffeffdbfbdf6c04, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51))))))),
    (0x2c0, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_2404008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002400008002,
     True.intro⟩

public theorem win_200029_2402002000 : Winning 29 0x200029 0x2402002000 :=
  nodePacked 49 1 false
    [(0x20000000006, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xffdf8dbfd0fdfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000050000d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2404008000 : Winning 29 0x200029 0x2404008000 :=
  nodePacked 48 1 false
    [(0x2, .force 32 16 (.force 63 42 (.force 58 53 (.force 23 43 (.force 20 22 (.force 40 60 (.force 36 44 (.force 12 24 (.fork 4 8 52))))))))),
    (0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 12 6 (.fork 29 17 46))))))))),
    (0xffe78db7b0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000850080d00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x2000020000000000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4002001080 : Winning 29 0x200029 0x4002001080 :=
  nodePacked 51 1 false
    [(0x2222222620022006, .force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.fork 63 23 42))))),
    (0xddd5dd99ddddcf50, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 17 34 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4002001400 : Winning 29 0x200029 0x4002001400 :=
  nodePacked 51 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 34 17 (.fork 35 19 33))))),
    (0xff7b8bfdd0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000470020d00000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4202001000 : Winning 29 0x200029 0x4202001000 :=
  nodePacked 51 1 false
    [(0x7bd67b8d78de6bd6, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421803085018400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x40000000000, .force 19 35 (.force 37 53 (.force 15 10 (.force 7 11 (.force 26 48 (.force 16 31 (.fork 17 18 34))))))),
    (0x8000000000000000, .force 1 2 (.force 17 34 (.force 37 53 (.force 41 61 (.force 15 10 (.force 7 11 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_6000000082 : Winning 29 0x200029 0x6000000082 :=
  nodePacked 22 2 false
    [(0x7ffff30fff0fff54, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 10 15 (.force 42 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))),
    (0x80000c0000000000, .force 20 23 (.fork 60 40 41))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_10b040,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_10d040,
     True.intro⟩

public theorem win_200029_6000000402 : Winning 29 0x200029 0x6000000402 :=
  nodePacked 12 2 false
    [(0xffffff0fffdfe004, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x240, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_7000000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_e000000402,
     True.intro⟩

public theorem win_200029_7000000010 : Winning 29 0x200029 0x7000000010 :=
  nodePacked 39 1 false
    [(0x7f6ff30fff4f7046, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80000000808f80, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 23 55 (.force 41 61 (.fork 22 20 60))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_d044,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_d440,
     True.intro⟩

public theorem win_200029_7000000100 : Winning 29 0x200029 0x7000000100 :=
  nodePacked 39 1 false
    [(0x77ff21027d5f7ad6, .force 63 42 (.force 43 23 (.force 47 35 (.fork 15 10 31)))),
    (0x2008400, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x8800de0d80800000, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7000000200 : Winning 29 0x200029 0x7000000200 :=
  nodePacked 39 1 false
    [(0x7fff21027f5f79d6, .force 63 42 (.force 43 23 (.force 47 35 (.fork 15 10 31)))),
    (0xd00d80808400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000e0000000000, .force 2 1 (.force 15 10 (.force 51 27 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7000000400 : Winning 29 0x200029 0x7000000400 :=
  nodePacked 39 1 false
    [(0x7000010000504046, .force 63 42 (.force 43 23 (.force 47 35 (.force 15 31 (.force 27 51 (.fork 11 7 59)))))),
    (0xffff00fff8fbb90, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 23 55 (.fork 63 42 43)))))),
    (0x80000c0000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 23 55 (.force 41 61 (.fork 22 20 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7000080000 : Winning 29 0x200029 0x7000080000 :=
  nodePacked 39 1 false
    [(0x7f7ff30fff577056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80000000808f80, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7010000000 : Winning 29 0x200029 0x7010000000 :=
  nodePacked 39 1 false
    [(0x7f7ff30fef5f7056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80080000008f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7020000000 : Winning 29 0x200029 0x7020000000 :=
  nodePacked 39 1 false
    [(0x7f7ff30fdf5f7056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80080000008f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
