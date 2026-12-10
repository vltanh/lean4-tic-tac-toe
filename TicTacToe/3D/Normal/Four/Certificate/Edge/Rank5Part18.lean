module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_209408_8800040000000101 : Winning 28 0x209408 0x8800040000000101 :=
  nodePacked 25 1 false
    [(0x7777fbfffddf08b2, .force 14 13 (.fork 6 2 9)),
    (0x80000000006244, .force 51 38 (.force 27 39 (.force 19 35 (.force 22 28 (.fork 23 20 31)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609201_b00002000000000a,
     True.intro⟩

public theorem win_209408_8800040002000001 : Winning 28 0x209408 0x8800040002000001 :=
  nodePacked 8 1 false
    [(0x7777fbfffddf6076, .fork 11 7 9),
    (0x880, .force 14 13 (.fork 6 2 9)),
    (0x200, .force 14 13 (.force 6 2 (.force 7 11 (.force 5 4 (.force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940c_d000040000400001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940c_e000040000400001,
     True.intro⟩

public theorem win_209801_44000b0 : Winning 28 0x209801 0x44000b0 :=
  nodePacked 6 1 false
    [(0xefeffddfbb9b0002, .force 9 3 (.force 10 8 (.fork 14 2 13))),
    (0x6004, .force 9 3 (.force 8 10 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x20000000308, .force 13 14 (.force 63 42 (.force 29 46 (.force 31 47 (.force 45 61 (.fork 30 28 60)))))),
    (0x1000000000000400, .force 3 9 (.force 1 2 (.force 13 14 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))]
    [18, 30, 37, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_44400b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_444000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_20044000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_100000044000b0,
     True.intro⟩

public theorem win_209801_4440028 : Winning 28 0x209801 0x4440028 :=
  nodePacked 30 1 false
    [(0xc000460020006206, .force 60 45 (.force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))),
    (0x2ffeb9fd9b9b05d0, .force 14 13 (.force 46 62 (.fork 63 29 42)))]
    [33, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403009_800e008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403009_800000e008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403009_100000e008040,
     True.intro⟩

public theorem win_209801_44400a0 : Winning 28 0x209801 0x44400a0 :=
  nodePacked 30 1 false
    [(0xc000440020006206, .force 60 45 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x3fefbbdf9b9b0508, .force 14 13 (.force 46 62 (.fork 63 29 42))),
    (0x40, .force 4 8 (.force 14 13 (.force 46 62 (.fork 63 29 42))))]
    [4, 37, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403009_e004044,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403009_400e004040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403009_400000e004040,
     True.intro⟩

public theorem win_209801_440000b0 : Winning 28 0x209801 0x440000b0 :=
  nodePacked 6 1 false
    [(0xffffffffbb9b0002, .force 9 3 (.force 10 8 (.fork 14 2 13))),
    (0x20c, .force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 38 51 (.force 22 54 (.force 19 28 (.fork 23 20 27)))))))),
    (0x6500, .force 42 63 (.force 3 9 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))))]
    [18, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_440400b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_444000b0,
     True.intro⟩

public theorem win_209801_440001a0 : Winning 28 0x209801 0x440001a0 :=
  nodePacked 22 1 false
    [(0x7000000000006206, .force 23 20 (.force 63 42 (.force 31 47 (.force 27 19 (.fork 43 3 59))))),
    (0x8000040000000408, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))),
    (0xffffbffbb9f0000, .force 14 13 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609108_220008d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609108_22000870,
     True.intro⟩

public theorem win_209801_440400a0 : Winning 28 0x209801 0x440400a0 :=
  nodePacked 22 1 false
    [(0xf00004000000664e, .force 4 8 (.force 20 23 (.force 36 52 (.force 38 55 (.force 39 37 (.fork 51 25 27)))))),
    (0xffffbffbb9b0100, .force 14 13 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609108_220200d0,
     True.intro⟩

public theorem win_209801_44400028 : Winning 28 0x209801 0x44400028 :=
  nodePacked 18 1 false
    [(0x2b77b9bb999922c2, .force 63 42 (.force 29 46 (.force 4 8 (.force 25 17 (.fork 38 51 55))))),
    (0x4000404400000004, .force 8 4 (.force 9 10 (.force 42 63 (.force 25 59 (.force 29 17 (.force 41 57 (.force 61 1 (.fork 13 14 45)))))))),
    (0x80000000000010, .force 63 42 (.force 29 46 (.force 17 25 (.force 19 16 (.force 31 47 (.force 27 23 (.fork 51 34 39))))))),
    (0x400040000000400, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 16 19 32))))))))),
    (0x8000000020004000, .force 4 8 (.force 38 55 (.force 51 25 (.force 27 39 (.force 34 17 (.force 50 2 (.force 48 49 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x20000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 50 2 (.force 51 25 (.force 48 49 (.force 32 16 (.force 14 13 (.force 37 47 (.fork 36 24 39))))))))))),
    (0x2000000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 50 2 (.force 51 17 (.force 48 49 (.force 32 16 (.force 14 13 (.force 37 47 (.fork 36 24 39)))))))))))]
    [8, 41, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_44400128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_20044400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_8000044400028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_1000000044400028,
     True.intro⟩

public theorem win_209801_444000a0 : Winning 28 0x209801 0x444000a0 :=
  nodePacked 18 1 false
    [(0x7767bb1f9919664e, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x22020000, .force 4 8 (.force 14 13 (.force 38 55 (.force 42 63 (.force 34 46 (.force 2 50 (.force 6 10 (.fork 3 1 9)))))))),
    (0x800008000800000, .force 63 42 (.force 29 46 (.force 4 8 (.force 25 17 (.fork 38 51 55))))),
    (0x40000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.force 16 19 (.force 37 49 (.force 48 32 (.fork 36 24 39))))))))),
    (0x8000400000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 51 25 (.force 34 17 (.force 2 50 (.force 6 10 (.fork 3 1 9)))))))),
    (0x80000000000000, .force 63 42 (.force 29 46 (.force 17 25 (.force 19 16 (.force 31 47 (.force 34 51 (.force 2 50 (.force 3 1 (.fork 23 27 43)))))))))]
    [4, 8, 37, 38, 51, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_444000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_444001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_20444000a0,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249901_40444000b0),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_80000444000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249801_100000444000a0,
     True.intro⟩

