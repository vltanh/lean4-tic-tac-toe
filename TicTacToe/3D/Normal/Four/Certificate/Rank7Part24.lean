module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2048001029_1048208000008200 : Winning 26 0x2048001029 0x1048208000008200 :=
  nodePacked 57 1 false
    [(0x6d07105707576dd6, .force 21 53 (.force 63 42 (.force 23 43 (.force 31 19 (.fork 29 28 46))))),
    (0xcb08b0880000, .force 4 8 (.force 2 1 (.force 7 6 (.force 22 52 (.force 42 62 (.fork 21 53 63)))))),
    (0x8000000000200000, .force 4 8 (.force 2 1 (.force 7 6 (.force 22 52 (.force 26 18 (.force 24 25 (.force 48 36 (.force 32 16 (.fork 42 47 62))))))))),
    (0x90040000000000, .force 1 2 (.force 53 21 (.force 49 61 (.force 33 17 (.force 48 18 (.force 24 36 (.fork 25 13 26)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000802614800_104124104080000,
     True.intro⟩

public theorem win_2058808008_8000000007480080 : Winning 26 0x2058808008 0x8000000007480080 :=
  nodePacked 0 1 false
    [(0x6ff78e0e80276f76, .force 60 45 (.force 40 20 (.force 44 12 (.force 36 32 (.fork 39 38 51))))),
    (0x100851d100101000, .force 1 2 (.force 5 10 (.force 13 9 (.force 21 53 (.force 29 31 (.fork 61 41 45)))))),
    (0x200020000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 21 53 (.force 39 51 (.force 38 36 (.force 41 61 (.force 44 35 (.fork 12 14 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208004040b_20004610024 : Winning 26 0x208004040b 0x20004610024 :=
  nodePacked 42 4 false
    [(0xfef079d07b08f3d0, .force 33 48 (.force 32 47 (.force 17 49 (.fork 34 35 51)))),
    (0x1000200020000, .force 47 32 (.force 15 63 (.force 11 7 (.force 8 9 (.force 25 59 (.force 13 49 (.fork 12 4 14))))))),
    (0xc800d00000000, .force 33 48 (.force 49 17 (.force 25 13 (.force 8 59 (.force 12 4 (.fork 9 6 11)))))),
    (0x2000000000000, .force 47 32 (.force 63 15 (.force 23 43 (.force 19 27 (.force 51 35 (.force 34 17 (.force 38 46 (.force 59 55 (.fork 25 8 12)))))))))]
    [11, 20, 23, 56] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_10802401211_164000200142,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_10802401211_564000200140,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_10802401211_164400200140,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_10802401211_2000164000200140,
     True.intro⟩

public theorem win_2080040419_4710060 : Winning 26 0x2080040419 0x4710060 :=
  nodePacked 23 1 false
    [(0x800088000000bb82, .force 19 27 (.force 51 35 (.force 34 17 (.force 50 2 (.fork 48 33 49))))),
    (0x7fbf779f6a0a4004, .force 8 12 (.force 11 9 (.force 15 7 (.fork 63 43 47))))]
    [24, 28, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840419_5710060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840419_14710060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840419_4004710060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080840419_40000004710060,
     True.intro⟩

public theorem win_2080040419_4e10060 : Winning 26 0x2080040419 0x4e10060 :=
  nodePacked 20 1 false
    [(0xffaeff8d7a0aea86, .force 12 8 (.force 36 52 (.fork 48 24 33))),
    (0x10001001001100, .force 2 1 (.force 33 48 (.force 34 50 (.force 35 32 (.fork 51 17 19))))),
    (0x1000200000000, .force 12 8 (.force 36 52 (.force 2 1 (.force 38 39 (.force 51 25 (.fork 34 17 50))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080140419_4004e10060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080140419_40000004e10060,
     True.intro⟩

public theorem win_2080040419_4004610060 : Winning 26 0x2080040419 0x4004610060 :=
  nodePacked 54 1 false
    [(0x2002000000022006, .force 8 12 (.force 9 11 (.force 33 48 (.force 41 45 (.force 25 57 (.force 42 59 (.force 47 32 (.force 43 40 (.fork 63 15 23))))))))),
    (0x9db8d99d59088080, .force 1 2 (.force 33 48 (.force 49 17 (.force 25 13 (.force 41 45 (.force 9 57 (.fork 8 11 12))))))),
    (0x200200022001900, .force 2 1 (.force 48 33 (.force 50 34 (.force 58 62 (.force 53 63 (.force 52 55 (.force 20 36 (.fork 60 40 56)))))))),
    (0x200, .force 1 2 (.force 12 8 (.force 33 48 (.force 17 49 (.force 51 34 (.force 60 57 (.force 28 44 (.force 30 29 (.fork 45 15 41))))))))),
    (0x1020000000000, .force 1 2 (.force 8 12 (.force 11 9 (.force 15 7 (.force 47 63 (.force 42 32 (.force 25 59 (.force 49 13 (.force 17 33 (.force 51 34 (.force 35 19 (.fork 39 27 43)))))))))))),
    (0x4000040000000000, .force 8 12 (.force 33 48 (.force 41 45 (.force 9 11 (.force 25 57 (.force 49 13 (.fork 1 2 17)))))))]
    [14, 20, 23, 33, 50] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620480_8000008098029,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620480_800000009802b,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620480_800000009802d,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620480_18000000098029,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620480_8008000098029,
     True.intro⟩

public theorem win_2080040419_40000004610060 : Winning 26 0x2080040419 0x40000004610060 :=
  nodePacked 38 1 false
    [(0xffbeff0d7a0aea86, .force 12 8 (.force 36 39 (.fork 48 24 33))),
    (0x1100, .force 33 48 (.force 41 45 (.force 2 1 (.force 35 44 (.fork 34 32 50))))),
    (0x1009201000000, .force 2 1 (.force 12 8 (.force 34 50 (.fork 51 17 25))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6010020289_20000002e80060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6010020289_20000002780060,
     True.intro⟩

public theorem win_2080041409_204610060 : Winning 26 0x2080041409 0x204610060 :=
  nodePacked 38 1 false
    [(0x2006020400002206, .force 39 36 (.force 51 25 (.force 27 15 (.fork 19 23 35)))),
    (0x8000002020080, .force 4 8 (.force 36 39 (.force 20 52 (.force 40 60 (.force 32 44 (.force 42 47 (.force 46 34 (.force 43 41 (.fork 63 23 29))))))))),
    (0xdff1fd997908c900, .force 2 1 (.force 34 50 (.fork 51 17 25)))]
    [4, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6010028209_4026800e0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6010028209_402e80060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6010028209_402780060,
     True.intro⟩

public theorem win_2080041409_204610220 : Winning 26 0x2080041409 0x204610220 :=
  nodePacked 13 1 false
    [(0x46, .force 15 14 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0xffffffdd7b0a0990, .force 14 15 (.fork 2 1 6)),
    (0xc000, .force 8 4 (.force 25 49 (.force 38 51 (.force 42 59 (.force 34 46 (.fork 2 1 50))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080043409_204710220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080043409_204e10220,
     True.intro⟩

public theorem win_2080041409_204710020 : Winning 26 0x2080041409 0x204710020 :=
  nodePacked 23 1 false
    [(0xffbfff9d6a0ae006, .force 9 6 (.fork 8 4 11)),
    (0x40004000000bd0, .force 19 27 (.force 51 35 (.force 34 17 (.fork 2 1 50))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080841409_205710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080841409_214710020,
     True.intro⟩

public theorem win_2080041409_204e10020 : Winning 26 0x2080041409 0x204e10020 :=
  nodePacked 20 1 false
    [(0x6246, .force 4 8 (.force 36 52 (.force 38 39 (.force 40 60 (.force 44 32 (.force 51 25 (.fork 35 19 41))))))),
    (0xffffffdd7b0a8990, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080140409_204e10020 : Winning 26 0x2080140409 0x204e10020 :=
  nodePacked 12 1 false
    [(0x6246, .force 4 8 (.force 36 52 (.force 38 39 (.force 40 60 (.force 44 32 (.force 51 25 (.fork 35 19 41))))))),
    (0xffffffdd7b0a8990, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_208040021a_80004004214020 : Winning 26 0x208040021a 0x80004004214020 :=
  nodePacked 50 0 false
    [(0x1545, .force 41 60 (.force 33 45 (.force 49 17 (.fork 25 13 57)))),
    (0xff7bff9f7b9ea880, .force 0 2 (.fork 12 6 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_208040021a_84004004210020 : Winning 26 0x208040021a 0x84004004210020 :=
  nodePacked 14 0 false
    [(0x1145, .force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45)))),
    (0xff7bff9f7b9eac80, .force 12 6 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080401418_400040004210081 : Winning 26 0x2080401418 0x400040004210081 :=
  nodePacked 63 1 false
    [(0x7bfe7bde7b9e0922, .force 15 47 (.force 14 13 (.fork 6 2 9))),
    (0x80000000e244, .force 60 41 (.force 28 44 (.fork 29 30 46)))]
    [32, 48] (by decide +kernel)
    ⟨transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_1000404281108_888444002010000,
     transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_1000404281108_8808444002010000,
     True.intro⟩

public theorem win_208040420a_4004004210030 : Winning 26 0x208040420a 0x4004004210030 :=
  nodePacked 55 0 false
    [(0x8000002001545, .force 7 52 (.force 23 39 (.force 63 43 (.fork 15 11 47)))),
    (0xff73ff9f799ea880, .force 6 12 (.fork 2 0 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_208040420a_84004004210020 : Winning 26 0x208040420a 0x84004004210020 :=
  nodePacked 4 0 false
    [(0x1145, .force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45)))),
    (0xff7bff9f7b9eac80, .force 12 6 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080428408_27210020 : Winning 26 0x2080428408 0x27210020 :=
  nodePacked 27 0 false
    [(0xffefffdf408c7357, .fork 7 11 52),
    (0x10000000000880, .force 23 19 (.fork 63 43 47))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088428408_27310020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088428408_37210020,
     True.intro⟩

public theorem win_2080428408_2e210020 : Winning 26 0x2080428408 0x2e210020 :=
  nodePacked 24 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 1 49 (.force 2 0 (.force 42 62 (.fork 47 32 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080489400_6270020 : Winning 26 0x2080489400 0x6270020 :=
  nodePacked 29 0 false
    [(0x7fff3fdf50906bdf, .fork 63 46 47),
    (0x8000c00001000000, .force 27 23 (.force 13 14 (.force 45 61 (.fork 30 28 60))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2092808408_45710020,
     True.intro⟩

public theorem win_2080840409_5710020 : Winning 26 0x2080840409 0x5710020 :=
  nodePacked 28 1 false
    [(0x2006024e22026206, .force 27 19 (.force 63 43 (.force 15 47 (.force 39 51 (.fork 7 11 55))))),
    (0xdff1fd91400099d0, .force 2 1 (.force 34 50 (.force 51 17 (.fork 19 27 35)))),
    (0x8000000080000, .force 29 30 (.force 63 43 (.force 12 46 (.force 6 9 (.fork 2 1 14)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2090840409_d710020,
     True.intro⟩

public theorem win_2080840409_14710020 : Winning 26 0x2080840409 0x14710020 :=
  nodePacked 24 1 false
    [(0xc000c28020006, .force 48 33 (.force 12 36 (.force 9 6 (.fork 8 4 11)))),
    (0xfff3ffd34000fbd0, .force 19 27 (.force 51 35 (.force 34 17 (.fork 2 1 50)))),
    (0x2000000, .force 19 27 (.force 2 1 (.force 51 35 (.fork 34 17 50))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081840409_14790020,
     True.intro⟩

public theorem win_2080840409_40004610024 : Winning 26 0x2080840409 0x40004610024 :=
  nodePacked 62 1 false
    [(0x3f77705f61127352, .force 63 43 (.force 27 19 (.force 15 47 (.force 39 51 (.fork 7 11 55))))),
    (0x8800001a080880, .force 63 43 (.force 15 47 (.force 60 61 (.force 33 48 (.fork 45 30 41))))),
    (0x838000008000, .force 19 27 (.force 51 35 (.force 48 33 (.force 50 49 (.force 58 54 (.fork 63 43 53)))))),
    (0x8000080000000000, .force 19 27 (.force 51 35 (.force 33 48 (.force 17 34 (.force 49 1 (.force 41 45 (.force 25 13 (.force 9 57 (.fork 12 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080840409_4000000004610024 : Winning 26 0x2080840409 0x4000000004610024 :=
  nodePacked 42 1 false
    [(0x3fff73de7b1a7bd2, .force 47 32 (.fork 63 15 43)),
    (0x800100008000, .force 33 48 (.force 41 45 (.fork 43 40 63))),
    (0x8000080000000000, .force 33 48 (.force 32 47 (.force 35 34 (.fork 19 27 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081408408_e230020 : Winning 26 0x2081408408 0xe230020 :=
  nodePacked 29 0 false
    [(0xffefffdf50907357, .fork 7 11 52),
    (0x10000000000880, .force 30 28 (.fork 60 41 45))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082849400_45710020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082849400_54710020,
     True.intro⟩

public theorem win_2081408408_2e210020 : Winning 26 0x2081408408 0x2e210020 :=
  nodePacked 17 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 1 49 (.force 2 0 (.force 42 62 (.fork 47 32 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081601008_b00000000e000020 : Winning 26 0x2081601008 0xb00000000e000020 :=
  nodePacked 62 0 false
    [(0xbceffcf700fef47, .force 20 23 (.force 36 48 (.fork 52 4 7))),
    (0x430000000900090, .force 6 9 (.force 38 54 (.fork 36 39 48))),
    (0x1001000000000, .force 6 9 (.force 2 42 (.force 38 54 (.force 4 55 (.fork 0 1 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081601008_d00000000e000020 : Winning 26 0x2081601008 0xd00000000e000020 :=
  nodePacked 61 0 false
    [(0xffeddcd709befd5, .force 48 36 (.force 33 18 (.fork 41 1 45))),
    (0x220200040002, .force 20 23 (.force 36 48 (.fork 52 4 7))),
    (0x1001000000000, .force 20 23 (.force 28 16 (.force 41 1 (.force 45 33 (.fork 29 13 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082089400_4670020 : Winning 26 0x2082089400 0x4670020 :=
  nodePacked 30 0 false
    [(0xfffdffdf39000bdf, .fork 13 14 49),
    (0x2000000106000, .force 23 27 (.force 28 29 (.fork 60 44 45)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2098408408_27310020,
     True.intro⟩

public theorem win_2082400029_4004288210 : Winning 26 0x2082400029 0x4004288210 :=
  nodePacked 55 1 false
    [(0x6, .force 52 7 (.force 53 54 (.force 49 13 (.force 61 57 (.force 60 41 (.force 63 62 (.fork 48 56 58))))))),
    (0xef79dd9d39950dc0, .force 1 2 (.force 49 13 (.force 41 60 (.fork 33 17 45)))),
    (0x2200240023000, .force 7 52 (.force 23 39 (.force 2 1 (.force 63 43 (.force 51 59 (.force 62 42 (.fork 60 41 61))))))),
    (0x1000020000000000, .force 7 52 (.force 23 39 (.force 1 2 (.force 49 13 (.force 17 33 (.force 51 34 (.fork 63 43 59)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000400601418_1800c000048021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000400601418_18004008048021,
     True.intro⟩

public theorem win_2082400029_400428c200 : Winning 26 0x2082400029 0x400428c200 :=
  nodePacked 50 1 false
    [(0x40000000002, .force 7 52 (.force 4 6 (.force 49 13 (.force 12 8 (.force 48 51 (.force 33 18 (.fork 41 45 60))))))),
    (0x4, .force 52 7 (.force 60 41 (.force 20 40 (.force 4 36 (.force 49 13 (.force 12 8 (.fork 48 51 56))))))),
    (0xef7a999939930dc0, .force 2 1 (.force 41 60 (.force 18 34 (.fork 33 45 48)))),
    (0x1000, .force 13 49 (.force 2 1 (.force 41 60 (.force 18 34 (.fork 33 45 48))))),
    (0x1001620640040000, .force 13 49 (.force 7 52 (.force 4 6 (.force 8 12 (.force 42 59 (.fork 2 1 62))))))]
    [4, 13, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000408601018_1800c000048021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000408601018_1800d000048001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000408601018_1800c000048401,
     True.intro⟩

public theorem win_2082400029_4004004288200 : Winning 26 0x2082400029 0x4004004288200 :=
  nodePacked 14 1 false
    [(0x6, .force 7 52 (.force 4 6 (.force 8 12 (.force 42 59 (.force 32 47 (.force 48 16 (.force 41 60 (.fork 33 18 45)))))))),
    (0xef79dd9939911dc0, .force 1 2 (.force 41 60 (.force 49 13 (.fork 33 17 45)))),
    (0x1002220640062000, .force 7 52 (.force 4 6 (.force 8 12 (.force 42 59 (.fork 2 1 62)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082401821_100020014208042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082401821_2100020014208040,
     True.intro⟩

public theorem win_2082400029_80004004288200 : Winning 26 0x2082400029 0x80004004288200 :=
  nodePacked 4 1 false
    [(0xff6bff9f79973d06, .fork 7 6 52),
    (0x100000000000c0, .force 2 1 (.force 42 62 (.fork 8 12 59)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082400039_8000400428c200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082400039_84004004288200,
     True.intro⟩

public theorem win_2082400038_8000400420c200 : Winning 26 0x2082400038 0x8000400420c200 :=
  nodePacked 50 0 false
    [(0xff6bff9f799f0d07, .fork 7 6 52),
    (0x100000000010c0, .force 13 49 (.force 28 19 (.force 29 30 (.force 41 60 (.fork 45 33 61)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000408401038_1800d000008401,
     True.intro⟩

public theorem win_2082400038_84004004208200 : Winning 26 0x2082400038 0x84004004208200 :=
  nodePacked 14 0 false
    [(0xff6bff9f799f3d07, .fork 7 6 52),
    (0x100000000000c0, .force 28 19 (.force 29 30 (.force 41 60 (.force 45 33 (.fork 13 49 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208240040a_2000020004210820 : Winning 26 0x208240040a 0x2000020004210820 :=
  nodePacked 56 0 false
    [(0xeecdddd5998d305, .force 49 13 (.force 52 7 (.force 48 60 (.fork 33 17 18)))),
    (0xd0132002200620d0, .force 19 28 (.force 27 23 (.force 51 35 (.force 39 15 (.fork 38 12 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208240040a_2100020004210020 : Winning 26 0x208240040a 0x2100020004210020 :=
  nodePacked 11 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 42 59 (.fork 2 0 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082400c08_100020004210022 : Winning 26 0x2082400c08 0x100020004210022 :=
  nodePacked 61 0 false
    [(0xdeeffcdf789e7055, .force 9 8 (.fork 7 15 52)),
    (0x10010001008380, .force 13 49 (.force 29 45 (.fork 28 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082400c08_2100020004210020 : Winning 26 0x2082400c08 0x2100020004210020 :=
  nodePacked 1 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 42 59 (.fork 2 0 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082401820_100020004208042 : Winning 26 0x2082401820 0x100020004208042 :=
  nodePacked 61 0 false
    [(0xcefddddf0997479d, .force 28 19 (.force 29 30 (.fork 13 45 49))),
    (0x1002200060002000, .force 38 51 (.force 39 36 (.force 19 28 (.force 23 27 (.fork 7 52 55))))),
    (0x10080000, .force 13 49 (.force 29 45 (.force 63 46 (.force 60 62 (.force 52 7 (.force 51 38 (.force 55 59 (.fork 54 53 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082401820_100020004288040 : Winning 26 0x2082401820 0x100020004288040 :=
  nodePacked 42 0 false
    [(0xd0fdf9df7997409d, .force 13 49 (.force 8 59 (.fork 9 1 10))),
    (0x602000000002700, .force 38 51 (.force 46 34 (.force 29 63 (.force 30 28 (.fork 62 2 14))))),
    (0x800000000000000, .force 13 49 (.force 7 52 (.force 47 32 (.force 38 51 (.force 46 34 (.force 45 44 (.fork 29 61 63)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_24004280281_10002082402408,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_24004280281_12002082400408,
     True.intro⟩

public theorem win_2082401820_2100020004208040 : Winning 26 0x2082401820 0x2100020004208040 :=
  nodePacked 1 0 false
    [(0xdefdfddf799f459d, .fork 13 9 49),
    (0x2000000002200, .force 19 28 (.force 23 27 (.force 38 51 (.force 39 36 (.fork 7 52 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082601008_8000024024800800 : Winning 26 0x2082601008 0x8000024024800800 :=
  nodePacked 56 0 false
    [(0x7ed9ed97591f8595, .force 13 49 (.force 9 6 (.fork 5 1 53))),
    (0x22000000002262, .force 28 19 (.force 52 7 (.fork 60 44 48)))]
    [14, 35, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1002408401009_1048048100008004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1002408401009_1008248100008004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1002408401009_1008048140008004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1002408401009_1208048100008004,
     True.intro⟩

public theorem win_2082601008_8000024824800000 : Winning 26 0x2082601008 0x8000024824800000 :=
  nodePacked 44 0 false
    [(0x6efbed974917a7f7, .fork 28 19 60),
    (0x1000000010080000, .force 13 49 (.force 7 52 (.fork 15 11 14)))]
    [11, 14, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2882601008_8000124024804000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2882601008_8000124024800800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2882601008_8100124024800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2882601008_8004124024800000,
     True.intro⟩

public theorem win_2082601008_8004024024800000 : Winning 26 0x2082601008 0x8004024024800000 :=
  nodePacked 14 0 false
    [(0x7ef9ed97591f07f7, .fork 13 15 49),
    (0x200000000a000, .force 6 9 (.force 7 52 (.fork 5 4 53)))]
    [11, 35, 44, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082601808_8100024024804000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082601808_8100124024800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082601808_8100024824800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2082601808_8104024024800000,
     True.intro⟩

public theorem win_2082610008_80000000048a8020 : Winning 26 0x2082610008 0x80000000048a8020 :=
  nodePacked 0 1 false
    [(0x3000020000000006, .force 32 48 (.force 42 47 (.force 8 59 (.force 4 12 (.force 52 7 (.force 36 20 (.fork 38 39 55))))))),
    (0x4ffffddf79147fd0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610008_8000020004888800 : Winning 26 0x2082610008 0x8000020004888800 :=
  nodePacked 56 0 false
    [(0x7a06fd8f79066007, .force 5 53 (.force 7 52 (.force 6 4 (.force 12 9 (.fork 38 51 54))))),
    (0x4f00050001007f0, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 48 32 (.fork 51 34 50)))))),
    (0x9000000001000, .force 29 17 (.force 53 5 (.force 28 30 (.force 20 24 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610008_8021000004888000 : Winning 26 0x2082610008 0x8021000004888000 :=
  nodePacked 58 0 false
    [(0xaccdddd59145ff5, .force 29 17 (.force 41 60 (.force 45 33 (.fork 61 1 13)))),
    (0x6012200200002002, .force 60 41 (.force 29 17 (.force 28 30 (.force 12 44 (.force 6 9 (.fork 38 51 54)))))),
    (0x20020000, .force 41 60 (.force 52 7 (.force 49 13 (.force 57 9 (.force 59 56 (.force 42 8 (.force 32 47 (.force 40 43 (.force 36 44 (.force 4 20 (.fork 38 39 55))))))))))),
    (0x20000000000, .force 49 13 (.force 17 29 (.force 7 52 (.force 1 33 (.force 0 2 (.force 51 34 (.force 12 38 (.force 6 9 (.fork 4 5 8))))))))),
    (0x100000000000000, .force 49 13 (.force 17 29 (.force 1 33 (.force 0 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 60)))))))),
    (0x1000000000000000, .force 49 13 (.force 17 29 (.force 1 33 (.force 0 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610008_8021000014808000 : Winning 26 0x2082610008 0x8021000014808000 :=
  nodePacked 58 0 false
    [(0x4bd0dddd091c5ff5, .force 29 17 (.force 13 49 (.force 61 45 (.fork 41 1 60)))),
    (0x2002200240002002, .force 17 29 (.force 19 18 (.force 51 35 (.force 12 38 (.force 9 6 (.fork 41 57 60)))))),
    (0x8000000020000, .force 49 13 (.force 52 7 (.force 41 60 (.force 57 9 (.force 59 56 (.force 45 33 (.force 42 8 (.force 47 32 (.force 44 46 (.force 35 38 (.fork 43 39 40))))))))))),
    (0x20000000, .force 49 13 (.force 52 7 (.force 41 60 (.force 9 57 (.force 12 6 (.force 51 38 (.force 19 35 (.force 17 18 (.fork 33 1 45))))))))),
    (0x1004020000000000, .force 49 13 (.force 17 29 (.force 19 18 (.force 51 35 (.force 1 33 (.fork 0 2 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610008_8100020004888000 : Winning 26 0x2082610008 0x8100020004888000 :=
  nodePacked 11 0 false
    [(0x6a06fd8f79066507, .force 5 53 (.force 7 52 (.force 6 4 (.force 12 9 (.fork 38 51 54))))),
    (0x14f00050001002f0, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 48 32 (.fork 51 34 50)))))),
    (0x9000000001000, .force 29 17 (.force 28 30 (.force 20 24 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610400_10000040a8021 : Winning 26 0x2082610400 0x10000040a8021 :=
  nodePacked 51 1 false
    [(0xff66ff0f79040a4e, .force 20 23 (.force 38 12 (.force 36 39 (.fork 4 52 55)))),
    (0x90009000002190, .force 12 38 (.force 20 23 (.force 28 24 (.force 60 44 (.force 57 54 (.fork 41 3 9)))))),
    (0x5000, .force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 3 43 (.force 60 41 (.force 54 57 (.fork 38 4 6)))))))),
    (0x900000, .force 38 12 (.force 13 49 (.force 7 52 (.force 6 54 (.force 2 14 (.force 42 62 (.force 47 32 (.force 46 34 (.force 45 44 (.force 61 29 (.fork 41 1 33))))))))))),
    (0x4000000000, .force 7 52 (.force 23 20 (.force 49 13 (.force 55 39 (.force 63 59 (.force 3 43 (.force 60 41 (.force 57 54 (.fork 61 53 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610400_1000004188021 : Winning 26 0x2082610400 0x1000004188021 :=
  nodePacked 60 1 false
    [(0x2002200200042002, .force 29 17 (.force 28 30 (.force 12 44 (.force 51 38 (.force 57 54 (.fork 41 3 9)))))),
    (0xcffcdddd59800bd4, .force 17 29 (.force 49 13 (.force 1 33 (.fork 41 3 61)))),
    (0x20000004008, .force 13 49 (.force 29 17 (.force 28 30 (.force 12 44 (.force 61 45 (.fork 63 46 62)))))),
    (0x20001000, .force 13 49 (.force 7 52 (.force 41 3 (.force 9 57 (.force 8 11 (.force 33 45 (.force 42 59 (.force 32 47 (.force 35 34 (.force 44 38 (.fork 40 36 43))))))))))),
    (0x20000, .force 13 49 (.force 7 52 (.force 41 3 (.force 57 9 (.force 51 54 (.force 12 38 (.force 28 44 (.force 29 30 (.fork 45 33 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610400_1000004888021 : Winning 26 0x2082610400 0x1000004888021 :=
  nodePacked 41 1 false
    [(0x2000220022002, .force 9 57 (.force 8 11 (.force 3 60 (.force 42 59 (.force 2 62 (.fork 6 12 14)))))),
    (0xdffcdddd59145bdc, .force 1 61 (.force 17 29 (.fork 33 45 49))),
    (0x2000200000000000, .force 9 57 (.force 8 11 (.force 7 52 (.force 42 59 (.force 2 62 (.force 6 14 (.fork 3 12 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082610400_1000014808021 : Winning 26 0x2082610400 0x1000014808021 :=
  nodePacked 41 1 false
    [(0x2000220022002, .force 9 57 (.force 8 11 (.force 3 60 (.force 42 59 (.force 2 62 (.fork 6 12 14)))))),
    (0xdffcdddd491c5bdc, .force 1 61 (.force 17 29 (.fork 33 45 49))),
    (0x2000200000000000, .force 9 57 (.force 8 11 (.force 7 52 (.force 42 59 (.force 2 62 (.force 6 14 (.fork 3 12 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082620002_82408000d : Winning 26 0x2082620002 0x82408000d :=
  nodePacked 51 4 false
    [(0xfff5ffd55995dff0, .fork 49 13 33),
    (0x2000200002000, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082620002_800002408000d : Winning 26 0x2082620002 0x800002408000d :=
  nodePacked 35 4 false
    [(0xfff5ffd55995dff0, .fork 49 13 33),
    (0x2000200002000, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082620004_82408000b : Winning 26 0x2082620004 0x82408000b :=
  nodePacked 51 4 false
    [(0x70004000001250, .force 42 62 (.force 47 32 (.force 63 15 (.fork 59 8 55)))),
    (0x800000000000a0, .force 13 49 (.force 12 38 (.force 42 62 (.force 47 32 (.fork 15 14 63))))),
    (0xff07ff975995ed00, .force 5 53 (.force 7 52 (.force 4 6 (.fork 38 12 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082620004_800002408000b : Winning 26 0x2082620004 0x800002408000b :=
  nodePacked 35 4 false
    [(0xbf6673565904ff70, .force 42 62 (.force 7 52 (.force 47 32 (.force 39 43 (.fork 23 20 55))))),
    (0x90008000900080, .force 5 53 (.force 42 62 (.force 32 47 (.force 33 34 (.force 41 45 (.force 44 38 (.fork 40 36 43))))))),
    (0x40018c0100010000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082630000_1000034040009 : Winning 26 0x2082630000 0x1000034040009 :=
  nodePacked 33 1 false
    [(0xdff0dddd4998fff4, .force 1 49 (.fork 41 45 61)),
    (0x200e220000000000, .force 5 53 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2282630000_100003404000b,
     True.intro⟩

public theorem win_2082630000_1000234040001 : Winning 26 0x2082630000 0x1000234040001 :=
  nodePacked 3 1 false
    [(0x2222000000002622, .force 7 52 (.force 15 11 (.force 63 47 (.fork 23 20 43)))),
    (0xcddcfddd499859d4, .force 53 5 (.force 49 13 (.force 61 57 (.fork 41 1 60)))),
    (0x1000020000008000, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082630000_9000034100020 : Winning 26 0x2082630000 0x9000034100020 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 2 62 (.force 7 52 (.force 18 19 (.force 34 50 (.force 49 13 (.force 32 47 (.fork 33 1 35))))))),
    (0x7ff07bde498c7fde, .force 47 32 (.fork 63 0 15)),
    (0x4800100008000, .force 49 13 (.force 2 62 (.force 1 33 (.fork 0 3 63))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240146c0000_d0000c2800040,
     True.intro⟩

public theorem win_2082630000_b000034100000 : Winning 26 0x2082630000 0xb000034100000 :=
  nodePacked 50 0 false
    [(0x4000840f0000000d, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 19 18 27)))))),
    (0x3ff07bd049807ff2, .force 18 19 (.force 2 34 (.force 42 62 (.force 47 32 (.fork 63 0 15))))),
    (0x8000000000008000, .force 53 5 (.force 52 7 (.force 18 19 (.force 2 34 (.force 62 42 (.fork 54 55 58)))))),
    (0xc0000, .force 53 5 (.force 52 7 (.force 54 55 (.force 62 58 (.force 42 2 (.force 47 32 (.fork 63 0 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082630000_21000034040001 : Winning 26 0x2082630000 0x21000034040001 :=
  nodePacked 63 1 false
    [(0x6fce765549087776, .force 23 20 (.force 15 47 (.force 3 43 (.fork 7 11 52)))),
    (0x10808800008880, .force 49 13 (.force 23 20 (.force 1 33 (.force 3 43 (.fork 41 60 61))))),
    (0x90000900000, .force 15 47 (.force 49 13 (.force 7 52 (.force 3 11 (.force 1 33 (.fork 41 60 61)))))),
    (0x1000000000000000, .force 52 7 (.force 15 47 (.force 20 23 (.force 4 36 (.force 13 49 (.force 12 14 (.fork 38 51 55)))))))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2082e10001_800800001c108020,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2082e10001_800000801c108020,
     True.intro⟩

public theorem win_2082640001_8021000004098000 : Winning 26 0x2082640001 0x8021000004098000 :=
  nodePacked 58 1 false
    [(0x7b46f70f79026666, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 38 51 55))))),
    (0x8, .force 23 20 (.force 17 29 (.force 51 34 (.force 7 52 (.force 55 39 (.fork 38 4 12)))))),
    (0x9808d000900990, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61))))),
    (0x1000, .force 29 17 (.force 28 30 (.force 13 49 (.force 20 23 (.force 61 45 (.force 60 40 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
