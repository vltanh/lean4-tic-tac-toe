module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204201809_1001222000008020 : Winning 26 0x204201809 0x1001222000008020 :=
  nodePacked 30 1 false
    [(0xeeeeddddbbdf6006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 22 18 (.force 23 20 (.fork 63 42 43)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244201809_1011222000008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244201809_1101222000008020,
     True.intro⟩

public theorem win_20420820a_8000022002040021 : Winning 26 0x20420820a 0x8000022002040021 :=
  nodePacked 38 2 false
    [(0x4000400004004, .force 7 11 (.force 55 4 (.force 23 39 (.force 22 20 (.fork 6 12 54))))),
    (0x7ff9fd99f9db0d90, .force 14 50 (.fork 12 6 13)),
    (0x3040, .force 49 17 (.force 7 11 (.force 50 14 (.force 51 48 (.force 39 27 (.fork 55 4 23))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2402401405_1004044004020048,
     True.intro⟩

public theorem win_20420820a_8002022002000021 : Winning 26 0x20420820a 0x8002022002000021 :=
  nodePacked 13 2 false
    [(0x7ffdfdddf9df0d94, .fork 12 6 14),
    (0x5040, .force 7 11 (.force 16 31 (.force 18 48 (.force 19 17 (.force 22 30 (.force 23 20 (.force 39 55 (.fork 51 27 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20420900a_8000026000024001 : Winning 26 0x20420900a 0x8000026000024001 :=
  nodePacked 35 2 false
    [(0x6b860d000b982f34, .force 18 48 (.force 30 22 (.force 60 45 (.force 28 44 (.fork 31 16 29))))),
    (0x470f00530000040, .force 51 19 (.force 16 31 (.force 7 11 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 18 30 48))))))),
    (0x1000000040400080, .force 6 9 (.force 19 51 (.force 34 32 (.force 31 16 (.force 48 18 (.force 27 23 (.fork 24 25 36))))))),
    (0x80010000, .force 7 11 (.force 18 48 (.force 32 34 (.force 51 19 (.force 22 30 (.force 23 20 (.fork 39 27 55))))))),
    (0x1000000040000, .force 7 11 (.force 6 9 (.force 4 5 (.force 16 31 (.force 32 34 (.force 51 19 (.force 39 27 (.force 23 55 (.force 20 22 (.force 28 24 (.force 36 52 (.fork 44 40 60)))))))))))),
    (0x8000000000000, .force 34 32 (.force 48 18 (.force 6 9 (.force 7 11 (.force 4 5 (.force 36 24 (.force 52 20 (.force 60 56 (.force 28 44 (.force 30 45 (.fork 31 16 29)))))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502409005_100004e000042008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502409005_1000047000042008,
     True.intro⟩

public theorem win_20420900a_8000026800004001 : Winning 26 0x20420900a 0x8000026800004001 :=
  nodePacked 44 2 false
    [(0x6ffecd05ab9b2ff4, .force 60 28 (.force 30 45 (.fork 18 22 48))),
    (0x1000000040000, .force 16 31 (.force 17 49 (.force 25 29 (.force 24 27 (.fork 28 20 60))))),
    (0x1000200050400000, .force 16 31 (.force 17 49 (.fork 18 19 48)))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1804209018_8000126200000801,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1804209018_8000326000000801,
     True.intro⟩

public theorem win_20420900a_8000027000004001 : Winning 26 0x20420900a 0x8000027000004001 :=
  nodePacked 39 2 false
    [(0x7ff5ed05d0dd2ff4, .force 17 49 (.force 25 29 (.fork 27 24 51))),
    (0xa00002b020000, .force 7 11 (.force 18 48 (.force 22 30 (.fork 23 20 55))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1402409005_100004e100002008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1402409005_100084e000002008,
     True.intro⟩

public theorem win_20420900a_800002e000004001 : Winning 26 0x20420900a 0x800002e000004001 :=
  nodePacked 36 2 false
    [(0x7ffeed05fadb2ff4, .fork 48 18 24),
    (0x40000, .force 17 49 (.force 25 29 (.fork 24 27 48))),
    (0x1000000, .force 16 31 (.force 17 49 (.fork 18 19 48))),
    (0x1000000000000, .force 7 11 (.force 16 31 (.force 17 49 (.force 19 18 (.force 25 29 (.force 28 22 (.fork 24 20 27)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120420900a_800002e800004001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120420900a_800012e000004001,
     True.intro⟩

public theorem win_20420900a_8000126000004001 : Winning 26 0x20420900a 0x8000126000004001 :=
  nodePacked 35 2 false
    [(0x7ff0ed05fbd02ff4, .force 51 19 (.force 49 17 (.fork 48 18 50))),
    (0xc000000090000, .force 17 49 (.force 25 29 (.force 24 27 (.fork 48 18 36)))),
    (0x2000000020000, .force 7 11 (.force 6 9 (.force 18 48 (.force 22 30 (.force 23 20 (.force 39 55 (.fork 51 19 27))))))),
    (0x1000000040000, .force 17 49 (.force 25 29 (.force 27 24 (.fork 51 19 39))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502409005_100084e000002008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502409005_1000847000002008,
     True.intro⟩

public theorem win_204209108_222000000870 : Winning 26 0x204209108 0x222000000870 :=
  nodePacked 7 0 false
    [(0x8420d400800b0401, .force 48 18 (.force 24 36 (.force 25 27 (.force 38 51 (.fork 14 13 50))))),
    (0x7bde09dd7bd06206, .force 31 16 (.force 48 18 (.force 63 47 (.force 42 0 (.fork 58 10 53))))),
    (0x1000000040000, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204401109_1222040008010 : Winning 26 0x204401109 0x1222040008010 :=
  nodePacked 60 1 false
    [(0xc0000d0000b00006, .force 28 44 (.force 6 9 (.force 25 19 (.fork 38 51 54)))),
    (0x2ffed0ddbb0f6ee0, .force 20 40 (.force 2 1 (.force 21 23 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204401809_1222040008100 : Winning 26 0x204401809 0x1222040008100 :=
  nodePacked 60 1 false
    [(0xc1000d0001b00006, .force 28 44 (.force 6 9 (.force 25 19 (.fork 38 51 54)))),
    (0x2efed0ddba0f66f0, .force 20 40 (.force 2 1 (.force 21 23 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20443000c_b000d00000001 : Winning 26 0x20443000c 0xb000d00000001 :=
  nodePacked 50 1 false
    [(0xfff0fff0bbb0fff2, .fork 18 19 30),
    (0x400c0000, .force 38 14 (.force 54 6 (.fork 62 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620084_100000205000b : Winning 26 0x204620084 0x100000205000b :=
  nodePacked 32 4 false
    [(0xbfee7bdcf998ff70, .force 42 62 (.fork 37 47 52)),
    (0x4000842000000000, .force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.fork 14 10 50))))),
    (0x10000000000000, .force 23 20 (.force 35 34 (.force 39 55 (.force 42 62 (.fork 47 37 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c0002a_2022022000200800 : Winning 26 0x204c0002a 0x2022022000200800 :=
  nodePacked 57 0 false
    [(0xdddcfdddb91bd7d5, .fork 18 30 48),
    (0x1000040040000, .force 63 43 (.force 2 0 (.force 42 62 (.force 58 10 (.force 59 56 (.force 51 55 (.force 19 35 (.fork 25 8 28)))))))),
    (0x2000000, .force 13 9 (.fork 18 30 48))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6051021040_864d2000,
     True.intro⟩

public theorem win_204c0002a_8021022000200800 : Winning 26 0x204c0002a 0x8021022000200800 :=
  nodePacked 58 0 false
    [(0x1, .force 42 10 (.force 30 18 (.force 62 2 (.force 50 54 (.fork 14 38 46))))),
    (0x4, .force 18 30 (.force 17 49 (.force 19 16 (.force 25 28 (.fork 27 24 31))))),
    (0x7bdef9ddfb1f73d0, .force 0 2 (.fork 10 15 42)),
    (0x40000008400, .force 0 2 (.force 18 30 (.force 17 49 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c8000a_2000022000240820 : Winning 26 0x204c8000a 0x2000022000240820 :=
  nodePacked 53 0 false
    [(0xdfdffddd6013f7d5, .force 27 31 (.fork 25 24 28)),
    (0x9b000000, .force 51 35 (.force 0 2 (.fork 17 34 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c8000a_2020022000240800 : Winning 26 0x204c8000a 0x2020022000240800 :=
  nodePacked 5 0 false
    [(0xdfddfddd6011f7d5, .force 49 17 (.force 25 28 (.fork 27 24 31))),
    (0x9b020000, .force 2 0 (.force 42 62 (.force 10 58 (.force 6 14 (.fork 9 12 13)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c8002a_2022022000240800,
     True.intro⟩

public theorem win_204c80028_20022000240802 : Winning 26 0x204c80028 0x20022000240802 :=
  nodePacked 61 0 false
    [(0xdfdffddd6013f7d5, .force 27 31 (.fork 25 24 28)),
    (0x13000000, .force 51 35 (.force 27 31 (.force 39 15 (.force 55 7 (.fork 63 43 59))))),
    (0x88000000, .force 25 28 (.force 51 35 (.force 38 12 (.force 54 6 (.force 60 57 (.fork 63 43 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c80028_2020022000240800 : Winning 26 0x204c80028 0x2020022000240800 :=
  nodePacked 1 0 false
    [(0xdfddfddd6011f7d5, .force 49 17 (.force 25 28 (.fork 27 24 31))),
    (0x9b020000, .force 2 0 (.force 42 62 (.force 10 58 (.force 6 14 (.fork 9 12 13)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c8002a_2022022000240800,
     True.intro⟩

public theorem win_205400441_100140004100c : Winning 26 0x205400441 0x100140004100c :=
  nodePacked 50 1 false
    [(0xffbaffa9fabbabb2, .fork 38 14 54),
    (0x40004000004000, .force 42 58 (.force 25 27 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205400441_500100004100c : Winning 26 0x205400441 0x500100004100c :=
  nodePacked 34 1 false
    [(0xbbb0bba9fabbebb2, .force 38 54 (.fork 42 46 58)),
    (0x4442444000000000, .force 51 17 (.force 15 5 (.fork 27 25 39)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205520041_90000000d1208,
     True.intro⟩

public theorem win_205500201_1000000071048 : Winning 26 0x205500201 0x1000000071048 :=
  nodePacked 19 1 false
    [(0xfffefffde0a0edb6, .fork 25 27 28),
    (0xa000000, .force 21 23 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 42 43 63))))),
    (0x10000000, .force 23 21 (.fork 27 25 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_205500201_10000000d1048 : Winning 26 0x205500201 0x10000000d1048 :=
  nodePacked 17 1 false
    [(0xfff6fff55000edb6, .force 25 27 (.fork 21 23 29)),
    (0x8a0a00000, .force 51 34 (.force 60 40 (.force 57 54 (.fork 25 27 41)))),
    (0xa000000, .force 1 49 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 21 23 61)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205520201_90000000d1048,
     True.intro⟩

public theorem win_205520001_10000000d1048 : Winning 26 0x205520001 0x10000000d1048 :=
  nodePacked 9 1 false
    [(0xfff6fff55000edb6, .force 25 27 (.fork 21 23 29)),
    (0x8a0a00000, .force 51 34 (.force 60 40 (.force 57 54 (.fork 25 27 41)))),
    (0xa000000, .force 1 49 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 21 23 61)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205520201_90000000d1048,
     True.intro⟩

public theorem win_205520001_10000000d1208 : Winning 26 0x205520001 0x10000000d1208 :=
  nodePacked 6 1 false
    [(0xfff6fff55000edb6, .force 25 27 (.fork 21 23 29)),
    (0x8aaa00000, .force 51 34 (.force 60 40 (.fork 54 38 57)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205520041_90000000d1208,
     True.intro⟩

public theorem win_205520001_90000000d1008 : Winning 26 0x205520001 0x90000000d1008 :=
  nodePacked 35 1 false
    [(0xfff0ff7550006db6, .force 25 27 (.fork 21 23 29)),
    (0x4008000008000, .force 49 1 (.force 21 23 (.fork 25 27 29))),
    (0xa8a00000, .force 32 34 (.force 40 60 (.force 56 8 (.force 44 36 (.fork 41 11 38)))))]
    [6, 9, 25, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50aa40008_90000000b8021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50aa40008_90000000b8401,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50aa40008_90000040b8001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50aa40008_d0000000b8001,
     True.intro⟩

public theorem win_205580001_1000000071048 : Winning 26 0x205580001 0x1000000071048 :=
  nodePacked 9 1 false
    [(0xfffefffde0a0edb6, .fork 25 27 28),
    (0xa000000, .force 21 23 (.force 40 60 (.force 56 8 (.force 41 11 (.fork 42 43 63))))),
    (0x10000000, .force 23 21 (.fork 27 25 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_205580001_1000000071208 : Winning 26 0x205580001 0x1000000071208 :=
  nodePacked 6 1 false
    [(0xfffefffde0a0edb6, .fork 25 27 28),
    (0x1a000000, .force 21 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001029_1222040008100 : Winning 26 0x206001029 0x1222040008100 :=
  nodePacked 60 1 false
    [(0x2246, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001029_1222040008200 : Winning 26 0x206001029 0x1222040008200 :=
  nodePacked 60 1 false
    [(0xa004400020006, .force 8 4 (.force 40 20 (.fork 24 27 56))),
    (0xeff4dd99b9fd6dd0, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001029_1001222000008100 : Winning 26 0x206001029 0x1001222000008100 :=
  nodePacked 30 1 false
    [(0x2246, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0xeeeeddddb9ff4c90, .force 1 2 (.fork 9 6 13))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001029_1011222000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001029_1101222000008100,
     True.intro⟩

public theorem win_206001029_1001222000008200 : Winning 26 0x206001029 0x1001222000008200 :=
  nodePacked 30 1 false
    [(0xeee6dd00b9f56dd6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x800dd000a0000, .force 8 4 (.force 22 18 (.force 42 59 (.fork 2 1 62))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001029_1011222000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001029_1101222000008200,
     True.intro⟩

public theorem win_206001409_1222040008200 : Winning 26 0x206001409 0x1222040008200 :=
  nodePacked 60 1 false
    [(0xe3fed9ddb9ff68e6, .force 8 4 (.fork 42 58 59)),
    (0xc00040000000110, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001409_1001222000008200 : Winning 26 0x206001409 0x1001222000008200 :=
  nodePacked 30 1 false
    [(0xe2eed9ddb9ff68e6, .force 8 4 (.fork 42 58 59)),
    (0xc00040000000110, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001409_1011222000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001409_1101222000008200,
     True.intro⟩

public theorem win_206001809_1222040008200 : Winning 26 0x206001809 0x1222040008200 :=
  nodePacked 60 1 false
    [(0xe7fed1ddb0ff64e6, .force 8 4 (.force 27 24 (.fork 59 42 43))),
    (0x8000c0009000110, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001809_1001222000008200 : Winning 26 0x206001809 0x1001222000008200 :=
  nodePacked 30 1 false
    [(0xeee6dd95a9b365f6, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0x80048104c0000, .force 8 4 (.force 27 24 (.fork 59 42 43)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001809_1011222000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001809_1101222000008200,
     True.intro⟩

public theorem win_206003009_1222040008100 : Winning 26 0x206003009 0x1222040008100 :=
  nodePacked 60 1 false
    [(0x266, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0xeffeddddb9ff4c90, .force 9 6 (.fork 1 2 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_206003009_1001222000008100 : Winning 26 0x206003009 0x1001222000008100 :=
  nodePacked 30 1 false
    [(0x266, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0xeeeeddddb9ff4c90, .force 1 2 (.fork 9 5 6))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003009_1011222000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003009_1101222000008100,
     True.intro⟩

public theorem win_206003102_2000222020200020 : Winning 26 0x206003102 0x2000222020200020 :=
  nodePacked 53 0 false
    [(0xdfd3dd9dd9df0edd, .force 38 51 (.fork 14 15 50)),
    (0xc00400000c000, .force 42 59 (.force 10 58 (.force 9 11 (.force 3 6 (.fork 0 2 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008089_222000001e00 : Winning 26 0x206008089 0x222000001e00 :=
  nodePacked 8 1 false
    [(0x77fe59dc79da6076, .force 48 18 (.force 16 32 (.force 21 31 (.fork 42 59 63)))),
    (0x8800840180250000, .force 27 24 (.force 51 39 (.force 17 34 (.fork 1 2 49)))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 42 59 (.fork 21 29 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008109_1044400000e00 : Winning 26 0x206008109 0x1044400000e00 :=
  nodePacked 46 1 false
    [(0x8280b100227056, .force 24 27 (.force 40 56 (.force 60 20 (.force 30 45 (.fork 22 18 41))))),
    (0xff7c3b08f9dd00a0, .force 12 4 (.force 13 14 (.force 49 37 (.fork 1 2 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008109_1444000000e00 : Winning 26 0x206008109 0x1444000000e00 :=
  nodePacked 34 1 false
    [(0xfff6bbb0f9f570f6, .force 51 17 (.fork 35 19 32)),
    (0x80009000a0000, .force 24 27 (.force 40 56 (.force 60 20 (.force 30 45 (.fork 22 18 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008209_1044400000d00 : Winning 26 0x206008209 0x1044400000d00 :=
  nodePacked 46 1 false
    [(0x4004000000047066, .force 41 57 (.force 45 37 (.fork 60 22 30))),
    (0xbffabbb9f9bb0090, .force 1 2 (.force 13 5 (.fork 12 6 14))),
    (0x400000, .force 41 57 (.force 37 45 (.force 49 13 (.fork 1 2 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008209_1444000000d00 : Winning 26 0x206008209 0x1444000000d00 :=
  nodePacked 34 1 false
    [(0xfff6bb39f0fd70f6, .force 51 17 (.fork 27 24 39)),
    (0x8008009020000, .force 1 2 (.force 13 5 (.fork 12 6 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600900a_222020002801 : Winning 26 0x20600900a 0x222020002801 :=
  nodePacked 61 2 false
    [(0xdff7dd1dd0ff47f4, .force 27 24 (.fork 51 38 39)),
    (0x9000000, .force 48 18 (.force 49 17 (.fork 51 38 50))),
    (0x800c000000000, .force 48 18 (.fork 24 27 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600900a_2000222000002801 : Winning 26 0x20600900a 0x2000222000002801 :=
  nodePacked 29 2 false
    [(0xdffdddddd9dd47f4, .fork 17 21 49),
    (0x2000000220000, .force 27 24 (.fork 51 38 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600a220_2000222020000042 : Winning 26 0x20600a220 0x2000222020000042 :=
  nodePacked 21 0 false
    [(0xdff7dd0dd0df0d9d, .force 27 24 (.force 51 39 (.fork 12 14 38))),
    (0x800d009005000, .force 10 0 (.force 8 11 (.fork 42 58 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600c009_8062100002200 : Winning 26 0x20600c009 0x8062100002200 :=
  nodePacked 47 1 false
    [(0x6, .force 5 10 (.force 11 7 (.force 27 24 (.force 43 59 (.fork 63 23 31))))),
    (0xfff22000f9fb1dd0, .force 50 38 (.force 18 48 (.fork 2 1 34))),
    (0x550dc00040020, .force 1 2 (.force 31 63 (.force 21 16 (.fork 17 29 49))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5400689000_800800402008b,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5400689000_800800402008d,
     True.intro⟩

public theorem win_20600c009_8072000002200 : Winning 26 0x20600c009 0x8072000002200 :=
  nodePacked 43 1 false
    [(0xf6f770dcf0ff1056, .force 5 10 (.force 27 24 (.fork 11 7 59))),
    (0x900000009000da0, .force 1 2 (.force 48 18 (.force 17 49 (.force 21 29 (.fork 16 31 32)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5000689004_800800402008b,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5000689004_800840400008b,
     True.intro⟩

public theorem win_20600c009_80e2000002200 : Winning 26 0x20600c009 0x80e2000002200 :=
  nodePacked 40 1 false
    [(0x7001200060540006, .force 5 10 (.force 24 27 (.force 8 56 (.force 4 12 (.fork 7 6 11))))),
    (0x8ff650dc99ab1df0, .force 1 2 (.force 60 20 (.force 30 45 (.fork 18 22 48))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404409801_10004461000000c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404409801_1000c460000000c0,
     True.intro⟩

public theorem win_20600c009_8862000002200 : Winning 26 0x20600c009 0x8862000002200 :=
  nodePacked 32 1 false
    [(0xfff670dcf9fa10d6, .force 5 10 (.fork 48 16 18)),
    (0x40d20, .force 1 2 (.force 16 48 (.force 21 31 (.fork 17 29 49)))),
    (0x1000000010000, .force 2 1 (.force 5 10 (.force 34 35 (.fork 50 18 38))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600c009_8872000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600c009_88e2000002200,
     True.intro⟩

public theorem win_20600c404_4404222000000040 : Winning 26 0x20600c404 0x4404222000000040 :=
  nodePacked 54 0 false
    [(0xbbb3dd0df0ff0bbb, .force 27 24 (.force 51 39 (.fork 12 13 38))),
    (0x3000, .force 27 24 (.force 51 39 (.force 0 5 (.force 17 34 (.fork 1 3 49))))),
    (0x9009000000, .force 0 5 (.force 1 3 (.force 17 49 (.force 51 34 (.fork 12 13 38))))),
    (0x8004000000000, .force 0 5 (.force 3 1 (.force 24 27 (.force 48 18 (.fork 12 13 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011102_80100040004000d : Winning 26 0x206011102 0x80100040004000d :=
  nodePacked 50 4 false
    [(0xf7f8fff959d8eef0, .force 17 49 (.fork 21 29 31)),
    (0x20000a0220000, .force 51 38 (.force 24 27 (.force 56 40 (.force 28 20 (.force 60 44 (.force 57 54 (.fork 41 9 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011102_80500000004000d : Winning 26 0x206011102 0x80500000004000d :=
  nodePacked 34 4 false
    [(0xd7f8ddd979d8cef0, .force 49 17 (.force 21 31 (.force 37 13 (.fork 41 45 61)))),
    (0x2000222080222000, .force 24 27 (.force 28 20 (.force 32 35 (.force 40 56 (.fork 44 36 60))))),
    (0x2000000000000, .force 51 38 (.force 21 31 (.force 41 61 (.force 11 56 (.fork 9 10 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011104_80100000104000b : Winning 26 0x206011104 0x80100000104000b :=
  nodePacked 41 4 false
    [(0xf0fefdfdf8fae0f0, .force 9 57 (.fork 11 10 56)),
    (0x700000000000e00, .force 38 51 (.force 35 44 (.force 34 32 (.force 46 42 (.force 21 31 (.fork 29 17 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011104_80100000804000b : Winning 26 0x206011104 0x80100000804000b :=
  nodePacked 11 4 false
    [(0xf4fefdfdf1fa60d0, .force 9 10 (.fork 41 56 57)),
    (0x620, .force 21 31 (.force 38 51 (.force 41 56 (.force 35 44 (.force 29 17 (.force 34 32 (.fork 46 42 63))))))),
    (0x300020000008000, .force 10 9 (.force 14 6 (.fork 38 50 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011900_80100000804000b : Winning 26 0x206011900 0x80100000804000b :=
  nodePacked 2 4 false
    [(0xf4fefdfdf1fa60d0, .force 9 10 (.fork 41 56 57)),
    (0x620, .force 21 31 (.force 38 51 (.force 41 56 (.force 35 44 (.force 29 17 (.force 34 32 (.fork 46 42 63))))))),
    (0x300020000008000, .force 10 9 (.force 14 6 (.fork 38 50 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011900_80100000804000d : Winning 26 0x206011900 0x80100000804000d :=
  nodePacked 1 4 false
    [(0xf7f0fff951d8e6f0, .force 17 49 (.fork 21 29 31)),
    (0xa0000a0220000, .force 41 56 (.fork 9 10 57))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206011902_80100040804000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206011902_80500000804000d,
     True.intro⟩

public theorem win_206091002_100040104000d : Winning 26 0x206091002 0x100040104000d :=
  nodePacked 50 4 false
    [(0xfff2ffb9f8f0aff0, .fork 38 14 51),
    (0x8004000004000, .force 17 49 (.fork 21 29 31)),
    (0x20000, .force 51 38 (.force 28 22 (.force 21 31 (.force 41 61 (.force 57 9 (.fork 60 44 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206091002_500000104000d : Winning 26 0x206091002 0x500000104000d :=
  nodePacked 34 4 false
    [(0xfff0fff958d0eff0, .force 21 31 (.fork 17 29 49)),
    (0x2000000020000, .force 51 38 (.force 21 31 (.force 28 22 (.force 32 35 (.force 41 61 (.force 57 9 (.fork 60 44 54))))))),
    (0x80000a0200000, .force 49 17 (.force 13 37 (.force 35 32 (.force 28 22 (.force 44 60 (.force 41 38 (.fork 9 5 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206098004_200040802000b : Winning 26 0x206098004 0x200040802000b :=
  nodePacked 51 4 false
    [(0xeff4ddd9a1b07ff0, .force 37 48 (.force 22 28 (.force 30 18 (.fork 45 41 60)))),
    (0x1001222040040000, .force 38 12 (.force 14 50 (.force 6 10 (.fork 22 28 54)))),
    (0x10400000, .force 31 21 (.force 63 47 (.force 59 55 (.force 42 8 (.force 48 37 (.fork 58 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206098004_a00000802000b : Winning 26 0x206098004 0xa00000802000b :=
  nodePacked 34 4 false
    [(0xfff0fff9a1b07ff0, .force 22 28 (.fork 18 30 50)),
    (0x4000000040000, .force 48 37 (.force 22 28 (.force 31 21 (.force 35 32 (.force 42 62 (.force 58 10 (.fork 63 47 53))))))),
    (0x1000050400000, .force 50 18 (.force 14 38 (.force 32 35 (.force 31 21 (.force 47 63 (.force 42 37 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620000b_7022000008004 : Winning 26 0x20620000b 0x7022000008004 :=
  nodePacked 51 4 false
    [(0xfff0fdd0f9d57ff0, .force 34 17 (.fork 35 19 32)),
    (0x9000a0000, .force 38 12 (.force 55 4 (.fork 63 42 59)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_200060b201_100002000200440e,
     True.intro⟩

public theorem win_20620000b_9022008008004 : Winning 26 0x20620000b 0x9022008008004 :=
  nodePacked 39 4 false
    [(0xfff0fd5dd1dd7ff0, .fork 17 29 49)]
    [17, 29, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_140640000d_9044001041002,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_24022080d8_28004000421821),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_140640000d_d044001001002,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_24022080d8_8004000421921),
     True.intro⟩

end TicTacToe.Qubic
