module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2182420000_1000000098021 : Winning 27 0x2182420000 0x1000000098021 :=
  nodePacked 10 1 false
    [(0xfbfe7bde08807bde, .force 29 21 (.force 42 47 (.force 30 28 (.fork 26 18 58)))),
    (0x35340000, .force 7 52 (.force 42 47 (.force 8 59 (.force 9 11 (.force 41 57 (.force 33 45 (.fork 49 1 13))))))),
    (0x400840040000000, .force 21 29 (.force 20 23 (.force 49 13 (.force 1 33 (.force 52 7 (.force 4 36 (.force 55 38 (.force 53 54 (.fork 61 41 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1000000098401 : Winning 27 0x2182420000 0x1000000098401 :=
  nodePacked 5 1 false
    [(0xffdeffde5d947bde, .fork 21 29 53),
    (0x200000, .force 13 49 (.force 7 52 (.force 9 1 (.force 41 57 (.force 6 4 (.fork 3 12 60)))))),
    (0x20000000, .force 7 52 (.force 4 6 (.force 21 53 (.force 23 20 (.fork 55 38 39))))),
    (0x20000000000000, .force 7 52 (.force 4 6 (.force 21 29 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_10000000d0009 : Winning 27 0x2182420000 0x10000000d0009 :=
  nodePacked 33 1 false
    [(0x2004, .force 1 49 (.force 21 29 (.fork 41 45 61))),
    (0xfff4ffd47db0dff0, .fork 49 1 13),
    (0xa000000000000, .force 35 34 (.force 41 45 (.force 38 44 (.force 39 36 (.fork 47 42 43)))))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2382420000_10000000d000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2382420000_10008000d0009,
     True.intro⟩

public theorem win_2182420000_1000000290021 : Winning 27 0x2182420000 0x1000000290021 :=
  nodePacked 15 1 false
    [(0x7ffe7bde7d947fde, .fork 47 42 63),
    (0x40000000000, .force 63 47 (.force 13 49 (.force 12 14 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))),
    (0x800000000000, .force 7 52 (.force 3 11 (.force 13 49 (.force 12 14 (.force 9 6 (.fork 41 57 60)))))),
    (0x8000000000000000, .force 42 47 (.force 7 52 (.force 3 11 (.force 13 49 (.force 12 14 (.force 6 9 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1000020090021 : Winning 27 0x2182420000 0x1000020090021 :=
  nodePacked 15 1 false
    [(0x7ffe7bde5db47fde, .fork 47 42 63),
    (0x8000840000000000, .force 7 52 (.force 3 11 (.force 13 49 (.force 12 14 (.force 6 9 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_10002000d0001 : Winning 27 0x2182420000 0x10002000d0001 :=
  nodePacked 3 1 false
    [(0x6eee7bdc7db07776, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x1110000000000880, .force 21 29 (.force 47 42 (.force 63 15 (.fork 23 20 43)))),
    (0x8000840000008000, .force 13 49 (.force 21 29 (.force 41 60 (.force 9 57 (.fork 1 5 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1008020090001 : Winning 27 0x2182420000 0x1008020090001 :=
  nodePacked 41 1 false
    [(0x2002200200002002, .force 9 57 (.force 3 60 (.force 42 47 (.force 8 59 (.force 11 10 (.fork 7 15 52)))))),
    (0xdffcdd5c5db4dffc, .force 33 45 (.fork 49 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1040000290001 : Winning 27 0x2182420000 0x1040000290001 :=
  nodePacked 63 1 false
    [(0x110020200000aaa, .force 13 49 (.force 15 47 (.force 12 14 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))),
    (0x6eec59dc7d945554, .force 15 47 (.force 7 52 (.force 3 11 (.force 49 13 (.force 33 1 (.fork 41 45 60)))))),
    (0x2200000002000, .force 7 52 (.force 15 47 (.force 3 11 (.force 23 43 (.force 39 55 (.force 38 36 (.fork 51 12 27))))))),
    (0x1000000000008000, .force 49 13 (.force 52 7 (.force 33 1 (.force 35 34 (.force 41 45 (.force 38 44 (.force 54 6 (.force 55 53 (.fork 51 12 59))))))))),
    (0x800000000000, .force 49 13 (.force 33 1 (.force 35 34 (.force 41 45 (.force 3 60 (.force 9 57 (.force 6 12 (.fork 38 44 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1040020090001 : Winning 27 0x2182420000 0x1040020090001 :=
  nodePacked 21 1 false
    [(0x220202020000a602, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0xdddcf9dc5d9459dc, .force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41)))),
    (0x20, .force 52 7 (.force 49 13 (.force 20 23 (.force 4 36 (.force 1 33 (.force 61 41 (.force 55 38 (.fork 53 54 57)))))))),
    (0x20000000000000, .force 20 23 (.force 49 13 (.force 33 1 (.force 35 34 (.force 52 7 (.force 36 4 (.force 44 40 (.fork 38 39 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1200020090001 : Winning 27 0x2182420000 0x1200020090001 :=
  nodePacked 61 1 false
    [(0x2000000202002, .force 47 42 (.force 63 15 (.force 60 62 (.force 3 41 (.force 43 23 (.force 39 35 (.force 38 36 (.force 54 6 (.fork 51 12 57))))))))),
    (0xdddcdddc5d945bdc, .force 49 13 (.force 53 57 (.force 21 5 (.fork 1 33 41)))),
    (0x220000000008420, .force 49 13 (.force 42 47 (.force 62 2 (.force 1 33 (.force 41 21 (.fork 60 3 63)))))),
    (0x20200000000, .force 49 13 (.force 53 57 (.force 52 7 (.force 55 54 (.force 21 5 (.force 20 23 (.fork 4 36 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_1400020090001 : Winning 27 0x2182420000 0x1400020090001 :=
  nodePacked 12 1 false
    [(0x3ff03bde1db40ffe, .force 13 49 (.force 15 14 (.fork 47 42 63))),
    (0x2000000002000, .force 42 47 (.force 51 38 (.force 52 7 (.force 59 8 (.force 55 63 (.force 62 2 (.force 54 53 (.force 58 50 (.fork 57 56 60))))))))),
    (0xc00484004000c000, .force 38 51 (.force 49 13 (.force 33 1 (.force 35 34 (.fork 41 44 45)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182421000_9400020090001,
     True.intro⟩

public theorem win_2182420000_1800020090001 : Winning 27 0x2182420000 0x1800020090001 :=
  nodePacked 38 1 false
    [(0x2002320e0000220e, .force 52 7 (.force 54 6 (.force 55 53 (.force 4 21 (.fork 36 20 39))))),
    (0xdffc4d905db4ddd0, .force 49 13 (.force 33 1 (.force 35 34 (.fork 41 44 45)))),
    (0x20, .force 36 39 (.force 44 40 (.force 35 41 (.force 33 34 (.fork 49 1 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_3000000290001 : Winning 27 0x2182420000 0x3000000290001 :=
  nodePacked 51 1 false
    [(0x55047b9e7d946316, .force 47 42 (.force 63 15 (.force 55 59 (.force 52 7 (.force 54 53 (.fork 38 6 12)))))),
    (0x8af0000000008ce8, .force 42 47 (.force 38 12 (.force 36 39 (.force 44 40 (.force 35 41 (.fork 34 33 46)))))),
    (0x1000, .force 47 42 (.force 63 15 (.force 55 59 (.force 7 52 (.force 39 23 (.force 35 43 (.force 33 34 (.force 41 45 (.fork 38 36 44))))))))),
    (0x4000000000, .force 52 7 (.force 42 47 (.force 59 8 (.force 55 63 (.force 62 2 (.force 54 53 (.force 58 50 (.fork 57 56 60)))))))),
    (0x800000000000, .force 52 7 (.force 38 12 (.force 54 6 (.force 60 57 (.force 36 39 (.force 44 40 (.fork 41 3 35))))))),
    (0x2000000000000000, .force 47 42 (.force 63 15 (.force 55 59 (.force 7 52 (.force 39 23 (.force 35 43 (.force 33 34 (.force 41 45 (.fork 38 12 36)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20814220001_800400209000a,
     True.intro⟩

public theorem win_2182420000_3000020090001 : Winning 27 0x2182420000 0x3000020090001 :=
  nodePacked 51 1 false
    [(0x66647b0e5d346b5e, .force 7 52 (.force 47 42 (.force 63 15 (.force 55 59 (.force 39 23 (.fork 38 12 36)))))),
    (0x9908400008084a0, .force 38 12 (.force 54 6 (.force 60 57 (.force 36 39 (.force 44 40 (.fork 41 3 35)))))),
    (0x1000, .force 52 7 (.force 47 42 (.force 63 15 (.force 55 59 (.force 54 53 (.force 38 6 (.force 36 39 (.fork 4 20 21)))))))),
    (0xd000000000, .force 42 47 (.force 59 8 (.force 63 55 (.force 62 2 (.force 60 61 (.force 57 54 (.fork 41 3 9))))))),
    (0x9000000000000000, .force 42 47 (.force 62 2 (.force 38 12 (.force 46 34 (.force 14 30 (.force 50 26 (.fork 54 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_7000000090001 : Winning 27 0x2182420000 0x7000000090001 :=
  nodePacked 51 1 false
    [(0x7ff03b9e5d946bde, .force 29 21 (.force 47 42 (.force 63 15 (.fork 12 38 46)))),
    (0x4020208420, .force 42 47 (.force 59 8 (.force 63 55 (.force 62 2 (.force 60 61 (.force 57 54 (.fork 41 3 9))))))),
    (0x8000c40000001000, .force 21 29 (.force 53 5 (.force 20 23 (.force 52 7 (.force 55 54 (.fork 4 36 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_9000000090009 : Winning 27 0x2182420000 0x9000000090009 :=
  nodePacked 35 1 false
    [(0xfff0ffd07db4dff0, .force 33 34 (.fork 49 1 13)),
    (0x400002000, .force 7 52 (.force 21 29 (.force 47 42 (.force 39 43 (.fork 23 20 55))))),
    (0x4000000000000, .force 49 13 (.fork 33 1 34))]
    [1, 2, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420000_900000009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420000_900000009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420000_9000200090009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982420000_b000000090009,
     True.intro⟩

public theorem win_2182420000_9000800090001 : Winning 27 0x2182420000 0x9000800090001 :=
  nodePacked 3 1 false
    [(0x1000220200002222, .force 21 29 (.force 47 42 (.force 15 63 (.fork 7 11 52)))),
    (0xeff4ddd47db4ddd4, .force 49 13 (.force 33 1 (.fork 41 45 60)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182420008_b000800090001,
     True.intro⟩

public theorem win_2182420000_b000000090001 : Winning 27 0x2182420000 0xb000000090001 :=
  nodePacked 50 1 false
    [(0xbff07bd20990fff2, .force 42 47 (.force 29 21 (.force 2 62 (.force 18 34 (.fork 30 26 28))))),
    (0x4000840454040004, .force 52 7 (.force 21 29 (.force 53 5 (.force 55 54 (.force 20 23 (.fork 4 36 38)))))),
    (0x20200000, .force 42 47 (.force 62 2 (.force 54 58 (.force 38 6 (.force 14 26 (.fork 46 30 34))))))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20814220004_900000009000b,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20814220004_800010009000b,
     True.intro⟩

public theorem win_2182420000_b000020010001 : Winning 27 0x2182420000 0xb000020010001 :=
  nodePacked 50 1 false
    [(0xbff07bda0020fffa, .force 19 28 (.force 27 23 (.force 42 47 (.force 2 62 (.force 18 34 (.fork 26 24 30)))))),
    (0x4000000444000004, .force 19 28 (.force 23 27 (.force 7 52 (.force 39 55 (.force 47 42 (.force 43 35 (.fork 63 3 15))))))),
    (0x199c0000, .force 42 47 (.force 62 2 (.force 54 58 (.force 38 6 (.force 14 26 (.fork 46 30 34)))))),
    (0x40000000000, .force 19 28 (.force 23 27 (.force 7 52 (.force 39 55 (.force 38 36 (.force 26 14 (.force 18 30 (.force 34 2 (.force 35 33 (.force 43 47 (.force 41 44 (.fork 3 60 63)))))))))))),
    (0x800000000000, .force 19 28 (.force 23 27 (.force 7 52 (.force 39 55 (.force 38 36 (.force 54 6 (.force 62 58 (.force 26 14 (.force 18 30 (.fork 2 34 42))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_421000000090001 : Winning 27 0x2182420000 0x421000000090001 :=
  nodePacked 63 1 false
    [(0x7bde7bde7db47ffe, .fork 47 15 42),
    (0x840000008000, .force 49 13 (.force 21 29 (.force 23 20 (.force 33 1 (.force 3 43 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_8021000000090001 : Winning 27 0x2182420000 0x8021000000090001 :=
  nodePacked 58 1 false
    [(0x7bde7bde0880fbfe, .force 29 21 (.force 42 47 (.force 30 28 (.fork 26 10 18)))),
    (0x74340400, .force 42 47 (.force 49 13 (.force 59 8 (.force 57 56 (.force 52 7 (.force 33 1 (.fork 41 9 45))))))),
    (0x840001000000, .force 21 29 (.force 49 13 (.force 52 7 (.force 20 23 (.force 33 1 (.force 35 34 (.force 36 4 (.force 44 40 (.fork 41 38 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420000_8401000000090001 : Winning 27 0x2182420000 0x8401000000090001 :=
  nodePacked 53 1 false
    [(0x7bdeffde5d94ffde, .fork 21 5 29),
    (0x20, .force 49 13 (.force 61 57 (.force 1 33 (.fork 21 29 41)))),
    (0x200000, .force 42 47 (.force 49 13 (.force 57 61 (.force 41 9 (.fork 33 1 45))))),
    (0x20000000, .force 49 13 (.force 61 57 (.force 1 33 (.fork 21 5 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182440000_100000401000b : Winning 27 0x2182440000 0x100000401000b :=
  nodePacked 2 4 false
    [(0xbffe7bde79bafff0, .fork 42 47 62),
    (0x4000840000000000, .force 13 49 (.force 28 19 (.force 29 30 (.force 45 61 (.force 21 17 (.force 33 41 (.fork 34 35 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182440000_100000401000d : Winning 27 0x2182440000 0x100000401000d :=
  nodePacked 1 4 false
    [(0x7ffcfbdc0990dff0, .force 49 13 (.force 17 33 (.force 29 21 (.fork 28 19 30)))),
    (0x2000220002000, .force 7 52 (.force 19 28 (.force 23 27 (.force 39 55 (.force 36 38 (.force 40 44 (.force 42 47 (.force 41 43 (.fork 21 20 61))))))))),
    (0x220000, .force 7 52 (.force 13 49 (.force 9 5 (.force 28 19 (.force 29 30 (.force 41 57 (.fork 45 33 61))))))),
    (0x8000040050080000, .force 49 13 (.force 17 33 (.force 21 29 (.force 61 41 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182440000_10004000b0001 : Winning 27 0x2182440000 0x10004000b0001 :=
  nodePacked 51 1 false
    [(0x7ff67b4a20a06ffe, .force 26 30 (.force 27 24 (.force 15 39 (.fork 47 42 63)))),
    (0x8000840000001000, .force 52 7 (.force 30 26 (.force 29 28 (.force 13 49 (.force 45 61 (.force 60 15 (.fork 41 3 33))))))),
    (0x905d108000, .force 42 47 (.force 59 8 (.force 63 55 (.force 62 2 (.force 60 61 (.force 57 54 (.fork 41 3 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182440000_1080040090001 : Winning 27 0x2182440000 0x1080040090001 :=
  nodePacked 38 1 false
    [(0xbffa33123db2bffa, .force 42 47 (.force 2 62 (.fork 34 46 50))),
    (0x4004c40c00004004, .force 6 54 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0x8000000000, .force 49 13 (.force 51 12 (.force 52 7 (.force 54 6 (.force 57 60 (.fork 53 55 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182440000_90000000b0001 : Winning 27 0x2182440000 0x90000000b0001 :=
  nodePacked 34 1 false
    [(0x4000000000006, .force 49 13 (.force 7 52 (.force 26 30 (.force 35 33 (.force 42 47 (.force 38 46 (.force 36 39 (.fork 44 40 41)))))))),
    (0xbff07bd07db0fff8, .force 35 33 (.force 42 47 (.fork 2 50 62))),
    (0x2000200000000, .force 50 2 (.force 26 30 (.force 38 14 (.fork 42 46 47)))),
    (0x4000840000000000, .force 7 52 (.force 13 49 (.force 50 2 (.force 30 26 (.force 29 28 (.force 45 61 (.fork 33 35 41)))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2582440000_90008000b0001,
     True.intro⟩

public theorem win_2248200001_74c0000 : Winning 27 0x2248200001 0x74c0000 :=
  nodePacked 28 1 false
    [(0xecdfdddda09071d6, .force 5 53 (.force 45 41 (.fork 15 10 60))),
    (0x1300220000000a08, .force 5 53 (.force 15 10 (.force 31 29 (.fork 63 42 47)))),
    (0x20000000008420, .force 41 45 (.force 61 1 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 12 (.fork 32 36 47)))))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2258200001_74d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2258200001_74e0000,
     True.intro⟩

public theorem win_2248200001_17440000 : Winning 27 0x2248200001 0x17440000 :=
  nodePacked 19 1 false
    [(0xecdfdddda08271d6, .force 5 53 (.force 45 41 (.fork 15 10 60))),
    (0x1300220000000a08, .force 5 53 (.force 15 10 (.force 31 23 (.fork 63 42 47)))),
    (0x20000000008420, .force 41 45 (.force 1 61 (.force 3 2 (.force 51 35 (.fork 17 34 49)))))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248280001_17450000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248280001_17540000,
     True.intro⟩

public theorem win_2406001020_444040004200 : Winning 27 0x2406001020 0x444040004200 :=
  nodePacked 62 0 false
    [(0xbffebb8bb0ff2ddf, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 21 53 (.force 17 29 (.force 0 51 (.force 8 4 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.fork 16 19 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406001020_4000444000004200 : Winning 27 0x2406001020 0x4000444000004200 :=
  nodePacked 30 0 false
    [(0xbffebb8bb0bf2ddb, .force 24 27 (.fork 48 15 36)),
    (0x1001009008004, .force 22 18 (.force 21 53 (.force 28 19 (.fork 29 17 31))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2446001020_4000444000404200,
     True.intro⟩

public theorem win_2406001100_445040004000 : Winning 27 0x2406001100 0x445040004000 :=
  nodePacked 62 0 false
    [(0x8000000020011, .force 24 27 (.force 56 40 (.force 41 11 (.force 9 57 (.force 3 6 (.force 33 45 (.fork 48 15 18))))))),
    (0xbff6bb0bb0fd2eee, .force 27 24 (.force 15 48 (.force 51 39 (.fork 0 4 17)))),
    (0x1008009008000, .force 0 4 (.force 49 13 (.force 17 51 (.force 21 29 (.force 53 5 (.force 1 33 (.fork 61 41 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406001100_4000445000004000 : Winning 27 0x2406001100 0x4000445000004000 :=
  nodePacked 30 0 false
    [(0x8008009020015, .force 22 18 (.force 15 48 (.force 60 45 (.fork 28 19 44)))),
    (0xbff6bb0bb0bd2eea, .force 27 24 (.force 15 48 (.force 51 39 (.fork 0 4 17)))),
    (0x1000000008000, .force 22 18 (.force 24 27 (.force 28 19 (.force 31 29 (.fork 16 20 21)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2446001100_4000445000404000,
     True.intro⟩

public theorem win_2406200004_4000444000400040 : Winning 27 0x2406200004 0x4000444000400040 :=
  nodePacked 54 0 false
    [(0xbfbbbb9b1990bfbb, .force 18 50 (.force 16 31 (.fork 17 19 29))),
    (0xa00b0000, .force 50 18 (.force 49 13 (.fork 48 15 51))),
    (0x4000000040000, .force 17 29 (.force 5 53 (.force 0 51 (.fork 15 10 48))))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6024400202_2202020002220000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6024400202_2220020002220000,
     True.intro⟩

public theorem win_2406200004_4000444000404000 : Winning 27 0x2406200004 0x4000444000404000 :=
  nodePacked 30 0 false
    [(0xbfbfbb9b099cbfbb, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 48 15 (.force 50 18 (.fork 49 13 51)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2446200004_4000444000404040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2446200004_4040444000404000,
     True.intro⟩

public theorem win_2406200004_4000444040400000 : Winning 27 0x2406200004 0x4000444040400000 :=
  nodePacked 14 0 false
    [(0xbffcbb9bb99f0bbb, .force 6 10 (.force 13 49 (.fork 15 12 48))),
    (0x300000000b400, .force 16 31 (.force 18 50 (.fork 17 19 29)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406204004_4000444040400040,
     True.intro⟩

public theorem win_2406200004_4040444000400000 : Winning 27 0x2406200004 0x4040444000400000 :=
  nodePacked 6 0 false
    [(0xbfb0bb9bb99b1fbb, .force 50 18 (.force 48 15 (.fork 49 13 51))),
    (0xb00000000a000, .force 16 31 (.force 17 29 (.fork 18 19 50))),
    (0x40040000, .force 14 10 (.force 13 49 (.fork 15 12 48)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406200044_4040444000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406200044_4044444000400000,
     True.intro⟩

public theorem win_2406200040_40444000400004 : Winning 27 0x2406200040 0x40444000400004 :=
  nodePacked 62 0 false
    [(0x9009009009001, .force 13 49 (.force 5 53 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0xbfb6bb0bd09d6fba, .force 27 24 (.force 15 48 (.force 51 39 (.fork 17 0 29)))),
    (0x20020000, .force 48 15 (.force 53 5 (.force 49 13 (.force 63 58 (.fork 61 57 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406200040_4040444000400000 : Winning 27 0x2406200040 0x4040444000400000 :=
  nodePacked 2 0 false
    [(0xbfb0bb9bb99b1fbb, .force 50 18 (.force 48 15 (.fork 49 13 51))),
    (0xb00000000a000, .force 16 31 (.force 17 29 (.fork 18 19 50))),
    (0x40040000, .force 14 10 (.force 13 49 (.fork 15 12 48)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406200044_4040444000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406200044_4044444000400000,
     True.intro⟩

public theorem win_2802408040_124000200202 : Winning 27 0x2802408040 0x124000200202 :=
  nodePacked 61 0 false
    [(0xcf67ed97ed974505, .force 7 52 (.force 19 28 (.fork 3 11 51))),
    (0x180000100808a8, .force 13 49 (.force 45 29 (.force 12 14 (.force 30 60 (.fork 26 18 48))))),
    (0x1000000000001000, .force 7 52 (.force 3 11 (.fork 19 28 51)))]
    [4, 13, 55] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5004282001_12002013400000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5004282001_2002013410000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5004282001_2002013400080,
     True.intro⟩

public theorem win_2802408040_124000200210 : Winning 27 0x2802408040 0x124000200210 :=
  nodePacked 55 0 false
    [(0xdf66ed07f00f7d2d, .force 7 52 (.force 39 23 (.force 27 51 (.fork 26 24 48)))),
    (0x10009009900080, .force 49 13 (.force 19 28 (.force 51 3 (.fork 48 26 50)))),
    (0x9000004000000, .force 19 28 (.force 13 49 (.force 7 52 (.force 23 39 (.force 31 27 (.force 63 47 (.fork 3 11 43)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5004202081_12002013400000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5004202081_12002003480000,
     True.intro⟩

public theorem win_2802408040_80124000200200 : Winning 27 0x2802408040 0x80124000200200 :=
  nodePacked 4 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 26 48 (.force 19 28 (.force 51 3 (.fork 27 24 39))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408050_80124000200202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408050_2080124000200200,
     True.intro⟩

public theorem win_2802408040_2000124000200200 : Winning 27 0x2802408040 0x2000124000200200 :=
  nodePacked 1 0 false
    [(0xcf67ed97ed976525, .force 19 28 (.force 3 51 (.fork 7 11 52))),
    (0x10000000000888, .force 26 48 (.force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28))))),
    (0x1008000010081000, .force 7 52 (.force 3 11 (.force 0 2 (.fork 5 4 10))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408042_2000124000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408042_2080124000200200,
     True.intro⟩

public theorem win_2802501000_1048040000080008 : Winning 27 0x2802501000 0x1048040000080008 :=
  nodePacked 57 0 false
    [(0x4d95f3d77507cfd7, .force 21 23 (.force 53 5 (.fork 49 13 61))),
    (0xa022080088a02020, .force 41 9 (.force 52 7 (.force 38 44 (.fork 36 4 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802501000_1208040000080008 : Winning 27 0x2802501000 0x1208040000080008 :=
  nodePacked 54 0 false
    [(0xeda7fb07f5a76f27, .force 38 6 (.force 36 39 (.fork 52 4 7))),
    (0xd000008050, .force 21 23 (.force 53 5 (.fork 52 7 55))),
    (0x10000008000080, .force 38 6 (.force 13 49 (.force 36 39 (.force 15 14 (.fork 48 24 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806003000_212400000c000 : Winning 27 0x2806003000 0x212400000c000 :=
  nodePacked 21 0 false
    [(0xc42de40600000423, .force 27 24 (.force 31 16 (.force 19 23 (.force 28 22 (.fork 29 17 30))))),
    (0x3bd0099199dd0bdc, .force 29 17 (.force 53 5 (.force 63 46 (.force 58 48 (.fork 42 0 10))))),
    (0x60020000, .force 5 53 (.force 31 16 (.force 27 24 (.force 19 23 (.force 3 51 (.fork 9 1 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806003000_2124001004000 : Winning 27 0x2806003000 0x2124001004000 :=
  nodePacked 21 0 false
    [(0x3ffc099108c00ffd, .force 29 17 (.force 31 16 (.force 63 46 (.fork 15 47 48)))),
    (0x4000e006f01f0002, .force 5 53 (.force 15 48 (.force 0 10 (.force 8 4 (.fork 42 59 63))))),
    (0x8001040000008000, .force 5 53 (.force 9 1 (.force 3 6 (.force 16 31 (.force 17 29 (.fork 19 18 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806003000_2124008004000 : Winning 27 0x2806003000 0x2124008004000 :=
  nodePacked 21 0 false
    [(0x3ffc099111d00ffd, .force 29 17 (.force 31 16 (.force 63 46 (.fork 15 47 48)))),
    (0x4000e006e00f0002, .force 5 53 (.force 15 48 (.force 0 10 (.force 8 4 (.fork 42 59 63))))),
    (0x8001040000008000, .force 17 29 (.force 5 53 (.force 9 1 (.force 16 31 (.force 19 18 (.fork 3 6 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806003000_3124000004000 : Winning 27 0x2806003000 0x3124000004000 :=
  nodePacked 51 0 false
    [(0xee64ed1560220f77, .force 19 3 (.force 22 28 (.force 7 52 (.force 27 24 (.force 39 15 (.fork 23 31 55)))))),
    (0x200480008, .force 27 24 (.force 39 15 (.force 47 43 (.force 42 32 (.force 8 59 (.force 0 4 (.force 17 34 (.fork 21 29 63)))))))),
    (0x1190008099958080, .force 3 19 (.force 9 6 (.force 5 1 (.force 21 53 (.force 17 29 (.force 0 34 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816400000_124000280002 : Winning 27 0x2816400000 0x124000280002 :=
  nodePacked 61 0 false
    [(0xdf7dcd950990dfed, .force 30 18 (.force 13 49 (.fork 29 31 45))),
    (0x2000000002000, .force 30 18 (.force 31 29 (.force 15 48 (.force 63 47 (.fork 60 45 62))))),
    (0x2002e0070000, .force 49 13 (.force 53 57 (.force 52 7 (.force 48 15 (.force 63 58 (.fork 60 56 62))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816400010_2080124000280000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816400010_80124000280002,
     True.intro⟩

public theorem win_2816400000_124000280010 : Winning 27 0x2816400000 0x124000280010 :=
  nodePacked 55 0 false
    [(0xdf66ed07e0077f6d, .force 27 24 (.force 7 52 (.force 39 23 (.fork 15 48 51)))),
    (0x10009001100080, .force 30 18 (.force 29 31 (.force 15 48 (.force 13 49 (.fork 45 60 61))))),
    (0x8000, .force 49 13 (.force 27 24 (.force 18 30 (.force 7 52 (.force 39 23 (.force 47 43 (.force 42 32 (.force 59 8 (.force 2 62 (.force 50 34 (.fork 51 48 63))))))))))),
    (0x8000008800000, .force 49 13 (.force 52 7 (.force 53 54 (.force 48 15 (.force 63 58 (.force 61 57 (.fork 60 56 62))))))),
    (0x1000000000000, .force 49 13 (.force 27 24 (.force 18 30 (.force 7 52 (.force 39 23 (.force 47 43 (.force 42 32 (.force 59 8 (.force 2 62 (.force 50 34 (.fork 51 15 63)))))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816400002_2080124000280000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816400002_2000124000280010,
     True.intro⟩

public theorem win_2816400000_124000288000 : Winning 27 0x2816400000 0x124000288000 :=
  nodePacked 60 0 false
    [(0x10081910101, .force 49 13 (.force 52 7 (.force 48 56 (.force 50 51 (.force 18 30 (.force 34 2 (.fork 33 3 32))))))),
    (0xce66ec1760067664, .force 52 7 (.force 56 48 (.force 24 27 (.force 40 8 (.fork 20 0 16))))),
    (0x808, .force 24 27 (.force 20 16 (.force 40 0 (.force 56 8 (.fork 52 7 48))))),
    (0x10000000000080, .force 18 30 (.force 24 27 (.force 20 16 (.force 40 0 (.force 8 56 (.force 42 59 (.force 32 47 (.force 34 33 (.fork 2 50 62))))))))),
    (0x8008000000, .force 49 13 (.force 52 7 (.force 48 56 (.force 51 50 (.force 57 54 (.force 61 53 (.force 62 63 (.force 18 30 (.force 3 33 (.force 2 42 (.force 0 1 (.force 16 32 (.fork 20 24 40))))))))))))),
    (0x8000000000000, .force 52 7 (.force 48 56 (.force 27 24 (.force 30 18 (.force 29 31 (.force 13 49 (.force 61 45 (.force 63 62 (.force 58 53 (.force 42 10 (.force 47 32 (.force 43 39 (.fork 59 8 11)))))))))))))]
    [1, 4, 48, 55, 56, 61] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816401000_81124000280000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816401000_2001124000280000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816401000_1124000288000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816401000_1124000280002,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816401000_1124000284000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2816401000_1124000280010,
     True.intro⟩

public theorem win_2916000000_175000000000 : Winning 27 0x2916000000 0x175000000000 :=
  nodePacked 43 0 false
    [(0x8008009110001, .force 48 15 (.force 22 19 (.force 18 30 (.fork 33 3 34)))),
    (0xfff6a002e0ee7ffe, .force 48 15 (.force 24 27 (.fork 16 0 20))),
    (0x1400000008000, .force 34 33 (.force 19 22 (.force 3 51 (.force 23 63 (.fork 27 24 31)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_6192800000_45710000,
     True.intro⟩

public theorem win_5004281000_d2440000 : Winning 27 0x5004281000 0xd2440000 :=
  nodePacked 29 0 false
    [(0xfffeff0f08936fff, .force 37 39 (.fork 48 15 24)),
    (0x100a001008000, .force 4 55 (.force 0 8 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006400080_1000000010001d : Winning 27 0x5006400080 0x1000000010001d :=
  nodePacked 1 5 false
    [(0xefe6feaff0afee60, .force 24 27 (.fork 12 48 51)),
    (0x100, .force 12 51 (.fork 24 27 48)),
    (0x9000009000000, .force 18 30 (.force 37 39 (.force 49 13 (.force 17 33 (.fork 19 16 28)))))]
    [12, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400082_1000000010101d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400082_1001000010001d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400082_101000000010001d,
     True.intro⟩

public theorem win_5006400080_1000000010001e : Winning 27 0x5006400080 0x1000000010001e :=
  nodePacked 0 5 false
    [(0xffe6ffaff0afef60, .force 24 27 (.fork 12 48 51)),
    (0x8000000001000, .force 19 28 (.force 39 37 (.force 23 55 (.fork 27 24 31)))),
    (0x1000009000000, .force 18 30 (.force 51 12 (.force 17 34 (.fork 19 16 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006400080_70000000100018 : Winning 27 0x5006400080 0x70000000100018 :=
  nodePacked 55 0 false
    [(0xff0fff0ff92fff67, .fork 39 23 37),
    (0xa000800000, .force 24 27 (.fork 12 48 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006400080_70000000100810 : Winning 27 0x5006400080 0x70000000100810 :=
  nodePacked 55 0 false
    [(0xff0fff0ff92ff76f, .fork 39 23 37),
    (0xa000800000, .force 12 51 (.fork 24 27 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006400080_d0000000100018 : Winning 27 0x5006400080 0xd0000000100018 :=
  nodePacked 53 0 false
    [(0xbb00ff0ff9af0f67, .force 14 50 (.force 37 39 (.force 13 49 (.fork 15 12 48)))),
    (0x440f00a00000f000, .force 27 24 (.force 18 30 (.force 19 28 (.force 16 17 (.fork 31 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006400080_d0000000100810 : Winning 27 0x5006400080 0xd0000000100810 :=
  nodePacked 53 0 false
    [(0xf706f7aff0afe76f, .force 24 27 (.fork 12 48 51)),
    (0x809080009001000, .force 30 18 (.force 28 19 (.force 31 29 (.force 37 39 (.fork 21 5 16)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008241000_47400010 : Winning 27 0x5008241000 0x47400010 :=
  nodePacked 63 0 false
    [(0x440400000001, .force 39 37 (.force 15 51 (.force 47 31 (.force 43 35 (.force 3 23 (.fork 11 7 59)))))),
    (0x7fffbbab8093efee, .force 42 0 (.fork 46 29 34)),
    (0x20000000, .force 42 0 (.force 34 46 (.force 37 39 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1002242801000_2000084740000,
     transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1002242801000_2000004750000,
     True.intro⟩

public theorem win_5008241000_47480000 : Winning 27 0x5008241000 0x47480000 :=
  nodePacked 28 0 false
    [(0x980050000000111, .force 37 39 (.force 44 60 (.force 41 35 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 46 47 63))))))),
    (0xe66feaafa083eeee, .force 4 55 (.force 0 8 (.force 60 44 (.fork 20 40 52)))),
    (0x1010100000100000, .force 4 55 (.force 0 8 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 39 15 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008241000_57400000 : Winning 27 0x5008241000 0x57400000 :=
  nodePacked 19 0 false
    [(0xff6cff0f00024f6f, .force 39 37 (.force 55 4 (.fork 23 7 31))),
    (0x80000000100010, .force 16 17 (.force 31 23 (.force 39 37 (.force 15 51 (.force 63 47 (.force 46 29 (.fork 42 0 34))))))),
    (0x1300a00080a080, .force 4 55 (.force 0 8 (.force 42 63 (.force 34 46 (.fork 17 16 51))))),
    (0x20000000, .force 31 23 (.force 16 17 (.force 39 37 (.force 15 51 (.force 63 47 (.force 4 55 (.fork 0 8 42)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50082c1000_57410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50082c1000_d7400000,
     True.intro⟩

public theorem win_5008241000_80000047400000 : Winning 27 0x5008241000 0x80000047400000 :=
  nodePacked 0 1 false
    [(0x3777bb0ba0912ffe, .force 42 63 (.force 34 46 (.force 51 17 (.fork 39 15 37)))),
    (0xc808440400024000, .force 8 4 (.force 37 39 (.force 5 53 (.force 10 15 (.force 9 11 (.force 1 13 (.fork 3 2 6))))))),
    (0xa000008000, .force 42 63 (.force 34 46 (.force 2 50 (.force 3 1 (.force 48 33 (.force 16 32 (.fork 17 19 51)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008241001_80000047480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008241001_80000057400000,
     True.intro⟩

end TicTacToe.Qubic
