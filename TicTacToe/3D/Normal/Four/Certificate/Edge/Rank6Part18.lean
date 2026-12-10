module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20440000b_1020000a10004 : Winning 27 0x20440000b 0x1020000a10004 :=
  nodePacked 12 4 false
    [(0xef70, .force 17 49 (.force 51 34 (.force 19 35 (.fork 25 28 38)))),
    (0xfffefdfdfb1e0080, .force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20440004c_26800040800 : Winning 27 0x20440004c 0x26800040800 :=
  nodePacked 44 0 false
    [(0xbbffe905fbbbb3b3, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 0 1 (.force 12 9 (.force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806001300_126201004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1806001300_326001004000,
     True.intro⟩

public theorem win_20440004c_27000040800 : Winning 27 0x20440004c 0x27000040800 :=
  nodePacked 39 0 false
    [(0xbbffe905fbbbb3b3, .force 42 62 (.fork 10 14 58)),
    (0x4400, .force 42 62 (.force 0 1 (.force 21 63 (.force 23 20 (.force 7 55 (.force 4 5 (.fork 12 8 9))))))),
    (0x4400040000000000, .force 10 14 (.force 0 1 (.force 5 15 (.force 4 7 (.fork 12 8 9)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c80028_20022000240802,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c80028_2020022000240800,
     True.intro⟩

public theorem win_20440004c_2e000040800 : Winning 27 0x20440004c 0x2e000040800 :=
  nodePacked 36 0 false
    [(0xbbffe905fbbbb3b3, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 0 1 (.force 12 9 (.force 8 4 (.force 24 48 (.force 40 56 (.force 60 20 (.fork 44 28 32)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120440004c_2e800040800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120440004c_12e000040800,
     True.intro⟩

public theorem win_20440004c_126000040800 : Winning 27 0x20440004c 0x126000040800 :=
  nodePacked 35 0 false
    [(0xbbffe905fbbbb3b3, .force 42 62 (.fork 10 14 58)),
    (0x4400040000004400, .force 51 19 (.force 0 1 (.fork 34 17 32)))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c8000a_2020022000240800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204c8000a_2000022000240820,
     True.intro⟩

public theorem win_204400441_100000104100c : Winning 27 0x204400441 0x100000104100c :=
  nodePacked 36 1 false
    [(0xffaaff09fabb0b02, .force 38 54 (.force 5 15 (.force 7 4 (.fork 37 39 52)))),
    (0x1000000000e0b0, .force 42 58 (.force 38 54 (.force 37 39 (.force 32 47 (.fork 34 35 46))))),
    (0x2000000000, .force 42 58 (.force 38 54 (.force 34 46 (.force 50 14 (.force 17 51 (.force 1 49 (.force 35 32 (.force 41 44 (.fork 21 61 63))))))))),
    (0x4000c000000000, .force 42 58 (.force 5 15 (.force 7 4 (.force 37 52 (.fork 21 53 63)))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205500201_1000000071048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205500201_10000000d1048,
     True.intro⟩

public theorem win_204400441_100040004100c : Winning 27 0x204400441 0x100040004100c :=
  nodePacked 50 1 false
    [(0xffbaffa9fabbabb2, .fork 38 14 54),
    (0x4000, .force 58 42 (.fork 54 38 62)),
    (0x40004000000000, .force 42 58 (.force 5 15 (.force 7 4 (.force 37 52 (.fork 21 53 63)))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205580001_1000000071048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205580001_1000000071208,
     True.intro⟩

public theorem win_204400441_100100004100c : Winning 27 0x204400441 0x100100004100c :=
  nodePacked 24 1 false
    [(0x70daf8e9f0bbe0b2, .force 25 27 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 56 40 41))))),
    (0xb0003000a000300, .force 5 15 (.force 38 54 (.force 42 58 (.force 21 63 (.force 53 37 (.fork 4 7 55)))))),
    (0x8020000000000800, .force 15 5 (.force 27 25 (.force 38 54 (.force 50 14 (.force 51 39 (.force 34 17 (.fork 42 46 58))))))),
    (0x40000000000, .force 25 27 (.force 15 5 (.force 28 19 (.force 16 20 (.force 31 21 (.force 30 29 (.force 38 54 (.force 45 60 (.force 37 41 (.force 47 63 (.force 46 44 (.fork 14 50 62)))))))))))),
    (0x400000000000000, .force 15 5 (.force 27 25 (.force 38 54 (.force 51 39 (.force 34 17 (.force 32 35 (.force 42 46 (.force 47 37 (.fork 63 21 31)))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205400441_100140004100c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205400441_500100004100c,
     True.intro⟩

public theorem win_204400441_500000004100c : Winning 27 0x204400441 0x500000004100c :=
  nodePacked 34 1 false
    [(0xbbb0bba9fabbebb2, .force 38 54 (.fork 42 46 58)),
    (0x4042404000000000, .force 51 17 (.force 32 35 (.force 5 15 (.force 7 4 (.force 37 52 (.fork 42 47 58)))))),
    (0x400040000000000, .force 35 32 (.force 5 15 (.force 7 4 (.force 37 52 (.force 41 45 (.fork 38 44 54))))))]
    [24, 36, 51] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205520001_10000000d1048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205520001_10000000d1208,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_205520001_90000000d1008,
     True.intro⟩

public theorem win_20441000c_1000d00020001 : Winning 27 0x20441000c 0x1000d00020001 :=
  nodePacked 51 1 false
    [(0x7ff6fbf00080fff2, .force 31 21 (.force 30 18 (.force 28 29 (.force 25 19 (.fork 24 20 27))))),
    (0x80000000f93c0000, .force 60 41 (.force 54 57 (.force 38 6 (.force 50 14 (.fork 62 42 58))))),
    (0x40002000000, .force 21 31 (.force 23 20 (.force 30 18 (.force 60 41 (.force 15 45 (.force 7 11 (.fork 39 27 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20441000c_9000d00000001 : Winning 27 0x20441000c 0x9000d00000001 :=
  nodePacked 17 1 false
    [(0x400c0002, .force 21 31 (.force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60))))),
    (0xfff4fff0bbb0fff0, .force 49 1 (.fork 18 19 30))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20443000c_b000d00000001,
     True.intro⟩

public theorem win_20442000c_9000d00000001 : Winning 27 0x20442000c 0x9000d00000001 :=
  nodePacked 16 1 false
    [(0x400c0002, .force 21 31 (.force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60))))),
    (0xfff4fff0bbb0fff0, .force 49 1 (.fork 18 19 30))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20443000c_b000d00000001,
     True.intro⟩

public theorem win_204480009_b000400020002 : Winning 27 0x204480009 0xb000400020002 :=
  nodePacked 50 2 false
    [(0x4440404040045404, .force 60 41 (.force 20 40 (.force 21 23 (.force 16 31 (.fork 28 24 25))))),
    (0xbbb0bbb9b9b1abf0, .force 14 38 (.force 30 18 (.force 62 46 (.force 42 2 (.fork 58 10 54))))),
    (0x40002000000, .force 38 14 (.force 6 54 (.force 30 18 (.force 60 41 (.force 15 45 (.force 7 11 (.fork 5 4 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600050_41000001041008 : Winning 27 0x204600050 0x41000001041008 :=
  nodePacked 36 0 false
    [(0xffaeffedfa0befa7, .fork 20 23 52),
    (0x10000000900000, .force 5 7 (.force 37 53 (.force 55 38 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600050_41001001040008 : Winning 27 0x204600050 0x41001001040008 :=
  nodePacked 12 0 false
    [(0xff3eff0dfa0bef07, .force 7 5 (.force 55 38 (.fork 23 20 39))),
    (0x8000e0001000a0, .force 0 8 (.force 42 63 (.force 2 62 (.fork 10 14 58)))),
    (0x800000, .force 0 8 (.force 5 7 (.force 15 10 (.force 14 13 (.fork 38 50 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600088_8008022000840000 : Winning 27 0x204600088 0x8008022000840000 :=
  nodePacked 42 0 false
    [(0x8803, .force 2 62 (.force 10 58 (.force 6 14 (.force 4 5 (.fork 38 54 55))))),
    (0x7000000000000004, .force 11 15 (.force 10 58 (.force 9 8 (.force 6 12 (.force 4 5 (.fork 38 54 55)))))),
    (0x377f9ddfb1b7350, .force 15 11 (.force 2 62 (.force 0 1 (.fork 10 5 58)))),
    (0x400000000000420, .force 2 62 (.force 1 0 (.force 17 49 (.force 25 29 (.force 27 24 (.force 59 8 (.fork 11 15 43)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_2406200011_440000280a8,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_2406200011_44000028828,
     True.intro⟩

public theorem win_204600088_8088022000800000 : Winning 27 0x204600088 0x8088022000800000 :=
  nodePacked 59 0 false
    [(0x7776fdddbb1bff77, .fork 18 30 48),
    (0x1000040040000, .force 11 15 (.force 27 43 (.force 25 24 (.force 42 8 (.force 2 62 (.force 17 29 (.fork 1 0 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600088_8808022000800000 : Winning 27 0x204600088 0x8808022000800000 :=
  nodePacked 55 0 false
    [(0x7776fdddbb1bff77, .fork 18 30 48),
    (0x1000040040000, .force 38 4 (.force 6 54 (.force 15 11 (.force 12 9 (.fork 14 13 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620001_1002000048088 : Winning 27 0x204620001 0x1002000048088 :=
  nodePacked 11 1 false
    [(0x3112020000000002, .force 23 20 (.force 25 29 (.force 19 28 (.fork 31 16 27)))),
    (0xceecfdddfb997774, .force 41 56 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620001_1002000048808 : Winning 27 0x204620001 0x1002000048808 :=
  nodePacked 7 1 false
    [(0xfffeffdd40007776, .force 23 20 (.force 25 29 (.force 19 28 (.fork 31 16 27)))),
    (0xbb090000, .force 51 34 (.force 23 20 (.force 55 39 (.fork 63 42 59)))),
    (0x900000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620001_1011000020040008 : Winning 27 0x204620001 0x1011000020040008 :=
  nodePacked 56 1 false
    [(0x2000000000002, .force 42 63 (.force 41 11 (.force 37 45 (.force 32 47 (.fork 34 35 51))))),
    (0xcee0fdfddb99f7f4, .force 1 49 (.fork 41 11 61)),
    (0x2000020000000800, .force 49 1 (.force 51 34 (.force 23 20 (.force 63 42 (.force 31 16 (.force 27 19 (.fork 15 39 47))))))),
    (0xc000000000000, .force 41 11 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620001_1011020000040008 : Winning 27 0x204620001 0x1011020000040008 :=
  nodePacked 56 1 false
    [(0x66eef8fdd099fef6, .force 25 29 (.force 24 27 (.force 8 40 (.fork 42 59 63)))),
    (0x8800050000000100, .force 16 31 (.force 25 29 (.force 24 27 (.fork 20 23 28)))),
    (0x2b000000, .force 49 1 (.force 34 51 (.force 42 63 (.force 58 10 (.force 62 2 (.force 54 50 (.fork 38 6 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620001_1101000020040008 : Winning 27 0x204620001 0x1101000020040008 :=
  nodePacked 52 1 false
    [(0x200222204000a882, .force 51 34 (.force 20 23 (.force 4 36 (.force 12 8 (.fork 38 25 55))))),
    (0xceecdddd9b995774, .force 37 7 (.force 41 45 (.fork 1 49 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620001_1101020000040008 : Winning 27 0x204620001 0x1101020000040008 :=
  nodePacked 52 1 false
    [(0x2002000002082, .force 23 20 (.force 31 16 (.force 19 27 (.fork 25 28 29)))),
    (0xeeecfdddd999df74, .force 49 1 (.force 25 29 (.fork 37 7 13))),
    (0x22000000, .force 37 7 (.force 42 63 (.force 32 47 (.fork 34 35 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620008_d02040004 : Winning 27 0x204620008 0xd02040004 :=
  nodePacked 50 0 false
    [(0xcff9fdf0f999fff1, .force 41 60 (.fork 1 49 61)),
    (0x3002020000000002, .force 23 20 (.force 38 14 (.force 6 54 (.force 4 55 (.force 7 5 (.force 15 11 (.fork 37 48 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620008_220200c0001 : Winning 27 0x204620008 0x220200c0001 :=
  nodePacked 38 1 false
    [(0x42000002003262, .force 23 20 (.force 31 16 (.force 63 43 (.force 15 47 (.force 7 11 (.fork 55 4 39)))))),
    (0xfdb0fd9dd9918d94, .force 50 14 (.force 49 1 (.force 6 54 (.force 12 9 (.fork 51 25 48))))),
    (0x20d000000004000, .force 1 49 (.force 6 54 (.force 4 55 (.force 9 12 (.fork 5 7 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204620008_1022020080001 : Winning 27 0x204620008 0x1022020080001 :=
  nodePacked 38 1 false
    [(0xbbbab9980b90bfb2, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58))))),
    (0x44040404d0044004, .force 6 54 (.force 4 55 (.force 5 7 (.force 9 12 (.fork 1 13 49))))),
    (0x40000000000040, .force 1 49 (.force 23 20 (.force 55 4 (.force 7 39 (.force 15 11 (.force 63 43 (.fork 31 16 47))))))),
    (0x400100000000, .force 16 31 (.force 1 49 (.force 4 55 (.force 6 54 (.force 5 7 (.fork 9 12 13))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002600441_40040004008098,
     True.intro⟩

public theorem win_204620008_4000d02040000 : Winning 27 0x204620008 0x4000d02040000 :=
  nodePacked 2 0 false
    [(0x2000000000003, .force 41 60 (.force 11 56 (.force 7 15 (.fork 37 45 52)))),
    (0xfff9fff0f999fff0, .fork 1 0 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_204640008_10420c0000001 : Winning 27 0x204640008 0x10420c0000001 :=
  nodePacked 32 1 false
    [(0xfff0bb900990fff6, .force 35 34 (.force 19 51 (.force 17 16 (.fork 25 28 29)))),
    (0x6000000030000, .force 41 60 (.force 35 34 (.force 51 19 (.force 38 44 (.force 6 54 (.fork 12 9 25)))))),
    (0x2080000, .force 35 34 (.force 41 60 (.force 38 44 (.force 4 55 (.force 6 54 (.force 7 5 (.fork 11 15 56))))))),
    (0x404c00000000, .force 41 60 (.force 1 61 (.force 17 49 (.force 19 16 (.fork 25 28 29))))),
    (0x8000000000000, .force 34 35 (.force 41 60 (.force 1 61 (.force 17 49 (.force 50 2 (.force 19 16 (.fork 25 28 29)))))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304640008_10420d0000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304640008_10420e0000001,
     True.intro⟩

public theorem win_204c0000a_22040200820 : Winning 27 0x204c0000a 0x22040200820 :=
  nodePacked 53 0 false
    [(0x7bdef5ddbb1bf7d5, .force 48 18 (.fork 63 43 58)),
    (0x40000, .force 2 0 (.force 42 62 (.force 63 43 (.fork 58 10 48)))),
    (0x8401080000000000, .force 17 49 (.force 0 2 (.force 51 34 (.force 19 35 (.force 27 31 (.fork 25 24 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c0000a_20022040200800 : Winning 27 0x204c0000a 0x20022040200800 :=
  nodePacked 5 0 false
    [(0x5, .force 9 13 (.force 6 12 (.force 38 54 (.force 48 18 (.force 49 17 (.fork 50 14 51)))))),
    (0xffd0ed90bb10f7d0, .force 0 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0xd104d000f0000, .force 9 13 (.force 2 0 (.force 42 62 (.force 6 12 (.fork 10 14 58))))),
    (0x2000000000000, .force 2 0 (.force 13 9 (.force 18 48 (.force 42 62 (.force 50 34 (.force 14 38 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c0000a_2000022000200820 : Winning 27 0x204c0000a 0x2000022000200820 :=
  nodePacked 53 0 false
    [(0xdfdefdddbb1bf7d5, .fork 18 30 48),
    (0x40040000, .force 2 0 (.force 63 43 (.force 42 62 (.fork 58 10 48)))),
    (0x1000000000000, .force 17 49 (.force 0 2 (.force 51 34 (.force 19 35 (.fork 18 16 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c0000a_2020022000200800 : Winning 27 0x204c0000a 0x2020022000200800 :=
  nodePacked 5 0 false
    [(0xdddcfdddbb1bf7d5, .fork 18 30 48),
    (0x201000040040000, .force 49 17 (.force 2 0 (.force 9 13 (.force 6 12 (.force 14 10 (.fork 38 50 54))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c0002a_2022022000200800,
     True.intro⟩

public theorem win_204c00028_20022000200802 : Winning 27 0x204c00028 0x20022000200802 :=
  nodePacked 61 0 false
    [(0xdfdefdddbb1bf7d5, .fork 18 30 48),
    (0x1000040040000, .force 63 43 (.force 62 60 (.force 42 2 (.force 10 58 (.force 15 0 (.force 31 47 (.force 27 19 (.force 25 24 (.force 59 8 (.fork 51 39 55))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c00028_20022000240800 : Winning 27 0x204c00028 0x20022000240800 :=
  nodePacked 42 0 false
    [(0x8001, .force 63 43 (.force 2 62 (.force 10 58 (.force 6 14 (.force 12 9 (.force 46 29 (.fork 38 34 54))))))),
    (0x4000000000000004, .force 63 43 (.force 10 58 (.force 15 0 (.force 31 47 (.force 27 19 (.force 25 24 (.force 59 8 (.fork 51 39 55)))))))),
    (0x1bdef9ddfb1b73d0, .force 10 58 (.force 0 15 (.fork 2 1 62))),
    (0x400000000000400, .force 2 62 (.force 63 43 (.force 1 0 (.force 9 13 (.force 12 6 (.force 46 29 (.force 34 38 (.force 35 32 (.force 19 51 (.force 27 31 (.fork 25 24 28))))))))))),
    (0x8001000000000000, .force 2 62 (.force 1 0 (.force 9 13 (.force 6 12 (.fork 10 14 58)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_1406200021_4e100020100,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_1406200021_84e000020100,
     True.intro⟩

public theorem win_204c00028_20022040200800 : Winning 27 0x204c00028 0x20022040200800 :=
  nodePacked 1 0 false
    [(0x5, .force 9 13 (.force 6 12 (.force 38 54 (.force 48 18 (.force 49 17 (.fork 50 14 51)))))),
    (0xffd0ed90bb10f7d0, .force 0 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0xd104d000f0000, .force 9 13 (.force 2 0 (.force 42 62 (.force 6 12 (.fork 10 14 58))))),
    (0x2000000000000, .force 2 0 (.force 13 9 (.force 18 48 (.force 42 62 (.force 50 34 (.force 14 38 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c00028_21022000200800 : Winning 27 0x204c00028 0x21022000200800 :=
  nodePacked 1 0 false
    [(0x1, .force 30 18 (.force 9 13 (.force 6 12 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42))))))),
    (0x4400000000004044, .force 63 43 (.force 13 9 (.force 17 49 (.force 18 30 (.force 19 16 (.force 25 28 (.fork 27 24 31))))))),
    (0x200100300b310, .force 2 0 (.force 18 30 (.force 42 62 (.force 10 58 (.force 63 43 (.force 14 6 (.fork 50 34 38))))))),
    (0x3bdcf9ccf81e0080, .force 2 0 (.force 9 13 (.force 6 12 (.force 42 62 (.fork 10 14 58))))),
    (0x400, .force 30 18 (.force 9 13 (.force 6 12 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 0 42))))))),
    (0x40100010000, .force 30 18 (.force 9 13 (.force 6 12 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 0 10)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c0002a_8021022000200800,
     True.intro⟩

public theorem win_204c00028_2020022000200800 : Winning 27 0x204c00028 0x2020022000200800 :=
  nodePacked 1 0 false
    [(0xdddcfdddbb1bf7d5, .fork 18 30 48),
    (0x201000040040000, .force 49 17 (.force 2 0 (.force 9 13 (.force 6 12 (.force 14 10 (.fork 38 50 54))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c0002a_2022022000200800,
     True.intro⟩

public theorem win_205280001_b000800040008 : Winning 27 0x205280001 0xb000800040008 :=
  nodePacked 50 1 false
    [(0xfff0fff57052fff6, .force 31 16 (.fork 27 23 25)),
    (0x80810000, .force 25 27 (.force 38 14 (.force 4 55 (.force 8 12 (.fork 42 59 63))))),
    (0xa000000, .force 38 14 (.force 16 31 (.force 4 55 (.force 8 12 (.force 40 56 (.fork 20 28 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205280001_d000800040008 : Winning 27 0x205280001 0xd000800040008 :=
  nodePacked 49 1 false
    [(0xfff0fff17052fff2, .force 31 16 (.fork 27 23 25)),
    (0x8a810000, .force 1 17 (.force 41 61 (.force 56 11 (.force 40 8 (.fork 42 43 63)))))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08212_514d,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000c08212_154d,
     True.intro⟩

public theorem win_206001102_2000222000200020 : Winning 27 0x206001102 0x2000222000200020 :=
  nodePacked 53 0 false
    [(0x1, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xdf55dd99d9ddce0c, .force 0 4 (.force 17 49 (.fork 51 34 38))),
    (0x8a0044000200d0, .force 24 27 (.force 42 59 (.force 58 10 (.fork 48 36 63))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2048280003_17450000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2048280003_17540000,
     True.intro⟩

public theorem win_206001102_2000222000202000 : Winning 27 0x206001102 0x2000222000202000 :=
  nodePacked 29 0 false
    [(0x28a004400020011, .force 24 27 (.force 42 59 (.force 58 10 (.force 63 46 (.fork 48 36 53))))),
    (0xdd55dd99d9ddcecc, .force 0 4 (.force 17 49 (.fork 51 34 38)))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001102_2000222000202020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001102_2020222000202000,
     True.intro⟩

public theorem win_206001102_2000222020200000 : Winning 27 0x206001102 0x2000222020200000 :=
  nodePacked 13 0 false
    [(0xc611, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0xdfffddddd9df08cc, .force 5 9 (.force 15 14 (.fork 0 4 10)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206003102_2000222020200020,
     True.intro⟩

public theorem win_206001102_2020222000200000 : Winning 27 0x206001102 0x2020222000200000 :=
  nodePacked 5 0 false
    [(0x20000000000c611, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xddddddddf9df08cc, .force 13 9 (.force 15 14 (.fork 0 4 10)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001122_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001122_2022222000200000,
     True.intro⟩

public theorem win_206008009_1044000000d00 : Winning 27 0x206008009 0x1044000000d00 :=
  nodePacked 9 1 false
    [(0x4000000000007066, .force 41 57 (.force 45 37 (.fork 60 22 30))),
    (0xbffebbb9f9bf0090, .force 1 2 (.force 13 5 (.fork 12 6 14))),
    (0x400000, .force 41 57 (.force 37 45 (.force 49 13 (.fork 1 2 17))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008209_1044400000d00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008209_1444000000d00,
     True.intro⟩

public theorem win_206008009_1044000000e00 : Winning 27 0x206008009 0x1044000000e00 :=
  nodePacked 8 1 false
    [(0x8280b100227056, .force 24 27 (.force 40 56 (.force 60 20 (.force 30 45 (.fork 22 18 41))))),
    (0xff7c3b08f9dd00a0, .force 12 4 (.force 13 14 (.force 49 37 (.fork 1 2 17))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008109_1044400000e00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206008109_1444000000e00,
     True.intro⟩

public theorem win_206008009_1044400000c00 : Winning 27 0x206008009 0x1044400000c00 :=
  nodePacked 46 1 false
    [(0x4022000100226062, .force 27 24 (.force 51 39 (.force 19 35 (.force 22 28 (.force 30 18 (.fork 60 41 45)))))),
    (0x4000000440004, .force 27 24 (.force 51 39 (.force 19 35 (.force 31 23 (.force 21 16 (.force 29 17 (.fork 63 12 47))))))),
    (0xbfd83b08f9990090, .force 1 2 (.force 49 17 (.force 13 37 (.force 9 5 (.fork 12 6 14))))),
    (0x80b000001000, .force 24 27 (.force 1 2 (.force 17 49 (.force 21 29 (.force 16 31 (.force 28 20 (.fork 19 18 22)))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2800619000_80000040800e8,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2800619000_80000040800b8,
     True.intro⟩

public theorem win_206008009_1444000000c00 : Winning 27 0x206008009 0x1444000000c00 :=
  nodePacked 34 1 false
    [(0xfff6bb39f0fd70f6, .force 51 17 (.fork 27 24 39)),
    (0x20000, .force 27 24 (.force 35 32 (.fork 51 19 39))),
    (0x8000009000000, .force 1 2 (.force 49 17 (.force 13 37 (.force 9 5 (.fork 12 6 14))))),
    (0x8000000000, .force 27 24 (.force 35 32 (.fork 51 17 19)))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_606001009_8222000000b00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_606001009_8222000000700,
     True.intro⟩

public theorem win_206008220_222020002040 : Winning 27 0x206008220 0x222020002040 :=
  nodePacked 61 0 false
    [(0xc00040000000901, .force 27 24 (.force 51 39 (.force 38 12 (.force 50 14 (.force 48 49 (.force 18 3 (.force 2 34 (.force 22 30 (.force 19 28 (.force 31 23 (.fork 16 17 21))))))))))),
    (0xd3ffd9ddd9ff509e, .force 10 0 (.force 42 58 (.fork 8 11 59)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2018a48000_880e4400000,
     True.intro⟩

public theorem win_206008880_10222000400008 : Winning 27 0x206008880 0x10222000400008 :=
  nodePacked 60 0 false
    [(0x81a0810800200001, .force 27 24 (.force 51 39 (.force 54 57 (.force 38 12 (.force 50 14 (.force 58 62 (.force 42 10 (.fork 59 8 43)))))))),
    (0x62475005f01f7256, .force 27 24 (.force 59 43 (.force 51 39 (.force 42 8 (.force 10 58 (.force 0 5 (.fork 63 21 55))))))),
    (0x400000000800420, .force 27 24 (.force 51 39 (.force 59 43 (.force 63 55 (.force 42 8 (.force 21 0 (.fork 31 16 47))))))),
    (0x40000000100, .force 27 24 (.force 51 39 (.force 54 57 (.force 38 12 (.force 50 14 (.force 62 58 (.force 63 61 (.fork 59 43 55)))))))),
    (0x5000000000, .force 27 24 (.force 59 43 (.force 39 51 (.force 23 55 (.force 42 8 (.force 10 58 (.force 0 5 (.force 21 63 (.fork 31 16 19))))))))),
    (0x80000000000, .force 27 24 (.force 51 39 (.force 54 57 (.force 38 12 (.force 50 14 (.force 48 49 (.force 58 62 (.force 42 10 (.force 59 8 (.fork 63 53 55))))))))))]
    [24, 27, 39, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_1004008407000_42002007008000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_1004008407000_2002007008040,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_1004008407000_2002007008200,
     moveForcesPacked 27 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_1004008407040_42002007008008),
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_1004008407000_2002007008004,
     True.intro⟩

public theorem win_206011001_1020080440008 : Winning 27 0x206011001 0x1020080440008 :=
  nodePacked 60 1 false
    [(0xeffeecb568aaeff6, .force 28 44 (.fork 20 24 40)),
    (0x114811100000, .force 8 4 (.force 42 59 (.force 10 58 (.force 9 11 (.force 15 5 (.force 13 14 (.force 45 30 (.force 29 61 (.fork 21 17 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206011001_1001000080440008 : Winning 27 0x206011001 0x1001000080440008 :=
  nodePacked 41 1 false
    [(0xeefefcfd70ba6666, .force 56 11 (.force 8 4 (.fork 24 27 40))),
    (0x10009008990, .force 51 38 (.force 17 34 (.force 49 1 (.fork 37 13 45))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_200a200089_1800c00000b000,
     True.intro⟩

public theorem win_206011100_80100000004000b : Winning 27 0x206011100 0x80100000004000b :=
  nodePacked 2 4 false
    [(0x29af0fde082c0d0, .force 24 27 (.force 56 40 (.force 11 41 (.force 10 9 (.force 42 58 (.force 22 62 (.fork 28 19 20))))))),
    (0x2000020000202220, .force 24 27 (.force 28 20 (.force 22 19 (.force 42 62 (.force 10 58 (.force 6 14 (.fork 38 51 54))))))),
    (0xd5640d0010580c00, .force 21 31 (.force 27 24 (.force 29 17 (.force 51 38 (.force 15 39 (.force 13 14 (.force 37 49 (.fork 45 41 61))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206011104_80100000104000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206011104_80100000804000b,
     True.intro⟩

public theorem win_206011100_80100000004000d : Winning 27 0x206011100 0x80100000004000d :=
  nodePacked 1 4 false
    [(0xf7f8fff959d8eef0, .force 21 31 (.fork 17 29 49)),
    (0x20000a0220000, .force 24 27 (.force 28 20 (.force 51 38 (.force 56 40 (.force 60 44 (.force 57 54 (.fork 41 9 11)))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206011102_80100040004000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206011102_80500000004000d,
     True.intro⟩

public theorem win_206091000_100000104000b : Winning 27 0x206091000 0x100000104000b :=
  nodePacked 2 4 false
    [(0xedb0ffb9e8b0abb0, .force 22 28 (.force 38 51 (.force 6 54 (.fork 14 10 50)))),
    (0x4c004400024040, .force 22 28 (.force 31 21 (.force 27 23 (.force 42 62 (.force 58 10 (.force 59 8 (.force 56 57 (.fork 11 41 43)))))))),
    (0x1202000000000400, .force 38 51 (.force 50 14 (.force 22 28 (.force 54 6 (.fork 62 42 58))))),
    (0x10400000, .force 21 31 (.force 29 17 (.force 46 63 (.force 38 51 (.force 34 42 (.force 35 32 (.force 41 44 (.force 9 57 (.force 11 56 (.force 37 45 (.force 14 50 (.force 49 13 (.fork 10 6 8)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206091000_100000104000d : Winning 27 0x206091000 0x100000104000d :=
  nodePacked 1 4 false
    [(0xfff8fff958d0eff0, .force 21 31 (.fork 17 29 49)),
    (0x2000000020000, .force 21 31 (.force 28 22 (.force 41 61 (.force 44 60 (.fork 38 35 51))))),
    (0xa0200000, .force 49 17 (.force 13 37 (.force 14 15 (.fork 38 50 51))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206091002_100040104000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206091002_500000104000d,
     True.intro⟩

public theorem win_206091000_9000001040009 : Winning 27 0x206091000 0x9000001040009 :=
  nodePacked 49 1 false
    [(0xfff4fff958d0eff0, .force 21 31 (.fork 17 1 29)),
    (0x80200000, .force 28 22 (.force 37 13 (.force 41 45 (.force 56 11 (.force 57 9 (.force 58 59 (.force 44 60 (.force 38 35 (.force 36 39 (.force 40 32 (.fork 42 10 43))))))))))),
    (0x20000000, .force 37 13 (.force 21 31 (.force 53 5 (.force 41 45 (.fork 61 1 57)))))]
    [1, 2, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_2058808008_26680080,
     moveForcesPacked 1 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2068889000_96702000),
     transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_2058808008_86680080,
     moveForcesPacked 17 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_20d8808008_26690080),
     True.intro⟩

public theorem win_206200202_201000001041008 : Winning 27 0x206200202 0x201000001041008 :=
  nodePacked 36 0 false
    [(0xfdfcffedd8d9edf5, .fork 17 29 49),
    (0x2000020020000, .force 5 13 (.force 37 53 (.force 61 41 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200208_222000408080 : Winning 27 0x206200208 0x222000408080 :=
  nodePacked 52 0 false
    [(0xefe6dd4db09b6d37, .force 48 18 (.force 24 27 (.fork 12 6 36))),
    (0x8009009001040, .force 18 48 (.force 16 31 (.fork 17 19 29))),
    (0x1000000040000, .force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.fork 12 6 38)))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2820601200_1240124002000000,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2820601200_1208124002000000,
     True.intro⟩

public theorem win_206200208_222040408000 : Winning 27 0x206200208 0x222040408000 :=
  nodePacked 60 0 false
    [(0xefaedd8db09b6d37, .force 12 6 (.force 48 18 (.fork 24 27 36))),
    (0x40005009001040, .force 17 29 (.force 18 48 (.fork 16 19 31))),
    (0x1000000040000, .force 12 6 (.force 16 31 (.force 28 44 (.fork 24 20 27))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1004001648000_a00a00e000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1004001648000_800a00e002000,
     True.intro⟩

public theorem win_206200208_10222000408000 : Winning 27 0x206200208 0x10222000408000 :=
  nodePacked 7 0 false
    [(0xefe6dd4db09b6d37, .force 24 27 (.force 48 18 (.fork 12 6 36))),
    (0x8009009001040, .force 16 31 (.force 18 48 (.fork 17 19 29))),
    (0x1000000040000, .force 6 12 (.force 17 29 (.force 1 49 (.fork 5 4 13))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200288_10222040408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200288_1010222000408000,
     True.intro⟩

public theorem win_206200208_1000222000408000 : Winning 27 0x206200208 0x1000222000408000 :=
  nodePacked 30 0 false
    [(0xefefdddd099c7d77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 24 27 (.force 48 18 (.fork 12 6 36)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200208_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200208_1010222000408000,
     True.intro⟩

public theorem win_206200401_1000000048188 : Winning 27 0x206200401 0x1000000048188 :=
  nodePacked 11 1 false
    [(0x7bfefbfdf9db7276, .fork 42 58 63),
    (0x8400040000000000, .force 17 29 (.force 1 49 (.fork 41 56 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200401_1000000048908 : Winning 27 0x206200401 0x1000000048908 :=
  nodePacked 7 1 false
    [(0x7bfefbfdf9db7276, .fork 42 58 63),
    (0x8400040000000000, .force 17 29 (.force 24 27 (.force 49 1 (.force 37 13 (.force 22 52 (.force 28 19 (.fork 16 20 31)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
