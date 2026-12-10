module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200063_2000001218 : Winning 28 0x200063 0x2000001218 :=
  nodePacked 22 2 false
    [(0xfffe0dfef0fed84, .force 20 23 (.force 41 61 (.force 40 60 (.fork 42 43 63)))),
    (0x30001b0010900000, .force 38 54 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))),
    (0x8000040000000000, .force 23 20 (.force 38 54 (.force 10 15 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))),
    (0x4000000000000000, .force 38 54 (.force 10 15 (.force 14 2 (.force 42 63 (.fork 26 50 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_400702 : Winning 28 0x200069 0x400702 :=
  nodePacked 11 2 false
    [(0xffffffffff9f7004, .fork 7 4 15),
    (0x90, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 26 15 56))))))),
    (0x8000, .force 63 42 (.force 43 23 (.force 59 27 (.force 4 7 (.fork 55 38 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_400e02 : Winning 28 0x200069 0x400e02 :=
  nodePacked 8 2 false
    [(0xffffffffff9fe004, .fork 4 7 12),
    (0x1090, .force 37 53 (.force 42 63 (.force 25 59 (.force 32 47 (.force 48 16 (.force 49 13 (.force 51 50 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_408212 : Winning 28 0x200069 0x408212 :=
  nodePacked 48 2 false
    [(0x7bcefbdfff9f7d04, .force 53 37 (.fork 63 42 58)),
    (0x8410040000000080, .force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 37 53 (.force 49 13 (.fork 51 34 50))))))),
    (0x20002000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 14 (.force 26 31 (.fork 42 58 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_4004404200 : Winning 28 0x200069 0x4004404200 :=
  nodePacked 50 1 false
    [(0xfffbffbfbb9b3106, .force 7 4 (.fork 15 10 11)),
    (0x8c90, .force 2 1 (.force 18 34 (.force 48 33 (.force 32 16 (.force 37 53 (.fork 42 47 63))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_264009_4004204400040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_264009_44004204400000,
     True.intro⟩

public theorem win_200069_4004440200 : Winning 28 0x200069 0x4004440200 :=
  nodePacked 30 1 false
    [(0xfffbffbfbb9b3106, .force 7 4 (.fork 15 10 11)),
    (0xc90, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.fork 60 15 20))))))),
    (0x8000, .force 4 7 (.force 2 1 (.force 12 8 (.force 63 42 (.force 46 29 (.fork 14 10 62))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_690108_1000081001011,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_690108_1001080001011,
     True.intro⟩

public theorem win_200069_4044400200 : Winning 28 0x200069 0x4044400200 :=
  nodePacked 18 1 false
    [(0x8406, .force 48 33 (.force 53 37 (.fork 63 42 58))),
    (0xfffbffbfbb9b3990, .force 2 1 (.fork 10 14 15))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240069_4044404200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240069_4004044400200,
     True.intro⟩

public theorem win_200069_20022000202 : Winning 28 0x200069 0x20022000202 :=
  nodePacked 57 2 false
    [(0xfdfffdffdddf7104, .force 7 4 (.fork 15 10 11)),
    (0x90, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8c00, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_4004004400200 : Winning 28 0x200069 0x4004004400200 :=
  nodePacked 14 1 false
    [(0x6, .force 7 4 (.fork 15 10 11)),
    (0xfffbffbfbb9bb990, .fork 2 1 10),
    (0x400, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201a21_100020007000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201a21_10002000e000040,
     True.intro⟩

public theorem win_200069_40000000000702 : Winning 28 0x200069 0x40000000000702 :=
  nodePacked 11 2 false
    [(0xffbfffffffdf7004, .fork 7 4 15),
    (0x8090, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_40000000000e02 : Winning 28 0x200069 0x40000000000e02 :=
  nodePacked 8 2 false
    [(0xffbfffffffdfe004, .fork 4 7 12),
    (0x1090, .force 37 53 (.force 42 63 (.force 25 59 (.force 32 47 (.force 48 16 (.force 49 13 (.force 51 50 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_80000000804084 : Winning 28 0x200069 0x80000000804084 :=
  nodePacked 39 1 false
    [(0xff0aff0ffa5f2912, .force 12 9 (.force 37 53 (.force 36 38 (.force 48 24 (.fork 15 10 26))))),
    (0x75007001001200, .force 63 42 (.force 15 10 (.force 47 31 (.force 35 43 (.fork 51 19 27))))),
    (0x4008400, .force 37 53 (.force 38 36 (.force 12 9 (.force 63 42 (.force 25 51 (.fork 29 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_80008000004084 : Winning 28 0x200069 0x80008000004084 :=
  nodePacked 23 1 false
    [(0x7f7ff37fff5fbf12, .fork 63 42 43),
    (0x80000c0000000000, .force 9 12 (.force 22 20 (.force 41 60 (.fork 1 13 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200069_8000000000400602 : Winning 28 0x200069 0x8000000000400602 :=
  nodePacked 15 2 false
    [(0x7fffffffff9f7004, .fork 7 4 11),
    (0x90, .force 37 53 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))),
    (0x100, .force 11 7 (.force 37 53 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208069_8000000000400e02,
     True.intro⟩

public theorem win_200099_80008008808000 : Winning 28 0x200099 0x80008008808000 :=
  nodePacked 51 1 false
    [(0xff77ff7f77576c06, .force 6 5 (.fork 12 8 9)),
    (0x80001360, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_298009_8008088800080,
     True.intro⟩

public theorem win_200099_80008008880000 : Winning 28 0x200099 0x80008008880000 :=
  nodePacked 31 1 false
    [(0xff77ff7f77576c06, .force 6 5 (.fork 12 8 9)),
    (0x8000000001360, .force 15 11 (.fork 63 42 47))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_660208_2000202002022,
     True.intro⟩

public theorem win_200099_80008080880000 : Winning 28 0x200099 0x80008080880000 :=
  nodePacked 27 1 false
    [(0xff7fff7f7757ec06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 1 2 (.force 11 15 (.force 43 59 (.force 41 61 (.fork 42 40 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200099_80008088800000 : Winning 28 0x200099 0x80008088800000 :=
  nodePacked 19 1 false
    [(0xff77ff7f77577306, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 51 35 (.force 12 8 (.force 17 34 (.fork 25 29 38)))),
    (0x8000000000000, .force 15 11 (.fork 5 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a9_80008008808000 : Winning 28 0x2000a9 0x80008008808000 :=
  nodePacked 51 1 false
    [(0x80003256, .force 19 35 (.force 17 34 (.force 37 53 (.force 25 29 (.fork 22 28 52))))),
    (0xff77ff7f77574d00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2a8009_8008088800080,
     True.intro⟩

public theorem win_2000a9_8000b000800000 : Winning 28 0x2000a9 0x8000b000800000 :=
  nodePacked 38 1 false
    [(0xff7fff0fff5f7356, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 4 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a9_8000e000800000 : Winning 28 0x2000a9 0x8000e000800000 :=
  nodePacked 36 1 false
    [(0xff7fff0fff5f7356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 1 2 (.fork 9 12 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a9_88008000808000 : Winning 28 0x2000a9 0x88008000808000 :=
  nodePacked 27 1 false
    [(0x6, .force 6 4 (.force 12 9 (.force 53 37 (.force 63 42 (.force 29 46 (.force 25 17 (.force 24 26 (.fork 48 36 58)))))))),
    (0x800000000003250, .force 63 42 (.force 37 53 (.force 1 2 (.force 41 61 (.fork 22 52 60))))),
    (0x7777ff7ff75f4d00, .force 6 4 (.force 1 2 (.fork 9 12 13)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_654001_4044404000004,
     True.intro⟩

public theorem win_2000a9_b0008000800000 : Winning 28 0x2000a9 0xb0008000800000 :=
  nodePacked 54 1 false
    [(0xff0fff7fff5f7356, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 4 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a9_e0008000800000 : Winning 28 0x2000a9 0xe0008000800000 :=
  nodePacked 52 1 false
    [(0xff0fff7fff5f7356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 1 2 (.fork 9 12 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a9_8021040000000010 : Winning 28 0x2000a9 0x8021040000000010 :=
  nodePacked 58 1 false
    [(0x7bdefbffffdf7346, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 22 52 (.force 28 19 (.force 20 23 (.force 16 24 (.fork 31 26 30)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000a9_8088008000800000 : Winning 28 0x2000a9 0x8088008000800000 :=
  nodePacked 59 1 false
    [(0x7777ff7fff5f7356, .fork 15 10 11),
    (0xc00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c088008_9000000070001,
     True.intro⟩

public theorem win_2000a9_8880008000800000 : Winning 28 0x2000a9 0x8880008000800000 :=
  nodePacked 51 1 false
    [(0x7777ff7fff5f7356, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000ca_42002000110 : Winning 28 0x2000ca 0x42002000110 :=
  nodePacked 59 0 false
    [(0x4000000000000001, .force 12 9 (.force 11 15 (.force 43 27 (.force 23 63 (.force 22 20 (.fork 41 60 61)))))),
    (0x400000004008e24, .force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 55 39 51))))),
    (0x1000, .force 0 2 (.force 11 15 (.force 43 27 (.force 23 63 (.force 39 55 (.force 41 61 (.fork 22 20 60))))))),
    (0xb3fd7bdef99f4000, .force 0 2 (.force 15 11 (.force 5 10 (.fork 9 12 13)))),
    (0x400000, .force 2 0 (.force 12 9 (.force 11 15 (.force 27 43 (.force 41 61 (.force 26 56 (.force 31 16 (.force 19 23 (.force 35 51 (.force 38 44 (.fork 14 10 50)))))))))))]
    [13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104880808_800842082000000,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104880808_842082002000,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104880808_2842082000000,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104880808_842082000100,
     True.intro⟩

public theorem win_2000ca_42002002010 : Winning 28 0x2000ca 0x42002002010 :=
  nodePacked 49 0 false
    [(0xc6ec59dc99990625, .force 11 15 (.force 33 17 (.force 41 61 (.force 26 56 (.force 18 48 (.fork 22 30 60)))))),
    (0x10100024406c800, .force 41 61 (.force 22 60 (.force 23 20 (.force 38 54 (.force 35 44 (.force 39 55 (.fork 43 47 63))))))),
    (0x10000000001000, .force 0 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 22 54 60))))))),
    (0x3000220020400000, .force 2 0 (.force 33 17 (.force 48 18 (.force 51 50 (.force 15 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))))))]
    [8, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c200a_2042102010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c200a_2042002010100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c200a_802042002010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c200a_2842002010000,
     True.intro⟩

public theorem win_2000ca_42102000010 : Winning 28 0x2000ca 0x42102000010 :=
  nodePacked 47 0 false
    [(0x1, .force 15 11 (.force 41 61 (.force 22 60 (.force 63 31 (.fork 23 20 43))))),
    (0x100000401de04, .force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.fork 43 35 63))))),
    (0xf7fc7bdef9de0020, .force 11 15 (.force 2 0 (.force 10 14 (.fork 9 8 12))))]
    [8, 13, 49, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400084c_842002006000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400084c_842002004100,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400084c_800842002004000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400084c_2842002004000,
     True.intro⟩

public theorem win_2000ca_842002000010 : Winning 28 0x2000ca 0x842002000010 :=
  nodePacked 32 0 false
    [(0x5, .force 11 15 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.force 33 34 (.force 18 48 (.fork 26 30 56)))))))),
    (0xf5fd79defddf0020, .force 2 0 (.force 12 9 (.force 15 11 (.fork 14 10 13)))),
    (0x20002000000de00, .force 0 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [8, 13, 49, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c010a_800042102010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c010a_802042002010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c010a_800042002012000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2c010a_800842002010000,
     True.intro⟩

public theorem win_2000ca_2042002000010 : Winning 28 0x2000ca 0x2042002000010 :=
  nodePacked 13 0 false
    [(0xf7fd7bdefddfcc05, .fork 9 5 12),
    (0x1220, .force 11 15 (.force 41 61 (.force 22 60 (.force 26 56 (.force 38 54 (.force 14 50 (.fork 2 0 10)))))))]
    [8, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020ca_2042002000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020ca_2042102000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020ca_2842002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020ca_802042002000010,
     True.intro⟩

public theorem win_2000ca_800042002000010 : Winning 28 0x2000ca 0x800042002000010 :=
  nodePacked 8 0 false
    [(0xf7f57b9efddf4025, .force 9 12 (.fork 11 10 15)),
    (0x8e00, .force 41 61 (.force 22 60 (.force 23 20 (.force 38 54 (.force 35 44 (.force 39 55 (.fork 43 47 63))))))),
    (0x8004000001000, .force 2 0 (.force 10 14 (.fork 11 9 15)))]
    [13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001ca_800042002002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001ca_800042102000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001ca_800842002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001ca_802042002000010,
     True.intro⟩

public theorem win_200138_800040002000081 : Winning 28 0x200138 0x800040002000081 :=
  nodePacked 41 1 false
    [(0xe60ef90ffd0ffe46, .force 37 53 (.force 22 60 (.force 20 23 (.force 36 52 (.fork 38 39 55))))),
    (0x131001000100000, .force 1 61 (.force 9 13 (.force 6 12 (.force 38 55 (.fork 22 54 60))))),
    (0x10c000c000c00000, .force 1 61 (.force 9 13 (.force 11 10 (.force 37 53 (.force 26 56 (.force 48 15 (.fork 33 18 45))))))),
    (0x2000000000, .force 1 61 (.force 38 55 (.force 22 60 (.force 6 54 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c8_800042002002000 : Winning 28 0x2001c8 0x800042002002000 :=
  nodePacked 49 0 false
    [(0x33, .force 9 12 (.fork 11 10 15)),
    (0xf7fd7bdefddfcc04, .force 4 5 (.fork 12 0 9)),
    (0x1200, .force 5 4 (.force 15 11 (.force 0 10 (.force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 22 54 60))))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002c2008_2842002000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002c2008_802842002000000,
     True.intro⟩

public theorem win_2001c8_800042102000000 : Winning 28 0x2001c8 0x800042102000000 :=
  nodePacked 47 0 false
    [(0x31, .force 9 12 (.fork 11 10 15)),
    (0xf7fd7bdefddfcc06, .force 4 5 (.fork 12 0 9)),
    (0x1200, .force 15 11 (.force 63 31 (.force 4 5 (.force 38 55 (.force 22 54 (.fork 23 20 43))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001380_10842000400004,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001380_4010842000400000,
     True.intro⟩

public theorem win_2001c8_800842002000000 : Winning 28 0x2001c8 0x800842002000000 :=
  nodePacked 32 0 false
    [(0x31, .force 9 12 (.fork 11 10 15)),
    (0xf7fd7bdefddfcc06, .force 4 5 (.fork 12 0 9)),
    (0x1200, .force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.force 41 60 (.force 44 35 (.fork 36 40 52)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002001c8_800842002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002001c8_802842002000000,
     True.intro⟩

public theorem win_2001c8_802042002000000 : Winning 28 0x2001c8 0x802042002000000 :=
  nodePacked 13 0 false
    [(0xf7fd7bdefddfcc05, .force 5 4 (.fork 9 1 12)),
    (0x32, .force 12 9 (.fork 15 11 14)),
    (0x1200, .force 4 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 41 60 (.force 1 61 (.force 26 56 (.force 14 50 (.fork 2 0 10)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021c8_802042102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021c8_802842002000000,
     True.intro⟩

public theorem win_20020b_1020002000044 : Winning 28 0x20020b 0x1020002000044 :=
  nodePacked 15 4 false
    [(0xfffefdfffddf1990, .fork 5 10 13),
    (0x20, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x6000, .force 10 5 (.fork 11 7 8))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820b_1020002000444,
     True.intro⟩

public theorem win_20020b_2202000000001004 : Winning 28 0x20020b 0x2202000000001004 :=
  nodePacked 53 4 false
    [(0xddddffdfffdfcdd0, .fork 5 13 37),
    (0x2000002020, .force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020d_8020000000442 : Winning 28 0x20020d 0x8020000000442 :=
  nodePacked 48 4 false
    [(0x7bd670de7bde7990, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x420092000000020, .force 16 32 (.force 26 31 (.force 42 63 (.force 22 62 (.fork 18 30 33))))),
    (0x8000840000008000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x100010000, .force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 18 33 (.force 52 56 (.force 26 30 (.fork 37 7 15)))))))),
    (0x84000000, .force 16 32 (.force 18 33 (.force 42 63 (.force 22 62 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_20000008052 : Winning 28 0x200229 0x20000008052 :=
  nodePacked 51 2 false
    [(0x7bd479d07fd07d84, .force 34 17 (.force 35 19 (.force 37 53 (.force 42 63 (.fork 32 33 47))))),
    (0xc800f0000, .force 53 37 (.force 63 42 (.force 55 59 (.force 54 52 (.force 57 60 (.force 48 58 (.fork 49 50 61))))))),
    (0x300000000, .force 17 34 (.force 35 19 (.force 37 53 (.force 25 29 (.force 38 12 (.force 39 36 (.force 43 47 (.fork 63 23 42)))))))),
    (0x8423842000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_8070000000040 : Winning 28 0x200229 0x8070000000040 :=
  nodePacked 43 1 false
    [(0x2006, .force 23 63 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 15 10 11))))),
    (0xfff7f0ffffdfdd90, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_80e0000000040 : Winning 28 0x200229 0x80e0000000040 :=
  nodePacked 40 1 false
    [(0x2006, .force 20 60 (.force 22 23 (.force 37 53 (.force 7 52 (.fork 15 10 11))))),
    (0xfff7f0ffffdfdd90, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_8088020000000040 : Winning 28 0x200229 0x8088020000000040 :=
  nodePacked 59 1 false
    [(0x2006, .force 10 15 (.force 8 11 (.force 12 4 (.force 42 25 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.force 18 33 (.force 32 16 (.fork 37 47 53))))))))))),
    (0x7777fdffffdfdd90, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200229_8808020000000040 : Winning 28 0x200229 0x8808020000000040 :=
  nodePacked 55 1 false
    [(0x2006, .force 10 15 (.force 8 11 (.fork 4 12 38))),
    (0x7777fdffffdfdd90, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200249_200020000001012 : Winning 28 0x200249 0x200020000001012 :=
  nodePacked 15 2 false
    [(0xfdfffdffffdf6004, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040b_c000002000000024 : Winning 28 0x20040b 0xc000002000000024 :=
  nodePacked 42 4 false
    [(0xfeff0dfff8ffb50, .force 41 61 (.force 60 22 (.fork 40 20 43))),
    (0x1000000000000080, .force 61 41 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 34 51 (.force 25 29 (.force 24 27 (.force 12 36 (.fork 8 4 59))))))))))),
    (0x100b0000500000, .force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 9 6 11)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008488_111000000200820,
     True.intro⟩

public theorem win_20040d_42000400022 : Winning 28 0x20040d 0x42000400022 :=
  nodePacked 38 4 false
    [(0xff6f7b9eff9f8800, .force 6 14 (.force 4 55 (.fork 12 8 9))),
    (0x4000, .force 4 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 29 17 (.force 44 35 (.force 63 46 (.force 23 43 (.force 60 28 (.force 20 40 (.force 52 36 (.force 56 48 (.force 26 11 (.force 27 24 (.fork 31 16 19))))))))))))))))]
    [4, 6, 7, 8, 9, 12, 13, 32, 47, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_200042c0004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20004260004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20004250004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20804240004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20404240004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_8020004240004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_4020004240004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20004240804,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_100020004240004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20084240004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20240000b_20014240004,
     True.intro⟩

public theorem win_200429_20000000008a02 : Winning 28 0x200429 0x20000000008a02 :=
  nodePacked 22 2 false
    [(0x7fdff3ffff0f71d4, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 2 62 (.force 6 14 (.force 4 7 (.fork 38 54 55))))),
    (0x80000c0000000000, .force 20 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_200429_20000000008a04 : Winning 28 0x200429 0x20000000008a04 :=
  nodePacked 51 1 false
    [(0x77d3bbbbddd960c2, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444000001110, .force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000422060000, .force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200449_20004000b0 : Winning 28 0x200449 0x20004000b0 :=
  nodePacked 52 1 false
    [(0x4006, .force 9 12 (.force 11 8 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 41 60))))))),
    (0xffefffdfff9fbb00, .fork 2 1 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_200449_42000000034 : Winning 28 0x200449 0x42000000034 :=
  nodePacked 22 1 false
    [(0xefff78deff0ffb82, .force 20 23 (.fork 60 40 41)),
    (0x1000000000900000, .force 12 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 50 14 (.fork 48 33 49))))))))),
    (0x10000000000, .force 12 9 (.force 20 23 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))),
    (0x20000000000, .force 12 9 (.force 20 23 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600229_248000000c2,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600229_1240000000c2,
     True.intro⟩

public theorem win_200449_42100000030 : Winning 28 0x200449 0x42100000030 :=
  nodePacked 47 1 false
    [(0x4006, .force 9 12 (.force 11 8 (.force 15 7 (.force 63 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffff7bdeffdfbb80, .fork 2 1 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_200449_842000000030 : Winning 28 0x200449 0x842000000030 :=
  nodePacked 32 1 false
    [(0x4006, .force 9 12 (.force 11 8 (.force 16 48 (.force 26 31 (.force 41 56 (.force 25 57 (.force 17 29 (.force 18 19 (.fork 22 30 60))))))))),
    (0xffff7bdeffdfbb80, .fork 2 1 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_200449_100020000000b0 : Winning 28 0x200449 0x100020000000b0 :=
  nodePacked 22 1 false
    [(0x1000004006, .force 20 23 (.fork 60 40 41)),
    (0xffefffcfff8fbb00, .fork 2 1 14)]
    [20] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600229_800040008000d0,
     True.intro⟩

public theorem win_200509_42002002020 : Winning 28 0x200509 0x42002002020 :=
  nodePacked 49 1 false
    [(0xfffd7bdefddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1050, .force 11 9 (.force 1 2 (.force 33 17 (.force 18 48 (.force 41 61 (.force 26 56 (.fork 22 30 60))))))),
    (0xa00, .force 1 2 (.force 4 12 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 17 33 34)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_282a00001_8021000000050008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_282a00001_8401000000050008,
     True.intro⟩

public theorem win_200509_42100002020 : Winning 28 0x200509 0x42100002020 :=
  nodePacked 47 1 false
    [(0xfffd7bdefddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1050, .force 1 2 (.force 41 61 (.force 11 9 (.force 26 56 (.force 31 16 (.fork 15 7 63)))))),
    (0xa00, .force 1 2 (.force 4 12 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1040090a0_842000400404,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_1040090a0_4000842000000404,
     True.intro⟩

public theorem win_200509_842000002020 : Winning 28 0x200509 0x842000002020 :=
  nodePacked 32 1 false
    [(0xfffd7bdefddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1a50, .force 1 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200509_842002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100200509_2842000002020,
     True.intro⟩

public theorem win_200509_2042000002020 : Winning 28 0x200509 0x2042000002020 :=
  nodePacked 25 1 false
    [(0xfffd7bdefddfc086, .force 9 11 (.fork 12 4 6)),
    (0x1a50, .force 1 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.fork 41 60 61)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601405_100421000000a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601405_108420000000a0,
     True.intro⟩

public theorem win_200609_2002002022 : Winning 28 0x200609 0x2002002022 :=
  nodePacked 49 2 false
    [(0xfffdffdffddfc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 19 17 (.fork 51 35 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200609_202200000022 : Winning 28 0x200609 0x202200000022 :=
  nodePacked 41 2 false
    [(0xfffdddddffdde084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 40 43 (.fork 60 20 22)))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408228_d0008000c0,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000408228_8000d0000000c0,
     True.intro⟩

public theorem win_200609_222000000022 : Winning 28 0x200609 0x222000000022 :=
  nodePacked 33 2 false
    [(0xffffddddffdfe004, .force 12 6 (.fork 8 4 11)),
    (0x19d0, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200609_2002000002022 : Winning 28 0x200609 0x2002000002022 :=
  nodePacked 25 2 false
    [(0x77fdfbddfdddd0d4, .force 8 11 (.fork 42 59 63)),
    (0x8800040200000900, .force 17 29 (.force 51 34 (.fork 12 6 38)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601441_100020001000b0,
     True.intro⟩

end TicTacToe.Qubic