public theorem win_209801_840000b0 : Winning 28 0x209801 0x840000b0 :=
  nodePacked 6 1 false
    [(0xffffffff7bdf0002, .force 9 3 (.force 10 8 (.fork 14 2 13))),
    (0x20c, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 20 23 (.force 60 40 (.fork 28 19 44)))))))),
    (0x6500, .force 3 9 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209801_84000418 : Winning 28 0x209801 0x84000418 :=
  nodePacked 25 1 false
    [(0x7bffbbff59dd63e6, .force 29 17 (.fork 63 42 46)),
    (0x400000020020000, .force 42 63 (.force 59 8 (.force 51 38 (.fork 27 39 43)))),
    (0x8000400000000000, .force 17 29 (.fork 51 34 38))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_603009_20012008204,
     True.intro⟩

public theorem win_209801_84000580 : Winning 28 0x209801 0x84000580 :=
  nodePacked 25 1 false
    [(0x7bffbbff59dd627e, .force 29 17 (.fork 63 42 46)),
    (0x400000020020000, .force 42 63 (.force 13 14 (.force 37 49 (.force 32 47 (.force 38 51 (.force 36 39 (.fork 48 16 24))))))),
    (0x8000400000000000, .force 17 29 (.fork 51 34 38))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_603009_20012004202,
     True.intro⟩

public theorem win_209801_20040000b0 : Winning 28 0x209801 0x20040000b0 :=
  nodePacked 6 1 false
    [(0xffefffdffb9f0002, .force 9 3 (.force 10 8 (.fork 14 2 13))),
    (0x20c, .force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x6500, .force 3 9 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_20044000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209841_100020040000b0,
     True.intro⟩

public theorem win_209801_20044000a0 : Winning 28 0x209801 0x20044000a0 :=
  nodePacked 52 1 false
    [(0x7767bb1bb919664e, .force 4 8 (.force 42 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x88800c402820100, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x8000440000000000, .force 4 8 (.force 20 36 (.force 38 55 (.force 60 40 (.force 13 14 (.force 44 28 (.force 41 35 (.force 61 1 (.fork 45 29 30)))))))))]
    [4, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246200001_1000000078008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246200001_1000000058088,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246200001_1000000058808,
     True.intro⟩

public theorem win_209801_40840000a0 : Winning 28 0x209801 0x40840000a0 :=
  nodePacked 3 1 false
    [(0x2, .force 4 8 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x4000000000004, .force 14 13 (.force 63 42 (.force 46 29 (.force 23 43 (.force 22 20 (.force 30 62 (.fork 60 41 45))))))),
    (0x110, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0xffbf1bf7b0f2640, .force 4 8 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x70000a0000d00000, .force 1 2 (.force 6 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.fork 13 14 37)))))))),
    (0x8000040000000000, .force 1 2 (.force 4 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 14 37))))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209809_40840040a0,
     True.intro⟩

