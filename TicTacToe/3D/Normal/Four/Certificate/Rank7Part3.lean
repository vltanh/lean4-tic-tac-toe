module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20a2508_d071 : Winning 26 0x20a2508 0xd071 :=
  nodePacked 7 1 false
    [(0xffedffdfedb50a06, .force 37 49 (.fork 22 28 52)),
    (0x12002010400000, .force 16 18 (.force 21 29 (.force 42 59 (.fork 26 31 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a2508_d0b1 : Winning 26 0x20a2508 0xd0b1 :=
  nodePacked 6 1 false
    [(0xedfffdffedb50006, .force 9 11 (.force 41 57 (.fork 22 28 60))),
    (0x1200020010400a00, .force 16 18 (.force 21 29 (.force 42 59 (.fork 26 31 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a2608_40d121 : Winning 26 0x20a2608 0x40d121 :=
  nodePacked 4 1 false
    [(0x33002204050082, .force 21 29 (.force 38 55 (.force 41 57 (.fork 35 44 51)))),
    (0xffccffddf9900844, .force 49 37 (.force 33 1 (.fork 18 16 48))),
    (0x200000, .force 51 35 (.force 18 16 (.force 48 33 (.fork 49 37 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4218_40b121 : Winning 26 0x20a4218 0x40b121 :=
  nodePacked 10 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0x4000084050000, .force 41 57 (.force 21 29 (.force 38 55 (.fork 35 44 51)))),
    (0xa080604020200000, .force 18 16 (.force 48 33 (.force 51 35 (.force 50 49 (.fork 2 6 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4218_40b501 : Winning 26 0x20a4218 0x40b501 :=
  nodePacked 5 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0xa004600084050000, .force 35 51 (.force 41 57 (.force 38 44 (.fork 21 29 55)))),
    (0x200000, .force 18 16 (.force 6 7 (.force 35 51 (.force 33 48 (.force 32 34 (.force 41 57 (.force 37 45 (.force 42 47 (.force 40 43 (.fork 44 36 38)))))))))),
    (0x20000000, .force 6 7 (.force 16 18 (.force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.fork 21 31 55))))))),
    (0x80004000000000, .force 18 16 (.force 21 29 (.force 37 53 (.force 41 57 (.fork 33 45 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4228_40b411 : Winning 26 0x20a4228 0x40b411 :=
  nodePacked 8 1 false
    [(0x5ddc9ddcdd9008c6, .force 18 16 (.force 21 29 (.force 37 53 (.force 41 57 (.fork 33 45 48))))),
    (0xa020602320250000, .force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.force 56 11 (.fork 24 27 40)))))),
    (0x200020000000000, .force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 18 16 (.force 33 48 (.fork 35 34 51))))))),
    (0x3000000000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 24 27 (.force 41 57 (.fork 56 11 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4228_40b501 : Winning 26 0x20a4228 0x40b501 :=
  nodePacked 4 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0xa004600084050000, .force 35 51 (.force 41 57 (.force 38 44 (.fork 21 29 55)))),
    (0x200000, .force 18 16 (.force 6 7 (.force 35 51 (.force 33 48 (.force 32 34 (.force 41 57 (.force 37 45 (.force 42 47 (.force 40 43 (.fork 44 36 38)))))))))),
    (0x20000000, .force 6 7 (.force 16 18 (.force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.fork 21 31 55))))))),
    (0x80004000000000, .force 18 16 (.force 21 29 (.force 37 53 (.force 41 57 (.fork 33 45 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4308_40b411 : Winning 26 0x20a4308 0x40b411 :=
  nodePacked 5 1 false
    [(0x5ddc9ddcdd9008c6, .force 18 16 (.force 21 29 (.force 37 53 (.force 41 57 (.fork 33 45 48))))),
    (0xa020602320250000, .force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.force 56 11 (.fork 24 27 40)))))),
    (0x200020000000000, .force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 18 16 (.force 33 48 (.fork 35 34 51))))))),
    (0x3000000000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 24 27 (.force 41 57 (.fork 56 11 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4308_20000000040b401 : Winning 26 0x20a4308 0x20000000040b401 :=
  nodePacked 5 1 false
    [(0xd0d0bbb0f9b008d2, .force 18 16 (.force 42 59 (.force 48 33 (.force 51 35 (.force 50 49 (.force 34 2 (.fork 38 26 46))))))),
    (0x4050004, .force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 35 51 (.force 33 34 (.force 41 45 (.force 61 1 (.force 44 38 (.fork 40 36 43)))))))))),
    (0x2127404700000000, .force 16 18 (.force 51 35 (.force 59 42 (.force 63 55 (.force 23 43 (.force 31 27 (.fork 21 26 29))))))),
    (0x800000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 27 24 (.force 38 50 (.force 55 4 (.force 59 42 (.force 43 11 (.fork 63 23 51))))))))),
    (0xc00040000000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 35 51 (.force 37 53 (.force 38 50 (.force 41 44 (.force 56 11 (.fork 24 27 40))))))))),
    (0x8000000000000, .force 18 16 (.force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 33 48 (.force 34 35 (.force 50 2 (.fork 38 26 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a440a_b231 : Winning 26 0x20a440a 0xb231 :=
  nodePacked 8 2 false
    [(0xfffcfffdfdf00804, .force 33 49 (.fork 18 16 48)),
    (0x3000200050080, .force 6 2 (.force 21 29 (.force 22 28 (.fork 41 60 61))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a450a_b271,
     True.intro⟩

public theorem win_20a440a_b321 : Winning 26 0x20a440a 0xb321 :=
  nodePacked 4 2 false
    [(0xfffcfffdfdf008c4, .force 33 49 (.fork 18 16 48)),
    (0x3000200050000, .force 21 29 (.force 22 28 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4608_b123 : Winning 26 0x20a4608 0xb123 :=
  nodePacked 4 2 false
    [(0xedfffdffedb508c4, .force 41 57 (.fork 22 28 60)),
    (0x1200020010400000, .force 16 18 (.force 21 29 (.force 38 55 (.fork 26 31 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4608_40b121 : Winning 26 0x20a4608 0x40b121 :=
  nodePacked 4 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0x4000084050000, .force 41 57 (.force 21 29 (.force 38 55 (.fork 35 44 51)))),
    (0xa080604020200000, .force 18 16 (.force 48 33 (.force 51 35 (.force 50 49 (.fork 2 6 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228d008_b002004002040 : Winning 26 0x228d008 0xb002004002040 :=
  nodePacked 50 0 false
    [(0x7ff077df60060fb7, .force 22 28 (.force 23 20 (.force 31 27 (.fork 63 43 47)))),
    (0x8000880009910000, .force 29 17 (.force 28 22 (.force 30 31 (.fork 60 44 45)))),
    (0x90400000, .force 17 29 (.force 18 16 (.force 2 34 (.force 0 1 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228d008_d002004002040 : Winning 26 0x228d008 0xd002004002040 :=
  nodePacked 49 0 false
    [(0x8000c804a8820001, .force 22 28 (.force 41 60 (.force 57 9 (.fork 61 1 53)))),
    (0x7ff037db51550fb6, .force 29 17 (.force 63 46 (.force 23 43 (.fork 31 27 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401429_42004008144 : Winning 26 0x2401429 0x42004008144 :=
  nodePacked 48 1 false
    [(0xfff67b96e9b76a92, .force 19 28 (.fork 51 35 38)),
    (0x8804800080000, .force 32 16 (.force 36 24 (.force 40 44 (.fork 60 20 41)))),
    (0x10000000, .force 32 16 (.force 33 18 (.force 34 35 (.fork 51 17 38))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082611008_8021000024888000,
     True.intro⟩

public theorem win_2401429_1040004008144 : Winning 26 0x2401429 0x1040004008144 :=
  nodePacked 37 1 false
    [(0xeffee9dfe9b76a92, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 21 53 (.force 17 29 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401489_800044400000160 : Winning 26 0x2401489 0x800044400000160 :=
  nodePacked 46 1 false
    [(0xe7ffa9bbedb7ea16, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 37 52 (.force 13 49 (.fork 15 11 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401489_800444000000160 : Winning 26 0x2401489 0x800444000000160 :=
  nodePacked 34 1 false
    [(0xe7ffa9bbedb7ea16, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 37 52 (.force 13 49 (.fork 15 11 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_240804b_1020001201204 : Winning 26 0x240804b 0x1020001201204 :=
  nodePacked 36 4 false
    [(0xdb0, .force 19 28 (.force 38 54 (.force 51 35 (.fork 39 27 37)))),
    (0xfffefdeffc9f6000, .force 5 10 (.fork 7 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_240804b_1021000201204 : Winning 26 0x240804b 0x1021000201204 :=
  nodePacked 24 4 false
    [(0xdb0, .force 19 28 (.force 51 35 (.fork 27 26 39))),
    (0xfffefdeffc9f6000, .force 5 10 (.fork 7 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408219_8024800001060 : Winning 26 0x2408219 0x8024800001060 :=
  nodePacked 44 1 false
    [(0x6, .force 7 11 (.force 37 52 (.force 26 48 (.force 24 27 (.force 30 18 (.force 60 45 (.force 20 40 (.fork 28 16 19)))))))),
    (0xc80, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 36 52 (.fork 40 32 60)))))),
    (0x6800040000200100, .force 1 2 (.force 7 11 (.force 37 52 (.force 49 13 (.force 33 17 (.fork 48 18 26)))))),
    (0x97f7e9b7fd9f6000, .force 2 1 (.force 11 7 (.force 8 10 (.fork 42 59 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2408219_8124000001060 : Winning 26 0x2408219 0x8124000001060 :=
  nodePacked 35 1 false
    [(0x406, .force 28 19 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.force 60 45 (.force 20 40 (.fork 24 16 27)))))))),
    (0x880, .force 28 19 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 16 24 (.force 48 32 (.fork 26 31 37)))))))),
    (0x7800040000200100, .force 28 19 (.force 1 2 (.force 7 11 (.force 37 52 (.force 49 13 (.force 33 17 (.fork 48 18 26))))))),
    (0x87f7e9b7ed9f6000, .force 2 1 (.force 11 7 (.force 8 10 (.fork 42 59 62))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104201489_1842080008060,
     True.intro⟩

public theorem win_2409029_2007000002480 : Winning 26 0x2409029 0x2007000002480 :=
  nodePacked 39 1 false
    [(0xfff5ff07e5b74b56, .force 19 28 (.fork 51 27 35)),
    (0x8000818080000, .force 41 60 (.fork 9 6 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2409029_200a000802480 : Winning 26 0x2409029 0x200a000802480 :=
  nodePacked 55 1 false
    [(0xff30ff1ffd3f4916, .force 38 51 (.fork 6 9 54)),
    (0x4d000000000240, .force 60 41 (.fork 28 19 44))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206688001_b008018020002,
     True.intro⟩

public theorem win_2409029_200e000002480 : Winning 26 0x2409029 0x200e000002480 :=
  nodePacked 36 1 false
    [(0xef7ded0fed374b56, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 8 4 (.force 42 59 (.fork 2 1 62)))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202409029_10222020002480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202409029_2010222000002480,
     True.intro⟩

public theorem win_2409029_b002000002480 : Winning 26 0x2409029 0xb002000002480 :=
  nodePacked 50 1 false
    [(0xeff0eddfedb74b56, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 8 4 (.force 42 59 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2409029_e002000002480 : Winning 26 0x2409029 0xe002000002480 :=
  nodePacked 48 1 false
    [(0xeff0eddfedb74b56, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 24 36 (.force 26 27 (.fork 18 30 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2409029_82002000802480 : Winning 26 0x2409029 0x82002000802480 :=
  nodePacked 39 1 false
    [(0xff75ff1ff53f4b56, .fork 51 27 38),
    (0x8004008000000, .force 41 60 (.fork 9 6 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2419801_101022214000000 : Winning 26 0x2419801 0x101022214000000 :=
  nodePacked 45 1 false
    [(0xeeeedddde9ba60c6, .force 8 4 (.fork 10 5 9)),
    (0x40530, .force 3 7 (.force 6 9 (.fork 38 51 54))),
    (0x10000000000200, .force 60 30 (.force 4 8 (.force 5 10 (.fork 7 3 6))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_214201089_1010222000418000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_214201089_1011222000410000,
     True.intro⟩

public theorem win_2419801_101222014000000 : Winning 26 0x2419801 0x101222014000000 :=
  nodePacked 33 1 false
    [(0xeeeedddde9be60ce, .force 8 4 (.fork 10 5 9)),
    (0x730, .force 3 7 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419801_111222014000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419801_1101222014000000,
     True.intro⟩

public theorem win_2419801_111022014000000 : Winning 26 0x2419801 0x111022014000000 :=
  nodePacked 60 1 false
    [(0xeecedddf099e60ce, .force 45 30 (.force 10 5 (.fork 8 4 9))),
    (0x200000e0200730, .force 3 7 (.force 51 38 (.force 17 34 (.fork 19 18 35))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002648201_1011220200000028,
     True.intro⟩

public theorem win_2419801_1101022014000000 : Winning 26 0x2419801 0x1101022014000000 :=
  nodePacked 52 1 false
    [(0xeeeedddde9be60ce, .force 8 4 (.fork 10 5 9)),
    (0x730, .force 3 7 (.force 51 38 (.force 17 34 (.fork 19 18 35))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246201028_1011222000008200,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246201028_1101222000008200,
     True.intro⟩

public theorem win_2420503_408060004001800 : Winning 26 0x2420503 0x408060004001800 :=
  nodePacked 56 2 false
    [(0x6af7b0ffd80de2fc, .force 21 29 (.force 20 23 (.fork 40 24 60))),
    (0x9000400021b00000, .force 49 33 (.force 5 15 (.fork 13 9 37))),
    (0x80000000000, .force 40 24 (.force 21 29 (.fork 20 23 60)))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2030a8101_b040800240008,
     True.intro⟩

public theorem win_2420503_408070004001000 : Winning 26 0x2420503 0x408070004001000 :=
  nodePacked 43 2 false
    [(0xfaf6f05ff1bd00dc, .force 5 15 (.fork 9 11 13)),
    (0x100a00800e220, .force 21 29 (.force 3 2 (.fork 23 20 63))),
    (0x100000000000000, .force 11 9 (.force 3 2 (.fork 15 5 7)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20a40a820_28222000201002,
     True.intro⟩

public theorem win_2420503_4080e0004001000 : Winning 26 0x2420503 0x4080e0004001000 :=
  nodePacked 40 2 false
    [(0x8aac, .force 56 24 (.force 21 29 (.fork 20 23 60))),
    (0xfbf7f0fff9bd6050, .force 11 9 (.force 3 2 (.fork 15 5 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2444209_4024004001804 : Winning 26 0x2444209 0x4024004001804 :=
  nodePacked 56 1 false
    [(0xfefacd90e9b0a5f2, .force 48 33 (.force 16 32 (.fork 19 17 28))),
    (0x10090000, .force 48 33 (.force 60 52 (.force 20 40 (.force 21 23 (.force 17 29 (.force 51 34 (.force 57 54 (.force 58 59 (.fork 63 42 53))))))))),
    (0x400020000, .force 28 19 (.force 48 33 (.force 60 52 (.force 20 40 (.fork 16 24 32))))),
    (0x1202300000000, .force 19 28 (.force 17 16 (.fork 51 34 35)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206818801_8401080008240008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206818801_8021080008240008,
     True.intro⟩

public theorem win_2444209_4024004081004 : Winning 26 0x2444209 0x4024004081004 :=
  nodePacked 11 1 false
    [(0xfffbedb7f9b32052, .force 10 8 (.fork 15 5 7)),
    (0x80a0, .force 8 10 (.force 42 59 (.force 48 33 (.force 16 32 (.force 21 63 (.force 20 23 (.force 24 28 (.fork 40 56 60)))))))),
    (0x500, .force 7 15 (.force 37 52 (.force 13 49 (.force 5 1 (.force 21 53 (.force 23 20 (.fork 63 42 43)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2444a09_4024804081004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2444a09_4124004081004,
     True.intro⟩

public theorem win_2444209_4024804001004 : Winning 26 0x2444209 0x4024804001004 :=
  nodePacked 44 1 false
    [(0xfefaedb4e9b0a5f2, .force 19 28 (.force 16 17 (.fork 48 32 33))),
    (0x100a0000, .force 48 33 (.force 32 16 (.force 40 36 (.force 20 60 (.force 21 23 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 13 1 49))))))))),
    (0x1000300000000, .force 19 28 (.force 17 16 (.force 21 29 (.force 63 42 (.fork 23 20 43)))))]
    [11, 16, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c208128_800842002002801,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c208128_800842002080801,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c208128_802842002000801,
     True.intro⟩

public theorem win_2444209_4044404001004 : Winning 26 0x2444209 0x4044404001004 :=
  nodePacked 46 1 false
    [(0xe9fbb9bbf9bba9f2, .fork 41 57 60),
    (0x200020000000000, .force 19 28 (.force 16 17 (.fork 48 32 33))),
    (0x1000000000000000, .force 41 57 (.force 33 48 (.force 37 45 (.force 49 13 (.force 17 1 (.fork 19 16 28))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_222409042_2000222000202028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_222409042_2020222000202008,
     True.intro⟩

public theorem win_2444209_4124004001004 : Winning 26 0x2444209 0x4124004001004 :=
  nodePacked 35 1 false
    [(0xeef3edb7e9b3a5f2, .fork 19 28 51),
    (0x80000, .force 33 48 (.force 34 32 (.force 17 51 (.force 49 1 (.force 21 29 (.force 23 20 (.fork 63 42 43))))))),
    (0x8000000000000, .force 48 33 (.force 16 32 (.fork 19 17 28))),
    (0x1000000000000000, .force 28 19 (.force 33 48 (.force 34 32 (.force 17 51 (.force 49 1 (.force 21 29 (.force 23 20 (.fork 63 42 43))))))))]
    [11, 28, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104222409_2842002008102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104222409_2842082008002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104222409_802842002008002,
     True.intro⟩

public theorem win_2444209_4404404001004 : Winning 26 0x2444209 0x4404404001004 :=
  nodePacked 42 1 false
    [(0x6dfbb9bbd9bbadf2, .fork 41 57 60),
    (0x1200020020000000, .force 63 21 (.force 8 59 (.force 11 10 (.force 7 15 (.force 37 52 (.force 32 47 (.fork 48 16 33)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002c08218_8100d000201080,
     True.intro⟩

public theorem win_2444209_104024004001004 : Winning 26 0x2444209 0x104024004001004 :=
  nodePacked 11 1 false
    [(0xfefbedb7f9bb2052, .force 15 7 (.fork 10 5 8)),
    (0x85a0, .force 19 28 (.force 16 17 (.fork 48 32 33)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2444a09_104024804001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2444a09_104124004001004,
     True.intro⟩

public theorem win_2481841_108020014000108 : Winning 26 0x2481841 0x108020014000108 :=
  nodePacked 42 1 false
    [(0x20404044e0010002, .force 2 62 (.force 14 10 (.force 13 15 (.force 37 49 (.force 7 52 (.force 5 4 (.fork 21 53 63))))))),
    (0x5eb7b8bb0896e6b4, .force 63 21 (.force 46 29 (.fork 38 34 54))),
    (0x200000, .force 2 62 (.force 14 10 (.force 13 15 (.force 37 49 (.force 47 32 (.force 38 54 (.force 46 34 (.force 45 44 (.fork 29 61 63))))))))),
    (0x8000000000000000, .force 2 62 (.force 14 10 (.force 13 15 (.force 38 54 (.force 37 49 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23)))))))))]
    [24, 40] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002489042_2008020030202008,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2002489042_2008220010202008,
     True.intro⟩

public theorem win_2600682_514d : Winning 26 0x2600682 0x514d :=
  nodePacked 4 5 false
    [(0xddfffdfffd9f0820, .fork 41 57 61),
    (0x2200020000008000, .force 13 5 (.fork 37 49 52))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2600692_714d,
     True.intro⟩

public theorem win_2600682_704d : Winning 26 0x2600682 0x704d :=
  nodePacked 15 4 false
    [(0x2200020000000010, .force 8 11 (.force 37 52 (.force 26 48 (.fork 42 58 59)))),
    (0xddfffdfffd9f0820, .fork 41 57 61)]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2608682_714d,
     True.intro⟩

public theorem win_2602188_9271 : Winning 26 0x2602188 0x9271 :=
  nodePacked 10 1 false
    [(0xffedffdffd9f4806, .fork 37 49 52),
    (0x12002000000000, .force 29 17 (.force 61 45 (.fork 41 1 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2602818_1745 : Winning 26 0x2602818 0x1745 :=
  nodePacked 14 1 false
    [(0x3008220420020022, .force 15 7 (.force 37 49 (.force 38 55 (.fork 26 48 50)))),
    (0xcff7ddfbdd9d0080, .force 29 17 (.force 61 45 (.fork 41 1 60)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2605882_874d,
     True.intro⟩

public theorem win_2602818_5741 : Winning 26 0x2602818 0x5741 :=
  nodePacked 2 1 false
    [(0xffedffdffd9f0002, .force 37 49 (.fork 7 15 52)),
    (0x20, .force 15 7 (.force 29 17 (.force 45 61 (.fork 60 30 41)))),
    (0x12002000000080, .force 29 17 (.force 61 45 (.fork 41 1 60)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260281c_d741,
     True.intro⟩

public theorem win_2602818_9741 : Winning 26 0x2602818 0x9741 :=
  nodePacked 5 1 false
    [(0xffddffdffd9f0082, .fork 37 49 53),
    (0x22002000000000, .force 29 17 (.force 61 45 (.fork 41 1 60)))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602838_9745,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602838_d741,
     True.intro⟩

public theorem win_2602850_170b : Winning 26 0x2602850 0x170b :=
  nodePacked 2 5 false
    [(0xff3fffbffd9f4080, .fork 38 54 55),
    (0xc0004000008000, .force 5 7 (.fork 37 49 53))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602854_172b,
     True.intro⟩

public theorem win_2602850_170d : Winning 26 0x2602850 0x170d :=
  nodePacked 1 5 false
    [(0xff3fffbffd9f4080, .fork 38 54 55),
    (0xc0004000008000, .force 5 7 (.fork 37 49 53))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602852_172d,
     True.intro⟩

public theorem win_2602850_1729 : Winning 26 0x2602850 0x1729 :=
  nodePacked 15 1 false
    [(0xff3fffbffd9f4080, .fork 38 54 55),
    (0xc0004000000000, .force 37 49 (.force 52 7 (.fork 20 23 36)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260a850_172b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260a850_172d,
     True.intro⟩

public theorem win_2609480_40006000002062 : Winning 26 0x2609480 0x40006000002062 :=
  nodePacked 9 0 false
    [(0xffbfff0ffd9f4015, .fork 11 3 8),
    (0x908, .force 19 28 (.force 23 20 (.force 27 31 (.fork 39 51 55))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609680_40007000002062,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609680_4000e000002062,
     True.intro⟩

public theorem win_2609480_40006000002260 : Winning 26 0x2609480 0x40006000002260 :=
  nodePacked 1 0 false
    [(0xcfbffd0ffd9f4115, .force 3 11 (.fork 41 60 61)),
    (0x3000020000000808, .force 28 19 (.force 29 17 (.force 31 30 (.fork 63 46 47))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609482_40007000002260,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609482_4000e000002260,
     True.intro⟩

public theorem win_2609480_40007000002060 : Winning 26 0x2609480 0x40007000002060 :=
  nodePacked 39 0 false
    [(0xff3fff0ffd0f491d, .fork 23 20 55),
    (0x80000000900000, .force 3 11 (.force 19 28 (.fork 51 27 35)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20620804a_20222000000b20,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20620804a_20222000000e20,
     True.intro⟩

public theorem win_2609480_4000e000002060 : Winning 26 0x2609480 0x4000e000002060 :=
  nodePacked 36 0 false
    [(0xefbfed0fed974115, .force 3 11 (.force 28 19 (.fork 60 41 44))),
    (0x1000120010080808, .force 20 23 (.force 4 52 (.force 0 8 (.force 29 17 (.fork 63 42 46)))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260a408_2002220000002b0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260a408_2002220000002e0,
     True.intro⟩

public theorem win_260a810_1729 : Winning 26 0x260a810 0x1729 :=
  nodePacked 6 1 false
    [(0xff3fffbffd9f4080, .fork 38 54 55),
    (0xc0004000000000, .force 37 49 (.force 52 7 (.fork 20 23 36)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260a850_172b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260a850_172d,
     True.intro⟩

public theorem win_2620809_100024024104000 : Winning 26 0x2620809 0x100024024104000 :=
  nodePacked 50 1 false
    [(0xc000040000000006, .force 19 28 (.fork 51 34 35)),
    (0x3efbe9b7d98db7f0, .force 2 1 (.fork 42 62 63))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202a0b001_8021080000044108,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202a0b001_8401080000044108,
     True.intro⟩

public theorem win_2620809_100024824100000 : Winning 26 0x2620809 0x100024824100000 :=
  nodePacked 44 1 false
    [(0xc000040000000006, .force 28 19 (.force 12 60 (.force 9 6 (.fork 8 4 10)))),
    (0x3efbe9b7d98db7f0, .force 2 1 (.fork 42 62 63))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104e0a008_2842002140100,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104e0a008_802842002140000,
     True.intro⟩

public theorem win_2620809_100124024100000 : Winning 26 0x2620809 0x100124024100000 :=
  nodePacked 35 1 false
    [(0xfef3edb3d985b7f6, .fork 51 19 34),
    (0x8000400080000, .force 2 1 (.fork 42 62 63))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104640109_800842042802000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104640109_802842042800000,
     True.intro⟩

public theorem win_2620809_104024024100000 : Winning 26 0x2620809 0x104024024100000 :=
  nodePacked 14 1 false
    [(0xc000040000000006, .force 19 28 (.fork 51 34 35)),
    (0x3efbe9b7d98db7f0, .force 2 1 (.fork 42 62 63))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2624809_104024824100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2624809_104124024100000,
     True.intro⟩

public theorem win_2a0d020_8000007004002008 : Winning 26 0x2a0d020 0x8000007004002008 :=
  nodePacked 39 0 false
    [(0x400040420020401, .force 27 51 (.force 19 31 (.fork 22 20 28))),
    (0x7bf7fb0bd15d0bd6, .force 0 10 (.force 51 27 (.fork 17 29 34))),
    (0x8000008000000, .force 0 10 (.force 4 8 (.fork 7 6 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a0d020_800000e004002008 : Winning 26 0x2a0d020 0x800000e004002008 :=
  nodePacked 36 0 false
    [(0x410040000000f11, .force 29 17 (.force 22 20 (.force 28 19 (.force 30 31 (.fork 60 44 45))))),
    (0x7beffb0ff90f00c6, .force 0 10 (.force 4 8 (.fork 20 22 52))),
    (0x100000, .force 0 10 (.force 8 4 (.force 24 48 (.force 17 29 (.force 40 56 (.force 44 32 (.force 42 59 (.force 41 43 (.force 60 28 (.force 57 9 (.fork 51 34 54))))))))))),
    (0x400000, .force 24 48 (.force 0 10 (.force 8 4 (.force 40 56 (.force 44 32 (.fork 60 20 28))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
