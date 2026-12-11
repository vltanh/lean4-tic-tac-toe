module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1900c_1004100000401 : Winning 28 0x1900c 0x1004100000401 :=
  nodePacked 63 1 false
    [(0xffe0fbe1ffe0bf2, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x7000700060006000, .force 31 47 (.force 23 43 (.force 27 19 (.force 7 11 (.fork 39 51 55))))),
    (0x80000000, .force 29 46 (.force 9 6 (.force 13 14 (.force 1 5 (.force 61 45 (.force 41 21 (.fork 60 22 62))))))),
    (0x800000000000, .force 14 13 (.force 7 11 (.force 46 29 (.force 62 30 (.force 22 42 (.force 37 52 (.fork 60 41 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1004100002001 : Winning 28 0x1900c 0x1004100002001 :=
  nodePacked 26 1 false
    [(0x7f76731673564762, .force 7 11 (.force 31 21 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))),
    (0x8888a888a80890, .force 6 9 (.force 10 14 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x8000040000000000, .force 11 7 (.force 41 56 (.force 60 22 (.force 30 45 (.force 28 44 (.fork 31 21 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1004100004001 : Winning 28 0x1900c 0x1004100004001 :=
  nodePacked 26 1 false
    [(0xeeae0c8e0b9e2732, .force 11 7 (.force 41 56 (.force 60 22 (.force 30 45 (.force 28 44 (.fork 31 21 29)))))),
    (0x11500300004008c0, .force 31 21 (.force 63 47 (.force 23 43 (.force 27 19 (.force 29 46 (.force 24 25 (.fork 28 20 30))))))),
    (0xf030f0200000, .force 11 7 (.force 9 6 (.force 10 8 (.force 42 58 (.force 41 56 (.fork 22 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_100000084200800 : Winning 28 0x1900c 0x100000084200800 :=
  nodePacked 41 0 false
    [(0xfefffdff7bde01b3, .force 14 13 (.fork 6 9 10)),
    (0x6640, .force 0 1 (.force 60 22 (.force 20 40 (.fork 28 24 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_8000000084200001 : Winning 28 0x1900c 0x8000000084200001 :=
  nodePacked 42 1 false
    [(0x7ffffbff7bde09b2, .force 6 9 (.fork 14 10 13)),
    (0x6640, .force 22 62 (.force 60 41 (.force 28 44 (.force 24 20 (.force 48 36 (.force 18 33 (.fork 19 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19028_8001000100000041 : Winning 28 0x19028 0x8001000100000041 :=
  nodePacked 21 1 false
    [(0x2100020000000e86, .force 14 13 (.force 26 31 (.force 38 50 (.force 51 25 (.force 39 27 (.fork 37 36 53)))))),
    (0x5adefdfe7bde0110, .force 11 7 (.force 13 14 (.force 1 9 (.force 26 31 (.fork 41 56 61))))),
    (0x6000, .force 11 7 (.force 26 31 (.force 41 56 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x400000084000000, .force 53 37 (.force 7 11 (.force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219028_8021000100000041,
     True.intro⟩

public theorem win_19028_8001000100200001 : Winning 28 0x19028 0x8001000100200001 :=
  nodePacked 42 1 false
    [(0x8ce88ee8cce0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11))]
    [6, 9, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100209408_8001040000010041,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100209408_8001040000010041,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100209408_8401040000010001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100209408_8021040000010001,
     True.intro⟩

public theorem win_19028_8001040100000001 : Winning 28 0x19028 0x8001040100000001 :=
  nodePacked 21 1 false
    [(0x8ce08ce8cce0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11)),
    (0x40, .force 14 13 (.force 26 31 (.force 38 50 (.force 4 55 (.force 51 25 (.force 39 27 (.fork 37 36 53))))))),
    (0x200, .force 11 7 (.force 26 31 (.force 41 56 (.force 1 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [37, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219028_8001042100000001,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000219028_8021840100000001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219028_8021040100000001,
     moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_106410021_8021842000200000),
     True.intro⟩

public theorem win_19028_8021000100000001 : Winning 28 0x19028 0x8021000100000001 :=
  nodePacked 58 1 false
    [(0x8ce88ee8cce6406, .force 6 9 (.fork 7 4 11)),
    (0x7310731073100990, .force 9 6 (.fork 13 1 14)),
    (0x200, .force 14 13 (.force 7 11 (.force 6 4 (.force 10 2 (.force 26 42 (.force 21 31 (.force 38 50 (.force 22 54 (.force 60 41 (.fork 30 18 45)))))))))),
    (0x40, .force 11 7 (.force 13 14 (.force 9 1 (.force 10 8 (.force 26 42 (.force 21 31 (.force 41 56 (.force 25 57 (.force 51 38 (.fork 27 24 39))))))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182600400_400842004008000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182600400_401842004000000,
     True.intro⟩

public theorem win_19028_8401000100000001 : Winning 28 0x19028 0x8401000100000001 :=
  nodePacked 53 1 false
    [(0x8ce88ee8cce0c94, .force 13 14 (.fork 9 1 6)),
    (0x7310731073106102, .force 7 11 (.fork 6 4 9)),
    (0x40, .force 21 37 (.force 26 31 (.force 11 7 (.force 41 56 (.force 61 1 (.force 57 49 (.force 25 9 (.force 27 24 (.fork 51 38 39))))))))),
    (0x200, .force 21 37 (.force 26 31 (.force 14 13 (.force 38 50 (.force 55 4 (.force 54 52 (.force 22 6 (.force 30 18 (.fork 60 41 45)))))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_106410020_20842000200001,
     moveForcesPacked 21 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_106410021_8021842000200000),
     True.intro⟩

public theorem win_19081_4084204000 : Winning 28 0x19081 0x4084204000 :=
  nodePacked 50 1 false
    [(0xfffbffbf7bde2a0e, .force 4 8 (.fork 5 6 10)),
    (0x560, .force 3 11 (.force 48 32 (.force 18 33 (.fork 2 1 34))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206500200_1000001041048,
     True.intro⟩

public theorem win_19081_20084200002 : Winning 28 0x19081 0x20084200002 :=
  nodePacked 61 2 false
    [(0xdefffdff7bde620c, .force 4 8 (.fork 5 6 10)),
    (0x100000000000570, .force 11 3 (.force 13 14 (.force 45 29 (.force 60 30 (.force 28 44 (.fork 20 24 40))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a600040_1000001041208,
     True.intro⟩

public theorem win_19081_20084200800 : Winning 28 0x19081 0x20084200800 :=
  nodePacked 56 1 false
    [(0xdefffdff7bde600c, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 48 32 (.force 24 36 (.force 20 28 (.fork 60 40 52))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_242600200_1000001041048,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_242600200_1001000041048,
     True.intro⟩

public theorem win_19081_4000084204000 : Winning 28 0x19081 0x4000084204000 :=
  nodePacked 38 1 false
    [(0xfffbffbf7bde2a0e, .force 4 8 (.fork 5 6 10)),
    (0x570, .force 3 11 (.force 51 25 (.force 17 34 (.fork 19 18 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19081_2000020084200000 : Winning 28 0x19081 0x2000020084200000 :=
  nodePacked 1 2 false
    [(0xc, .force 4 8 (.fork 5 6 10)),
    (0xdefffdff7bde6770, .fork 3 2 11),
    (0x100000000000000, .force 11 3 (.force 4 8 (.fork 5 6 10)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19083_2000020084200800,
     True.intro⟩

public theorem win_19408_8001000100000041 : Winning 28 0x19408 0x8001000100000041 :=
  nodePacked 25 1 false
    [(0x7316f30ef51e6006, .force 11 7 (.force 8 9 (.force 51 38 (.force 27 39 (.fork 59 42 43))))),
    (0x880080000800bb0, .force 51 38 (.force 27 39 (.force 24 26 (.force 28 20 (.fork 19 22 35))))),
    (0x4800f008400000, .force 13 14 (.force 11 7 (.force 9 8 (.force 41 57 (.force 26 56 (.force 21 31 (.fork 1 5 61)))))))]
    [21, 42, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289201_1008000800400408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289201_1008020800000408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289201_1048000800000408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289201_1208000800000408,
     True.intro⟩

public theorem win_19408_8001000100200001 : Winning 28 0x19408 0x8001000100200001 :=
  nodePacked 42 1 false
    [(0x8ce88ee8cce09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7)),
    (0x20000000000000, .force 58 26 (.force 9 6 (.fork 11 7 8)))]
    [6, 9, 58] (by decide +kernel)
    ⟨moveForcesPacked 26 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2080201029_8021800004008040),
     moveForcesPacked 26 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2080201029_8021800004008040),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100209028_8021040000010001,
     True.intro⟩

public theorem win_19408_8001040100000001 : Winning 28 0x19408 0x8001040100000001 :=
  nodePacked 21 1 false
    [(0x8ce08ce8cce09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7)),
    (0x40, .force 13 14 (.force 26 31 (.force 11 7 (.force 41 56 (.force 1 61 (.fork 9 5 8)))))),
    (0x200, .force 7 11 (.force 26 31 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 6 5 2))))))]
    [37, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8001042100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8001840100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8021040100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8401040100000001,
     True.intro⟩

public theorem win_19408_8021000100000001 : Winning 28 0x19408 0x8021000100000001 :=
  nodePacked 58 1 false
    [(0x8ce88ee8cce09a2, .force 14 13 (.fork 6 2 9)),
    (0x7310731073106014, .force 11 7 (.fork 9 8 6)),
    (0x200, .force 26 42 (.force 21 31 (.force 14 13 (.force 7 11 (.force 38 50 (.force 4 55 (.fork 6 2 5))))))),
    (0x40, .force 26 42 (.force 21 31 (.force 11 7 (.force 13 14 (.force 41 56 (.force 1 61 (.fork 9 8 5))))))),
    (0x200000, .force 42 26 (.force 11 7 (.fork 9 6 8)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_102610400_401842004000000,
     True.intro⟩

public theorem win_19408_8401000100000001 : Winning 28 0x19408 0x8401000100000001 :=
  nodePacked 53 1 false
    [(0x8ce88ee8cce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x40, .force 13 14 (.force 11 7 (.force 9 8 (.force 5 1 (.force 21 37 (.force 26 31 (.force 41 56 (.force 57 25 (.force 61 49 (.force 45 29 (.fork 60 22 30))))))))))),
    (0x200, .force 7 11 (.force 14 13 (.force 6 2 (.force 5 4 (.force 21 37 (.force 26 31 (.force 38 50 (.force 54 22 (.force 55 52 (.force 39 23 (.fork 51 25 27)))))))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_186400020_20842000200001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_186400020_8020842000200000,
     True.intro⟩

public theorem win_19801_84200108 : Winning 28 0x19801 0x84200108 :=
  nodePacked 25 1 false
    [(0x6466, .force 48 32 (.force 51 38 (.force 50 49 (.force 17 34 (.force 19 18 (.force 24 36 (.fork 28 20 22))))))),
    (0x81000140400010, .force 13 14 (.force 5 10 (.force 1 9 (.force 49 37 (.force 17 33 (.force 18 19 (.fork 51 34 38))))))),
    (0xff70ffb839980280, .force 14 13 (.force 48 32 (.force 51 38 (.force 34 17 (.force 50 49 (.force 2 18 (.fork 10 5 6))))))),
    (0x6004600060000, .force 14 13 (.force 10 5 (.force 2 6 (.force 48 32 (.force 24 36 (.force 28 20 (.force 22 19 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 44 61))))))))))),
    (0x8000000000000, .force 13 14 (.force 5 10 (.force 1 9 (.force 48 32 (.force 24 36 (.force 28 20 (.force 49 37 (.force 17 33 (.fork 19 18 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19801_84200180 : Winning 28 0x19801 0x84200180 :=
  nodePacked 3 1 false
    [(0x2, .force 6 9 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.fork 10 5 14))))))),
    (0x4, .force 5 10 (.force 6 9 (.force 48 32 (.force 18 33 (.force 19 17 (.force 24 36 (.force 28 20 (.force 35 51 (.force 44 60 (.force 38 41 (.fork 22 25 54))))))))))),
    (0xffffffff7bde0010, .force 1 2 (.force 9 6 (.fork 5 10 13))),
    (0x6660, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19801_20084200002 : Winning 28 0x19801 0x20084200002 :=
  nodePacked 61 2 false
    [(0xdffffdff7bde6004, .force 3 7 (.force 9 6 (.fork 8 4 10))),
    (0x7f8, .force 13 14 (.force 45 29 (.force 60 30 (.force 28 44 (.fork 20 24 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19801_2000000084200002 : Winning 28 0x19801 0x2000000084200002 :=
  nodePacked 41 2 false
    [(0xdf7ffdbf7bde60cc, .force 8 4 (.fork 10 5 9)),
    (0x80004000000730, .force 3 7 (.force 60 22 (.force 20 40 (.fork 28 24 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2100b_8088000004000004 : Winning 28 0x2100b 0x8088000004000004 :=
  nodePacked 59 4 false
    [(0x10, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 42 (.force 21 29 (.fork 41 57 61))))))),
    (0x20e660, .force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))),
    (0x7777ffbffbdd0080, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))),
    (0x4000000900, .force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2100b_8808000004000004 : Winning 28 0x2100b 0x8808000004000004 :=
  nodePacked 55 4 false
    [(0x10, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))),
    (0xe660, .force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))),
    (0x7777fffffbfd0080, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))),
    (0x900, .force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21019_1000004000000182 : Winning 28 0x21019 0x1000004000000182 :=
  nodePacked 19 2 false
    [(0xeff7ffb3fff5ee64, .fork 51 34 35),
    (0x8000c00000000, .force 16 18 (.force 48 32 (.force 24 36 (.force 28 20 (.force 25 22 (.force 21 29 (.fork 26 27 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21019_1000004000000184 : Winning 28 0x21019 0x1000004000000184 :=
  nodePacked 21 1 false
    [(0x67ffbbbfddddee62, .force 29 25 (.fork 63 42 46)),
    (0x22000000, .force 9 6 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 5 13 (.force 37 53 (.fork 41 45 61))))))))),
    (0x800440000000000, .force 9 6 (.force 25 29 (.force 41 57 (.force 1 61 (.force 13 5 (.fork 49 33 37)))))),
    (0x8000000000000000, .force 25 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21019_1000004200000180 : Winning 28 0x21019 0x1000004200000180 :=
  nodePacked 63 1 false
    [(0x6fffbbb9ddddee66, .force 29 46 (.fork 21 25 42)),
    (0x440020200000, .force 23 43 (.force 2 1 (.force 6 9 (.force 34 51 (.force 18 50 (.force 19 16 (.force 31 27 (.force 15 47 (.fork 10 5 14))))))))),
    (0x402000000, .force 42 21 (.force 2 1 (.force 62 22 (.force 46 29 (.force 14 30 (.fork 6 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21089_d08010 : Winning 28 0x21089 0xd08010 :=
  nodePacked 21 1 false
    [(0xffe7ffabdd0d6f66, .force 25 29 (.fork 51 34 38)),
    (0x22000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8004400000000, .force 29 25 (.fork 63 42 46))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221089_1000d08010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221089_10000000d08010,
     True.intro⟩

public theorem win_21089_e08010 : Winning 28 0x21089 0xe08010 :=
  nodePacked 20 1 false
    [(0x400e040c00000006, .force 60 40 (.force 28 44 (.force 16 24 (.force 18 19 (.fork 48 32 33))))),
    (0xbf70fbb1ff006f60, .force 51 34 (.force 1 2 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0xd0000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 51 34 (.force 50 48 (.fork 25 37 38))))))),
    (0x1000200000000, .force 51 34 (.force 60 40 (.force 28 44 (.force 16 24 (.fork 19 18 35)))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121089_4000e08010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121089_80000000e08010,
     True.intro⟩

public theorem win_21089_80008400810 : Winning 28 0x21089 0x80008400810 :=
  nodePacked 59 1 false
    [(0x7777b3bbd59de766, .force 51 34 (.force 63 55 (.force 29 46 (.fork 25 21 38)))),
    (0x8080444022200000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8000400000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 42 8 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21089_800000008400810 : Winning 28 0x21089 0x800000008400810 :=
  nodePacked 43 1 false
    [(0x77ffb3ff5505e766, .force 63 23 (.force 29 46 (.fork 21 25 42))),
    (0x8000000000a80000, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x4400a2100000, .force 23 63 (.force 39 55 (.force 51 34 (.fork 35 19 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21089_800080000400810 : Winning 28 0x21089 0x800080000400810 :=
  nodePacked 27 1 false
    [(0xf777f77077356766, .force 51 34 (.force 19 35 (.force 39 15 (.fork 23 31 55)))),
    (0x88008c80888000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x300000000, .force 51 34 (.force 39 15 (.force 23 55 (.fork 19 31 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21109_4022200010 : Winning 28 0x21109 0x4022200010 :=
  nodePacked 55 1 false
    [(0x6, .force 51 34 (.force 63 59 (.force 23 43 (.force 39 7 (.force 27 15 (.fork 19 31 35)))))),
    (0x4000000040aee0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0xff3fffbfdd9d4000, .force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21109_80000022200010 : Winning 28 0x21109 0x80000022200010 :=
  nodePacked 38 1 false
    [(0xaca6, .force 51 34 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x240, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0xff7fffbfdddd4000, .force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21409_8000000000080064 : Winning 28 0x21409 0x8000000000080064 :=
  nodePacked 7 1 false
    [(0x7ffffffffff56002, .force 8 4 (.fork 11 9 15)),
    (0x310, .force 51 34 (.force 25 38 (.force 15 11 (.force 13 14 (.force 27 39 (.force 37 49 (.fork 26 24 48))))))),
    (0x800, .force 8 4 (.force 51 34 (.force 25 38 (.force 21 29 (.force 42 59 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36))))))))),
    (0x8000, .force 8 4 (.force 11 9 (.force 51 34 (.force 25 38 (.force 42 59 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21809_100022204000000 : Winning 28 0x21809 0x100022204000000 :=
  nodePacked 45 1 false
    [(0xfefeddddfbfd60a6, .force 9 6 (.fork 8 4 10)),
    (0x1000000000750, .force 15 7 (.force 13 14 (.force 29 61 (.force 51 34 (.fork 25 21 38)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008019_80004002221000,
     True.intro⟩

public theorem win_21809_100220204000000 : Winning 28 0x21809 0x100220204000000 :=
  nodePacked 37 1 false
    [(0xfeffddddfbfde0a6, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 15 7 (.force 13 14 (.force 25 49 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23009_22208002 : Winning 28 0x23009 0x22208002 :=
  nodePacked 41 2 false
    [(0xefb7cdb39d954db4, .force 6 9 (.force 22 60 (.force 38 54 (.force 51 34 (.fork 35 19 44))))),
    (0x48204c40080240, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))),
    (0x1000000000400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 19 32)))))))),
    (0x100000000000, .force 8 4 (.force 9 6 (.force 11 10 (.force 56 26 (.force 60 22 (.fork 40 20 24))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23009_2022200020 : Winning 28 0x23009 0x2022200020 :=
  nodePacked 53 1 false
    [(0x6, .force 15 14 (.force 7 11 (.force 51 34 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))))),
    (0xdddffddfdddd0990, .force 6 9 (.force 2 1 (.fork 14 10 15))),
    (0x220002000000c640, .force 1 2 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23009_40022200100 : Winning 28 0x23009 0x40022200100 :=
  nodePacked 59 1 false
    [(0x266, .force 15 14 (.force 11 7 (.force 51 34 (.fork 27 39 43)))),
    (0xf7fffbffddddcc90, .force 9 6 (.fork 1 2 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_23009_20000022200020 : Winning 28 0x23009 0x20000022200020 :=
  nodePacked 37 1 false
    [(0x200020000000646, .force 15 14 (.force 48 26 (.force 16 32 (.fork 18 19 33)))),
    (0xfddffddfdddd0990, .force 6 9 (.force 14 15 (.fork 2 1 10))),
    (0xc000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23009_800000022200100 : Winning 28 0x23009 0x800000022200100 :=
  nodePacked 42 1 false
    [(0x266, .force 15 14 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0xf7fffbffddddcc90, .force 1 2 (.fork 9 5 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_2200444 : Winning 28 0x2800b 0x2200444 :=
  nodePacked 14 4 false
    [(0xfff4ffd1fdd01bb0, .force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x3002200012000, .force 7 11 (.force 51 34 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x40000, .force 7 11 (.force 12 13 (.force 49 33 (.force 51 34 (.force 50 48 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))),
    (0x8000800080000, .force 7 11 (.force 33 49 (.force 48 18 (.force 12 13 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))),
    (0x400000000, .force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_2204404 : Winning 28 0x2800b 0x2204404 :=
  nodePacked 6 4 false
    [(0x20002000001bb0, .force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))),
    (0xffdfffdffddd2000, .force 7 11 (.force 4 5 (.fork 12 8 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_402200804 : Winning 28 0x2800b 0x402200804 :=
  nodePacked 48 4 false
    [(0xfff8fff9fdd977f0, .fork 33 18 49),
    (0x200000000, .force 5 10 (.force 9 13 (.force 37 26 (.force 6 12 (.force 7 4 (.force 22 52 (.force 38 54 (.force 36 39 (.force 41 60 (.force 44 35 (.fork 32 16 40))))))))))),
    (0x6000000000000, .force 18 33 (.fork 16 19 32))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004700010_80000040801081,
     True.intro⟩

public theorem win_2800b_4002200014 : Winning 28 0x2800b 0x4002200014 :=
  nodePacked 55 5 false
    [(0xff77ff3bf50d6760, .force 7 11 (.force 39 23 (.fork 51 27 34))),
    (0x8008d01880, .force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x400000000, .force 33 49 (.force 18 48 (.force 19 16 (.force 7 11 (.force 39 23 (.fork 51 27 35))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202e00080_1002000148008,
     True.intro⟩

public theorem win_2800b_2000002200804 : Winning 28 0x2800b 0x2000002200804 :=
  nodePacked 37 4 false
    [(0xfefcfddcf0d077f0, .force 48 26 (.force 16 32 (.fork 18 19 33))),
    (0x1000304090000, .force 5 10 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 38 54 (.force 51 34 (.fork 39 27 36)))))))),
    (0x40000, .force 10 5 (.force 26 48 (.force 42 58 (.force 47 32 (.force 63 31 (.force 43 23 (.force 39 35 (.fork 51 27 34)))))))),
    (0x100020009000000, .force 51 34 (.force 19 35 (.force 18 16 (.fork 48 26 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_20020002000204 : Winning 28 0x2800b 0x20020002000204 :=
  nodePacked 57 4 false
    [(0xfdd4fd90fdf84df0, .force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))),
    (0x2006300013000, .force 5 10 (.force 11 7 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0x40000, .force 5 10 (.force 11 7 (.force 49 33 (.force 51 34 (.force 50 48 (.force 27 39 (.force 59 43 (.force 58 56 (.fork 54 60 62))))))))),
    (0x400000000, .force 5 10 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))),
    (0x800000000, .force 5 10 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 34 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))),
    (0x1000000000000, .force 5 10 (.force 11 7 (.force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.fork 43 59 63))))))),
    (0x8000000000000, .force 33 49 (.force 48 18 (.force 37 26 (.force 32 16 (.force 42 47 (.force 21 63 (.force 34 35 (.force 38 46 (.force 55 4 (.force 39 36 (.fork 7 11 23)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_80000002200014 : Winning 28 0x2800b 0x80000002200014 :=
  nodePacked 38 5 false
    [(0xff74ff91fdd05fe0, .force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x2000002000, .force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))),
    (0x3000200010000, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 41 44 (.force 40 42 (.fork 60 20 22))))))),
    (0x400040000, .force 11 7 (.force 5 10 (.force 9 13 (.force 6 12 (.force 22 54 (.force 41 60 (.force 33 49 (.force 37 45 (.fork 26 48 56))))))))),
    (0x8000800080000, .force 11 7 (.force 5 10 (.force 13 9 (.force 14 12 (.force 33 49 (.force 26 50 (.fork 48 18 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_220020000000204 : Winning 28 0x2800b 0x220020000000204 :=
  nodePacked 25 4 false
    [(0xfcd0fdd9f9fd55f0, .force 49 33 (.force 37 13 (.force 48 26 (.fork 51 34 50)))),
    (0x101002204002800, .force 21 29 (.force 63 42 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0xc000400000000, .force 49 33 (.force 10 5 (.force 21 29 (.force 37 13 (.force 26 48 (.fork 42 58 63))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_509011_70004000000140,
     True.intro⟩

public theorem win_2800b_8088020000000004 : Winning 28 0x2800b 0x8088020000000004 :=
  nodePacked 59 4 false
    [(0x7670, .force 11 7 (.force 27 43 (.force 33 49 (.force 48 18 (.force 26 37 (.force 25 24 (.force 16 32 (.fork 21 29 31)))))))),
    (0x880, .force 33 49 (.force 48 18 (.force 16 32 (.force 26 37 (.force 21 31 (.force 10 5 (.force 42 58 (.fork 25 8 29)))))))),
    (0x7677fdfffbfd0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))),
    (0x100000004000000, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800b_8808020000000004 : Winning 28 0x2800b 0x8808020000000004 :=
  nodePacked 55 4 false
    [(0x404022003210, .force 5 10 (.force 33 49 (.force 48 18 (.force 37 26 (.force 53 21 (.force 52 54 (.fork 7 11 22))))))),
    (0x4ce0, .force 33 49 (.force 48 18 (.force 16 32 (.force 26 37 (.force 21 31 (.force 25 29 (.force 4 38 (.force 12 8 (.fork 24 27 36))))))))),
    (0x7777bdbfddfd0100, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800d_2000200400802 : Winning 28 0x2800d 0x2000200400802 :=
  nodePacked 48 4 false
    [(0xfff0fff8ffb077f0, .force 16 32 (.force 34 51 (.fork 18 19 50))),
    (0xc0005000d0000, .force 10 5 (.force 14 6 (.force 26 37 (.force 42 58 (.force 21 63 (.force 25 29 (.force 24 27 (.fork 12 13 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28019_2200444 : Winning 28 0x28019 0x2200444 :=
  nodePacked 14 1 false
    [(0xfffffffffddd0aa2, .fork 12 8 13),
    (0x3100, .force 11 7 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28019_20201804 : Winning 28 0x28019 0x20201804 :=
  nodePacked 60 1 false
    [(0x6db3bdbbdf996002, .force 5 10 (.force 6 7 (.force 51 34 (.force 54 57 (.fork 22 38 41))))),
    (0x24c004400040760, .force 20 40 (.force 22 41 (.force 52 36 (.force 37 7 (.fork 48 26 56))))),
    (0x20000400080, .force 20 40 (.force 30 45 (.force 52 36 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 48 33 56)))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00004_200000004120000a,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00004_2004120000a,
     True.intro⟩

public theorem win_28019_420201800 : Winning 28 0x28019 0x420201800 :=
  nodePacked 48 1 false
    [(0x6000000000006, .force 16 32 (.fork 18 19 33)),
    (0x7ff8bff9dfd967e0, .force 1 2 (.fork 33 18 49)),
    (0x200040000, .force 5 10 (.force 7 6 (.force 2 1 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004620010_880000042000101,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004620010_80040042000101,
     True.intro⟩

public theorem win_28019_2002200420 : Winning 28 0x28019 0x2002200420 :=
  nodePacked 53 1 false
    [(0x1000300050006, .force 7 11 (.force 8 12 (.force 51 34 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))))),
    (0xffd4ffd079d05bc0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x8000000080000, .force 1 2 (.force 12 8 (.force 6 9 (.force 11 7 (.force 13 14 (.force 33 49 (.force 48 18 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x884000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [13, 34, 49] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_104620010_1000081011001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_104620010_81000080011001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_104620010_1001080011001,
     True.intro⟩

public theorem win_28019_2002202400 : Winning 28 0x28019 0x2002202400 :=
  nodePacked 49 1 false
    [(0x6, .force 51 34 (.force 19 35 (.force 48 50 (.fork 18 16 33)))),
    (0xffddffddfddd5bc0, .fork 1 2 33),
    (0x200000000, .force 1 2 (.force 7 11 (.force 51 34 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206300002_1000080050009,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206300002_1000180040009,
     True.intro⟩

public theorem win_28019_2402200400 : Winning 28 0x28019 0x2402200400 :=
  nodePacked 60 1 false
    [(0xeeccec0af88d4346, .force 20 40 (.force 11 7 (.force 52 36 (.force 56 48 (.fork 41 22 26))))),
    (0x20004401880, .force 20 40 (.force 1 2 (.force 52 36 (.force 48 56 (.fork 33 18 49))))),
    (0x111015001100000, .force 30 45 (.force 1 2 (.force 12 8 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))),
    (0x108100000000, .force 8 12 (.force 11 7 (.force 40 20 (.force 56 24 (.fork 41 22 26)))))]
    [5, 13, 49, 53] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00004_4008000010080009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00004_4008000010020009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00004_4008000410000009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00004_4008000810000009,
     True.intro⟩

public theorem win_28019_40022200100 : Winning 28 0x28019 0x40022200100 :=
  nodePacked 59 1 false
    [(0xf7fffbffdddd7006, .force 7 11 (.fork 5 6 10)),
    (0xee0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28019_400020201400 : Winning 28 0x28019 0x400020201400 :=
  nodePacked 63 1 false
    [(0x7777b33bd75d6366, .force 11 7 (.force 51 34 (.force 27 39 (.fork 59 43 55)))),
    (0x8800c8008800880, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8004400000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 1 2 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28019_400020201800 : Winning 28 0x28019 0x400020201800 :=
  nodePacked 63 1 false
    [(0x7ff70773575567e6, .force 31 47 (.force 23 43 (.force 27 19 (.fork 51 34 39)))),
    (0x8000000080000, .force 1 2 (.force 5 10 (.force 33 49 (.force 48 18 (.force 16 32 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 6 52))))))))),
    (0xb88888800000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x400000000, .force 31 47 (.force 23 43 (.force 27 19 (.force 2 1 (.force 5 10 (.force 7 6 (.fork 39 51 55)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
