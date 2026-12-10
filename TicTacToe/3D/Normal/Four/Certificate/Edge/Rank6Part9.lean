module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2401809_10022200000280 : Winning 27 0x2401809 0x10022200000280 :=
  nodePacked 45 1 false
    [(0xffe7dd95edb7e576, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 8 4 (.force 42 59 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401809_10222000000280 : Winning 27 0x2401809 0x10222000000280 :=
  nodePacked 33 1 false
    [(0xffe7dd95edb7e576, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 8 4 (.force 42 59 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401809_810022200000080 : Winning 27 0x2401809 0x810022200000080 :=
  nodePacked 45 1 false
    [(0xf7e7dd95edb7e776, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401809_810222000000080 : Winning 27 0x2401809 0x810222000000080 :=
  nodePacked 33 1 false
    [(0xf7e7dd95edb7e776, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_22000000780 : Winning 27 0x2408019 0x22000000780 :=
  nodePacked 11 1 false
    [(0xef77cd90cd956066, .force 19 28 (.force 51 35 (.force 17 34 (.force 38 12 (.fork 21 29 55))))),
    (0x1000000520221000, .force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))),
    (0x100810080000, .force 2 1 (.force 42 62 (.force 21 63 (.force 17 29 (.force 51 34 (.fork 38 12 55)))))),
    (0x88004000000000, .force 19 28 (.force 2 1 (.force 42 62 (.force 21 63 (.force 17 29 (.force 16 18 (.force 31 26 (.fork 23 20 27))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2408819_22200000780,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2408819_222000000780,
     True.intro⟩

public theorem win_2408019_22200000380 : Winning 27 0x2408019 0x22200000380 :=
  nodePacked 45 1 false
    [(0x4420040004242026, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.fork 60 30 57))))),
    (0xabdfd9ddb99b5840, .force 10 5 (.force 30 60 (.force 26 18 (.force 42 58 (.fork 2 1 62))))),
    (0x1000000040000000, .force 10 5 (.force 19 28 (.force 51 35 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 2 1 62)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_204209108_222000000870,
     True.intro⟩

public theorem win_2408019_42100000184 : Winning 27 0x2408019 0x42100000184 :=
  nodePacked 47 1 false
    [(0x7f777b5665377e62, .force 31 63 (.force 19 28 (.force 27 23 (.fork 51 35 39)))),
    (0x10080000, .force 63 31 (.force 23 43 (.force 20 21 (.fork 60 40 41)))),
    (0x8088008888800000, .force 28 19 (.force 60 41 (.force 45 30 (.fork 44 12 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_222000000380 : Winning 27 0x2408019 0x222000000380 :=
  nodePacked 33 1 false
    [(0xfff6ddd0edb27066, .force 19 28 (.force 35 51 (.force 32 34 (.fork 48 16 18)))),
    (0x9000d100d0800, .force 10 5 (.force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408019_222000000780,
     True.intro⟩

public theorem win_2408019_400020221040 : Winning 27 0x2408019 0x400020221040 :=
  nodePacked 63 1 false
    [(0x7fff077745156fa6, .force 31 47 (.force 23 43 (.fork 19 27 28))),
    (0xb88898880000, .force 2 1 (.force 62 42 (.fork 60 41 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_400020221400 : Winning 27 0x2408019 0x400020221400 :=
  nodePacked 63 1 false
    [(0x7fff077745156be6, .force 31 47 (.force 23 43 (.fork 19 27 28))),
    (0xb88898880000, .force 2 1 (.force 62 42 (.fork 60 41 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_842000000184 : Winning 27 0x2408019 0x842000000184 :=
  nodePacked 32 1 false
    [(0xfff27bd2edb07e62, .force 16 48 (.force 19 28 (.force 17 18 (.fork 51 34 35)))),
    (0xd000c00070000, .force 28 19 (.force 60 41 (.force 40 20 (.fork 44 12 36)))),
    (0x10080000, .force 48 16 (.force 18 33 (.force 30 26 (.fork 60 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_10022200000300 : Winning 27 0x2408019 0x10022200000300 :=
  nodePacked 45 1 false
    [(0x5521040044242426, .force 11 7 (.force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xaaced9ddb99b58c0, .force 10 5 (.force 30 60 (.force 26 18 (.force 42 58 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_10222000000300 : Winning 27 0x2408019 0x10222000000300 :=
  nodePacked 33 1 false
    [(0xffe6ddd0edb270e6, .force 19 28 (.force 35 51 (.force 32 34 (.fork 48 16 18)))),
    (0x8000c10080400, .force 11 7 (.force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))),
    (0x1000100050800, .force 10 5 (.force 1 2 (.force 17 49 (.force 19 28 (.fork 51 34 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_8000000020221040 : Winning 27 0x2408019 0x8000000020221040 :=
  nodePacked 46 1 false
    [(0x6ddfbddfdd9d6006, .force 11 7 (.force 10 5 (.force 9 8 (.fork 41 57 60)))),
    (0x220002000000fa0, .force 2 1 (.force 62 42 (.force 30 14 (.fork 60 41 45)))),
    (0x1000020000000000, .force 7 11 (.force 1 2 (.force 37 52 (.force 13 49 (.fork 5 9 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408019_8000000020221400 : Winning 27 0x2408019 0x8000000020221400 :=
  nodePacked 46 1 false
    [(0x7402260244004006, .force 7 11 (.force 6 5 (.force 38 54 (.force 37 52 (.force 39 36 (.force 51 27 (.fork 19 28 35))))))),
    (0xbfd99fd999d2be0, .force 2 1 (.force 62 42 (.force 30 14 (.fork 60 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408049_8004000001222 : Winning 27 0x2408049 0x8004000001222 :=
  nodePacked 13 2 false
    [(0xffe5ff9ffdbf4014, .force 7 11 (.fork 37 49 52)),
    (0x12002000000d80, .force 60 41 (.force 20 40 (.force 21 23 (.force 45 30 (.fork 29 17 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408049_8004000001d00 : Winning 27 0x2408049 0x8004000001d00 :=
  nodePacked 9 1 false
    [(0xedf7fdbffdbf60b6, .fork 41 57 60),
    (0x1200020000000000, .force 1 2 (.force 5 13 (.force 7 4 (.force 37 52 (.force 21 53 (.force 63 42 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408049_8024800001020 : Winning 27 0x2408049 0x8024800001020 :=
  nodePacked 44 1 false
    [(0x2006, .force 7 11 (.force 37 52 (.force 26 48 (.force 24 27 (.force 30 18 (.force 60 45 (.force 20 40 (.fork 28 16 19)))))))),
    (0x1777e9b7fd9f0010, .force 11 7 (.force 2 1 (.force 42 62 (.force 8 59 (.fork 10 9 14))))),
    (0x880, .force 2 1 (.force 10 14 (.force 42 62 (.force 26 58 (.force 48 37 (.fork 18 30 33)))))),
    (0xe880040000204700, .force 1 2 (.force 7 11 (.force 37 52 (.force 49 13 (.force 33 17 (.fork 48 18 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408049_8124000001020 : Winning 27 0x2408049 0x8124000001020 :=
  nodePacked 35 1 false
    [(0x6000040000206606, .force 28 19 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.force 24 27 (.force 60 45 (.fork 20 16 40)))))))),
    (0x777e9b7ed9f0010, .force 11 7 (.force 2 1 (.force 42 62 (.force 8 59 (.fork 10 9 14))))),
    (0x9880000000000980, .force 28 19 (.force 2 1 (.force 10 14 (.force 42 62 (.force 26 58 (.force 48 37 (.fork 18 30 33)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104201029_1842080008040,
     True.intro⟩

public theorem win_2408109_1070000000050 : Winning 27 0x2408109 0x1070000000050 :=
  nodePacked 43 1 false
    [(0xf7f6e037e5b77606, .force 19 28 (.force 51 35 (.force 27 39 (.fork 11 7 59)))),
    (0x20, .force 7 11 (.force 19 28 (.force 35 51 (.force 47 39 (.fork 63 23 31))))),
    (0x880, .force 5 10 (.force 19 28 (.force 35 51 (.force 47 39 (.fork 63 23 31))))),
    (0x80810c818080000, .force 7 11 (.force 5 10 (.force 23 63 (.force 21 20 (.fork 37 52 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408109_10e0000000050 : Winning 27 0x2408109 0x10e0000000050 :=
  nodePacked 40 1 false
    [(0xe6eef0ffe0a67626, .force 7 11 (.force 28 19 (.force 20 60 (.fork 24 16 56)))),
    (0x1000000000000080, .force 5 10 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.fork 24 27 56))))))),
    (0x11000000d000800, .force 19 28 (.force 51 35 (.force 17 34 (.force 21 29 (.fork 20 23 60))))),
    (0x10090000, .force 24 56 (.force 26 27 (.force 30 18 (.fork 60 20 45)))),
    (0x800000000100000, .force 24 56 (.force 19 28 (.force 51 35 (.fork 27 26 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408109_8042100001080 : Winning 27 0x2408109 0x8042100001080 :=
  nodePacked 47 1 false
    [(0xedd779defd9f6006, .force 10 5 (.force 9 11 (.fork 41 57 60))),
    (0x220000000200e70, .force 31 63 (.force 28 19 (.force 60 41 (.fork 30 29 45)))),
    (0x1000020000000000, .force 31 63 (.force 28 19 (.force 29 30 (.force 21 17 (.force 20 23 (.fork 16 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408109_8044400001040 : Winning 27 0x2408109 0x8044400001040 :=
  nodePacked 46 1 false
    [(0xfff7bbbbfdbf6006, .force 11 7 (.fork 10 5 9)),
    (0xeb0, .force 60 41 (.force 30 45 (.force 40 20 (.force 24 56 (.fork 26 18 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408109_8062000001080 : Winning 27 0x2408109 0x8062000001080 :=
  nodePacked 40 1 false
    [(0xecb758dceca66e76, .force 28 19 (.force 20 60 (.fork 24 16 56))),
    (0x240000010090000, .force 24 56 (.force 26 27 (.force 30 18 (.fork 60 20 45)))),
    (0x100000, .force 1 2 (.force 19 28 (.force 24 56 (.force 26 27 (.force 18 30 (.force 16 17 (.fork 48 32 33))))))),
    (0x100000000000000, .force 5 10 (.force 28 19 (.force 20 60 (.force 16 24 (.force 21 23 (.force 29 17 (.fork 31 26 30))))))),
    (0x1000000000000000, .force 5 10 (.force 28 19 (.force 24 56 (.force 16 20 (.force 26 27 (.force 30 18 (.fork 31 21 29)))))))]
    [24, 32, 33, 45, 47] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20420900a_8000026000024001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20420900a_8000026800004001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20420900a_800002e000004001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20420900a_8000027000004001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20420900a_8000126000004001,
     True.intro⟩

public theorem win_2408109_8444000001040 : Winning 27 0x2408109 0x8444000001040 :=
  nodePacked 34 1 false
    [(0x7ff7bbbbddbf6006, .force 11 7 (.fork 10 5 9)),
    (0xeb0, .force 2 1 (.force 18 50 (.force 48 33 (.fork 26 30 37))))]
    [29, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_204201809_1222040008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_204201809_1001222000008020,
     True.intro⟩

public theorem win_2408109_8842000001080 : Winning 27 0x2408109 0x8842000001080 :=
  nodePacked 32 1 false
    [(0xedd779defd9f6006, .force 10 5 (.force 9 11 (.fork 41 57 60))),
    (0x220000000200e70, .force 48 16 (.force 60 41 (.force 56 52 (.fork 40 20 24)))),
    (0x1000020000000000, .force 1 2 (.force 16 48 (.force 28 19 (.force 24 20 (.force 26 27 (.force 30 18 (.fork 31 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408209_8002000201420 : Winning 27 0x2408209 0x8002000201420 :=
  nodePacked 53 1 false
    [(0xedd7fddffd9f69d6, .fork 41 57 60),
    (0x200000000000000, .force 11 7 (.force 2 1 (.force 42 62 (.force 59 8 (.force 43 27 (.fork 41 40 60)))))),
    (0x1000000000000000, .force 11 7 (.force 2 1 (.force 42 62 (.force 59 8 (.force 43 27 (.fork 41 40 57))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_106281008_9020080410001,
     True.intro⟩

public theorem win_2408209_8022000201400 : Winning 27 0x2408209 0x8022000201400 :=
  nodePacked 30 1 false
    [(0xcad6c9dca99061d4, .force 19 28 (.force 18 26 (.force 16 17 (.fork 48 32 33)))),
    (0x101000204040800, .force 45 60 (.force 28 19 (.force 31 29 (.force 47 63 (.force 46 44 (.force 62 14 (.fork 2 1 42))))))),
    (0x14001001100b0000, .force 11 7 (.force 26 18 (.force 27 24 (.force 59 43 (.force 42 8 (.fork 2 1 62)))))),
    (0x2000040000000000, .force 1 2 (.force 11 7 (.force 5 13 (.force 26 18 (.force 27 24 (.force 19 28 (.force 23 31 (.fork 43 59 63))))))))]
    [1, 5, 45, 53] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2429041_1000044004004028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2429041_1000044004000428,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2429041_1000044404000028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2429041_1400044004000028,
     True.intro⟩

public theorem win_2408209_28002000201400 : Winning 27 0x2408209 0x28002000201400 :=
  nodePacked 5 1 false
    [(0x2006, .fork 41 57 60),
    (0xffd7ffdffd9f49d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_2411009_4100220210 : Winning 27 0x2411009 0x4100220210 :=
  nodePacked 55 1 false
    [(0xef7ffcbeec84ede6, .force 28 19 (.force 20 24 (.fork 60 40 41))),
    (0x1000000011180000, .force 2 1 (.force 42 62 (.force 59 8 (.force 63 51 (.force 23 43 (.force 7 39 (.force 15 11 (.force 10 5 (.force 13 14 (.fork 37 49 52)))))))))),
    (0x10000000000, .force 28 19 (.force 20 24 (.fork 60 41 44))),
    (0x20000000000, .force 28 19 (.force 20 24 (.fork 60 40 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2421108_108020400000801 : Winning 27 0x2421108 0x108020400000801 :=
  nodePacked 26 1 false
    [(0xfef7fdfba9b0e6f6, .force 18 30 (.fork 19 16 28)),
    (0x500d0000, .force 6 9 (.force 42 59 (.force 2 62 (.fork 10 14 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2441009_8020404020800 : Winning 27 0x2441009 0x8020404020800 :=
  nodePacked 56 1 false
    [(0xeee6edb1e9b1e7f6, .force 28 19 (.force 60 44 (.fork 48 33 52))),
    (0x1011104a10080000, .force 8 4 (.force 42 59 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2441009_108020404020000 : Winning 27 0x2441009 0x108020404020000 :=
  nodePacked 11 1 false
    [(0xfef7fdfbf9b9e0a6, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 28 19 (.force 48 33 (.force 24 36 (.fork 16 20 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600160_4000000000b011 : Winning 27 0x2600160 0x4000000000b011 :=
  nodePacked 14 1 false
    [(0xb7bffbfffd9f0a8a, .force 2 10 (.fork 42 59 62)),
    (0x4800040000000404, .force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600160_4000000000d011 : Winning 27 0x2600160 0x4000000000d011 :=
  nodePacked 13 1 false
    [(0xff9dffdffd9f0e8e, .fork 37 49 53),
    (0x22002000000000, .force 1 9 (.force 61 41 (.fork 29 17 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600442_80ad : Winning 27 0x2600442 0x80ad :=
  nodePacked 11 4 false
    [(0xddfffdfffd9f7010, .force 41 61 (.fork 9 8 57)),
    (0x2200020000000300, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600442_882d : Winning 27 0x2600442 0x882d :=
  nodePacked 7 4 false
    [(0xffedffdddd9d5310, .force 17 29 (.force 37 52 (.fork 49 13 33))),
    (0x12002220022000, .force 38 54 (.force 55 4 (.fork 23 20 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600842_80ad : Winning 27 0x2600842 0x80ad :=
  nodePacked 10 4 false
    [(0xddfffdfffd9f7010, .force 41 61 (.fork 9 8 57)),
    (0x2200020000000300, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600842_848d : Winning 27 0x2600842 0x848d :=
  nodePacked 5 4 false
    [(0xffddffdffd9f5110, .force 13 9 (.fork 37 49 53)),
    (0x22002000002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2608280_8004000081048 : Winning 27 0x2608280 0x8004000081048 :=
  nodePacked 35 0 false
    [(0xffc0ff97fd974d15, .force 37 52 (.force 13 49 (.fork 5 1 53))),
    (0x7000000002022, .force 17 29 (.force 23 20 (.force 39 55 (.force 47 43 (.force 63 31 (.force 37 52 (.fork 42 0 32))))))),
    (0x30002000000000, .force 41 57 (.force 61 1 (.force 23 20 (.force 39 55 (.force 47 43 (.force 63 31 (.force 60 62 (.force 45 30 (.fork 29 13 17)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2608820_100022204000008 : Winning 27 0x2608820 0x100022204000008 :=
  nodePacked 45 0 false
    [(0x8000090000900401, .force 28 19 (.force 30 60 (.fork 29 17 31))),
    (0x6efed4ddb90b73d6, .force 20 23 (.force 60 30 (.fork 0 10 40))),
    (0x1000000040000000, .force 10 0 (.force 29 17 (.force 13 61 (.fork 9 1 8))))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206200288_10222040408000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206200288_1010222000408000,
     True.intro⟩

public theorem win_2608820_100222004000008 : Winning 27 0x2608820 0x100222004000008 :=
  nodePacked 33 0 false
    [(0x401, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.force 38 12 (.force 6 54 (.fork 4 7 55))))))),
    (0x2002000020022302, .force 0 10 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 63 42 47))))),
    (0xdefdddddd99d50d4, .force 17 29 (.force 1 49 (.force 10 0 (.fork 9 8 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10004100d_40400410012 : Winning 27 0x10004100d 0x40400410012 :=
  nodePacked 38 5 false
    [(0x400200000ee60, .force 48 33 (.force 36 24 (.force 44 40 (.force 51 25 (.fork 35 19 41))))),
    (0xfff8fb98fbb80080, .force 6 9 (.force 14 10 (.force 26 50 (.force 48 33 (.fork 15 13 37))))),
    (0x3000204020100, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.fork 40 20 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10004100d_44400410002 : Winning 27 0x10004100d 0x44400410002 :=
  nodePacked 46 4 false
    [(0x10, .force 6 9 (.force 14 10 (.force 30 62 (.force 29 63 (.force 28 31 (.force 60 44 (.fork 15 13 45))))))),
    (0x400000400e6a0, .force 48 33 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100, .force 6 9 (.force 10 14 (.force 5 15 (.force 4 7 (.force 48 33 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))),
    (0xfffbbbbafbba0800, .force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_22001100b_20102220204,
     True.intro⟩

public theorem win_10004100d_440400410002 : Winning 27 0x10004100d 0x440400410002 :=
  nodePacked 38 4 false
    [(0x400000004000e6f0, .force 48 33 (.force 36 24 (.force 44 40 (.force 51 25 (.fork 35 19 41))))),
    (0x100, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 40 36 (.fork 60 20 28)))))),
    (0xbfffbbbabfba0800, .force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10004100d_4040000410012 : Winning 27 0x10004100d 0x4040000410012 :=
  nodePacked 15 5 false
    [(0x6660, .force 7 11 (.force 33 48 (.force 35 34 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0xfffbfbfeffba0980, .force 6 9 (.fork 10 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200c09_100070004010000 : Winning 27 0x100200c09 0x100070004010000 :=
  nodePacked 43 1 false
    [(0xfefff0fefade7256, .fork 15 5 7),
    (0x10080a0, .force 8 9 (.force 4 12 (.force 55 38 (.force 63 23 (.fork 59 27 51)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1502005001_d46000002000,
     True.intro⟩

public theorem win_100200c09_1000e0004010000 : Winning 27 0x100200c09 0x1000e0004010000 :=
  nodePacked 40 1 false
    [(0xfefff0fefbde7356, .fork 15 5 7),
    (0x80a0, .force 9 8 (.force 2 1 (.fork 6 12 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020100b_8001024000000014 : Winning 27 0x10020100b 0x8001024000000014 :=
  nodePacked 17 5 false
    [(0x7bd0edb0ffddefe0, .force 33 49 (.fork 34 35 51)),
    (0x2000200000000, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 29 (.force 42 59 (.fork 37 47 53))))))),
    (0xc000400000000, .force 9 6 (.force 25 29 (.force 49 33 (.fork 13 5 37))))]
    [35, 44, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10022100b_8001024800000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10022100b_8001124000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10022100b_8021024000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10022100b_8401024000000014,
     True.intro⟩

public theorem win_10020100d_40080410042 : Winning 27 0x10020100d 0x40080410042 :=
  nodePacked 38 4 false
    [(0x80000000000010, .force 51 25 (.force 34 17 (.fork 35 19 33))),
    (0xff7ffbbe7f9eeea0, .fork 4 8 55),
    (0x100, .force 55 4 (.force 51 25 (.force 59 63 (.force 34 17 (.fork 35 19 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020100d_1040800400042 : Winning 27 0x10020100d 0x1040800400042 :=
  nodePacked 38 4 false
    [(0xff7efbb6ff9feea0, .fork 4 8 55)]
    [4, 8, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2020e08001_80000000421000a8,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2020e08001_8020000042100088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2020e08001_8000000042100488,
     True.intro⟩

public theorem win_100201029_1064000000042 : Winning 27 0x100201029 0x1064000000042 :=
  nodePacked 22 2 false
    [(0x842000200400cc84, .force 4 8 (.force 20 23 (.force 36 52 (.fork 40 44 60)))),
    (0x7bcea092fb9f2310, .force 15 10 (.force 37 53 (.fork 7 11 52))),
    (0x10000000000000, .force 15 10 (.force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))]
    [34, 35, 40, 43, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601029_1064400000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601029_1064800000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601029_1074000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601029_10e4000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601029_1164000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601029_1464000000042,
     True.intro⟩

public theorem win_100201029_1064400000002 : Winning 27 0x100201029 0x1064400000002 :=
  nodePacked 46 2 false
    [(0xf7fea0b2fddfec04, .force 4 8 (.fork 6 7 9)),
    (0x8000000020003d0, .force 29 63 (.force 15 10 (.force 14 13 (.force 30 62 (.force 28 31 (.fork 60 44 45))))))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_8000000056402000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_800000004e402000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_8000000047402000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_8000000046482000,
     True.intro⟩

public theorem win_100201029_1064400000010 : Winning 27 0x100201029 0x1064400000010 :=
  nodePacked 46 1 false
    [(0x40000000402246, .force 15 10 (.force 11 7 (.force 63 29 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xffbea0b2ff9fcd80, .force 9 6 (.fork 1 2 13))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_8000000056400080,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_800000004e400080,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_8000000047400080,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049028_8000000046480080,
     True.intro⟩

public theorem win_100201029_1064800000002 : Winning 27 0x100201029 0x1064800000002 :=
  nodePacked 44 2 false
    [(0xeffea802efcfefd4, .force 40 36 (.fork 60 20 28)),
    (0x100000b010100000, .force 6 9 (.fork 4 7 8))]
    [34, 40, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900201029_1174000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900201029_1164400000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900201029_11e4000000010,
     True.intro⟩

public theorem win_100201029_1064800000010 : Winning 27 0x100201029 0x1064800000010 :=
  nodePacked 44 1 false
    [(0xefeea802efcfefc6, .force 40 36 (.fork 60 20 28)),
    (0x101000b010100000, .force 9 6 (.fork 1 2 13))]
    [34, 40, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900201029_1174000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900201029_1164400000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900201029_11e4000000002,
     True.intro⟩

public theorem win_100201029_10e4000000002 : Winning 27 0x100201029 0x10e4000000002 :=
  nodePacked 40 2 false
    [(0xeffea00aefcfefd4, .force 44 36 (.fork 60 20 28)),
    (0x100000b010100000, .force 6 9 (.fork 4 7 8))]
    [34, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201029_1474000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201029_1464800000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201029_14e4000000010,
     True.intro⟩

public theorem win_100201029_10e4000000010 : Winning 27 0x100201029 0x10e4000000010 :=
  nodePacked 40 1 false
    [(0xefeea00aefcfefc6, .force 44 36 (.fork 60 20 28)),
    (0x101000b010100000, .force 1 2 (.fork 9 6 13))]
    [34, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201029_1474000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201029_1464800000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201029_14e4000000002,
     True.intro⟩

public theorem win_100201409_44004014020 : Winning 27 0x100201409 0x44004014020 :=
  nodePacked 50 1 false
    [(0xfffbbbbafbdea006, .force 8 4 (.fork 9 6 11)),
    (0x9d0, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19)))),
    (0x200, .force 1 2 (.force 4 8 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 33 18 (.fork 49 17 51)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000400204109_4044004020410,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000400204109_404044004020010,
     True.intro⟩

public theorem win_100201409_44404010020 : Winning 27 0x100201409 0x44404010020 :=
  nodePacked 46 1 false
    [(0xfffbbbbafbdea006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 63 29 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049408_840044400024,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080049408_4000840044400020,
     True.intro⟩

public theorem win_100201409_e0004010020 : Winning 27 0x100201409 0xe0004010020 :=
  nodePacked 40 1 false
    [(0xfefff0fefbdee006, .force 8 4 (.fork 9 6 11)),
    (0x3d0, .force 44 36 (.fork 60 20 28))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201409_444004014020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201409_4444004010020,
     True.intro⟩

public theorem win_100201409_4044004010020 : Winning 27 0x100201409 0x4044004010020 :=
  nodePacked 14 1 false
    [(0x6, .force 8 4 (.fork 9 6 11)),
    (0xfffbbbbafbdeab90, .fork 2 1 6),
    (0x40, .force 1 2 (.force 13 15 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.fork 34 35 51)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201c09_100070004010020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201c09_1000e0004010020,
     True.intro⟩

public theorem win_100201809_1011020000000012 : Winning 27 0x100201809 0x1011020000000012 :=
  nodePacked 56 2 false
    [(0xeeeefdeeffcf6004, .force 9 6 (.force 10 8 (.fork 15 5 7))),
    (0x87e0, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5041600008_e881040,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5041600008_8e801040,
     True.intro⟩

public theorem win_100201809_1101020000000012 : Winning 27 0x100201809 0x1101020000000012 :=
  nodePacked 52 2 false
    [(0xeeeefcfefedf6004, .force 9 6 (.force 10 8 (.fork 15 5 7))),
    (0x100010087e0, .force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
