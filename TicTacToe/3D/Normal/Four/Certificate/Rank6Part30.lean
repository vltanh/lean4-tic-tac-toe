module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002410028_800084208200 : Winning 27 0x2002410028 0x800084208200 :=
  nodePacked 63 0 false
    [(0x6ffe5ddd09907dd7, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x10012202700e0000, .force 7 52 (.force 23 43 (.force 39 55 (.force 6 4 (.fork 38 36 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410028_800084228000 : Winning 27 0x2002410028 0x800084228000 :=
  nodePacked 63 0 false
    [(0x6dfd5ddd399c5dd5, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220240002202, .force 23 43 (.force 7 52 (.force 39 55 (.force 6 4 (.fork 38 36 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410028_800284208000 : Winning 27 0x2002410028 0x800284208000 :=
  nodePacked 63 0 false
    [(0x6dfd5ddd399c5dd5, .force 13 49 (.force 41 60 (.fork 9 1 57))),
    (0x1202220040022202, .force 23 43 (.force 7 52 (.force 39 55 (.force 6 4 (.fork 38 36 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410028_8000000084208040 : Winning 27 0x2002410028 0x8000000084208040 :=
  nodePacked 47 0 false
    [(0x1, .force 42 32 (.force 13 49 (.force 9 1 (.fork 41 57 60)))),
    (0x4002000100002206, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x3ffd7bde799e5d90, .force 13 49 (.force 1 9 (.force 2 0 (.fork 42 32 62))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20814200201_8004002480028,
     True.intro⟩

public theorem win_2002410028_8000000084208200 : Winning 27 0x2002410028 0x8000000084208200 :=
  nodePacked 47 0 false
    [(0x70080001, .force 42 32 (.force 7 52 (.force 6 4 (.force 38 54 (.force 46 34 (.force 45 44 (.fork 41 33 60))))))),
    (0x3000300060002, .force 19 28 (.force 35 51 (.force 39 43 (.force 38 36 (.fork 41 44 60))))),
    (0x7ffc7bdc09907dd4, .force 19 28 (.force 18 17 (.force 48 33 (.fork 32 0 42))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20814200201_8004002480408,
     True.intro⟩

public theorem win_2002410028_8000000084228000 : Winning 27 0x2002410028 0x8000000084228000 :=
  nodePacked 47 0 false
    [(0xdfd59dc399c5dd5, .force 42 32 (.force 13 49 (.force 41 60 (.fork 9 1 57)))),
    (0x7202220340002002, .force 7 52 (.force 6 4 (.force 12 9 (.fork 38 51 54)))),
    (0x200, .force 7 52 (.force 6 4 (.force 19 28 (.force 38 54 (.fork 51 12 35)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20814200201_8004003480008,
     True.intro⟩

public theorem win_2002410028_8000000284208000 : Winning 27 0x2002410028 0x8000000284208000 :=
  nodePacked 47 0 false
    [(0xdfd59d0399c5dd5, .force 42 32 (.force 13 49 (.force 41 60 (.fork 9 1 57)))),
    (0x7202220d40022002, .force 7 52 (.force 6 4 (.force 28 19 (.force 38 54 (.force 24 20 (.force 36 39 (.fork 12 9 48))))))),
    (0x200, .force 7 52 (.force 6 4 (.force 28 19 (.force 38 54 (.force 24 20 (.force 36 39 (.fork 12 48 51)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20814200201_8014002480008,
     True.intro⟩

public theorem win_2002410401_421040004008000 : Winning 27 0x2002410401 0x421040004008000 :=
  nodePacked 63 1 false
    [(0x8ce88cf88a66066, .force 52 7 (.force 28 19 (.force 20 24 (.force 4 36 (.force 12 8 (.fork 60 40 44)))))),
    (0x7310731061100b90, .force 49 13 (.force 19 28 (.force 17 18 (.force 1 33 (.force 3 2 (.fork 51 34 35)))))),
    (0x8, .force 28 19 (.force 20 24 (.force 21 23 (.force 29 17 (.force 12 46 (.fork 60 40 44)))))),
    (0x1000, .force 19 28 (.force 17 18 (.force 21 29 (.force 23 20 (.force 3 43 (.fork 51 34 35))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_102400820a000_8001007001002,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_102400820a000_8001007001002,
     True.intro⟩

public theorem win_2002410408_20084200022 : Winning 27 0x2002410408 0x20084200022 :=
  nodePacked 61 0 false
    [(0xdef0ed900990d1d5, .force 19 28 (.force 18 17 (.force 51 35 (.force 48 33 (.fork 49 13 50))))),
    (0x4000000000200, .force 13 49 (.force 19 28 (.force 7 52 (.force 51 35 (.force 38 12 (.force 39 36 (.fork 15 11 27))))))),
    (0x3000760060000, .force 7 52 (.force 11 15 (.force 9 8 (.force 12 6 (.force 51 38 (.fork 19 28 35)))))),
    (0x100010080000, .force 7 52 (.force 11 15 (.force 9 8 (.force 13 49 (.force 12 6 (.force 38 51 (.force 39 36 (.force 23 55 (.force 63 43 (.fork 29 45 46)))))))))),
    (0x8004800000000, .force 28 19 (.force 13 49 (.force 29 45 (.force 7 52 (.force 11 15 (.force 9 8 (.force 12 6 (.force 63 46 (.fork 60 44 62)))))))))]
    [11, 13, 56] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000482001028_8000008038401,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000482001028_8000000078401,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000482001028_8008000038401,
     True.intro⟩

public theorem win_2002410408_20084200820 : Winning 27 0x2002410408 0x20084200820 :=
  nodePacked 56 0 false
    [(0xceeefddd6990f305, .force 52 7 (.force 48 60 (.force 18 33 (.fork 19 17 28)))),
    (0x10110000000000d0, .force 19 28 (.force 17 18 (.force 49 13 (.force 1 33 (.force 0 2 (.fork 51 34 35)))))),
    (0x2100e0000, .force 52 7 (.force 48 60 (.force 32 0 (.force 42 47 (.force 8 59 (.force 2 62 (.force 6 14 (.force 38 54 (.fork 12 9 51)))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_12802401002_2000124000300010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_12802401002_2080124000300000,
     True.intro⟩

public theorem win_2002410408_800084208020 : Winning 27 0x2002410408 0x800084208020 :=
  nodePacked 63 0 false
    [(0x6ffe5ddd09907bd7, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x10012202700e0000, .force 23 43 (.force 7 52 (.force 39 55 (.force 38 36 (.force 12 51 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410408_100020084200020 : Winning 27 0x2002410408 0x100020084200020 :=
  nodePacked 11 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 9 8 (.force 19 28 (.force 51 35 (.fork 12 6 38))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410c08_100020084200022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410c08_2100020084200020,
     True.intro⟩

public theorem win_2002410408_2000020084200020 : Winning 27 0x2002410408 0x2000020084200020 :=
  nodePacked 1 0 false
    [(0xdefdfddd0990d3d5, .force 19 28 (.force 17 18 (.fork 49 13 33))),
    (0x20002700e2000, .force 2 0 (.force 6 14 (.force 38 54 (.fork 12 9 51))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200241040a_2000020084200820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200241040a_2100020084200020,
     True.intro⟩

public theorem win_2002410408_8000000084208020 : Winning 27 0x2002410408 0x8000000084208020 :=
  nodePacked 47 0 false
    [(0x30002700e0003, .force 42 32 (.force 8 59 (.force 9 11 (.fork 41 57 60)))),
    (0x7ffc7bdc09907bd4, .force 19 28 (.force 18 17 (.force 48 33 (.fork 32 0 42)))),
    (0x100000000, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20814200041_8004002480208,
     True.intro⟩

public theorem win_2002410801_101020004088000 : Winning 27 0x2002410801 0x101020004088000 :=
  nodePacked 20 1 false
    [(0xfe0efd0f7106770e, .force 52 7 (.force 21 23 (.force 53 5 (.force 55 54 (.fork 4 36 38))))),
    (0xf000d0000000f0, .force 60 40 (.force 13 49 (.force 24 28 (.force 21 23 (.force 29 17 (.force 61 45 (.fork 63 42 62))))))),
    (0x88a00000, .force 13 49 (.force 24 28 (.force 52 7 (.force 4 36 (.force 8 12 (.force 9 10 (.force 42 59 (.force 2 62 (.fork 1 3 5)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410801_101020014008000 : Winning 27 0x2002410801 0x101020014008000 :=
  nodePacked 12 1 false
    [(0xfee6fc0fe8ae666e, .force 52 7 (.force 4 8 (.force 36 20 (.fork 38 39 51)))),
    (0x110, .force 51 38 (.force 17 34 (.force 19 18 (.force 49 13 (.force 1 33 (.fork 3 2 35)))))),
    (0x801d001100080, .force 8 4 (.force 9 10 (.force 42 59 (.force 2 62 (.fork 3 1 6)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002411801_111020014008000,
     True.intro⟩

public theorem win_2002410801_111020004008000 : Winning 27 0x2002410801 0x111020004008000 :=
  nodePacked 60 1 false
    [(0xeeeefcdfe8a677fe, .force 28 19 (.fork 20 24 40)),
    (0x10080000, .force 13 49 (.force 20 40 (.force 21 23 (.force 29 17 (.force 61 45 (.fork 63 42 62)))))),
    (0x10001100000, .force 19 28 (.force 17 18 (.force 51 34 (.force 54 57 (.fork 38 6 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002421008_1048140010000000 : Winning 27 0x2002421008 0x1048140010000000 :=
  nodePacked 57 0 false
    [(0xedb7e9dfedbdedb7, .fork 9 6 41),
    (0x20000000240, .force 13 49 (.force 15 14 (.fork 7 11 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002421008_1208140010000000 : Winning 27 0x2002421008 0x1208140010000000 :=
  nodePacked 54 0 false
    [(0xedb7eb9fedbdedb7, .fork 6 9 38),
    (0x4000000240, .force 7 52 (.force 15 11 (.fork 13 14 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200244a000_7000404000004 : Winning 27 0x200244a000 0x7000404000004 :=
  nodePacked 51 0 false
    [(0xfff0ff0bf0bb4ffb, .force 38 12 (.fork 39 27 36)),
    (0x9009001000, .force 19 28 (.force 3 35 (.fork 7 11 52))),
    (0x4000000000, .force 14 12 (.force 19 28 (.force 7 52 (.fork 3 11 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200260000a_2020044040800 : Winning 27 0x200260000a 0x2020044040800 :=
  nodePacked 56 0 false
    [(0x80040c0400900005, .force 5 53 (.force 7 52 (.force 9 13 (.fork 6 4 12)))),
    (0x7ef9f1dbb90bf7f0, .force 0 2 (.force 23 20 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200260000a_40124000002040 : Winning 27 0x200260000a 0x40124000002040 :=
  nodePacked 35 0 false
    [(0xffb7ed97ed97dfb5, .fork 19 28 51),
    (0x8000010080000, .force 23 20 (.force 63 43 (.fork 0 2 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600012_b000000000000d : Winning 27 0x2002600012 0xb000000000000d :=
  nodePacked 54 5 false
    [(0xff0dffdddd9ddfe0, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 41 61 (.force 57 9 (.force 51 60 (.fork 38 6 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600014_9000000008000b : Winning 27 0x2002600014 0x9000000008000b :=
  nodePacked 51 5 false
    [(0x2000000002020, .force 17 29 (.force 38 12 (.force 36 39 (.force 42 62 (.force 32 47 (.force 44 40 (.force 35 41 (.fork 34 33 46)))))))),
    (0x200028cc0, .force 49 13 (.force 50 48 (.force 18 34 (.force 26 30 (.fork 38 12 14))))),
    (0xff05ff9dfd950300, .force 12 38 (.force 13 49 (.force 14 15 (.force 6 10 (.fork 5 7 53))))),
    (0x1000, .force 17 29 (.force 49 13 (.force 50 48 (.force 62 42 (.force 54 58 (.force 6 38 (.fork 5 7 53))))))),
    (0x40000000004000, .force 53 5 (.force 17 29 (.force 38 12 (.force 39 36 (.force 15 27 (.force 48 26 (.fork 49 13 50))))))),
    (0x4000000000, .force 62 42 (.force 29 17 (.force 49 13 (.force 48 50 (.force 26 15 (.force 24 27 (.force 12 36 (.force 46 63 (.fork 30 14 18)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002618004_b000008b,
     True.intro⟩

public theorem win_2002600014_9000001000000b : Winning 27 0x2002600014 0x9000001000000b :=
  nodePacked 38 5 false
    [(0x882b008a080aaca0, .force 54 6 (.force 62 42 (.force 50 58 (.force 26 14 (.fork 18 30 34))))),
    (0x4000000000040, .force 36 39 (.force 12 51 (.force 48 24 (.force 13 49 (.fork 15 14 26))))),
    (0x7700ff11e5950300, .force 12 51 (.force 13 49 (.force 14 15 (.fork 6 10 54)))),
    (0x1000, .force 42 62 (.force 34 46 (.force 50 18 (.force 14 26 (.fork 6 10 54))))),
    (0x40000400004000, .force 53 5 (.force 17 29 (.force 51 12 (.force 39 36 (.force 15 27 (.force 48 26 (.fork 49 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600014_9000008000000b : Winning 27 0x2002600014 0x9000008000000b :=
  nodePacked 6 5 false
    [(0x200000000000a0, .force 54 38 (.force 13 49 (.force 14 10 (.force 15 12 (.force 26 48 (.force 62 42 (.fork 30 18 46))))))),
    (0xff0fffdf7d9fff00, .fork 5 7 53),
    (0x40000000000000, .force 53 5 (.force 10 14 (.force 42 62 (.force 8 59 (.force 9 11 (.force 49 13 (.fork 57 41 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600014_b000000000000b : Winning 27 0x2002600014 0xb000000000000b :=
  nodePacked 54 5 false
    [(0xef0ffedf0000ffe0, .force 17 29 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))),
    (0x10000100f99f0000, .force 49 13 (.force 38 6 (.force 62 42 (.force 50 58 (.fork 51 12 48))))),
    (0x4000000, .force 17 29 (.force 19 28 (.force 18 16 (.force 50 34 (.fork 62 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_800400000b080 : Winning 27 0x2002600018 0x800400000b080 :=
  nodePacked 14 0 false
    [(0xff76ff0f00040f67, .force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0x10010f50b0000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x100000, .force 5 53 (.force 28 19 (.force 29 17 (.force 41 60 (.force 33 45 (.force 30 31 (.fork 18 26 48))))))),
    (0x80000000800000, .force 17 29 (.force 19 28 (.force 18 16 (.force 33 48 (.fork 41 45 60)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002601802_100002004000a088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002601802_100022000000a088,
     True.intro⟩

public theorem win_2002600018_8004008009080 : Winning 27 0x2002600018 0x8004008009080 :=
  nodePacked 39 0 false
    [(0xcdd0fd1ff59f4d45, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 60 61)))),
    (0x2227020000000222, .force 20 23 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x1000000000000000, .force 13 49 (.force 5 53 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a610008_b008004088000,
     True.intro⟩

public theorem win_2002600018_800c000009080 : Winning 27 0x2002600018 0x800c000009080 :=
  nodePacked 27 0 false
    [(0xfff7ff1f65070f67, .force 23 20 (.fork 19 28 31)),
    (0x90184000, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 60 61))))]
    [13, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600018_800c00000b080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600018_800c000809080,
     True.intro⟩

public theorem win_2002600018_8024800081000 : Winning 27 0x2002600018 0x8024800081000 :=
  nodePacked 44 0 false
    [(0xffc7ed97fd97ef07, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_10004004004003 : Winning 27 0x2002600018 0x10004004004003 :=
  nodePacked 50 2 false
    [(0xffe0ed97e9979fe4, .force 19 28 (.force 51 35 (.fork 49 13 48))),
    (0xb120810082000, .force 5 53 (.force 6 7 (.force 23 20 (.force 12 9 (.force 63 43 (.fork 29 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_14004004000003 : Winning 27 0x2002600018 0x14004004000003 :=
  nodePacked 14 2 false
    [(0xed0bfd9ff99fad04, .force 5 53 (.force 6 7 (.force 9 12 (.fork 41 57 60)))),
    (0x2e00000000010e0, .force 19 28 (.force 23 20 (.force 27 31 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))))),
    (0x1000020000000200, .force 5 53 (.force 13 49 (.force 7 6 (.fork 15 11 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_18004000021001 : Winning 27 0x2002600018 0x18004000021001 :=
  nodePacked 34 1 false
    [(0x22e7000000002022, .force 19 28 (.force 23 20 (.force 27 31 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))))),
    (0xcd00fd9bfd9dcdc4, .force 5 53 (.force 13 49 (.force 1 9 (.fork 41 60 61)))),
    (0x1000020000000200, .force 5 53 (.force 7 6 (.force 20 23 (.force 15 11 (.force 28 19 (.force 16 24 (.fork 26 31 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_b0000000000007 : Winning 27 0x2002600018 0xb0000000000007 :=
  nodePacked 54 5 false
    [(0xed07fdd7ed97ffe0, .force 19 28 (.force 51 35 (.fork 60 41 57))),
    (0x1208020810080000, .force 6 38 (.force 7 5 (.force 15 11 (.force 12 9 (.fork 13 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_210024800000200 : Winning 27 0x2002600018 0x210024800000200 :=
  nodePacked 44 0 false
    [(0xfdefed970100fde7, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xec970000, .force 28 19 (.force 12 60 (.force 0 8 (.force 42 63 (.fork 2 1 62))))),
    (0x10080000, .force 29 17 (.force 23 20 (.force 63 43 (.force 12 46 (.fork 0 8 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_210124000000200 : Winning 27 0x2002600018 0x210124000000200 :=
  nodePacked 35 0 false
    [(0xfde7ed97ed97fde7, .fork 19 28 51),
    (0x8000010080000, .force 29 17 (.force 23 20 (.force 63 43 (.force 12 46 (.fork 0 8 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600021_28044400020000 : Winning 27 0x2002600021 0x28044400020000 :=
  nodePacked 46 1 false
    [(0x3206020000002206, .force 28 19 (.force 15 10 (.force 20 23 (.force 16 24 (.fork 26 31 48))))),
    (0x1000000040008, .force 7 52 (.force 4 6 (.force 12 8 (.force 15 10 (.fork 13 14 49))))),
    (0xcdd0b99bfd99ddd0, .force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600021_28440400020000 : Winning 27 0x2002600021 0x28440400020000 :=
  nodePacked 38 1 false
    [(0xff07bb9bfd9dff0e, .force 7 52 (.fork 4 6 55)),
    (0xd00000000000d0, .force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600022_20020000003011 : Winning 27 0x2002600022 0x20020000003011 :=
  nodePacked 8 2 false
    [(0xffd7fddb08000ecc, .force 29 17 (.force 20 23 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x90000, .force 42 59 (.force 2 62 (.force 7 52 (.force 17 29 (.force 32 47 (.force 33 49 (.force 34 35 (.force 18 50 (.force 26 30 (.fork 48 3 15)))))))))),
    (0x60000, .force 19 28 (.force 23 20 (.force 31 27 (.force 42 59 (.force 47 32 (.force 15 63 (.fork 26 16 48))))))),
    (0x85900000, .force 42 59 (.force 2 62 (.force 17 29 (.force 32 47 (.force 33 49 (.force 34 35 (.force 18 50 (.fork 19 16 28)))))))),
    (0x10000000, .force 42 59 (.force 2 62 (.force 7 52 (.force 17 29 (.force 32 47 (.force 33 49 (.force 34 35 (.force 18 50 (.force 16 19 (.fork 26 30 31)))))))))),
    (0x8000460000000, .force 20 23 (.force 28 19 (.force 24 16 (.force 52 7 (.force 56 40 (.force 48 60 (.fork 26 15 27)))))))]
    [14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600034_2000400000088b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600034_2000400000808b,
     True.intro⟩

public theorem win_2002600022_20020000003101 : Winning 27 0x2002600022 0x20020000003101 :=
  nodePacked 4 2 false
    [(0xffcffddffd9f0e0c, .fork 7 6 52),
    (0x100000000000c0, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600032_2000400000088d,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600032_2000400000808d,
     True.intro⟩

public theorem win_2002600022_20020000007001 : Winning 27 0x2002600022 0x20020000007001 :=
  nodePacked 15 2 false
    [(0xef4ffc0ffd0f0e0c, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x109001d0009000c0, .force 28 19 (.force 29 17 (.force 31 30 (.fork 26 16 48))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608022_20020000007011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608022_20020000007101,
     True.intro⟩

public theorem win_2002600022_2002000000b001 : Winning 27 0x2002600022 0x2002000000b001 :=
  nodePacked 14 2 false
    [(0xff0fed17fd0f0c04, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))),
    (0xd010c8000002c8, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x100000, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.force 2 42 (.force 6 10 (.fork 7 4 52)))))))]
    [4, 8, 23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600830_2000400000808b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600830_2000400000808d,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600830_20004020008089,
     True.intro⟩

public theorem win_2002600022_2022000000008401 : Winning 27 0x2002600022 0x2022000000008401 :=
  nodePacked 57 2 false
    [(0xddddfddffd9f59dc, .fork 9 13 41),
    (0x20000002200, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_28004000001011 : Winning 27 0x2002600028 0x28004000001011 :=
  nodePacked 8 1 false
    [(0x2207020400002202, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xcdd0fd9bfd9dccc4, .force 13 49 (.force 1 9 (.fork 41 60 61))),
    (0x1000000000000000, .force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600128_28004000021011,
     True.intro⟩

public theorem win_2002600028_28004000001101 : Winning 27 0x2002600028 0x28004000001101 :=
  nodePacked 4 1 false
    [(0xffc7ff9bfd9dee06, .fork 7 6 52),
    (0x100004000000c0, .force 17 29 (.force 13 49 (.force 1 9 (.fork 41 60 61))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600038_28004000021101,
     True.intro⟩

public theorem win_2002600028_28004000021001 : Winning 27 0x2002600028 0x28004000021001 :=
  nodePacked 34 1 false
    [(0x3202020000002202, .force 7 52 (.force 4 6 (.force 20 23 (.force 15 11 (.force 28 19 (.force 16 24 (.fork 26 31 48))))))),
    (0xcdd0fd9bfd9dccc4, .force 13 49 (.force 1 9 (.fork 41 60 61))),
    (0x5000000000000, .force 41 60 (.force 1 61 (.fork 9 13 57)))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620408_1000024018021,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620408_1000124008021,
     True.intro⟩

public theorem win_2002600042_1000020010001208 : Winning 27 0x2002600042 0x1000020010001208 :=
  nodePacked 44 0 false
    [(0xefcfeddfed9fed05, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 49 13 (.fork 17 29 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600042_2022000000004404 : Winning 27 0x2002600042 0x2022000000004404 :=
  nodePacked 57 0 false
    [(0xdd95fd9ffd9fa9b1, .force 9 41 (.force 12 3 (.fork 38 51 54))),
    (0x48024000001208, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600042_2022000000104004 : Winning 27 0x2002600042 0x2022000000104004 :=
  nodePacked 57 0 false
    [(0xdd0dff9ffd8fbf09, .force 7 52 (.force 4 5 (.fork 38 54 55))),
    (0xd00040000000b0, .force 28 19 (.force 29 17 (.force 41 9 (.force 60 3 (.force 12 44 (.force 45 33 (.fork 30 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600048_24808100200 : Winning 27 0x2002600048 0x24808100200 :=
  nodePacked 44 0 false
    [(0xffcfed97f58ffd07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 13 49 (.force 28 19 (.force 12 60 (.force 14 15 (.force 2 10 (.force 0 1 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600048_124008100200 : Winning 27 0x2002600048 0x124008100200 :=
  nodePacked 35 0 false
    [(0xfff7ed97e587fdb7, .fork 19 28 51),
    (0x8000010080000, .force 5 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_1000400010001a : Winning 27 0x2002600081 0x1000400010001a :=
  nodePacked 36 2 false
    [(0xffeeff8e09807f64, .force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 26 15 31))))),
    (0x1000004008000, .force 42 63 (.force 2 62 (.force 19 28 (.force 17 29 (.force 34 51 (.fork 18 16 50)))))),
    (0x1f00f0000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 24 12 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_10004000120018 : Winning 27 0x2002600081 0x10004000120018 :=
  nodePacked 36 1 false
    [(0x7f0a738ef90c3b46, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0xe4000000004420, .force 42 63 (.force 32 47 (.force 48 16 (.force 24 12 (.fork 26 15 27))))),
    (0x8000, .force 19 28 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.force 24 12 (.fork 26 27 31))))))),
    (0x80008c0100810000, .force 5 53 (.force 13 49 (.force 15 10 (.force 12 14 (.fork 48 24 26))))),
    (0x4000000, .force 19 28 (.force 5 53 (.force 10 15 (.force 42 63 (.force 8 59 (.force 9 11 (.fork 13 1 49))))))),
    (0x1000000000000, .force 19 28 (.force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.force 27 23 (.fork 26 16 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_1000500010000a : Winning 27 0x2002600081 0x1000500010000a :=
  nodePacked 4 2 false
    [(0xffcfff8ffd8fff04, .fork 5 6 53),
    (0x20000000000060, .force 42 63 (.fork 8 12 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_10005000120008 : Winning 27 0x2002600081 0x10005000120008 :=
  nodePacked 4 1 false
    [(0xffcfff8ffd8dff06, .fork 5 6 53),
    (0x20000000000060, .force 42 63 (.fork 8 12 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_30004000108010 : Winning 27 0x2002600081 0x30004000108010 :=
  nodePacked 36 1 false
    [(0x300222020000600e, .force 17 29 (.force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48))))),
    (0xcf0ddd8ddd8d0f60, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20021000, .force 42 63 (.force 2 62 (.force 1 3 (.force 13 49 (.force 9 5 (.fork 41 57 61))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2003680001_8000074110000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2003680001_80000b4110000,
     True.intro⟩

public theorem win_2002600081_30005000108000 : Winning 27 0x2002600081 0x30005000108000 :=
  nodePacked 4 1 false
    [(0x730e7b8f7d8f6e6e, .force 42 63 (.fork 8 12 59)),
    (0x8c01840080001100, .force 5 6 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41)))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600091_70005000108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600091_b0005000108000,
     True.intro⟩

public theorem win_2002600081_70004000028000 : Winning 27 0x2002600081 0x70004000028000 :=
  nodePacked 55 1 false
    [(0xff0fff1ffd0d7f7e, .fork 23 20 39),
    (0x8000900000, .force 19 28 (.force 63 42 (.force 51 59 (.force 3 35 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_70004000108000 : Winning 27 0x2002600081 0x70004000108000 :=
  nodePacked 55 1 false
    [(0x7707bb8bdd8d7f6e, .force 17 29 (.force 51 34 (.fork 63 42 59))),
    (0x20020000, .force 19 28 (.force 63 42 (.force 23 39 (.force 51 59 (.fork 3 35 43))))),
    (0x8808440400000000, .force 19 28 (.force 17 29 (.force 16 18 (.force 31 26 (.fork 23 27 39)))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2082680001_8000074110000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2082680001_8000075100000,
     True.intro⟩

public theorem win_2002600081_b0004000028000 : Winning 27 0x2002600081 0xb0004000028000 :=
  nodePacked 54 1 false
    [(0xc000440400000002, .force 19 28 (.force 20 23 (.force 60 40 (.force 51 57 (.fork 3 35 41))))),
    (0xf0fb89bfd0d7f74, .force 20 23 (.force 60 40 (.force 41 3 (.force 63 42 (.fork 61 1 62))))),
    (0x3000030000900008, .force 49 13 (.force 42 63 (.force 59 8 (.force 62 2 (.force 50 58 (.force 48 51 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_b0004000108000 : Winning 27 0x2002600081 0xb0004000108000 :=
  nodePacked 54 1 false
    [(0x300222020000600e, .force 17 29 (.force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48))))),
    (0xcf0ddd8ddd8d0f60, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x20021000, .force 19 28 (.force 42 63 (.force 2 62 (.force 3 1 (.force 51 35 (.fork 60 41 57))))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201a600001_10000000848b0000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201a600001_10000000848e0000,
     True.intro⟩

public theorem win_2002600081_2010004000100018 : Winning 27 0x2002600081 0x2010004000100018 :=
  nodePacked 36 1 false
    [(0x5bcebb8a798e7f46, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8420440400000020, .force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 26 15 31))))),
    (0x180018000, .force 53 5 (.force 29 17 (.force 63 42 (.force 48 58 (.fork 12 24 46))))),
    (0x1000004000000, .force 42 63 (.force 17 29 (.force 19 28 (.force 34 51 (.force 32 47 (.force 33 35 (.fork 49 1 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600081_2010005000100008 : Winning 27 0x2002600081 0x2010005000100008 :=
  nodePacked 4 1 false
    [(0xdfcfff8ffd8fff06, .fork 5 6 53),
    (0x20000000000060, .force 42 63 (.fork 8 12 59))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