public theorem win_209801_20004400028 : Winning 28 0x209801 0x20004400028 :=
  nodePacked 60 1 false
    [(0xe000642220006206, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0xfff99dd9b9f05d0, .force 30 45 (.force 14 13 (.force 46 62 (.fork 63 29 42))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002641000_1000014008088,
     True.intro⟩

public theorem win_209801_40084000018 : Winning 28 0x209801 0x40084000018 :=
  nodePacked 25 1 false
    [(0xfbf7fbbb09dd63e6, .force 17 29 (.fork 51 34 38)),
    (0x8000470020000, .force 13 14 (.force 37 49 (.fork 5 10 53))),
    (0x400004000000000, .force 10 5 (.force 9 8 (.force 29 17 (.force 41 57 (.force 61 1 (.fork 13 14 45))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_603009_20012008204,
     True.intro⟩

public theorem win_209801_40084000180 : Winning 28 0x209801 0x40084000180 :=
  nodePacked 25 1 false
    [(0xfbf7fbbb09dd627e, .force 17 29 (.fork 51 34 38)),
    (0x8000470020000, .force 13 14 (.force 37 49 (.fork 5 10 53))),
    (0x400004000000000, .force 10 5 (.force 14 13 (.force 29 17 (.force 46 63 (.force 30 62 (.force 60 45 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_603009_20012004202,
     True.intro⟩

public theorem win_209801_1000004040028 : Winning 28 0x209801 0x1000004040028 :=
  nodePacked 33 1 false
    [(0x7376bbbd999962c6, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888004002020110, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x400440000000400, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 49 37 (.fork 17 1 29)))))),
    (0x8000000020000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.force 41 61 (.force 37 45 (.fork 39 27 36)))))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209801_1000004440028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209801_1000044040028,
     True.intro⟩

public theorem win_209801_1000204000028 : Winning 28 0x209801 0x1000204000028 :=
  nodePacked 18 1 false
    [(0x7376bbbdd9d962c6, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888004002020110, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x400440000000400, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 49 37 (.force 29 17 (.force 61 45 (.force 41 1 (.fork 57 9 53))))))))),
    (0x8000000020000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 51 25 (.force 34 17 (.force 2 50 (.force 6 10 (.force 22 54 (.fork 42 46 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209801_80000440000a0 : Winning 28 0x209801 0x80000440000a0 :=
  nodePacked 22 1 false
    [(0x7080000000006206, .force 23 20 (.force 63 42 (.force 31 47 (.force 27 19 (.fork 43 3 59))))),
    (0x8800040000000448, .force 4 8 (.force 14 13 (.force 20 23 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44))))))),
    (0x777fbffbb9f0100, .force 14 13 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609108_10000220000d0,
     True.intro⟩

public theorem win_209801_100000044000a0 : Winning 28 0x209801 0x100000044000a0 :=
  nodePacked 37 1 false
    [(0xff07ff0fb19b664e, .force 4 8 (.force 38 55 (.force 39 36 (.fork 51 25 27)))),
    (0xe800d00a000100, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))]
    [4, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208109_800440000000b0,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208109_80444000000030,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208109_80044400000030,
     True.intro⟩

public theorem win_209801_100020040000a0 : Winning 28 0x209801 0x100020040000a0 :=
  nodePacked 22 1 false
    [(0x700200000000664e, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0xfedfbdff99f0100, .force 14 13 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 3 1 9))))),
    (0x8000040002000000, .force 4 8 (.force 13 14 (.force 20 23 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 3)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609108_800040020000d0,
     True.intro⟩

public theorem win_209801_1000000004400028 : Winning 28 0x209801 0x1000000004400028 :=
  nodePacked 41 1 false
    [(0x2004604020006002, .force 8 4 (.force 9 10 (.force 25 57 (.fork 42 59 63)))),
    (0x4ffb99bf9b9b07d4, .force 13 14 (.force 61 1 (.force 29 45 (.fork 63 42 46)))),
    (0x8000040000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 61 1 (.force 29 45 (.fork 25 17 51))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000403009_100000e008040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000403009_1000007008040,
     True.intro⟩

public theorem win_209801_1000020004000028 : Winning 28 0x209801 0x1000020004000028 :=
  nodePacked 22 1 false
    [(0x42f8004000006356, .force 23 20 (.force 63 42 (.force 31 47 (.force 19 27 (.force 25 28 (.fork 29 17 46)))))),
    (0x2d07f9bffb9f0080, .force 14 13 (.force 4 8 (.force 38 55 (.force 6 54 (.force 2 10 (.fork 42 62 63)))))),
    (0x40000000400, .force 20 23 (.force 4 8 (.force 36 52 (.force 48 24 (.force 38 55 (.force 39 37 (.fork 51 25 27))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 6 54 (.force 2 10 (.force 51 25 (.force 34 17 (.fork 42 46 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209801_80000000840000a0 : Winning 28 0x209801 0x80000000840000a0 :=
  nodePacked 3 1 false
    [(0x6507fc3f790f0406, .force 4 8 (.force 6 9 (.force 13 14 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))),
    (0x110, .force 6 9 (.force 13 14 (.force 1 2 (.force 61 41 (.force 29 45 (.force 25 17 (.force 38 51 (.force 22 54 (.force 20 23 (.force 60 40 (.fork 28 19 44))))))))))),
    (0x270010000500240, .force 4 8 (.force 1 2 (.force 14 13 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0x88800c002806000, .force 1 2 (.force 4 8 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 9 6 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209808_220000000a1 : Winning 28 0x209808 0x220000000a1 :=
  nodePacked 22 1 false
    [(0x6777d45577076706, .force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))),
    (0x888000008080010, .force 6 9 (.force 23 20 (.force 38 54 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 14 13 50))))))),
    (0x8000098880900000, .force 6 9 (.force 13 14 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 29 17 61))))))))]
    [6, 33, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609101_44000000078,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609101_44400000058,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609101_444000000058,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609101_8000044000000058,
     True.intro⟩

public theorem win_20a081_6000000038 : Winning 28 0x20a081 0x6000000038 :=
  nodePacked 39 1 false
    [(0x7777fb1f77575f46, .force 51 27 (.force 55 23 (.fork 63 42 59))),
    (0x880000080880000, .force 12 14 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0x8008040008000000, .force 12 14 (.force 23 55 (.force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a081_6000000830 : Winning 28 0x20a081 0x6000000830 :=
  nodePacked 39 1 false
    [(0x7777f31f7757574e, .force 51 27 (.force 55 23 (.fork 63 42 59))),
    (0x808000008080000, .force 23 55 (.force 63 42 (.force 43 3 (.fork 47 31 35)))),
    (0x80000080800000, .force 12 14 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0x80000c0000000000, .force 23 55 (.force 20 22 (.force 60 40 (.force 45 30 (.force 29 61 (.force 17 25 (.fork 51 27 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a081_7000000030 : Winning 28 0x20a081 0x7000000030 :=
  nodePacked 39 1 false
    [(0x3080020000c0080e, .force 12 14 (.force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46))))),
    (0xcf6ffd0fff0f5740, .force 3 11 (.force 1 2 (.force 23 55 (.force 41 61 (.fork 22 20 60)))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200180a_222020002200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200180a_2000222000002200,
     True.intro⟩

public theorem win_20a081_e000000030 : Winning 28 0x20a081 0xe000000030 :=
  nodePacked 36 1 false
    [(0x7000020000c0080e, .force 12 14 (.force 48 24 (.force 32 16 (.force 63 42 (.force 46 29 (.force 47 31 (.fork 44 40 45))))))),
    (0xffff80fff0f5740, .force 42 63 (.force 3 11 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000050000100000, .force 12 14 (.force 3 11 (.force 1 2 (.force 6 9 (.force 48 24 (.force 33 18 (.force 17 49 (.force 29 25 (.fork 61 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a088_2000001821 : Winning 28 0x20a088 0x2000001821 :=
  nodePacked 60 1 false
    [(0x2000000060000002, .force 22 41 (.force 23 20 (.force 39 55 (.force 63 43 (.force 31 47 (.fork 27 19 51)))))),
    (0xcfffdddf9f9f4644, .force 41 22 (.force 61 1 (.fork 45 29 30))),
    (0x20000400000, .force 45 30 (.force 61 29 (.force 63 62 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x200000000000, .force 41 22 (.force 61 1 (.force 63 62 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51)))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2004220028_20020002000203,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2004220028_220020002000003,
     True.intro⟩

public theorem win_20a088_2000001830 : Winning 28 0x20a088 0x2000001830 :=
  nodePacked 0 1 false
    [(0x3000400020500006, .force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x4fffb0dfdf8f4740, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 42 43)))))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))),
    (0x80000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 42 47))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a089_8000002000001830,
     True.intro⟩

public theorem win_20a088_2000401820 : Winning 28 0x20a088 0x2000401820 :=
  nodePacked 63 0 false
    [(0x7777771f75174757, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x88880c08a080000, .force 43 23 (.force 42 0 (.force 41 40 (.force 61 1 (.force 45 29 (.fork 60 30 62))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_288089_8002000c00820,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_288089_8002000c00c00,
     True.intro⟩

public theorem win_210029_400000000008444 : Winning 28 0x210029 0x400000000008444 :=
  nodePacked 14 1 false
    [(0x7bb06db07b903b92, .force 26 31 (.force 50 38 (.force 48 32 (.force 51 49 (.force 19 35 (.fork 17 18 34)))))),
    (0xb000b000a0000, .force 37 53 (.force 63 42 (.force 26 31 (.force 23 43 (.force 38 50 (.force 39 36 (.fork 55 4 7))))))),
    (0x4000400040000, .force 26 31 (.force 37 53 (.force 48 32 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))),
    (0x8040924080400000, .force 37 53 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))),
    (0x4000000, .force 42 63 (.force 37 53 (.force 48 32 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210029_40000000000c404 : Winning 28 0x210029 0x40000000000c404 :=
  nodePacked 6 1 false
    [(0xfbfffbfffbde2002, .force 12 9 (.fork 4 7 8)),
    (0x40000000090, .force 26 31 (.force 12 9 (.force 48 32 (.force 18 33 (.force 17 19 (.force 24 36 (.fork 25 27 29))))))),
    (0x100, .force 42 63 (.force 4 7 (.force 38 55 (.force 22 54 (.force 34 46 (.force 51 17 (.fork 12 9 25))))))),
    (0x200, .force 42 63 (.force 4 7 (.force 38 55 (.force 22 54 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))),
    (0x4000800, .force 42 63 (.force 4 7 (.force 38 55 (.force 22 54 (.force 34 46 (.force 51 17 (.fork 12 8 9)))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210069_40000000000d404,
     True.intro⟩

public theorem win_210089_1002000400802 : Winning 28 0x210089 0x1002000400802 :=
  nodePacked 15 2 false
    [(0x7efe79df3b9a7774, .force 31 26 (.fork 63 42 47)),
    (0x8100860040040000, .force 5 10 (.force 4 6 (.force 38 55 (.force 26 31 (.force 14 50 (.fork 12 8 13)))))),
    (0x84000000, .force 5 10 (.force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210091_b0002000400000 : Winning 28 0x210091 0xb0002000400000 :=
  nodePacked 54 1 false
    [(0x7b0f7bdf7b9e7b0e, .force 26 31 (.force 5 6 (.force 10 15 (.fork 42 58 63)))),
    (0x8400000000008460, .force 48 32 (.force 12 8 (.force 24 36 (.force 26 31 (.force 25 27 (.force 17 29 (.fork 51 34 38))))))),
    (0x84000000, .force 6 5 (.force 12 8 (.force 3 9 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38)))))))),
    (0x40000000000, .force 6 5 (.force 12 8 (.force 3 9 (.force 26 31 (.force 11 15 (.force 41 56 (.fork 1 2 61))))))),
    (0x800000000000, .force 6 5 (.force 12 8 (.force 3 9 (.force 1 2 (.force 26 31 (.force 41 61 (.fork 11 15 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210109_888040002000000 : Winning 28 0x210109 0x888040002000000 :=
  nodePacked 63 1 false
    [(0x72400a4000d00006, .force 12 4 (.force 26 31 (.force 48 32 (.force 37 15 (.fork 53 5 58))))),
    (0x537f1bffd0eeef0, .force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 43))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2005408400_100d002001000,
     True.intro⟩

public theorem win_210109_8880040002000000 : Winning 28 0x210109 0x8880040002000000 :=
  nodePacked 51 1 false
    [(0x7777fbf3fdd0fef6, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 1 2 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210409_421040004000000 : Winning 28 0x210409 0x421040004000000 :=
  nodePacked 63 1 false
    [(0x6, .force 43 23 (.force 15 5 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))),
    (0x4bdef0dffb0e7bf0, .force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))),
    (0x30000b2000d00000, .force 15 5 (.force 11 7 (.force 9 8 (.force 2 1 (.fork 6 12 14)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2004418400_1840100200001,
     True.intro⟩

public theorem win_211009_1000002480020 : Winning 28 0x211009 0x1000002480020 :=
  nodePacked 28 1 false
    [(0xeffeeeffec86efd6, .force 60 44 (.fork 20 24 40)),
    (0x1000110001100000, .force 63 42 (.force 29 46 (.fork 31 26 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_1000080880002 : Winning 28 0x211009 0x1000080880002 :=
  nodePacked 27 2 false
    [(0x7f74bbb95554eee4, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 24 26 (.force 20 28 (.force 41 57 (.fork 60 22 40)))))))),
    (0x8a404620020000, .force 9 6 (.force 8 4 (.force 11 10 (.force 59 43 (.fork 42 25 63))))),
    (0x40002000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 15 10 51))))))),
    (0x8000000000000000, .force 6 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 51 25 (.force 15 39 (.fork 7 5 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_1000088080002 : Winning 28 0x211009 0x1000088080002 :=
  nodePacked 23 2 false
    [(0x7ffef3ff7756eff4, .fork 63 42 43),
    (0x80000c0000000000, .force 20 22 (.force 60 40 (.fork 28 24 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_1000200420002 : Winning 28 0x211009 0x1000200420002 :=
  nodePacked 49 2 false
    [(0x7bbcfbbd7b9ce004, .force 26 31 (.force 9 6 (.force 8 4 (.force 10 11 (.fork 42 58 63))))),
    (0x4000000370, .force 31 26 (.force 63 42 (.force 23 43 (.force 27 19 (.force 15 47 (.force 7 11 (.fork 39 51 55))))))),
    (0x440040084000c80, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 57 41 (.force 53 61 (.fork 37 5 13))))))),
    (0x8000000000000000, .force 26 31 (.force 4 8 (.force 6 9 (.force 5 7 (.force 38 55 (.force 14 50 (.fork 15 10 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_1000400840004 : Winning 28 0x211009 0x1000400840004 :=
  nodePacked 50 1 false
    [(0xff7affbb7352aee2, .force 26 31 (.force 4 8 (.fork 38 14 55))),
    (0x80000000000110, .force 26 31 (.force 42 63 (.force 14 38 (.force 15 13 (.fork 10 5 58))))),
    (0x8c084000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x4000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 63 (.fork 26 31 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_10040b0000000 : Winning 28 0x211009 0x10040b0000000 :=
  nodePacked 30 1 false
    [(0x6, .force 8 4 (.force 9 6 (.force 42 63 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22))))))),
    (0xcff0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xfffeffbf0fde2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_10040d0000000 : Winning 28 0x211009 0x10040d0000000 :=
  nodePacked 29 1 false
    [(0x7ffebbbf0fdeeff6, .fork 63 42 46),
    (0x8000440000000000, .force 17 25 (.force 19 18 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_1040002400020 : Winning 28 0x211009 0x1040002400020 :=
  nodePacked 11 1 false
    [(0xbffefbffed96e002, .force 8 4 (.fork 9 6 10)),
    (0x6d0, .force 26 31 (.force 41 56 (.fork 1 2 61))),
    (0x4000000000000000, .force 2 1 (.force 8 4 (.fork 9 6 10)))]
    [2, 8, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211809_1040002400024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211809_1040002400120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211809_1040002480020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211809_1040012400020,
     True.intro⟩

public theorem win_211009_3000200400002 : Winning 28 0x211009 0x3000200400002 :=
  nodePacked 17 2 false
    [(0xfff4fff0ff90eff4, .force 51 34 (.fork 19 18 35)),
    (0xd000c0000, .force 63 42 (.fork 29 25 46))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_231009_b000200400002,
     True.intro⟩

public theorem win_211009_5000000840004 : Winning 28 0x211009 0x5000000840004 :=
  nodePacked 34 1 false
    [(0xff72ffbbfd58eee2, .force 51 17 (.force 4 8 (.fork 38 25 55))),
    (0x80004000000110, .force 63 42 (.force 29 46 (.fork 17 25 51))),
    (0x2020000, .force 4 8 (.force 42 63 (.fork 38 46 55)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200488009_b000000120002,
     True.intro⟩

public theorem win_211009_b000002000010 : Winning 28 0x211009 0xb000002000010 :=
  nodePacked 50 1 false
    [(0x6, .force 26 31 (.force 63 42 (.force 38 14 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))),
    (0xfff0ff9d79dc89a0, .force 26 31 (.force 2 1 (.force 14 38 (.fork 6 9 10)))),
    (0x4284024640, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206201200_222041008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206201200_1000222001008000,
     True.intro⟩

public theorem win_211009_b000002000020 : Winning 28 0x211009 0xb000002000020 :=
  nodePacked 50 1 false
    [(0xff70ff9f79de8ec6, .force 26 31 (.force 38 14 (.fork 4 8 55))),
    (0x80004084004110, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40)))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206201200_222050008000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206201200_1000222010008000,
     True.intro⟩

public theorem win_211009_b000002000040 : Winning 28 0x211009 0xb000002000040 :=
  nodePacked 50 1 false
    [(0xf770fb9f79de8ea6, .force 26 31 (.force 4 8 (.fork 38 14 55))),
    (0x880004084000110, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x40000004000, .force 26 31 (.force 2 1 (.force 18 34 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206201200_222040018000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206201200_1000222000018000,
     True.intro⟩

public theorem win_211009_d000002000010 : Winning 28 0x211009 0xd000002000010 :=
  nodePacked 49 1 false
    [(0x2020020000000006, .force 31 26 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 20 24 40)))))),
    (0x200002400046660, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xddd0fddbfdda8980, .force 1 2 (.force 9 6 (.force 5 13 (.force 61 41 (.fork 53 37 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_d000002000020 : Winning 28 0x211009 0xd000002000020 :=
  nodePacked 49 1 false
    [(0x20e0020000802206, .force 63 42 (.force 29 46 (.force 31 26 (.force 28 30 (.force 60 44 (.fork 20 24 40)))))),
    (0x310f8fffd0ecdd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc800050000500000, .force 26 31 (.force 1 2 (.force 17 33 (.force 9 6 (.force 41 61 (.force 11 56 (.fork 8 4 10))))))),
    (0x1400000000000000, .force 63 42 (.force 29 46 (.force 23 43 (.force 20 22 (.force 28 24 (.fork 31 26 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_d000002000040 : Winning 28 0x211009 0xd000002000040 :=
  nodePacked 49 1 false
    [(0x30e0000000000006, .force 31 26 (.force 63 42 (.force 29 46 (.force 28 30 (.force 23 43 (.fork 20 22 24)))))),
    (0x310f8fffd0eefb0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xcc00050000500000, .force 26 31 (.force 1 2 (.force 8 4 (.force 41 61 (.force 11 56 (.force 10 9 (.fork 15 5 7))))))),
    (0x20000800000, .force 31 26 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 20 24 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_20040004000402 : Winning 28 0x211009 0x20040004000402 :=
  nodePacked 58 2 false
    [(0xfbd67b90d9d0ebf4, .force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38))))),
    (0x8004e220e0000, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x1802100000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 19 18 (.force 22 28 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_420040004000002 : Winning 28 0x211009 0x420040004000002 :=
  nodePacked 10 2 false
    [(0x7bdefbfffbdee0a4, .force 8 4 (.fork 9 6 11)),
    (0x8000000000000b50, .force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211409_421040004000002,
     True.intro⟩

public theorem win_211009_8000000004c40000 : Winning 28 0x211009 0x8000000004c40000 :=
  nodePacked 30 1 false
    [(0x6eeefceeaa0ae6e6, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 9 6 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x1111031111100800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_800000002d000000 : Winning 28 0x211009 0x800000002d000000 :=
  nodePacked 25 1 false
    [(0x7e77febfd0deeee6, .force 4 8 (.fork 38 51 55)),
    (0x188014000000110, .force 9 6 (.force 41 57 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_8000007020000000 : Winning 28 0x211009 0x8000007020000000 :=
  nodePacked 39 1 false
    [(0x2, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.force 2 14 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))),
    (0x4, .force 48 32 (.force 31 26 (.force 18 33 (.force 19 17 (.force 27 23 (.fork 51 15 35)))))),
    (0x1000000040cff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x7fefff0fdf9e2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_800000d020000000 : Winning 28 0x211009 0x800000d020000000 :=
  nodePacked 37 1 false
    [(0x7ffeee0e5bde6ff6, .force 48 32 (.fork 26 15 31)),
    (0x1110184008000, .force 4 8 (.force 6 9 (.fork 5 7 53)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
