module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20240000b_8020004240004 : Winning 27 0x20240000b 0x8020004240004 :=
  nodePacked 38 4 false
    [(0xecb1fd997990c590, .force 49 17 (.force 6 54 (.force 9 12 (.fork 13 5 37)))),
    (0x1240000000000060, .force 49 17 (.force 37 13 (.force 36 39 (.force 52 7 (.force 4 20 (.force 8 12 (.force 42 59 (.force 32 47 (.fork 34 35 46))))))))),
    (0x1200, .force 19 28 (.force 49 17 (.force 6 54 (.force 37 13 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))),
    (0x2000, .force 17 49 (.force 6 54 (.force 12 9 (.force 4 8 (.force 7 5 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 52 36 37))))))))),
    (0x20020000a0000, .force 6 54 (.force 9 12 (.force 5 13 (.force 7 4 (.fork 15 10 11)))))]
    [11, 16, 31, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24800208044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24000208054,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_80024000208044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24000208444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_2400020c044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_124000208044,
     True.intro⟩

public theorem win_20240000b_100020004240004 : Winning 27 0x20240000b 0x100020004240004 :=
  nodePacked 11 4 false
    [(0xfef1fdf16990f7f0, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0x2000000020000, .force 15 7 (.force 5 10 (.force 9 13 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))),
    (0x8000810080000, .force 7 15 (.force 37 52 (.fork 49 13 17)))]
    [16, 31, 34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240080b_100020004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240080b_100020084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240080b_100020404240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240080b_104020004240004,
     True.intro⟩

public theorem win_20240001a_80004004224000 : Winning 27 0x20240001a 0x80004004224000 :=
  nodePacked 50 0 false
    [(0x8009040400040005, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0x7f72fbb97998bfe0, .force 2 0 (.fork 18 34 48))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200041420a_4004084200030,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200041420a_84004084200020,
     True.intro⟩

public theorem win_20240001a_80004004230000 : Winning 27 0x20240001a 0x80004004230000 :=
  nodePacked 31 0 false
    [(0xed79dd9d39901dc5, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0x2200040082020, .force 18 48 (.force 0 2 (.force 12 8 (.force 9 6 (.fork 41 57 60))))),
    (0x2000048200, .force 19 28 (.force 0 2 (.force 8 12 (.force 23 27 (.force 42 59 (.force 43 63 (.force 51 35 (.fork 41 40 60)))))))),
    (0x1200020000000000, .force 0 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240001a_80004004234000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240001a_84004004230000,
     True.intro⟩

public theorem win_20240001a_80004084220000 : Winning 27 0x20240001a 0x80004084220000 :=
  nodePacked 16 0 false
    [(0x1000100040005, .force 41 60 (.force 9 57 (.force 5 13 (.fork 6 7 12)))),
    (0xff7affbc7998bfe0, .force 0 2 (.fork 48 18 32))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241001a_80004084224000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241001a_84004084220000,
     True.intro⟩

public theorem win_20240001a_84004004220000 : Winning 27 0x20240001a 0x84004004220000 :=
  nodePacked 14 0 false
    [(0x1004100c1105, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0xef7bedb96990aee0, .force 0 2 (.force 12 8 (.force 28 19 (.fork 60 41 44)))),
    (0x1000020000000000, .force 0 2 (.force 12 8 (.force 9 6 (.fork 13 5 15))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240401a_84004004230000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240401a_84004084220000,
     True.intro⟩

public theorem win_202400809_100020005040100 : Winning 27 0x202400809 0x100020005040100 :=
  nodePacked 40 1 false
    [(0x6, .force 28 19 (.force 60 20 (.force 12 44 (.force 38 51 (.fork 6 9 54))))),
    (0xefff8fdf80bf6f0, .force 2 1 (.force 42 62 (.force 21 63 (.fork 20 23 60)))),
    (0xf000040000b00000, .force 1 2 (.force 49 17 (.force 37 13 (.fork 7 15 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202400809_100030005040000 : Winning 27 0x202400809 0x100030005040000 :=
  nodePacked 8 1 false
    [(0x4e00000000000006, .force 12 4 (.fork 9 6 10)),
    (0xb0fff8fdf8bbf6f0, .force 42 59 (.fork 2 1 62))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202400909_100070005040000,
     True.intro⟩

public theorem win_202400809_700020004040000 : Winning 27 0x202400809 0x700020004040000 :=
  nodePacked 59 1 false
    [(0x4000010001000106, .force 19 28 (.force 51 35 (.force 43 27 (.fork 63 23 55)))),
    (0xb0fff8fdf8bbf6f0, .force 42 8 (.fork 2 1 62))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2080489400_6270020,
     True.intro⟩

public theorem win_202400809_b00020004040000 : Winning 27 0x202400809 0xb00020004040000 :=
  nodePacked 58 1 false
    [(0x6000400020006, .force 15 7 (.force 19 28 (.force 51 35 (.force 10 5 (.force 9 8 (.fork 12 6 38)))))),
    (0xf0f1edb1e9b1f7f0, .force 19 28 (.force 51 35 (.force 17 34 (.fork 1 2 49)))),
    (0x8104810080000, .force 7 15 (.force 1 2 (.force 37 52 (.fork 49 13 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202401201_1000044048008 : Winning 27 0x202401201 0x1000044048008 :=
  nodePacked 37 1 false
    [(0xeceeddddb9bb6d76, .force 7 52 (.fork 41 45 57)),
    (0x310020000000000, .force 49 13 (.force 17 1 (.fork 51 34 38))),
    (0x1000000000000000, .force 45 41 (.force 49 13 (.force 17 1 (.fork 51 34 38))))]
    [7, 45] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2003440009_b00d000001000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2003440009_900d008001000,
     True.intro⟩

public theorem win_202401201_1002044040008 : Winning 27 0x202401201 0x1002044040008 :=
  nodePacked 15 1 false
    [(0xfffeffddb9bb60c6, .force 8 4 (.fork 10 5 11)),
    (0xd30, .force 28 19 (.force 41 57 (.force 44 60 (.fork 38 35 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202401900_1011020000040008 : Winning 27 0x202401900 0x1011020000040008 :=
  nodePacked 56 0 false
    [(0x9200d108001, .force 10 9 (.force 42 59 (.force 2 62 (.force 6 14 (.fork 38 51 54))))),
    (0xe6eef0ddf0ab66f6, .force 24 40 (.force 27 26 (.fork 59 42 43))),
    (0x800040000000000, .force 0 4 (.force 19 28 (.force 51 38 (.force 10 9 (.force 15 5 (.force 27 39 (.fork 24 26 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202401900_1101020000040008 : Winning 27 0x202401900 0x1101020000040008 :=
  nodePacked 52 0 false
    [(0x11, .force 37 7 (.force 38 51 (.force 42 59 (.force 32 47 (.fork 34 35 46))))),
    (0x8088085100b10006, .force 0 4 (.force 10 9 (.force 15 5 (.force 13 14 (.fork 37 7 49))))),
    (0x6e66f5acfd0ae6e0, .force 4 0 (.force 20 36 (.force 21 23 (.fork 38 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240400a_4004004220010 : Winning 27 0x20240400a 0x4004004220010 :=
  nodePacked 55 0 false
    [(0xed31dd9d799c9d05, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0x22020000020a0, .force 41 60 (.force 9 57 (.force 6 12 (.fork 2 0 10)))),
    (0x248000000000240, .force 41 60 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 13 12 49))))),
    (0x1000020000000000, .force 19 28 (.force 2 0 (.force 6 10 (.force 42 62 (.force 12 9 (.force 15 13 (.force 59 8 (.force 11 7 (.fork 51 35 63)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_28c2008010_2080124020200000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_28c2008010_80124020200002,
     True.intro⟩

public theorem win_20240400a_4004004230000 : Winning 27 0x20240400a 0x4004004230000 :=
  nodePacked 31 0 false
    [(0xed31dd9d79909dc5, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0x1240220000002220, .force 18 48 (.force 28 19 (.force 30 29 (.force 62 46 (.fork 2 0 42))))),
    (0xa002000040000, .force 19 28 (.force 23 27 (.force 41 60 (.force 43 63 (.force 42 40 (.fork 2 0 62)))))),
    (0x80000, .force 18 48 (.force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_4004004230010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_84004004230000,
     True.intro⟩

public theorem win_20240400a_4004084220000 : Winning 27 0x20240400a 0x4004084220000 :=
  nodePacked 16 0 false
    [(0x1000500040005, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15)))),
    (0xff7affb87998bfe0, .force 0 2 (.fork 48 18 32))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241400a_4004084220010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241400a_84004084220000,
     True.intro⟩

public theorem win_20240400a_84004004220000 : Winning 27 0x20240400a 0x84004004220000 :=
  nodePacked 4 0 false
    [(0x1004100c1105, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0xef7bedb96990aee0, .force 0 2 (.force 12 8 (.force 28 19 (.fork 60 41 44)))),
    (0x1000020000000000, .force 0 2 (.force 12 8 (.force 9 6 (.fork 13 5 15))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240401a_84004004230000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240401a_84004084220000,
     True.intro⟩

public theorem win_202408028_222000080480 : Winning 27 0x202408028 0x222000080480 :=
  nodePacked 12 0 false
    [(0xffffddddfdb70911, .force 9 6 (.fork 13 1 14)),
    (0x6246, .force 18 48 (.force 26 30 (.force 27 24 (.fork 51 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408028_222020002080 : Winning 27 0x202408028 0x222020002080 :=
  nodePacked 61 0 false
    [(0xdffedddd00105f57, .force 19 28 (.force 18 48 (.force 16 17 (.force 26 30 (.force 31 21 (.fork 27 23 24)))))),
    (0x10000ddaf0000, .force 0 10 (.force 2 1 (.force 42 62 (.force 8 59 (.force 12 4 (.force 38 51 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408028_2000222000002080 : Winning 27 0x202408028 0x2000222000002080 :=
  nodePacked 29 0 false
    [(0xdffedddd09935f55, .force 18 48 (.force 28 19 (.fork 30 26 31))),
    (0x10000d40c0002, .force 21 17 (.force 0 10 (.force 23 20 (.fork 63 42 43))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222408028_2000222000202080,
     True.intro⟩

public theorem win_202408201_1001020000040028 : Winning 27 0x202408201 0x1001020000040028 :=
  nodePacked 21 1 false
    [(0x6eee69fd64026dd6, .force 19 28 (.force 23 20 (.force 31 27 (.fork 63 42 47)))),
    (0x100001011000, .force 23 20 (.force 63 42 (.force 31 47 (.fork 19 27 28)))),
    (0x8000840098980000, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202608201_1011020000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202608201_1101020000040028,
     True.intro⟩

public theorem win_202408201_1001020000040408 : Winning 27 0x202408201 0x1001020000040408 :=
  nodePacked 42 1 false
    [(0x802002000006176, .force 19 28 (.force 21 63 (.force 23 20 (.force 27 31 (.force 24 26 (.force 51 39 (.fork 17 29 34))))))),
    (0xe6ecf9ddfdb90880, .force 8 59 (.force 12 4 (.force 13 14 (.force 49 37 (.fork 1 5 17))))),
    (0x21000, .force 2 62 (.force 59 8 (.force 63 21 (.force 31 47 (.force 51 55 (.force 27 39 (.fork 19 23 28)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14004201408_b000040000100041,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14004201408_d000040000100041,
     True.intro⟩

public theorem win_202408201_1011020000040008 : Winning 27 0x202408201 0x1011020000040008 :=
  nodePacked 56 1 false
    [(0xe2eef0fdf0bb70d6, .force 10 5 (.force 8 11 (.force 24 40 (.force 26 27 (.fork 42 58 59))))),
    (0x100, .force 5 10 (.force 13 1 (.force 37 49 (.force 21 53 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0xc000d000d000800, .force 5 10 (.force 13 1 (.force 12 14 (.force 4 8 (.force 6 7 (.fork 38 51 54))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1004008202088_2002007008010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1004008202088_82002007008000,
     True.intro⟩

public theorem win_202408201_1101020000040008 : Winning 27 0x202408201 0x1101020000040008 :=
  nodePacked 52 1 false
    [(0x422, .force 37 7 (.force 13 49 (.force 12 14 (.force 4 8 (.force 36 20 (.fork 38 39 51)))))),
    (0xeeecfdddf9bb5154, .force 5 10 (.force 37 7 (.fork 13 1 49))),
    (0x2002000000080, .force 5 10 (.force 13 1 (.force 12 14 (.force 4 8 (.force 20 36 (.force 21 23 (.fork 38 51 55))))))),
    (0x2000, .force 5 10 (.force 37 7 (.force 21 53 (.force 23 20 (.force 63 42 (.force 31 47 (.fork 19 27 28)))))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1004001202088_200a00e008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_1004001202088_a00200e008000,
     True.intro⟩

public theorem win_202408801_1000044040028 : Winning 27 0x202408801 0x1000044040028 :=
  nodePacked 51 1 false
    [(0x26006400227006, .force 19 28 (.force 27 39 (.force 31 23 (.force 59 43 (.fork 63 47 55))))),
    (0xffd0ff99b99907d0, .force 17 34 (.force 49 1 (.force 13 37 (.fork 12 14 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408801_1000044040108 : Winning 27 0x202408801 0x1000044040108 :=
  nodePacked 51 1 false
    [(0x6006400027006, .force 27 39 (.force 19 28 (.force 31 23 (.force 59 43 (.fork 63 47 55))))),
    (0xfff0ff99b9b906f0, .force 17 34 (.force 49 1 (.force 13 37 (.fork 12 14 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408801_1000044040208 : Winning 27 0x202408801 0x1000044040208 :=
  nodePacked 12 1 false
    [(0xfbb6fbbdb9bb6006, .force 4 8 (.force 5 10 (.force 6 7 (.fork 38 51 54)))),
    (0x4400400000005f0, .force 13 14 (.force 49 37 (.force 17 1 (.fork 51 34 38)))),
    (0x8004000000000, .force 8 4 (.force 14 13 (.force 42 59 (.force 2 62 (.fork 10 5 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408801_1000044040408 : Winning 27 0x202408801 0x1000044040408 :=
  nodePacked 42 1 false
    [(0x77fe73fd211372f6, .force 63 21 (.force 31 47 (.force 19 28 (.force 27 23 (.fork 59 8 43))))),
    (0x800880000000100, .force 21 63 (.force 23 20 (.force 17 29 (.force 51 34 (.force 27 39 (.fork 19 28 31)))))),
    (0x8000000008880000, .force 2 62 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 1 (.fork 13 14 37))))))),
    (0x90200000, .force 59 8 (.force 27 43 (.force 51 39 (.force 34 17 (.fork 38 12 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408801_1000044042008 : Winning 27 0x202408801 0x1000044042008 :=
  nodePacked 51 1 false
    [(0x4004000005732, .force 19 28 (.force 27 39 (.force 31 23 (.force 59 43 (.fork 63 47 55))))),
    (0xfff2ffbdb9bb00c4, .force 10 5 (.force 12 38 (.fork 8 4 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20241000a_4084220010 : Winning 27 0x20241000a 0x4084220010 :=
  nodePacked 55 0 false
    [(0x1000100040005, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0xff7affbc7998bfe0, .force 0 2 (.fork 48 18 32))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208040021a_84004004210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208040021a_80004004214020,
     True.intro⟩

public theorem win_20241000a_4084224000 : Winning 27 0x20241000a 0x4084224000 :=
  nodePacked 50 0 false
    [(0x1000100040005, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0xff7affbc7998bfe0, .force 48 18 (.fork 0 2 32))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421a_84004004210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040421a_84004084200020,
     True.intro⟩

public theorem win_20241000a_4004084220000 : Winning 27 0x20241000a 0x4004084220000 :=
  nodePacked 14 0 false
    [(0x1000500040005, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15)))),
    (0xff7affb87998bfe0, .force 0 2 (.fork 48 18 32))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241400a_4004084220010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241400a_84004084220000,
     True.intro⟩

public theorem win_20241000a_80004084220000 : Winning 27 0x20241000a 0x80004084220000 :=
  nodePacked 4 0 false
    [(0x1000100040005, .force 41 60 (.force 9 57 (.force 5 13 (.fork 6 7 12)))),
    (0xff7affbc7998bfe0, .force 0 2 (.fork 48 18 32))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241001a_80004084224000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241001a_84004084220000,
     True.intro⟩

public theorem win_202410801_101222004000000 : Winning 27 0x202410801 0x101222004000000 :=
  nodePacked 15 1 false
    [(0xeee6ddd1e9b07776, .force 3 7 (.force 19 28 (.force 17 18 (.fork 51 34 35)))),
    (0x88, .force 19 28 (.force 10 5 (.force 8 9 (.force 42 59 (.force 17 18 (.fork 21 29 63)))))),
    (0x8000c100e0000, .force 10 5 (.force 8 9 (.force 42 59 (.force 2 62 (.fork 3 1 7)))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418801_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418801_1101222004000000,
     True.intro⟩

public theorem win_202411001_222014000800 : Winning 27 0x202411001 0x222014000800 :=
  nodePacked 56 1 false
    [(0xfefe58cce8bee6ee, .force 48 32 (.force 8 4 (.fork 24 36 40))),
    (0x850001000110, .force 51 38 (.force 34 17 (.fork 32 35 48))),
    (0x1100000000, .force 8 4 (.force 40 24 (.force 20 60 (.force 21 23 (.fork 42 59 63)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2001404019_400400e001080,
     True.intro⟩

public theorem win_202411001_1222014000000 : Winning 27 0x202411001 0x1222014000000 :=
  nodePacked 15 1 false
    [(0xfab6d99de9be600e, .force 4 8 (.force 5 10 (.force 6 7 (.fork 38 51 54)))),
    (0x4400000000007f0, .force 51 38 (.force 17 34 (.force 1 49 (.force 3 2 (.fork 19 18 35))))),
    (0x8044000000000, .force 10 5 (.force 14 13 (.force 6 2 (.force 9 3 (.fork 8 4 11)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419001_1222014000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419001_101222014000000,
     True.intro⟩

public theorem win_202411001_100222014000000 : Winning 27 0x202411001 0x100222014000000 :=
  nodePacked 11 1 false
    [(0xfef2cd00e9bc27fe, .force 51 38 (.force 34 17 (.fork 32 35 48))),
    (0xc10dc0002c000, .force 48 32 (.force 3 18 (.force 8 4 (.fork 9 6 10)))),
    (0x100000000, .force 8 4 (.force 9 10 (.force 6 3 (.fork 38 51 54))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202411801_101222014000000,
     True.intro⟩

public theorem win_202418001_1222004000800 : Winning 27 0x202418001 0x1222004000800 :=
  nodePacked 56 1 false
    [(0xe000c0004000e, .force 28 19 (.force 20 24 (.force 21 23 (.force 29 17 (.force 31 30 (.fork 63 42 47)))))),
    (0xfef0ddd1e9b077f0, .force 19 28 (.force 17 18 (.force 1 49 (.force 3 2 (.fork 51 34 35))))),
    (0x20000, .force 28 19 (.force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 42 59 (.fork 21 23 63)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1004008202088_82002007008000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1004008202088_2002007008010,
     True.intro⟩

public theorem win_202418001_1222004080000 : Winning 27 0x202418001 0x1222004080000 :=
  nodePacked 51 1 false
    [(0x4000000000a, .force 17 34 (.force 21 29 (.force 23 20 (.force 39 27 (.force 55 7 (.fork 38 4 12)))))),
    (0xc002000420220004, .force 5 10 (.force 12 38 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))),
    (0x3ef4d9d9d99477f0, .force 17 34 (.force 1 49 (.force 2 3 (.force 42 62 (.fork 21 29 63)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000404281008_8444002010100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000404281008_808444002010000,
     True.intro⟩

public theorem win_202418001_1222014000000 : Winning 27 0x202418001 0x1222014000000 :=
  nodePacked 12 1 false
    [(0xfab6d99de9be600e, .force 4 8 (.force 5 10 (.force 6 7 (.fork 38 51 54)))),
    (0x4400000000007f0, .force 51 38 (.force 17 34 (.force 1 49 (.force 3 2 (.fork 19 18 35))))),
    (0x8044000000000, .force 10 5 (.force 14 13 (.force 6 2 (.force 9 3 (.fork 8 4 11)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419001_1222014000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202419001_101222014000000,
     True.intro⟩

public theorem win_202418001_101222004000000 : Winning 27 0x202418001 0x101222004000000 :=
  nodePacked 11 1 false
    [(0xeee6ddd1e9b07776, .force 3 7 (.force 19 28 (.force 17 18 (.fork 51 34 35)))),
    (0x88, .force 19 28 (.force 10 5 (.force 8 9 (.force 42 59 (.force 17 18 (.fork 21 29 63)))))),
    (0x8000c100e0000, .force 10 5 (.force 8 9 (.force 42 59 (.force 2 62 (.fork 3 1 7)))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418801_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202418801_1101222004000000,
     True.intro⟩

public theorem win_202600028_222004000840 : Winning 27 0x202600028 0x222004000840 :=
  nodePacked 56 0 false
    [(0xdefedddd09905797, .force 17 29 (.force 19 28 (.fork 18 16 48))),
    (0x20000000e0072000, .force 23 20 (.force 63 43 (.force 42 0 (.force 59 8 (.force 51 55 (.fork 19 28 35)))))),
    (0x10088000, .force 48 18 (.force 17 29 (.force 1 49 (.force 0 2 (.force 34 51 (.fork 32 16 35))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2802301040_40124001400008,
     True.intro⟩

public theorem win_202600028_1222004000040 : Winning 27 0x202600028 0x1222004000040 :=
  nodePacked 15 0 false
    [(0x200e000020022487, .force 19 28 (.force 23 20 (.force 31 27 (.fork 63 43 47)))),
    (0xdff0ddddd99d5310, .force 11 7 (.force 17 29 (.force 1 49 (.fork 0 2 10))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202608028_1222004000840,
     True.intro⟩

public theorem win_202600028_100222004000040 : Winning 27 0x202600028 0x100222004000040 :=
  nodePacked 11 0 false
    [(0x200200002002a487, .force 48 18 (.force 19 28 (.force 23 20 (.force 43 63 (.fork 27 31 59))))),
    (0xdefdddddd99d5310, .force 15 7 (.force 17 29 (.force 1 49 (.fork 0 2 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600048_2222020002000 : Winning 27 0x202600048 0x2222020002000 :=
  nodePacked 61 0 false
    [(0xdfb5dd9ddd9fcdb7, .force 38 54 (.fork 12 9 51)),
    (0x48004000001200, .force 23 20 (.force 63 43 (.force 42 0 (.fork 62 2 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202610002_222020002001 : Winning 27 0x202610002 0x222020002001 :=
  nodePacked 61 2 false
    [(0xdfffddddcc06dffc, .force 20 23 (.fork 28 19 24)),
    (0x80000, .force 20 23 (.force 24 28 (.fork 26 27 31))),
    (0x11900000, .force 17 49 (.force 18 19 (.fork 26 30 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202610002_2000222020000001 : Winning 27 0x202610002 0x2000222020000001 :=
  nodePacked 13 2 false
    [(0xdfffddddcc06dffc, .force 20 23 (.fork 28 19 24)),
    (0x80000, .force 20 23 (.force 24 28 (.fork 26 27 31))),
    (0x11900000, .force 17 49 (.force 18 19 (.fork 26 30 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202610008_222014000800 : Winning 27 0x202610008 0x222014000800 :=
  nodePacked 56 0 false
    [(0xdefedddd099057f7, .force 17 29 (.fork 18 19 48)),
    (0x20000000e00aa000, .force 48 18 (.force 0 32 (.force 42 63 (.fork 2 1 62)))),
    (0x40000, .force 17 29 (.force 1 49 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2802201042_42124000400008,
     True.intro⟩

public theorem win_202610008_1222014000000 : Winning 27 0x202610008 0x1222014000000 :=
  nodePacked 15 0 false
    [(0x2106000460062007, .force 11 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))),
    (0xdef0ddd1099057f0, .force 17 29 (.force 1 49 (.force 0 2 (.force 19 18 (.fork 51 34 35))))),
    (0x8000880080000, .force 11 7 (.force 23 20 (.force 29 17 (.force 63 43 (.force 12 46 (.force 6 9 (.force 14 13 (.force 2 10 (.fork 0 1 42)))))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618008_1222014000800,
     True.intro⟩

public theorem win_202610008_100222014000000 : Winning 27 0x202610008 0x100222014000000 :=
  nodePacked 11 0 false
    [(0x7840520060007, .force 15 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))),
    (0xfef859d8c998f7f0, .force 48 18 (.force 0 32 (.force 1 2 (.fork 17 29 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202610800_100222004008000 : Winning 27 0x202610800 0x100222004008000 :=
  nodePacked 48 0 false
    [(0xeefedddda80677ff, .force 20 23 (.fork 28 19 24)),
    (0x11980000, .force 0 32 (.force 3 18 (.force 2 1 (.fork 42 62 63))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800601210_248124002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800601210_1208124002000000,
     True.intro⟩

public theorem win_202610800_100222004080000 : Winning 27 0x202610800 0x100222004080000 :=
  nodePacked 48 0 false
    [(0x8000040100040009, .force 17 29 (.force 20 23 (.force 24 28 (.force 49 1 (.force 51 50 (.fork 12 36 38)))))),
    (0x4000000000000006, .force 0 32 (.force 3 18 (.force 23 20 (.fork 63 42 43)))),
    (0x3efed9dcf992f7f0, .force 3 18 (.force 0 32 (.force 42 63 (.fork 2 1 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202610800_101222004000000 : Winning 27 0x202610800 0x101222004000000 :=
  nodePacked 15 0 false
    [(0xeeeedddde80677ff, .force 20 23 (.fork 28 19 24)),
    (0x11980000, .force 3 7 (.force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.force 8 9 (.fork 42 59 63)))))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618800_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618800_1101222004000000,
     True.intro⟩

public theorem win_202618000_1222004000800 : Winning 27 0x202618000 0x1222004000800 :=
  nodePacked 56 0 false
    [(0xfefedddde80677ff, .force 20 23 (.fork 28 19 24)),
    (0x80000, .force 20 23 (.force 17 29 (.force 24 28 (.force 8 40 (.force 42 59 (.force 0 63 (.force 12 4 (.fork 51 34 38)))))))),
    (0x1900000, .force 19 28 (.fork 17 18 29)),
    (0x10000000, .force 17 29 (.force 23 20 (.force 19 18 (.force 31 27 (.force 63 47 (.force 42 0 (.force 3 43 (.force 59 8 (.fork 51 35 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202618000_101222004000000 : Winning 27 0x202618000 0x101222004000000 :=
  nodePacked 11 0 false
    [(0xeeeedddde80677ff, .force 20 23 (.fork 28 19 24)),
    (0x11980000, .force 3 7 (.force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.force 8 9 (.fork 42 59 63)))))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618800_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202618800_1101222004000000,
     True.intro⟩

public theorem win_202620002_2022020010001 : Winning 27 0x202620002 0x2022020010001 :=
  nodePacked 48 2 false
    [(0x4004ad950880e6a4, .force 3 18 (.force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.force 60 57 (.force 52 56 (.fork 55 4 53)))))))),
    (0xbbb0500000100910, .force 18 3 (.force 26 30 (.force 24 27 (.force 12 36 (.force 38 51 (.force 54 6 (.force 50 14 (.force 62 58 (.fork 2 34 42))))))))),
    (0x40, .force 18 3 (.force 26 30 (.force 24 27 (.force 12 36 (.force 38 51 (.force 50 14 (.force 2 34 (.force 55 4 (.force 62 42 (.force 54 58 (.force 52 53 (.force 60 56 (.fork 28 19 44))))))))))))),
    (0x400000005000000, .force 3 18 (.force 19 28 (.force 20 23 (.force 51 35 (.force 38 12 (.force 4 55 (.force 52 36 (.force 54 6 (.fork 60 56 57))))))))),
    (0x8000800000000, .force 18 3 (.force 20 23 (.force 26 30 (.force 24 27 (.force 36 12 (.force 4 52 (.force 38 55 (.force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58)))))))))))]
    [3, 12, 18, 19, 28, 30, 31, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20020002002019,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_21020002002011,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20020002002051,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20020002002091,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_30020002002011,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_60020002002011,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_a0020002002011,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20020006002011,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20020042002011,
     True.intro⟩

public theorem win_202620002_2022020010004 : Winning 27 0x202620002 0x2022020010004 :=
  nodePacked 51 0 false
    [(0x1, .force 19 28 (.force 3 35 (.force 48 18 (.force 38 12 (.force 54 6 (.force 60 57 (.force 52 56 (.fork 55 4 53)))))))),
    (0x9d1180008, .force 38 12 (.force 55 4 (.force 63 59 (.fork 0 34 42)))),
    (0xfff5fdd00c84fff0, .force 19 28 (.force 35 3 (.fork 34 0 32))),
    (0x400000000, .force 19 28 (.force 3 35 (.force 38 12 (.force 6 54 (.force 55 4 (.force 63 59 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202620002_2022020080004 : Winning 27 0x202620002 0x2022020080004 :=
  nodePacked 51 0 false
    [(0x7775b999dd95eee8, .force 38 12 (.force 55 4 (.force 63 59 (.fork 0 34 42)))),
    (0x8880400000000110, .force 0 34 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12))))),
    (0x1000, .force 0 34 (.force 20 23 (.force 60 40 (.force 54 57 (.force 38 6 (.force 55 4 (.fork 63 42 59))))))),
    (0x400000000, .force 20 23 (.force 38 12 (.force 54 6 (.force 60 57 (.force 55 4 (.force 63 59 (.fork 0 40 42))))))),
    (0x4000000000, .force 0 34 (.force 20 23 (.force 40 60 (.force 42 63 (.force 8 59 (.force 24 56 (.force 16 28 (.fork 26 27 31)))))))),
    (0x40000000000, .force 20 23 (.force 38 12 (.force 54 6 (.force 60 57 (.force 55 4 (.force 63 59 (.fork 0 34 40)))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608222_20020002002085,
     True.intro⟩

public theorem win_202620002_2022020100004 : Winning 27 0x202620002 0x2022020100004 :=
  nodePacked 51 0 false
    [(0x500000001, .force 19 28 (.force 3 35 (.fork 18 16 48))),
    (0x8d1090008, .force 0 34 (.force 42 63 (.force 8 59 (.fork 12 4 38)))),
    (0xfff5fdd00c84fff0, .force 19 28 (.force 35 3 (.fork 34 0 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202620002_2022024000004 : Winning 27 0x202620002 0x2022024000004 :=
  nodePacked 48 0 false
    [(0xfefcfdddc990f7f1, .force 18 3 (.fork 19 16 28)),
    (0x40008, .force 20 23 (.force 28 19 (.force 24 16 (.force 12 36 (.force 60 44 (.force 40 0 (.fork 56 8 52))))))),
    (0x10090000, .force 3 18 (.force 23 20 (.force 63 43 (.force 53 58 (.force 42 0 (.force 59 8 (.force 55 51 (.force 54 52 (.fork 38 4 6)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20024802002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_20124002002004,
     True.intro⟩

public theorem win_202620002_2022030000004 : Winning 27 0x202620002 0x2022030000004 :=
  nodePacked 51 0 false
    [(0x77f1b9990d99eee8, .force 0 34 (.force 42 63 (.force 8 59 (.fork 12 4 38)))),
    (0x8804404000001110, .force 34 0 (.force 35 32 (.force 19 3 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))),
    (0x40000040000, .force 20 23 (.force 38 12 (.force 54 6 (.force 55 4 (.force 60 57 (.force 63 59 (.fork 0 34 40))))))),
    (0x400000000, .force 20 23 (.force 38 12 (.force 54 6 (.force 55 4 (.force 60 57 (.force 63 59 (.fork 0 40 42)))))))]
    [0, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608222_30020002002005,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608222_70020002002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608222_b0020002002004,
     True.intro⟩

public theorem win_202620002_20220a0000004 : Winning 27 0x202620002 0x20220a0000004 :=
  nodePacked 51 0 false
    [(0x1, .force 20 23 (.force 38 12 (.force 54 6 (.force 60 57 (.force 4 55 (.force 52 36 (.force 48 56 (.force 3 18 (.fork 19 28 35))))))))),
    (0x1800900090008, .force 38 12 (.force 55 4 (.force 63 59 (.fork 0 34 42)))),
    (0xfff479d00d94fff0, .force 34 0 (.force 35 32 (.fork 19 3 28))),
    (0x40000000, .force 28 19 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 0 34 42))))),
    (0x400000000, .force 20 23 (.force 38 12 (.force 54 6 (.force 60 57 (.force 55 4 (.force 63 59 (.fork 0 40 42))))))),
    (0x40000000000, .force 20 23 (.force 38 12 (.force 54 6 (.force 60 57 (.force 55 4 (.force 63 59 (.fork 0 34 40)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000608222_b0020002002004,
     True.intro⟩

public theorem win_202620002_1002022024000000 : Winning 27 0x202620002 0x1002022024000000 :=
  nodePacked 48 0 false
    [(0xeefcfdddc990f7f5, .force 18 3 (.fork 19 16 28)),
    (0x40008, .force 20 23 (.force 28 19 (.force 16 24 (.force 0 32 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))),
    (0x10090000, .force 23 20 (.force 3 18 (.force 63 43 (.fork 0 2 42))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_1020024802002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2000601222_1020124002002000,
     True.intro⟩

end TicTacToe.Qubic
