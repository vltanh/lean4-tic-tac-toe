module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20820a_20002020021 : Winning 28 0x20820a 0x20002020021 :=
  nodePacked 22 2 false
    [(0xee37fc3bf90d6404, .force 7 11 (.force 6 12 (.force 23 20 (.force 38 54 (.fork 55 4 39))))),
    (0x1c00040000019d0, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))),
    (0x8000900000, .force 7 11 (.force 12 6 (.force 37 52 (.force 26 48 (.force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29)))))))),
    (0x1000010004000000, .force 6 12 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 11 37))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601405_40204040048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601405_1040004040048,
     True.intro⟩

public theorem win_20820a_20002480400 : Winning 28 0x20820a 0x20002480400 :=
  nodePacked 28 0 false
    [(0xfffffdffed970995, .force 13 5 (.fork 12 6 14)),
    (0x20, .force 12 6 (.force 60 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62)))))),
    (0x5040, .force 5 13 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 2 42))))))]
    [13] (by decide +kernel)
    ⟨moveForcesPacked 2 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289150_4012400481),
     True.intro⟩

public theorem win_20820a_20012400400 : Winning 28 0x20820a 0x20012400400 :=
  nodePacked 19 0 false
    [(0xfffffdffed970995, .force 13 5 (.fork 12 6 14)),
    (0x7060, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20820a_20402020001 : Winning 28 0x20820a 0x20402020001 :=
  nodePacked 51 2 false
    [(0xfff7fdfbfddd0d94, .force 13 5 (.fork 12 6 14)),
    (0x7060, .force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20820a_8020002020001 : Winning 28 0x20820a 0x8020002020001 :=
  nodePacked 34 2 false
    [(0xfff7fdfbfddd0d94, .force 12 6 (.fork 13 5 14)),
    (0x4040, .force 7 11 (.force 5 13 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))]
    [5, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401405_1040004040048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401405_1040004048008,
     moveForcesPacked 12 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409405_1040004044028),
     True.intro⟩

public theorem win_20820a_8000020002000021 : Winning 28 0x20820a 0x8000020002000021 :=
  nodePacked 26 2 false
    [(0x7730cd01f9990d04, .force 12 6 (.force 14 13 (.force 50 38 (.force 48 37 (.force 49 51 (.fork 33 17 18)))))),
    (0x8c02010004050d0, .force 48 37 (.force 33 18 (.force 49 17 (.force 51 50 (.force 31 16 (.force 19 35 (.fork 27 23 39))))))),
    (0x6100e00062000, .force 7 11 (.force 6 12 (.force 37 48 (.force 22 52 (.force 23 20 (.force 38 54 (.fork 39 36 55))))))),
    (0x800c000000000, .force 12 6 (.force 7 11 (.force 14 13 (.force 16 31 (.force 37 48 (.force 22 52 (.force 30 18 (.force 20 23 (.force 28 24 (.fork 60 44 45)))))))))),
    (0x1000000000000, .force 7 11 (.force 12 6 (.force 14 13 (.force 38 50 (.force 55 4 (.force 23 39 (.force 22 20 (.force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29)))))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2400509_8060004001200,
     True.intro⟩

public theorem win_208409_40000001b0 : Winning 28 0x208409 0x40000001b0 :=
  nodePacked 6 1 false
    [(0x4006, .force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))),
    (0xffffffbfffdf3a00, .fork 2 1 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_208409_8000000000c00024 : Winning 28 0x208409 0x8000000000c00024 :=
  nodePacked 42 1 false
    [(0x7bdefbde73167bd2, .force 26 58 (.force 16 31 (.fork 48 32 37))),
    (0x42100018c090000, .force 11 7 (.force 8 9 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 12 4 38))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004008029_1040000440480,
     True.intro⟩

public theorem win_208448_80004000800090 : Winning 28 0x208448 0x80004000800090 :=
  nodePacked 39 0 false
    [(0xff7fff3fff5f0923, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 0 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208448_8000c000000090 : Winning 28 0x208448 0x8000c000000090 :=
  nodePacked 23 0 false
    [(0x80000c0000000021, .force 14 2 (.fork 12 9 13)),
    (0x7f7ff30fff5f7b06, .force 0 5 (.fork 63 42 43))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501221_1000b000000090,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501221_10007000000090,
     True.intro⟩

public theorem win_208608_c00122 : Winning 28 0x208608 0xc00122 :=
  nodePacked 26 0 false
    [(0x8400840080010001, .force 12 6 (.force 14 13 (.force 48 37 (.force 24 36 (.force 18 33 (.force 38 50 (.fork 25 27 51))))))),
    (0x7bff7bff7b1e78d4, .force 31 16 (.force 63 47 (.fork 42 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208803_800088808000000 : Winning 28 0x208803 0x800088808000000 :=
  nodePacked 47 2 false
    [(0x8c, .fork 63 31 42),
    (0xf7ff7777f7df7770, .fork 3 2 7)]
    [] (by decide +kernel)
    True.intro

public theorem win_208803_800888008000000 : Winning 28 0x208803 0x800888008000000 :=
  nodePacked 35 2 false
    [(0x8c, .force 10 5 (.force 41 61 (.force 26 56 (.fork 42 58 63)))),
    (0xf7ff7777f7df7770, .fork 3 2 7)]
    [] (by decide +kernel)
    True.intro

public theorem win_208803_8800080008000008 : Winning 28 0x208803 0x8800080008000008 :=
  nodePacked 23 2 false
    [(0x76f5de735e77f4, .force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))),
    (0x7701022184010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 4 8 (.force 6 7 (.force 22 20 (.fork 38 54 55)))))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50110c_1101010001000001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50110c_1110010001000001,
     True.intro⟩

public theorem win_208809_20004000482 : Winning 28 0x208809 0x20004000482 :=
  nodePacked 51 2 false
    [(0x7377f17ff35f7374, .force 27 39 (.force 43 59 (.fork 63 23 42))),
    (0x480088008800000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800000000000000, .force 19 35 (.force 17 34 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 25 28 29))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_b000020000021,
     True.intro⟩

public theorem win_208809_28004000082 : Winning 28 0x208809 0x28004000082 :=
  nodePacked 55 2 false
    [(0x7377f17ff35f7374, .force 63 42 (.force 43 23 (.fork 59 27 51))),
    (0x400, .force 38 4 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 2 50 (.force 22 62 (.force 12 25 (.fork 6 9 54))))))))))),
    (0x8c080c0008800000, .force 4 38 (.force 10 5 (.fork 8 9 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208809_40084000180 : Winning 28 0x208809 0x40084000180 :=
  nodePacked 25 1 false
    [(0x6222000000402226, .force 17 29 (.force 51 34 (.force 27 39 (.force 38 12 (.force 59 43 (.fork 55 4 63)))))),
    (0x99ddf9ff799f5050, .force 1 2 (.force 41 61 (.force 9 57 (.fork 5 10 13)))),
    (0x400020000000000, .force 10 5 (.force 17 29 (.force 51 34 (.force 2 1 (.force 6 14 (.fork 12 9 38))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b008_20012004202,
     True.intro⟩

public theorem win_208809_40084000280 : Winning 28 0x208809 0x40084000280 :=
  nodePacked 51 1 false
    [(0x3000b000d0006, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 27 39 (.fork 59 43 63)))))),
    (0xfbf4bbb07bd07170, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400404400020000, .force 10 5 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 39 (.fork 43 59 63)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_b000028000002,
     True.intro⟩

public theorem win_208809_44002001080 : Winning 28 0x208809 0x44002001080 :=
  nodePacked 51 1 false
    [(0x77f7210375576676, .force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))),
    (0x800080000, .force 1 2 (.force 41 61 (.force 5 10 (.force 26 56 (.fork 37 48 53))))),
    (0x8000dab088800000, .force 34 17 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))]
    [8, 34, 59] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_1001020220000008,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_1011020020000008,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_1001020020040008,
     True.intro⟩

public theorem win_208809_44400001080 : Winning 28 0x208809 0x44400001080 :=
  nodePacked 46 1 false
    [(0x2000000000000006, .force 5 10 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))),
    (0x9ef2b99a799a6770, .force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))),
    (0x4004000180450000, .force 5 10 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61))))),
    (0x1002004000000, .force 10 5 (.force 9 8 (.force 1 2 (.force 41 61 (.force 25 57 (.force 29 17 (.force 22 60 (.force 28 19 (.force 31 30 (.force 23 20 (.fork 63 43 47))))))))))),
    (0x100020000000000, .force 5 10 (.force 1 2 (.force 13 9 (.force 37 53 (.force 26 48 (.force 31 16 (.force 25 49 (.force 29 17 (.force 30 28 (.fork 45 60 61))))))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204009011_222000400108,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204009011_1000222000000108,
     True.intro⟩

public theorem win_208809_60004000082 : Winning 28 0x208809 0x60004000082 :=
  nodePacked 51 2 false
    [(0x7377f07771577274, .force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))),
    (0x80000002000100, .force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))),
    (0x8c00008888880000, .force 10 5 (.force 17 34 (.force 9 8 (.force 25 29 (.fork 12 6 38)))))]
    [10, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_b000020000021,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_9000120000021,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_9000020010021,
     True.intro⟩

public theorem win_208809_a0004000082 : Winning 28 0x208809 0xa0004000082 :=
  nodePacked 51 2 false
    [(0x77f7b1bbd9dd6664, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x4002001110, .force 42 63 (.force 35 19 (.force 5 10 (.force 37 53 (.force 32 47 (.force 33 34 (.fork 48 16 18))))))),
    (0x8800400420020000, .force 5 10 (.force 37 53 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 12 8 25))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002628000_9000020010021,
     True.intro⟩

public theorem win_208809_444000001080 : Winning 28 0x208809 0x444000001080 :=
  nodePacked 34 1 false
    [(0x7000304044006, .force 51 17 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))),
    (0x7ff0bbb0dbd12770, .force 51 17 (.force 2 1 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x8000a0000, .force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))]
    [29, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401109_222040008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401109_1222000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401109_1000222000008010,
     True.intro⟩

public theorem win_208809_8020004000082 : Winning 28 0x208809 0x8020004000082 :=
  nodePacked 12 2 false
    [(0xfff7fdfffbdf6004, .force 8 4 (.fork 9 6 10)),
    (0x370, .force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 28 30 (.force 22 19 (.fork 23 20 43))))))),
    (0x400, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208809_8044000001080 : Winning 28 0x208809 0x8044000001080 :=
  nodePacked 25 1 false
    [(0x6, .force 5 10 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))),
    (0x3240020000000770, .force 17 29 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.fork 26 31 37)))))),
    (0xcdb7b9bbfddf6000, .force 10 5 (.force 9 8 (.force 41 57 (.fork 1 2 61))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b008_80000e0000004001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b008_8000070000004001,
     True.intro⟩

public theorem win_208809_8000200000000a2 : Winning 28 0x208809 0x8000200000000a2 :=
  nodePacked 9 2 false
    [(0xf7fffdffffdf6004, .force 8 10 (.fork 12 4 6)),
    (0x10, .force 6 12 (.force 42 63 (.force 10 8 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x400, .force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))),
    (0x1000, .force 10 8 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [6, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a09_8000200000000e2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a09_8000200000001a2,
     True.intro⟩

public theorem win_208809_800020000000482 : Winning 28 0x208809 0x800020000000482 :=
  nodePacked 48 2 false
    [(0xf7fefdde7bde7374, .force 16 32 (.fork 26 31 37)),
    (0x180010000, .force 37 26 (.force 53 5 (.fork 63 42 58))),
    (0x2004000000, .force 63 42 (.force 58 53 (.force 33 18 (.force 43 23 (.force 47 31 (.force 32 16 (.fork 35 34 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208809_800060000000082 : Winning 28 0x208809 0x800060000000082 :=
  nodePacked 25 2 false
    [(0xf7f7b0bbdddd6004, .force 10 5 (.force 9 8 (.force 17 29 (.force 51 34 (.fork 12 6 38))))),
    (0x1770, .force 17 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 31 16 (.fork 19 23 35)))))),
    (0x20000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 27 24 (.force 19 23 (.fork 51 35 39))))))),
    (0x8404420000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 27 24 (.force 23 19 (.fork 63 43 47)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b008_2000022200004080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b008_2000222000004080,
     True.intro⟩

public theorem win_208809_8000020000040082 : Winning 28 0x208809 0x8000020000040082 :=
  nodePacked 12 2 false
    [(0x7ffffdffffdb6004, .force 8 4 (.fork 9 6 10)),
    (0x310, .force 5 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x460, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.force 26 48 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208809_8000020004000082 : Winning 28 0x208809 0x8000020004000082 :=
  nodePacked 12 2 false
    [(0x7ffffdfffbdf6004, .force 8 4 (.fork 9 6 10)),
    (0x310, .force 5 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x460, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 27 39 (.force 23 31 (.force 20 22 (.force 60 40 (.force 28 44 (.fork 16 18 24)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208c01_40084000024 : Winning 28 0x208c01 0x40084000024 :=
  nodePacked 22 1 false
    [(0xeffff0ff73077352, .force 20 23 (.force 60 40 (.fork 3 7 41))),
    (0x88, .force 8 9 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.force 48 32 (.fork 12 4 36))))))),
    (0x10000b0008080000, .force 7 3 (.force 8 9 (.force 23 20 (.force 55 39 (.fork 4 12 38))))),
    (0x900000, .force 3 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_40002004101 : Winning 28 0x20900a 0x40002004101 :=
  nodePacked 59 2 false
    [(0x7fff1fff00f2674, .force 11 7 (.force 43 27 (.force 23 63 (.force 41 61 (.fork 22 20 60))))),
    (0xc00008000d900880, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x3000020000400000, .force 9 6 (.force 11 7 (.force 5 13 (.force 43 27 (.force 63 23 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_42100000021 : Winning 28 0x20900a 0x42100000021 :=
  nodePacked 47 2 false
    [(0x1ffe199a1fde0fd4, .force 13 14 (.force 63 31 (.force 29 46 (.fork 61 41 45)))),
    (0x80000044a0006000, .force 41 61 (.force 60 22 (.force 45 30 (.fork 44 28 46)))),
    (0x6000620040000000, .force 11 7 (.force 63 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001809_842080008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001809_8000842000008400,
     True.intro⟩

public theorem win_20900a_42100004001 : Winning 28 0x20900a 0x42100004001 :=
  nodePacked 47 2 false
    [(0x4ffe71de7f0e2ff4, .force 63 31 (.force 23 43 (.force 41 61 (.fork 22 20 60)))),
    (0x8000080080900000, .force 41 61 (.force 60 22 (.force 45 30 (.fork 44 28 46)))),
    (0x3000020000400000, .force 63 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001809_842080008010,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001809_8000842000008010,
     True.intro⟩

public theorem win_20900a_62000000021 : Winning 28 0x20900a 0x62000000021 :=
  nodePacked 43 2 false
    [(0x7e775154f3576754, .force 7 11 (.force 23 63 (.force 39 55 (.force 51 27 (.fork 35 19 47))))),
    (0x18800880c080880, .force 13 14 (.force 63 23 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0x800000, .force 11 7 (.force 14 13 (.force 27 59 (.force 39 51 (.force 47 35 (.force 63 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))))),
    (0x8000000000000000, .force 11 7 (.force 27 59 (.force 51 39 (.force 19 35 (.force 23 31 (.force 22 20 (.fork 25 28 38)))))))]
    [32, 33, 45, 47] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204001809_862000008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204001809_e2000008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204001809_72000008400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204001809_62100008400,
     True.intro⟩

public theorem win_20900a_842000000021 : Winning 28 0x20900a 0x842000000021 :=
  nodePacked 32 2 false
    [(0xdb70896fd876d94, .force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))),
    (0x248000000000240, .force 41 61 (.force 14 13 (.force 60 22 (.force 44 28 (.force 38 35 (.force 26 50 (.fork 11 7 56))))))),
    (0xc000510800580000, .force 9 6 (.force 14 13 (.force 41 61 (.force 25 57 (.force 38 51 (.force 26 50 (.fork 11 7 56))))))),
    (0x200002000000, .force 6 9 (.force 7 11 (.force 41 61 (.force 22 60 (.force 38 54 (.force 55 4 (.fork 23 20 39))))))),
    (0x4000000000, .force 41 61 (.force 60 22 (.force 44 28 (.force 36 40 (.force 48 24 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 9 6 57))))))))),
    (0x1000000000000000, .force 41 61 (.force 11 7 (.force 26 56 (.force 14 13 (.force 38 50 (.force 35 44 (.fork 51 19 25)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020900a_862000000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020900a_2000842000000021,
     True.intro⟩

public theorem win_20900a_842000004001 : Winning 28 0x20900a 0x842000004001 :=
  nodePacked 32 2 false
    [(0x1262088410420004, .force 6 9 (.force 7 11 (.force 4 5 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0xcd956112ed9d29b0, .force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0x8104802000640, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 22 60 (.force 18 30 (.force 17 19 (.fork 33 48 49)))))))),
    (0x2000020000000000, .force 6 9 (.force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.force 25 51 (.force 17 29 (.force 19 28 (.force 18 16 (.fork 33 48 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8000002024001 : Winning 28 0x20900a 0x8000002024001 :=
  nodePacked 34 2 false
    [(0x22202240402664, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 42 40 (.fork 46 29 38))))))))),
    (0xcdd5ddd9bd9d0990, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x3200020000000000, .force 9 6 (.force 5 13 (.force 37 53 (.force 48 26 (.force 33 18 (.force 32 35 (.force 42 47 (.force 38 46 (.fork 36 24 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8000402004001 : Winning 28 0x20900a 0x8000402004001 :=
  nodePacked 17 2 false
    [(0xddd0ddd9d9d90ff4, .force 33 49 (.force 41 61 (.force 37 45 (.fork 48 18 26)))),
    (0x27002204042000, .force 6 9 (.force 7 11 (.force 4 5 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x2200220020000000, .force 33 49 (.force 9 6 (.force 48 18 (.force 5 13 (.fork 37 26 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_800040002004001 : Winning 28 0x20900a 0x800040002004001 :=
  nodePacked 8 2 false
    [(0xf7fffbfffddf2034, .force 11 7 (.fork 9 6 10)),
    (0x640, .force 41 61 (.force 22 60 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x880, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_2000042000000021 : Winning 28 0x20900a 0x2000042000000021 :=
  nodePacked 63 2 false
    [(0xffd0bdf0ddf0fd4, .force 47 31 (.force 46 29 (.force 45 44 (.force 14 13 (.fork 30 60 62))))),
    (0x50027000f2006000, .force 7 11 (.force 23 43 (.force 55 39 (.force 59 51 (.force 38 4 (.force 6 9 (.fork 22 20 54)))))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002600208_1000020000100043,
     True.intro⟩

public theorem win_20900a_8000020000004021 : Winning 28 0x20900a 0x8000020000004021 :=
  nodePacked 38 2 false
    [(0x6e2ffc2ffb0f2504, .force 7 11 (.force 55 4 (.force 23 39 (.force 22 20 (.fork 6 9 54))))),
    (0x1150018000d00ad0, .force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.fork 26 27 37)))))),
    (0x80001004000000, .force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8000020000004041 : Winning 28 0x20900a 0x8000020000004041 :=
  nodePacked 48 2 false
    [(0x7ffcfdcdd0d92bb0, .force 24 36 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 26 27 37))))),
    (0x2000002020000, .force 24 36 (.force 26 37 (.force 16 31 (.force 20 28 (.force 22 23 (.fork 18 30 33)))))),
    (0x200040000, .force 11 7 (.force 37 26 (.force 5 53 (.force 13 9 (.force 25 49 (.force 36 24 (.fork 38 39 51))))))),
    (0x1029000000, .force 37 26 (.force 5 53 (.force 13 9 (.force 33 18 (.fork 49 17 25))))),
    (0x2004000000, .force 24 36 (.force 33 18 (.force 49 17 (.force 51 50 (.force 38 25 (.force 55 4 (.force 39 27 (.fork 7 11 23))))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2006420001_8040070200000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2006420001_80400d0200000,
     True.intro⟩

public theorem win_20900a_8000020000004201 : Winning 28 0x20900a 0x8000020000004201 :=
  nodePacked 25 2 false
    [(0x7ffcfdcdd0d92df4, .force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.fork 26 27 37))))),
    (0x3003221060000, .force 7 11 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35)))))),
    (0xc000000, .force 17 29 (.force 38 51 (.force 55 4 (.force 49 33 (.force 37 13 (.force 39 36 (.fork 7 11 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8000020000004401 : Winning 28 0x20900a 0x8000020000004401 :=
  nodePacked 48 2 false
    [(0x2004000004, .force 6 9 (.force 24 36 (.force 33 18 (.force 17 49 (.force 25 29 (.force 38 51 (.force 22 54 (.force 20 23 (.fork 28 16 19))))))))),
    (0x7adaf99ffbdf0190, .force 37 26 (.force 5 53 (.fork 9 6 13))),
    (0x524044000002a20, .force 24 36 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 26 27 37)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2006420001_80400d0200000,
     True.intro⟩

public theorem win_20900a_8000020000004801 : Winning 28 0x20900a 0x8000020000004801 :=
  nodePacked 38 2 false
    [(0x420008000002664, .force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 26 37 (.fork 24 27 36)))))),
    (0x7adefd0ffadf0190, .force 9 6 (.force 5 13 (.force 37 53 (.force 36 39 (.fork 48 24 26))))),
    (0x1003001000000, .force 4 55 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 6 9 54)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000403009_1040002008104,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000403009_801000002008104,
     True.intro⟩

public theorem win_20900a_8000020002004001 : Winning 28 0x20900a 0x8000020002004001 :=
  nodePacked 51 2 false
    [(0x7473e53770572504, .force 39 27 (.force 7 11 (.force 55 23 (.force 4 38 (.fork 6 5 9))))),
    (0xa80188888880090, .force 9 6 (.force 5 13 (.force 37 53 (.force 48 26 (.force 24 36 (.force 33 18 (.fork 49 17 50))))))),
    (0x100000001000860, .force 27 39 (.force 19 35 (.force 31 23 (.force 26 16 (.force 48 37 (.force 33 18 (.fork 49 17 50))))))),
    (0x4000000, .force 9 6 (.force 5 13 (.force 37 53 (.force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 7 11 52)))))))),
    (0x4004000000000, .force 9 6 (.force 5 13 (.force 37 53 (.force 39 27 (.force 7 11 (.force 23 55 (.fork 22 20 52)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2004601040_20004002008088,
     True.intro⟩

public theorem win_20900a_8000020004004001 : Winning 28 0x20900a 0x8000020004004001 :=
  nodePacked 38 2 false
    [(0x7477fdbff9df2504, .force 6 9 (.force 4 55 (.fork 7 5 11))),
    (0xa80000000000090, .force 9 6 (.force 5 13 (.force 37 53 (.force 39 36 (.fork 51 25 27))))),
    (0x260, .force 55 4 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 39 36 (.fork 7 11 23))))))),
    (0x8000002000000, .force 9 6 (.force 5 13 (.force 37 53 (.force 39 36 (.force 55 4 (.fork 7 11 23)))))),
    (0x100000000000000, .force 11 7 (.force 9 6 (.force 5 13 (.force 10 8 (.force 37 53 (.force 39 36 (.fork 51 25 27)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000403009_1040002008104,
     True.intro⟩

public theorem win_20900a_8000022000004001 : Winning 28 0x20900a 0x8000022000004001 :=
  nodePacked 33 2 false
    [(0x7bd0ed04d9d02ff4, .force 17 49 (.force 25 29 (.force 18 48 (.force 51 38 (.fork 19 16 35))))),
    (0x4251099000d0000, .force 6 9 (.force 7 11 (.force 4 5 (.force 17 49 (.force 25 29 (.fork 38 51 55)))))),
    (0xa000020020000, .force 6 9 (.force 7 11 (.force 4 5 (.force 48 18 (.force 36 24 (.force 20 52 (.force 22 23 (.fork 38 54 55)))))))),
    (0x2000000, .force 7 11 (.force 48 18 (.force 36 24 (.force 49 17 (.force 51 50 (.force 19 35 (.force 27 39 (.force 23 31 (.force 20 22 (.force 4 52 (.fork 6 5 9))))))))))),
    (0x4000000, .force 6 9 (.force 17 49 (.force 25 29 (.force 38 51 (.force 22 54 (.force 19 28 (.fork 18 16 48))))))),
    (0x4000000000, .force 9 6 (.force 13 5 (.force 17 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 29 25 (.force 45 61 (.fork 30 22 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8000024000004001 : Winning 28 0x20900a 0x8000024000004001 :=
  nodePacked 26 2 false
    [(0x60000000402664, .force 48 37 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 24 27 36))))),
    (0x7f9eed97fb9f0990, .force 9 6 (.force 5 13 (.fork 37 48 53)))]
    [35, 37, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408109_8042100001080,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408109_8062000001080,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408109_8842000001080,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2489005_1008042010002008),
     True.intro⟩

public theorem win_20900a_8000040002000101 : Winning 28 0x20900a 0x8000040002000101 :=
  nodePacked 59 2 false
    [(0x77fffbfffddf0c94, .force 9 6 (.fork 13 5 14)),
    (0x6260, .force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8000042100000001 : Winning 28 0x20900a 0x8000042100000001 :=
  nodePacked 47 2 false
    [(0x7ffe7bdeffde0d94, .force 13 14 (.fork 9 5 6)),
    (0x6260, .force 41 61 (.force 60 22 (.force 45 30 (.fork 44 28 46))))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001809_1842080008000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001809_8001842000008000,
     True.intro⟩

public theorem win_20900a_8000060000000021 : Winning 28 0x20900a 0x8000060000000021 :=
  nodePacked 25 2 false
    [(0x7ffdf0dddddd0fd4, .force 13 14 (.force 17 29 (.fork 49 33 37))),
    (0x2002220026000, .force 9 6 (.force 7 11 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609018_8000044400000021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609018_8000444000000021,
     True.intro⟩

public theorem win_20900a_8000060000000201 : Winning 28 0x20900a 0x8000060000000201 :=
  nodePacked 25 2 false
    [(0x7ffdf0dddddd0df4, .force 13 14 (.force 17 29 (.fork 49 33 37))),
    (0x2002220026000, .force 7 11 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609018_8000044400000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609018_8000444000000041,
     True.intro⟩

public theorem win_20900a_8000070000000001 : Winning 28 0x20900a 0x8000070000000001 :=
  nodePacked 43 2 false
    [(0x6ffff0ffffcf0d94, .force 13 14 (.fork 9 5 6)),
    (0x6260, .force 11 7 (.force 27 59 (.force 51 39 (.force 25 38 (.force 26 24 (.force 31 16 (.fork 19 23 35)))))))]
    [20, 60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204001809_1222040008000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204001809_1001222000008000,
     True.intro⟩

public theorem win_20900a_80000e0000000001 : Winning 28 0x20900a 0x80000e0000000001 :=
  nodePacked 40 2 false
    [(0x7ffff0ffffdf0d94, .force 13 14 (.fork 9 5 6)),
    (0x40, .force 13 14 (.force 5 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))),
    (0x6000, .force 6 9 (.force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200409081_1000222000000048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200409081_1000222000000028,
     True.intro⟩

public theorem win_20900a_80004000b0000000 : Winning 28 0x20900a 0x80004000b0000000 :=
  nodePacked 30 0 false
    [(0x4fff9dff0f9f4ff5, .force 41 61 (.fork 60 22 45)),
    (0x3000220000402000, .force 0 2 (.force 8 4 (.force 9 6 (.fork 10 5 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_80004000e0000000 : Winning 28 0x20900a 0x80004000e0000000 :=
  nodePacked 28 0 false
    [(0x4fff0dff0f9f0ff5, .force 14 13 (.force 60 44 (.fork 41 22 61))),
    (0x3000b20000402000, .force 0 2 (.force 4 8 (.force 5 10 (.fork 6 7 9))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289018_8000080088800800,
     True.intro⟩

public theorem win_20900a_8000842000000001 : Winning 28 0x20900a 0x8000842000000001 :=
  nodePacked 32 2 false
    [(0x7fff7bdeffdf0d94, .force 9 6 (.fork 13 5 14)),
    (0x6260, .force 41 61 (.force 60 22 (.force 44 28 (.force 36 40 (.force 48 24 (.force 33 18 (.fork 35 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900a_8800040002000001 : Winning 28 0x20900a 0x8800040002000001 :=
  nodePacked 8 2 false
    [(0x7777fbfffddf0c94, .force 9 6 (.fork 13 5 14)),
    (0x6260, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56))))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20901c_d000040000400001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20901c_e000040000400001,
     True.intro⟩

public theorem win_20900c_d00022 : Winning 28 0x20900c 0xd00022 :=
  nodePacked 38 0 false
    [(0x1080010000000fd1, .force 13 14 (.force 25 51 (.force 37 49 (.force 48 26 (.fork 36 24 39))))),
    (0xef7ffe3fff0f6000, .force 9 6 (.force 4 55 (.force 8 0 (.fork 11 7 10)))),
    (0x8000000000, .force 25 51 (.force 29 17 (.force 63 46 (.force 0 42 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_d00041 : Winning 28 0x20900c 0xd00041 :=
  nodePacked 38 1 false
    [(0xeff0feb0f9090fb2, .force 14 13 (.force 50 26 (.force 18 34 (.force 48 33 (.fork 51 25 49))))),
    (0x7000f04066000, .force 55 4 (.force 51 25 (.force 27 39 (.force 59 63 (.fork 11 7 43))))),
    (0x2000000, .force 14 13 (.force 26 50 (.force 31 16 (.force 63 47 (.force 46 29 (.force 42 34 (.force 30 62 (.force 58 10 (.fork 48 37 53))))))))),
    (0x8000000000000, .force 14 13 (.force 7 11 (.force 26 50 (.force 31 16 (.force 63 47 (.force 46 29 (.force 48 37 (.force 58 53 (.fork 42 10 34)))))))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000405009_d008008040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000405009_800d000008040,
     True.intro⟩

public theorem win_20900c_d00042 : Winning 28 0x20900c 0xd00042 :=
  nodePacked 38 0 false
    [(0x8080448020020191, .force 14 13 (.force 25 51 (.force 26 50 (.force 24 27 (.fork 48 36 37))))),
    (0x7f77bb3fdd0d6e20, .force 4 55 (.force 0 8 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8000002000000, .force 14 13 (.force 4 55 (.force 0 8 (.force 5 10 (.force 26 50 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20900c_d00201 : Winning 28 0x20900c 0xd00201 :=
  nodePacked 26 1 false
    [(0x84004000006df2, .force 31 16 (.force 63 47 (.force 29 46 (.force 25 17 (.force 30 28 (.force 24 27 (.fork 48 36 37))))))),
    (0xef7bfebffb0f0000, .force 7 11 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 6 5 10)))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_400020221400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408019_8000000020221400,
     True.intro⟩

end TicTacToe.Qubic
