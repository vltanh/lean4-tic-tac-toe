module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2081009_22200400200 : Winning 28 0x2081009 0x22200400200 :=
  nodePacked 45 1 false
    [(0xffe7dd95fdb7ed76, .fork 51 35 38),
    (0x800000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x4000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 35))))),
    (0x8000000000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 47 44 (.fork 31 15 27)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_280209001_222004000820,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_280209001_100222004000020,
     True.intro⟩

public theorem win_2081009_24804000200 : Winning 28 0x2081009 0x24804000200 :=
  nodePacked 44 1 false
    [(0xeefbedb7e9b7a5f6, .fork 28 22 60),
    (0x1000000010400000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 18 16 (.fork 33 48 49)))))))]
    [11, 14, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180208009_842002002020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180208009_842002000120,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180208009_800842002000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180208009_2842002000020,
     True.intro⟩

public theorem win_2081009_220200400200 : Winning 28 0x2081009 0x220200400200 :=
  nodePacked 37 1 false
    [(0xfff7dd95fdb7edf6, .fork 51 35 38),
    (0x8004800000000, .force 1 2 (.force 8 4 (.force 13 49 (.force 15 14 (.force 10 5 (.force 42 59 (.fork 26 48 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_8020004000a00 : Winning 28 0x2081009 0x8020004000a00 :=
  nodePacked 56 1 false
    [(0xc8800c0008000016, .force 28 22 (.force 60 44 (.force 48 52 (.force 18 33 (.fork 16 17 32))))),
    (0x3677f1ffe1b7e4e0, .force 8 4 (.force 22 28 (.force 42 59 (.fork 2 1 62)))),
    (0x10400000, .force 8 4 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 17 32)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200401_1040000070008,
     True.intro⟩

public theorem win_2081009_8020004400200 : Winning 28 0x2081009 0x8020004400200 :=
  nodePacked 18 1 false
    [(0xfef6fdfcf9b0e5f6, .force 16 17 (.fork 48 32 33)),
    (0x10000, .force 1 2 (.force 8 4 (.force 33 48 (.force 42 59 (.force 49 17 (.force 13 37 (.force 15 14 (.force 63 21 (.force 31 47 (.fork 23 27 43)))))))))),
    (0x20000, .force 1 2 (.force 4 8 (.force 48 33 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0x1000300000000, .force 8 4 (.force 17 16 (.force 21 29 (.fork 42 59 63))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c1009_8020004400a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c1009_108020004400200,
     True.intro⟩

public theorem win_2081009_8060004000200 : Winning 28 0x2081009 0x8060004000200 :=
  nodePacked 10 1 false
    [(0x2000000000200046, .force 15 5 (.force 13 14 (.force 22 28 (.force 37 49 (.fork 7 11 52))))),
    (0xdef7f0fff9d70190, .force 2 1 (.force 14 6 (.fork 15 5 13))),
    (0x6000, .force 4 8 (.force 5 15 (.force 7 6 (.force 22 28 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8000, .force 4 8 (.force 22 28 (.force 2 1 (.force 6 14 (.force 38 54 (.force 21 55 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))))]
    [5, 11, 40, 43, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081409_8060004000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081409_8060004000a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081409_8070004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081409_80e0004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081409_108060004000200,
     True.intro⟩

public theorem win_2081009_10002800402000 : Winning 28 0x2081009 0x10002800402000 :=
  nodePacked 7 1 false
    [(0xffefffd7fdb7cc06, .force 4 8 (.fork 6 5 9)),
    (0x330, .force 1 2 (.force 51 38 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x40, .force 4 8 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_100020004420000 : Winning 28 0x2081009 0x100020004420000 :=
  nodePacked 11 1 false
    [(0xfef7fdb7b9b1e7f6, .fork 51 35 38),
    (0x8004800000000, .force 8 4 (.fork 9 6 10))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081809_100020004460000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081809_100020044420000,
     True.intro⟩

public theorem win_2081009_100020014020000 : Winning 28 0x2081009 0x100020014020000 :=
  nodePacked 11 1 false
    [(0xfef7fdb7e9f5e7f6, .fork 51 35 38),
    (0x8004800000000, .force 8 4 (.fork 9 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_100020414000000 : Winning 28 0x2081009 0x100020414000000 :=
  nodePacked 11 1 false
    [(0xfef7fdb3e9f7e7f6, .fork 51 35 38),
    (0x8004800000000, .force 8 4 (.fork 9 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_100020804000200 : Winning 28 0x2081009 0x100020804000200 :=
  nodePacked 11 1 false
    [(0x4600000010400006, .force 4 8 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46))))),
    (0x800140000000110, .force 38 51 (.force 2 1 (.force 15 7 (.force 22 28 (.force 6 54 (.fork 10 5 14)))))),
    (0xb0ffe9b7e9b7e4e0, .force 8 4 (.force 22 28 (.force 42 59 (.fork 2 1 62))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081809_100024804000200,
     True.intro⟩

public theorem win_2081009_108020004000200 : Winning 28 0x2081009 0x108020004000200 :=
  nodePacked 11 1 false
    [(0x8600040000000006, .force 4 8 (.force 7 15 (.force 5 6 (.force 22 28 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39)))))))),
    (0x4880000010400110, .force 15 7 (.force 5 10 (.force 13 14 (.force 37 49 (.force 21 53 (.force 29 17 (.fork 63 42 46))))))),
    (0x3077f9ffe9b7e4e0, .force 8 4 (.force 22 28 (.force 42 59 (.fork 2 1 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088009_400d004000 : Winning 28 0x2088009 0x400d004000 :=
  nodePacked 50 1 false
    [(0xb440f00060006, .force 22 28 (.force 10 5 (.force 11 7 (.force 41 60 (.fork 9 8 57))))),
    (0xfff0bbb0f0f13ff0, .force 2 1 (.force 18 34 (.force 48 33 (.fork 51 35 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088009_400400d000000 : Winning 28 0x2088009 0x400400d000000 :=
  nodePacked 14 1 false
    [(0x466, .force 7 11 (.force 22 28 (.force 37 52 (.fork 13 12 49)))),
    (0xfffbffbff0f73b90, .force 10 5 (.fork 2 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088009_8000004211000 : Winning 28 0x2088009 0x8000004211000 :=
  nodePacked 31 1 false
    [(0x7ff777ff71566ff6, .force 23 27 (.fork 63 43 47)),
    (0x8000880008800000, .force 11 7 (.force 10 5 (.force 9 8 (.force 41 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088009_8000004601000 : Winning 28 0x2088009 0x8000004601000 :=
  nodePacked 18 1 false
    [(0xfff6fffcf9006ff6, .force 16 17 (.fork 48 32 33)),
    (0x20000, .force 2 1 (.force 10 5 (.force 11 7 (.force 9 8 (.force 33 48 (.force 41 57 (.force 37 45 (.force 34 50 (.force 49 13 (.force 32 35 (.force 42 47 (.force 43 40 (.force 23 63 (.fork 27 31 59)))))))))))))),
    (0x1000100000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 37 (.fork 17 16 33)))))]
    [16, 20, 23, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c8009_8000004611000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c8009_8000004701000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c8009_8000004e01000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c8009_8000204601000,
     True.intro⟩

public theorem win_2088009_8000014201000 : Winning 28 0x2088009 0x8000014201000 :=
  nodePacked 16 1 false
    [(0xeff6effce9d06ff6, .force 18 17 (.fork 48 32 33)),
    (0x200060000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.force 41 57 (.force 48 32 (.force 60 22 (.force 30 45 (.force 20 40 (.force 52 56 (.fork 4 6 36))))))))))),
    (0x1000100000000, .force 17 18 (.force 1 2 (.force 49 33 (.force 13 37 (.fork 5 9 10)))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_8100014201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_1008000014201000,
     True.intro⟩

public theorem win_2088009_9000005001000 : Winning 28 0x2088009 0x9000005001000 :=
  nodePacked 36 1 false
    [(0xeee0eccfe8a66766, .force 7 11 (.force 22 28 (.force 52 37 (.force 20 4 (.fork 60 40 41))))),
    (0x110112000110890, .force 1 2 (.force 5 10 (.force 9 13 (.force 41 57 (.fork 22 28 60))))),
    (0x1000020010400000, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 63 21 (.force 31 47 (.fork 23 27 43)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_210409001_1011000004040008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_210409001_1101000004040008,
     True.intro⟩

public theorem win_2088009_9001004001000 : Winning 28 0x2088009 0x9001004001000 :=
  nodePacked 24 1 false
    [(0xedb0fdefe8b76006, .force 10 5 (.force 11 7 (.force 9 8 (.force 41 57 (.fork 22 28 60))))),
    (0x240000000000ff0, .force 2 1 (.force 22 28 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000020010400000, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 63 21 (.force 31 47 (.fork 23 27 43)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2608820_100222004000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2608820_100022204000008,
     True.intro⟩

public theorem win_2088009_b000004001000 : Winning 28 0x2088009 0xb000004001000 :=
  nodePacked 50 1 false
    [(0xedf0edefe8b76006, .force 22 28 (.force 10 5 (.force 11 7 (.force 9 8 (.fork 41 57 60))))),
    (0x200020000000ff0, .force 22 28 (.force 2 1 (.force 18 34 (.force 42 62 (.force 17 16 (.fork 21 29 63)))))),
    (0x1000100010400000, .force 2 1 (.force 18 34 (.force 17 16 (.force 21 29 (.force 63 42 (.force 31 47 (.fork 23 27 43)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202608020_222004000808,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202608020_100222004000008,
     True.intro⟩

public theorem win_2088009_d000004001000 : Winning 28 0x2088009 0xd000004001000 :=
  nodePacked 49 1 false
    [(0xefe0ef8fe8b70776, .force 22 28 (.force 37 13 (.fork 7 11 52))),
    (0x1010100010400880, .force 1 2 (.force 13 37 (.fork 5 9 10))),
    (0x2000002000, .force 22 28 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 41 57 60)))))]
    [14, 24, 36, 38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206200208_222040408000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206200208_222000408080,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206200208_10222000408000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206200208_1000222000408000,
     True.intro⟩

public theorem win_2088009_1008000004201000 : Winning 28 0x2088009 0x1008000004201000 :=
  nodePacked 16 1 false
    [(0xedb6fffce9006ff6, .force 28 22 (.force 18 17 (.fork 48 32 33))),
    (0x1000100d00000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 37 (.fork 17 18 33)))))]
    [17, 18, 28, 33, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_1008000004221000,
     moveForcesPacked 22 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2498009_1008000014241000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_1008000014201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_1008000204201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_1048000004201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2098009_1208000004201000,
     True.intro⟩

public theorem win_2088201_8000800001028 : Winning 28 0x2088201 0x8000800001028 :=
  nodePacked 26 1 false
    [(0x7fd6f7d670566dd6, .force 48 37 (.force 27 24 (.force 31 23 (.fork 16 21 32)))),
    (0x1002180010000, .force 41 57 (.force 11 56 (.force 8 10 (.force 59 42 (.fork 27 24 43))))),
    (0x8020080009a00000, .force 22 28 (.force 18 30 (.force 16 17 (.fork 48 32 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088201_8000800020028 : Winning 28 0x2088201 0x8000800020028 :=
  nodePacked 26 1 false
    [(0x7ff7737770547dd6, .force 27 24 (.force 31 23 (.force 63 47 (.fork 21 16 42)))),
    (0x80008c8089a10000, .force 37 48 (.force 41 57 (.force 11 56 (.force 8 10 (.force 12 4 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088201_8000800020408 : Winning 28 0x2088201 0x8000800020408 :=
  nodePacked 26 1 false
    [(0x7ff77377705479f6, .force 27 24 (.force 31 23 (.force 63 47 (.fork 21 16 42)))),
    (0x80008c8089a10000, .force 41 57 (.force 48 37 (.force 56 11 (.force 60 52 (.force 30 45 (.fork 22 18 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2288001_240b0000000 : Winning 28 0x2288001 0x240b0000000 :=
  nodePacked 30 1 false
    [(0x7bde299609d66bde, .force 5 10 (.force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x8000000000000420, .force 60 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 27 24 (.force 51 39 (.force 37 48 (.force 7 52 (.fork 3 11 35))))))))),
    (0x440000001000, .force 5 10 (.force 60 45 (.force 37 53 (.force 26 48 (.force 24 27 (.force 22 18 (.fork 20 23 40))))))),
    (0x421802104010000, .force 10 5 (.force 42 63 (.force 8 59 (.force 12 4 (.force 14 13 (.force 6 2 (.fork 9 3 11)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401481_8401000000000070,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2401481_8021000000000070,
     True.intro⟩

public theorem win_2288001_248a0000000 : Winning 28 0x2288001 0x248a0000000 :=
  nodePacked 44 1 false
    [(0x6777a9b70d976eee, .force 42 63 (.force 8 59 (.force 12 4 (.fork 28 22 60)))),
    (0x8888440040000110, .force 28 22 (.force 5 10 (.force 37 53 (.force 13 49 (.fork 12 14 60))))),
    (0x1000000000401000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_180601008_842010110000,
     True.intro⟩

public theorem win_2288001_1240a0000000 : Winning 28 0x2288001 0x1240a0000000 :=
  nodePacked 35 1 false
    [(0x488840000040100e, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x3777a9b70d976ff0, .force 3 51 (.force 2 1 (.force 42 63 (.fork 22 28 62)))),
    (0x8000040040000000, .force 28 22 (.force 3 51 (.force 5 10 (.force 37 53 (.force 13 49 (.fork 1 2 9))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104411008_8420d0000000,
     True.intro⟩

public theorem win_240100a_2040000200201 : Winning 28 0x240100a 0x2040000200201 :=
  nodePacked 63 2 false
    [(0x7ff5fbb7ed97edf4, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 60 41 (.force 62 61 (.force 43 23 (.force 46 29 (.force 30 14 (.force 26 18 (.force 27 24 (.force 11 59 (.fork 15 7 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240100c_4020000200042 : Winning 28 0x240100c 0x4020000200042 :=
  nodePacked 61 0 false
    [(0xdff3fdb7ed97efb1, .force 19 28 (.fork 51 35 38)),
    (0x10080000, .force 62 42 (.force 63 60 (.force 29 46 (.force 13 45 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))),
    (0x8004800000000, .force 28 19 (.force 62 42 (.fork 60 44 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_240100c_4020000200202 : Winning 28 0x240100c 0x4020000200202 :=
  nodePacked 61 0 false
    [(0xdff3fdb7ed97cdd1, .force 19 28 (.fork 51 35 38)),
    (0x10080000, .force 62 42 (.force 38 51 (.force 6 54 (.force 14 10 (.force 46 30 (.fork 63 29 60)))))),
    (0x8004800000000, .force 28 19 (.force 62 42 (.fork 60 44 63)))]
    [5, 13] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_244208001_14000000d0008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_244208001_1400000070008,
     True.intro⟩

public theorem win_240100c_1004000000104001 : Winning 28 0x240100c 0x1004000000104001 :=
  nodePacked 40 1 false
    [(0xeff3feb7e8a6aff2, .force 19 28 (.fork 51 35 38)),
    (0x815090000, .force 38 51 (.fork 6 9 54)),
    (0x8000000000000, .force 9 6 (.force 42 62 (.fork 41 43 57)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204208801_801040000040108,
     True.intro⟩

public theorem win_240100c_1004004000004001 : Winning 28 0x240100c 0x1004004000004001 :=
  nodePacked 26 1 false
    [(0xeffafe0db0abaff2, .force 24 27 (.force 48 36 (.fork 18 30 33))),
    (0x100b209040000, .force 9 6 (.force 42 62 (.force 8 59 (.fork 10 11 58)))),
    (0x40000000, .force 9 6 (.force 41 57 (.force 11 56 (.force 10 8 (.fork 42 58 62)))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2441009_8020404020800,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2441009_108020404020000,
     True.intro⟩

public theorem win_240100c_1004010000004001 : Winning 28 0x240100c 0x1004010000004001 :=
  nodePacked 20 1 false
    [(0xefb3febff9afadb2, .force 6 9 (.fork 38 51 54)),
    (0x48000000000240, .force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30))))),
    (0x4000000, .force 38 51 (.fork 6 9 54))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2421108_108020400000801,
     True.intro⟩

public theorem win_2408041_8004000001028 : Winning 28 0x2408041 0x8004000001028 :=
  nodePacked 42 1 false
    [(0x6773abbf40002f96, .force 19 28 (.force 21 63 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))),
    (0x80400000d974000, .force 62 2 (.force 63 21 (.force 31 47 (.force 60 61 (.force 30 45 (.fork 28 19 29)))))),
    (0x10001000b0200000, .force 2 62 (.force 10 14 (.force 8 59 (.force 11 9 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))),
    (0x400000000000, .force 2 62 (.force 8 59 (.force 63 21 (.force 47 31 (.force 37 32 (.force 26 48 (.fork 10 14 58))))))),
    (0x8080000000000000, .force 2 62 (.force 10 14 (.force 19 28 (.force 26 58 (.force 48 37 (.force 16 32 (.fork 18 17 30)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002408041_8004000081408,
     True.intro⟩

public theorem win_2408041_8004000081008 : Winning 28 0x2408041 0x8004000081008 :=
  nodePacked 35 1 false
    [(0x1352131611160382, .force 10 5 (.force 2 14 (.force 42 62 (.force 63 21 (.force 47 31 (.force 37 32 (.fork 26 48 58))))))),
    (0x6800688068802804, .force 5 10 (.force 7 4 (.force 37 52 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 21 63 53))))))),
    (0x4000100004000, .force 5 10 (.force 7 4 (.force 37 52 (.force 21 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))))),
    (0x80800000000010, .force 10 5 (.force 2 14 (.force 42 62 (.force 26 58 (.force 48 37 (.force 16 32 (.fork 21 31 63))))))),
    (0x21002000210000, .force 10 5 (.force 2 14 (.force 42 62 (.force 8 59 (.force 11 9 (.force 26 58 (.force 56 41 (.fork 24 27 40)))))))),
    (0x8400040084000000, .force 5 10 (.force 7 4 (.force 37 52 (.force 13 49 (.force 1 9 (.force 21 53 (.force 61 41 (.fork 29 17 45))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104201028_1002000018041,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_104201028_1002000018041,
     True.intro⟩

public theorem win_100028009_400000d0002 : Winning 28 0x100028009 0x400000d0002 :=
  nodePacked 60 2 false
    [(0xeff7d9d0bbb07ff4, .force 45 30 (.force 34 51 (.force 33 35 (.fork 41 22 37)))),
    (0x8222e44400000, .force 40 20 (.force 44 36 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 12 6 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100041009_40004090400 : Winning 28 0x100041009 0x40004090400 :=
  nodePacked 58 1 false
    [(0x4004c00004006, .force 48 33 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0xfbfafbb07bd2abf0, .force 2 1 (.force 34 50 (.fork 33 35 48))),
    (0x1000000000000, .force 2 1 (.force 34 50 (.force 6 9 (.force 51 17 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 33 44))))))))]
    [21, 31, 33] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000622100_8000200020001011,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000622100_600020001011,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000622100_2200020001011,
     True.intro⟩

public theorem win_100041009_40200090400 : Winning 28 0x100041009 0x40200090400 :=
  nodePacked 26 1 false
    [(0xefffc8ccaaa2ebf6, .force 22 30 (.force 60 41 (.force 40 20 (.fork 44 28 36)))),
    (0x1000333011100000, .force 6 9 (.force 22 30 (.force 38 54 (.force 50 14 (.fork 2 1 34))))),
    (0x40400000, .force 2 1 (.force 8 4 (.force 50 34 (.force 38 14 (.force 25 51 (.force 24 27 (.force 36 48 (.fork 40 44 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100041009_400040000090400 : Winning 28 0x100041009 0x400040000090400 :=
  nodePacked 26 1 false
    [(0x4045000e00000006, .force 22 30 (.force 60 41 (.force 40 20 (.fork 44 28 36)))),
    (0xbbbafbf0fbf2ebf0, .force 2 1 (.force 34 50 (.fork 33 35 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100081009_e00400010 : Winning 28 0x100081009 0xe00400010 :=
  nodePacked 15 1 false
    [(0x6246, .force 5 10 (.force 48 16 (.force 37 26 (.force 21 53 (.fork 42 47 63))))),
    (0x420, .force 7 11 (.force 48 16 (.force 24 36 (.force 26 37 (.force 27 25 (.force 23 31 (.fork 39 51 55))))))),
    (0xfffffff0ffb70980, .force 6 9 (.force 10 5 (.fork 2 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200409_60004010002 : Winning 28 0x100200409 0x60004010002 :=
  nodePacked 40 2 false
    [(0xe6efe8eee8ce4004, .force 15 5 (.force 11 7 (.force 9 8 (.force 44 36 (.force 60 20 (.fork 12 6 28)))))),
    (0x10101000001010, .force 20 60 (.force 23 22 (.force 63 43 (.force 15 5 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))))),
    (0x8020, .force 20 60 (.force 22 23 (.force 36 44 (.force 4 52 (.force 12 8 (.force 38 55 (.fork 6 9 54))))))),
    (0x8000000030023c0, .force 5 15 (.force 37 53 (.force 20 60 (.force 36 44 (.force 38 39 (.fork 4 52 55)))))),
    (0x1000000010100000, .force 5 15 (.force 37 53 (.force 36 44 (.force 38 39 (.force 4 55 (.force 12 8 (.fork 6 7 9)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201401_44004014010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201401_4044004010010,
     True.intro⟩

public theorem win_100200409_60004010004 : Winning 28 0x100200409 0x60004010004 :=
  nodePacked 22 1 false
    [(0xee4fe04efb0e7342, .force 20 23 (.force 5 15 (.force 37 53 (.force 52 7 (.force 36 4 (.fork 40 44 60)))))),
    (0x10, .force 5 15 (.force 20 23 (.force 37 53 (.force 40 60 (.force 36 44 (.force 38 39 (.force 6 54 (.force 12 9 (.force 48 24 (.force 33 18 (.force 34 35 (.fork 51 17 25)))))))))))),
    (0x20000080a0, .force 20 23 (.force 40 60 (.force 36 44 (.force 4 52 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))),
    (0x800000, .force 5 15 (.force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 11 8 (.force 13 1 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 19 28 35))))))))))),
    (0x1010101000000000, .force 15 5 (.force 11 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))))),
    (0xa0008000000000, .force 15 5 (.force 20 23 (.force 40 60 (.force 36 44 (.force 52 4 (.fork 7 11 37))))))]
    [11, 20, 40, 43, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100600409_60004010804,
     moveForcesPacked 15 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100608c09_600041100a4)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100600409_70004010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100600409_e0004010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100600409_100060004010004,
     True.intro⟩

public theorem win_100200409_60004010020 : Winning 28 0x100200409 0x60004010020 :=
  nodePacked 12 1 false
    [(0xfefff0fefbdee006, .force 8 4 (.fork 9 6 11)),
    (0x190, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 4 8 (.force 1 2 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))))]
    [11, 40, 43, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201409_44004014020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201409_44404010020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201409_e0004010020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100201409_4044004010020,
     True.intro⟩

public theorem win_100200409_60004010800 : Winning 28 0x100200409 0x60004010800 :=
  nodePacked 56 1 false
    [(0x1050, .force 1 2 (.force 5 15 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 23 (.fork 60 40 48)))))))))))),
    (0x1002000008080, .force 2 1 (.force 6 14 (.force 12 9 (.force 8 4 (.force 40 24 (.force 44 36 (.fork 60 20 28))))))),
    (0x2000300, .force 2 1 (.force 5 15 (.force 37 53 (.force 6 14 (.force 7 4 (.force 22 52 (.force 20 23 (.force 40 60 (.force 36 44 (.fork 38 39 54)))))))))),
    (0xfcfaf09ef9de2000, .force 2 1 (.force 5 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0x204004000004000, .force 1 2 (.force 5 15 (.force 9 13 (.force 12 6 (.force 8 4 (.force 40 24 (.force 44 36 (.fork 60 20 28))))))))]
    [1, 2, 5, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_201800c008_6482080,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_201800c008_6482800,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_201800c008_8006482000,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_201800c008_46482000,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_201800c008_64c2000,
     True.intro⟩

public theorem win_100200409_70004010000 : Winning 28 0x100200409 0x70004010000 :=
  nodePacked 43 1 false
    [(0x4004000005346, .force 63 23 (.force 15 5 (.force 47 31 (.force 35 39 (.force 34 33 (.fork 51 17 19)))))),
    (0xfefbf0befbde2010, .force 2 1 (.force 6 14 (.force 9 12 (.force 15 5 (.fork 11 7 8))))),
    (0x80a0, .force 2 1 (.force 23 63 (.force 22 20 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1402005001_446100002000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1402005001_c46000002000,
     True.intro⟩

public theorem win_100200409_e0004010000 : Winning 28 0x100200409 0xe0004010000 :=
  nodePacked 40 1 false
    [(0x80a6, .force 20 60 (.force 22 23 (.force 36 44 (.force 4 52 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))),
    (0xfefbf0befbde0010, .force 15 5 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x4004000007340, .force 1 2 (.force 20 60 (.force 22 23 (.force 5 15 (.force 37 53 (.force 52 7 (.fork 36 4 44)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201401_444004014000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_500201401_4444004010000,
     True.intro⟩

public theorem win_100200409_100060004010000 : Winning 28 0x100200409 0x100060004010000 :=
  nodePacked 11 1 false
    [(0xfefff0fefbde7356, .fork 15 5 7),
    (0x80a0, .force 2 1 (.force 6 14 (.fork 9 8 12)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200c09_100070004010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200c09_1000e0004010000,
     True.intro⟩

public theorem win_100201009_4004014100 : Winning 28 0x100201009 0x4004014100 :=
  nodePacked 50 1 false
    [(0xa000e404e0006, .force 6 9 (.force 42 63 (.force 37 47 (.force 5 53 (.force 7 4 (.fork 15 10 11)))))),
    (0xfff1ffb0bb90aef0, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_4004104002 : Winning 28 0x100201009 0x4004104002 :=
  nodePacked 50 2 false
    [(0xfff0ffb0eac0aff4, .force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34)))),
    (0xb000e110f0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_14004004002 : Winning 28 0x100201009 0x14004004002 :=
  nodePacked 50 2 false
    [(0xfff0feb0fbd0aff4, .force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34)))),
    (0xb000e000f0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_40004010480 : Winning 28 0x100201009 0x40004010480 :=
  nodePacked 58 1 false
    [(0x6200020000400046, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 48 53 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))),
    (0xc0004000000b10, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 48 53 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x937f9befb9ee020, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x9008000000000000, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 33 34 (.force 37 45 (.force 5 53 (.fork 9 6 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_40080410200 : Winning 28 0x100201009 0x40080410200 :=
  nodePacked 15 1 false
    [(0x8000020000000802, .force 5 10 (.force 8 4 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0xacef9de7b9e6150, .force 11 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))),
    (0x15310020040000a0, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 45 (.fork 1 2 41))))))),
    (0x400, .force 4 8 (.force 11 7 (.force 14 13 (.force 38 55 (.force 26 50 (.force 41 56 (.fork 1 2 61))))))),
    (0x6000000000000000, .force 2 1 (.force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209009_40080410204,
     True.intro⟩

public theorem win_100201009_40084010400 : Winning 28 0x100201009 0x40084010400 :=
  nodePacked 58 1 false
    [(0x6000020800404046, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 48 53 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))),
    (0x880104002000b10, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 48 53 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x806f88a6088e80a0, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x1310611071102000, .force 1 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 25 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_48004010400 : Winning 28 0x100201009 0x48004010400 :=
  nodePacked 58 1 false
    [(0x6000020000400046, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 48 53 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))),
    (0x88000000000b10, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 48 53 (.force 33 18 (.force 29 46 (.fork 17 25 49))))))))),
    (0x937f93efb9ee0a0, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 48 (.force 37 5 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))))))),
    (0x9240000000000000, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_800000070100 : Winning 28 0x100201009 0x800000070100 :=
  nodePacked 19 1 false
    [(0x77777336fdd0eee6, .force 51 35 (.force 38 25 (.force 55 4 (.fork 63 42 59)))),
    (0x88880cc800000010, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.fork 22 28 60))))),
    (0x2000000, .force 1 2 (.force 35 51 (.force 41 61 (.force 44 38 (.fork 60 22 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8000000d0100 : Winning 28 0x100201009 0x8000000d0100 :=
  nodePacked 17 1 false
    [(0x77ff3bfeddd0eef6, .force 63 42 (.fork 29 25 46)),
    (0x8800440022000000, .force 1 2 (.force 34 51 (.fork 33 35 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_800800070000 : Winning 28 0x100201009 0x800800070000 :=
  nodePacked 19 1 false
    [(0xb004060400900006, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 25 28 51))))),
    (0x4ffb7172ff00eff0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x400000, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100281009_808800070000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100281009_880800070000,
     True.intro⟩

public theorem win_100201009_8008000b0000 : Winning 28 0x100201009 0x8008000b0000 :=
  nodePacked 18 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 5 7 (.force 53 37 (.force 63 42 (.fork 48 33 58)))))),
    (0x4fff7176ff00eff0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb000060000d00000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100241009_8088000b0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100241009_8808000b0000,
     True.intro⟩

public theorem win_100201009_804000070000 : Winning 28 0x100201009 0x804000070000 :=
  nodePacked 19 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 28 25 (.fork 60 41 44))))),
    (0x4ffb31baff00eff0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0044e0400d00000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_8040000d0000 : Winning 28 0x100201009 0x8040000d0000 :=
  nodePacked 17 1 false
    [(0x7fff3bbecd90eff6, .force 29 25 (.fork 63 42 46)),
    (0x8000440032400000, .force 1 2 (.force 34 51 (.fork 33 35 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_804001110000 : Winning 28 0x100201009 0x804001110000 :=
  nodePacked 28 1 false
    [(0x6, .force 8 4 (.force 42 63 (.force 25 59 (.force 22 19 (.fork 60 41 44))))),
    (0xcfff6dbeee8eeff0, .force 1 2 (.force 41 61 (.fork 60 22 44))),
    (0x3000120000400000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_804004014000 : Winning 28 0x100201009 0x804004014000 :=
  nodePacked 50 1 false
    [(0x2, .force 63 42 (.force 46 29 (.force 23 43 (.force 20 22 (.force 40 60 (.force 36 44 (.fork 4 8 52))))))),
    (0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 41 60 61))))))))),
    (0xfff17fb0bb90aff0, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19)))),
    (0xa000e400e0000, .force 9 6 (.force 8 4 (.force 1 2 (.force 10 11 (.fork 5 13 15))))),
    (0x400000, .force 4 8 (.force 2 1 (.force 18 34 (.force 48 33 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201009_804010110000 : Winning 28 0x100201009 0x804010110000 :=
  nodePacked 24 1 false
    [(0xfefe6eaeeeceeee6, .force 8 4 (.force 36 48 (.fork 40 44 56))),
    (0x101111000000110, .force 1 2 (.force 9 6 (.force 5 13 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
