module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004208088_1124000080800 : Winning 27 0x2004208088 0x1124000080800 :=
  nodePacked 35 0 false
    [(0x6e0e6507fb077767, .force 22 52 (.force 23 20 (.force 39 55 (.fork 43 47 63)))),
    (0x8020000000000010, .force 22 52 (.force 30 18 (.force 60 45 (.force 20 23 (.force 0 40 (.force 2 1 (.force 10 5 (.fork 42 58 62)))))))),
    (0x11d0889000d00000, .force 5 53 (.force 10 0 (.force 6 4 (.force 14 2 (.fork 12 9 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208808_1020000002083 : Winning 27 0x2004208808 0x1020000002083 :=
  nodePacked 51 2 false
    [(0xff76651673565554, .force 19 35 (.force 27 39 (.fork 31 16 23))),
    (0x180800880200, .force 5 53 (.force 39 27 (.force 38 36 (.force 55 4 (.force 63 59 (.fork 31 16 47)))))),
    (0x80008108000000, .force 16 31 (.force 5 53 (.force 19 35 (.force 18 17 (.force 22 30 (.force 28 25 (.fork 20 23 24))))))),
    (0x80000000, .force 27 39 (.force 43 59 (.force 23 63 (.force 25 24 (.force 22 20 (.fork 19 28 35)))))),
    (0x804000000000, .force 27 39 (.force 43 59 (.force 23 63 (.force 25 24 (.force 22 20 (.fork 19 28 31))))))]
    [5, 16] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_200440b001_10010000d2004000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_200440b001_1011000092004000,
     True.intro⟩

public theorem win_2004208c00_8001840000010001 : Winning 27 0x2004208c00 0x8001840000010001 :=
  nodePacked 32 1 false
    [(0x6ece59dcbb9a7356, .force 53 5 (.force 41 56 (.force 45 33 (.force 60 30 (.fork 3 7 22))))),
    (0xa8, .force 41 56 (.force 1 61 (.force 33 45 (.force 9 8 (.force 17 49 (.fork 25 29 57)))))),
    (0x1110220240440000, .force 3 7 (.force 9 8 (.force 12 6 (.force 13 14 (.fork 5 1 53)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104208c00_8021840000010001,
     True.intro⟩

public theorem win_2004208c00_8021840000000001 : Winning 27 0x2004208c00 0x8021840000000001 :=
  nodePacked 58 1 false
    [(0x6ace59dcbb9e7376, .force 3 7 (.force 41 56 (.force 45 33 (.fork 60 22 30)))),
    (0x200340400088, .force 16 31 (.force 9 8 (.force 41 56 (.force 1 61 (.force 13 5 (.fork 25 49 57)))))),
    (0x1110020000000000, .force 3 7 (.force 9 8 (.force 12 6 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_600b001100_b00800400c000,
     True.intro⟩

public theorem win_2004220028_20020002000203 : Winning 27 0x2004220028 0x20020002000203 :=
  nodePacked 57 2 false
    [(0xfddefddd79d07dd4, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x1000000008000, .force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x10000, .force 48 15 (.force 18 33 (.force 22 30 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x2800c0000, .force 15 48 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220028_220020002000003 : Winning 27 0x2004220028 0x220020002000003 :=
  nodePacked 9 2 false
    [(0xdddcfddd79d07dd4, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x1000000008000, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.fork 6 4 12))))),
    (0x10000, .force 48 15 (.force 18 33 (.force 22 30 (.force 7 52 (.fork 6 4 12))))),
    (0x2800c0000, .force 15 48 (.force 7 11 (.fork 6 4 12)))]
    [49, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220228_222020002000003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220228_2220020002000003,
     True.intro⟩

public theorem win_2004220030_20004020000181 : Winning 27 0x2004220030 0x20004020000181 :=
  nodePacked 22 1 false
    [(0xffdfff9f0b90fe4e, .force 16 31 (.fork 18 19 30)),
    (0x90010000, .force 20 23 (.force 48 15 (.force 52 36 (.force 60 56 (.force 3 41 (.fork 18 30 33)))))),
    (0x400c0000, .force 20 23 (.force 36 52 (.force 48 15 (.force 24 12 (.fork 16 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220101_80004010a000800 : Winning 27 0x2004220101 0x80004010a000800 :=
  nodePacked 43 1 false
    [(0xf7def3def1dd72de, .force 5 53 (.fork 15 10 48)),
    (0x20000000000420, .force 51 34 (.force 4 12 (.force 38 55 (.force 50 14 (.fork 48 15 49))))),
    (0x1000000008000, .force 51 34 (.force 4 12 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220101_8000c010a000000 : Winning 27 0x2004220101 0x8000c010a000000 :=
  nodePacked 11 1 false
    [(0xf7dff0def1dd70de, .force 5 53 (.fork 10 9 15)),
    (0x20010000008620, .force 41 56 (.force 1 61 (.fork 33 45 49)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220901_8000e010a000000,
     True.intro⟩

public theorem win_2004220101_d00040102000000 : Winning 27 0x2004220101 0xd00040102000000 :=
  nodePacked 57 1 false
    [(0x70defbdef9dd7ade, .force 5 53 (.fork 15 10 48)),
    (0x8021000000008420, .force 12 4 (.force 16 31 (.force 51 34 (.force 60 54 (.force 28 44 (.fork 20 24 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220101_e00040102000000 : Winning 27 0x2004220101 0xe00040102000000 :=
  nodePacked 56 1 false
    [(0x70def9def9dd78de, .force 15 48 (.fork 5 10 53)),
    (0x8021000000008620, .force 41 11 (.force 33 45 (.fork 1 49 61)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c0200a_2000220022200800,
     True.intro⟩

public theorem win_2004220208_200020002480001 : Winning 27 0x2004220208 0x200020002480001 :=
  nodePacked 28 1 false
    [(0x2022000200042022, .force 12 6 (.force 16 31 (.force 24 20 (.fork 48 15 36)))),
    (0xdddcfddde9915dd4, .force 5 53 (.force 48 15 (.force 33 18 (.fork 1 13 49)))),
    (0x1000000008000, .force 5 53 (.force 6 12 (.force 4 7 (.force 16 31 (.force 20 24 (.force 36 52 (.fork 38 39 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220208_200020012400001 : Winning 27 0x2004220208 0x200020012400001 :=
  nodePacked 19 1 false
    [(0xfdfffddf6990fdf6, .fork 16 18 31),
    (0x80050000, .force 5 53 (.force 12 6 (.force 13 1 (.fork 15 14 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004228008_1000020410021 : Winning 27 0x2004228008 0x1000020410021 :=
  nodePacked 32 1 false
    [(0x3112220200002002, .force 47 42 (.force 63 31 (.force 43 23 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xceecdddcdb9c5704, .force 11 7 (.force 41 56 (.force 1 61 (.fork 33 45 49)))),
    (0x8d0, .force 47 42 (.force 63 31 (.force 43 23 (.force 39 35 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 51 25 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004238000_1000082000031 : Winning 27 0x2004238000 0x1000082000031 :=
  nodePacked 7 1 false
    [(0xffeeffdf31106e4e, .force 18 19 (.fork 22 30 52)),
    (0x40000, .force 3 11 (.force 22 52 (.force 60 41 (.force 20 23 (.force 28 24 (.force 12 44 (.force 14 13 (.force 38 50 (.fork 6 9 54))))))))),
    (0x48c80000, .force 11 3 (.force 41 56 (.force 1 61 (.fork 33 45 49)))),
    (0x10000000000000, .force 3 11 (.force 19 18 (.force 51 35 (.force 39 27 (.force 23 55 (.force 20 22 (.force 38 36 (.force 14 50 (.force 28 24 (.force 12 13 (.force 60 44 (.force 30 45 (.force 46 62 (.fork 63 29 43))))))))))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238080_1000082000131,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238080_1000082001031,
     True.intro⟩

public theorem win_2004238000_1000082000821 : Winning 27 0x2004238000 0x1000082000821 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 18 19 (.force 45 33 (.fork 30 22 60))),
    (0xdffcdddd79dc77dc, .force 1 61 (.fork 33 45 49)),
    (0x200200000000, .force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.force 39 55 (.force 60 3 (.force 51 27 (.force 54 57 (.fork 38 6 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004238000_1040082000021 : Winning 27 0x2004238000 0x1040082000021 :=
  nodePacked 4 1 false
    [(0xf7eefbcf01007e4e, .force 18 19 (.force 22 30 (.force 52 7 (.fork 20 23 36)))),
    (0x10000000000080, .force 18 19 (.force 22 30 (.force 23 20 (.force 38 55 (.force 39 36 (.force 51 27 (.force 54 6 (.force 60 57 (.force 41 3 (.force 1 61 (.fork 33 45 49))))))))))),
    (0x80c0000, .force 38 55 (.force 14 50 (.force 12 13 (.force 36 39 (.force 20 52 (.force 28 24 (.force 60 44 (.force 45 30 (.force 41 33 (.force 3 22 (.fork 11 7 56))))))))))),
    (0x70d00000, .force 19 18 (.force 38 55 (.force 39 36 (.force 51 27 (.force 3 35 (.force 11 7 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))))),
    (0x1000000000, .force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.fork 55 38 39)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238010_1040082000121,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238010_801040082000021,
     True.intro⟩

public theorem win_2004280003_1b410000 : Winning 27 0x2004280003 0x1b410000 :=
  nodePacked 20 2 false
    [(0xffdeffdfe0867bdc, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 41 61 (.force 42 63 (.fork 40 43 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280011_d2440000 : Winning 27 0x2004280011 0xd2440000 :=
  nodePacked 29 1 false
    [(0xffdeffdf09937bce, .force 5 53 (.fork 15 10 48)),
    (0x21000000008420, .force 12 8 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280044_4040044400400000 : Winning 27 0x2004280044 0x4040044400400000 :=
  nodePacked 46 0 false
    [(0xc401, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))))),
    (0xbb9abb9bfb973b9a, .force 15 48 (.force 10 14 (.fork 5 0 53))),
    (0x21000000000020, .force 31 16 (.force 27 23 (.force 14 10 (.force 25 24 (.force 29 17 (.force 13 49 (.fork 12 15 63)))))))]
    [50, 58] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024880004_12730000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024880004_13720000,
     True.intro⟩

public theorem win_2004280044_4040444000400000 : Winning 27 0x2004280044 0x4040444000400000 :=
  nodePacked 34 0 false
    [(0xbbbbbb9b7b90bbbb, .force 14 10 (.force 16 31 (.fork 18 17 50))),
    (0x400000000000400, .force 50 18 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 51 17 49))))),
    (0x80070000, .force 5 53 (.force 15 48 (.fork 10 0 14)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420212_2202020022200000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420212_2200020022202000,
     True.intro⟩

public theorem win_2004280044_4044044000400000 : Winning 27 0x2004280044 0x4044044000400000 :=
  nodePacked 58 0 false
    [(0x3b9abb9bfb977f9b, .force 48 15 (.fork 53 5 63)),
    (0x20000000000020, .force 48 15 (.force 16 31 (.force 18 17 (.force 0 32 (.fork 3 1 33))))),
    (0x8001000000008000, .force 16 31 (.force 17 18 (.force 53 5 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_5006800084_10002000700030,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_5006800084_30002000700010,
     True.intro⟩

public theorem win_2004280044_4440044000400000 : Winning 27 0x2004280044 0x4440044000400000 :=
  nodePacked 50 0 false
    [(0xbbbbbb9b7b90ffbb, .force 16 31 (.fork 18 17 34)),
    (0x80070000, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x400000000000, .force 34 18 (.force 48 15 (.force 51 49 (.force 3 35 (.fork 0 1 17)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004422012_2000220022200200,
     True.intro⟩

public theorem win_2004280300_a00070002000000 : Winning 27 0x2004280300 0xa00070002000000 :=
  nodePacked 43 0 false
    [(0x20000000000c21, .force 31 16 (.force 23 27 (.force 63 3 (.fork 15 47 48)))),
    (0xf0def0dff9d770de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 39 55 (.force 35 47 (.fork 3 51 63)))))))]
    [56, 58] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014120004_a2e80000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014120004_2ae80000,
     True.intro⟩

public theorem win_2004280300_a000e0002000000 : Winning 27 0x2004280300 0xa000e0002000000 :=
  nodePacked 40 0 false
    [(0x1011001100008011, .force 16 31 (.force 18 17 (.force 22 30 (.force 20 23 (.fork 24 28 56))))),
    (0xe4eef0ce70c674ee, .force 56 24 (.force 48 15 (.force 60 52 (.force 0 20 (.fork 16 31 32))))),
    (0x89110000, .force 11 10 (.force 5 53 (.force 13 1 (.force 15 48 (.force 3 7 (.fork 12 6 14))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200044_4040444000404000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200044_4044444000400000,
     True.intro⟩

public theorem win_2004280300_b00060002000000 : Winning 27 0x2004280300 0xb00060002000000 :=
  nodePacked 58 0 false
    [(0x70def0dff9d77cdf, .force 48 15 (.fork 53 5 63)),
    (0x21000000000020, .force 16 31 (.force 18 17 (.force 22 30 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 0 (.force 6 3 (.fork 38 54 55))))))))),
    (0x8000000000008000, .force 5 53 (.force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_601c100004_a2e80000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_601c100004_82ea0000,
     True.intro⟩

public theorem win_2004280300_e00060002000000 : Winning 27 0x2004280300 0xe00060002000000 :=
  nodePacked 56 0 false
    [(0x8021000008008c21, .force 16 31 (.force 18 17 (.force 22 30 (.force 20 23 (.fork 24 28 40))))),
    (0x70def0dff1d770de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x80000000000, .force 40 24 (.force 48 15 (.force 16 31 (.force 0 32 (.fork 60 20 52)))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6092800002_45710000,
     True.intro⟩

public theorem win_20042a0008_20002440201 : Winning 27 0x20042a0008 0x20002440201 :=
  nodePacked 57 1 false
    [(0x75fe70de711075f6, .force 31 16 (.force 23 27 (.force 63 43 (.fork 15 47 48)))),
    (0x88008d0188810800, .force 51 35 (.force 53 5 (.force 49 61 (.fork 48 15 50)))),
    (0x8000, .force 51 35 (.force 31 16 (.force 23 27 (.force 63 43 (.force 59 55 (.force 58 56 (.fork 53 5 48))))))),
    (0x1000000000000, .force 51 35 (.force 53 5 (.force 61 49 (.force 60 54 (.force 63 62 (.force 23 43 (.fork 31 16 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042a0008_20012400201 : Winning 27 0x20042a0008 0x20012400201 :=
  nodePacked 57 1 false
    [(0xfdfffddf6990fdf6, .fork 16 18 31),
    (0x80050000, .force 51 35 (.force 48 15 (.force 49 50 (.fork 53 5 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042a0008_1000002440003 : Winning 27 0x20042a0008 0x1000002440003 :=
  nodePacked 32 2 false
    [(0x77fe73de711077f4, .force 31 16 (.force 23 27 (.force 63 43 (.fork 47 15 42)))),
    (0x8800080088818800, .force 35 51 (.force 34 33 (.force 42 47 (.force 38 46 (.force 44 41 (.fork 36 39 40)))))),
    (0x840000000000, .force 35 51 (.force 33 34 (.force 5 53 (.force 41 45 (.force 11 56 (.force 7 15 (.force 4 6 (.fork 38 44 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042a0008_200020002440001 : Winning 27 0x20042a0008 0x200020002440001 :=
  nodePacked 9 1 false
    [(0x2062004000007062, .force 31 16 (.force 23 27 (.force 63 43 (.fork 15 47 48)))),
    (0xdd9cfd9ff9910d94, .force 5 53 (.force 12 6 (.force 13 1 (.fork 15 14 48)))),
    (0x8000, .force 31 16 (.force 23 27 (.force 43 63 (.force 35 51 (.force 39 47 (.force 38 36 (.fork 55 4 7))))))),
    (0x1000000000000, .force 5 53 (.force 12 6 (.force 13 1 (.force 15 14 (.force 51 35 (.force 27 39 (.fork 31 16 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042a0008_200020012400001 : Winning 27 0x20042a0008 0x200020012400001 :=
  nodePacked 9 1 false
    [(0xfdfffddf6990fdf6, .fork 16 18 31),
    (0x80050000, .force 5 53 (.force 12 6 (.force 13 1 (.fork 15 14 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20042c0004_4000044080400040 : Winning 27 0x20042c0004 0x4000044080400040 :=
  nodePacked 54 0 false
    [(0x30003, .force 48 15 (.force 3 33 (.force 51 35 (.fork 50 34 49)))),
    (0x8000c00300000008, .force 34 50 (.force 17 16 (.force 0 51 (.force 5 53 (.fork 15 10 48))))),
    (0x3fbe3b987b907fb0, .force 16 17 (.force 48 15 (.force 0 32 (.fork 3 1 33)))),
    (0x1000000008000, .force 34 50 (.force 17 16 (.force 5 53 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 0 3 51)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800032_82004000700040,
     True.intro⟩

public theorem win_20042c0004_4000044480400000 : Winning 27 0x20042c0004 0x4000044480400000 :=
  nodePacked 46 0 false
    [(0x8001000000008001, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))),
    (0x800b0000000a, .force 17 16 (.force 53 5 (.force 48 15 (.force 63 58 (.fork 29 12 25))))),
    (0x3fbe3b907b907fb0, .force 48 15 (.force 16 17 (.force 0 32 (.fork 3 1 33)))),
    (0x30000, .force 53 5 (.force 48 15 (.force 63 58 (.force 12 29 (.force 24 36 (.force 25 27 (.force 49 13 (.force 3 33 (.fork 51 35 50)))))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_60240c0004_12e24000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_60240c0004_12724000,
     True.intro⟩

public theorem win_20042c0004_4040044080400000 : Winning 27 0x20042c0004 0x4040044080400000 :=
  nodePacked 6 0 false
    [(0x20000040004421, .force 48 15 (.force 3 33 (.force 51 35 (.fork 50 34 49)))),
    (0xbb9abb9b3b933b9a, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 5 53 (.force 17 16 (.force 25 29 (.force 13 49 (.force 1 9 (.force 0 3 (.fork 34 50 51)))))))]
    [34, 46, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0044_4040044480400000,
     moveForcesPacked 34 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420232_2210020022202000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0044_4044044080400000,
     moveForcesPacked 50 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004422032_2010220022200200),
     True.intro⟩

public theorem win_20042c0040_40044080400004 : Winning 27 0x20042c0040 0x40044080400004 :=
  nodePacked 62 0 false
    [(0x9d9d99990990df99, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))),
    (0x2202220272002002, .force 15 48 (.force 17 16 (.force 5 53 (.force 7 4 (.force 3 11 (.force 0 10 (.fork 51 34 35))))))),
    (0x20000000030020, .force 48 15 (.force 3 33 (.force 12 9 (.force 24 36 (.force 51 35 (.force 49 50 (.fork 25 13 27)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6014840004_27a4000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6014840004_22784000,
     True.intro⟩

public theorem win_20042c0040_40044480400000 : Winning 27 0x20042c0040 0x40044480400000 :=
  nodePacked 46 0 false
    [(0x424000022001421, .force 17 16 (.force 48 15 (.force 33 3 (.force 1 49 (.fork 41 45 61))))),
    (0x3b9abb9b59906b9a, .force 17 16 (.force 53 5 (.force 48 15 (.force 63 58 (.fork 29 12 25))))),
    (0x8001000000008000, .force 17 16 (.force 53 5 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))),
    (0x30000, .force 53 5 (.force 48 15 (.force 63 58 (.force 12 29 (.fork 3 9 33)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024840004_27a4000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024840004_12724000,
     True.intro⟩

public theorem win_20042c0040_40444080400000 : Winning 27 0x20042c0040 0x40444080400000 :=
  nodePacked 34 0 false
    [(0x1000000008001, .force 2 50 (.force 17 16 (.force 53 5 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))))),
    (0x3fb63b917b907fb2, .force 48 15 (.force 3 33 (.force 17 16 (.fork 51 0 35)))),
    (0x8008800a00030008, .force 2 50 (.force 5 53 (.force 10 14 (.fork 15 0 48))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420230_210020022200002,
     moveForcesPacked 2 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420232_2210020022202000),
     True.intro⟩

public theorem win_20042c0040_4040044080400000 : Winning 27 0x20042c0040 0x4040044080400000 :=
  nodePacked 2 0 false
    [(0x20000040004421, .force 48 15 (.force 3 33 (.force 51 35 (.fork 50 34 49)))),
    (0xbb9abb9b3b933b9a, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 5 53 (.force 17 16 (.force 25 29 (.force 13 49 (.force 1 9 (.force 0 3 (.fork 34 50 51)))))))]
    [34, 46, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0044_4040044480400000,
     moveForcesPacked 34 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420232_2210020022202000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0044_4044044080400000,
     moveForcesPacked 50 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004422032_2010220022200200),
     True.intro⟩

public theorem win_2004381000_4012400021 : Winning 27 0x2004381000 0x4012400021 :=
  nodePacked 41 1 false
    [(0x2000200220000002, .force 11 56 (.force 15 48 (.force 3 7 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))),
    (0x100010000600c, .force 1 61 (.force 16 31 (.force 17 18 (.fork 33 45 49)))),
    (0xdfbedd9cc9860f90, .force 15 48 (.force 13 14 (.force 61 1 (.fork 45 29 33)))),
    (0x10000, .force 45 33 (.force 61 1 (.force 13 29 (.fork 15 14 48))))]
    [6, 15, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_20002480221,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_20002488021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_200020002480021,
     True.intro⟩

public theorem win_2004381000_4012400041 : Winning 27 0x2004381000 0x4012400041 :=
  nodePacked 54 1 false
    [(0xff0eff8fe8876b0e, .force 48 15 (.force 36 24 (.force 52 4 (.fork 53 5 55)))),
    (0x90001001000090, .force 15 48 (.force 16 31 (.force 17 18 (.force 13 14 (.force 5 53 (.force 1 9 (.force 33 49 (.fork 41 45 61)))))))),
    (0x400, .force 48 15 (.force 5 53 (.force 36 24 (.force 52 4 (.force 60 56 (.force 16 31 (.force 18 17 (.force 3 33 (.fork 51 35 57))))))))),
    (0x20000000000000, .force 16 31 (.force 48 15 (.force 36 24 (.force 52 4 (.force 56 60 (.force 41 11 (.force 18 17 (.fork 33 3 45))))))))]
    [5, 15, 48] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_100040200801a_8020000021901,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_100040200801a_8020004021101,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_100040200801a_8022000021101,
     True.intro⟩

public theorem win_2004381000_4012408001 : Winning 27 0x2004381000 0x4012408001 :=
  nodePacked 41 1 false
    [(0xcd9ddd9d09804b9c, .force 1 61 (.force 33 45 (.force 17 49 (.fork 16 18 31)))),
    (0x1000000000002400, .force 5 53 (.force 1 61 (.force 16 31 (.force 17 18 (.fork 33 45 49))))),
    (0x80050000, .force 45 33 (.force 56 11 (.force 61 1 (.force 29 13 (.force 63 46 (.force 60 62 (.force 48 52 (.fork 53 5 58)))))))),
    (0x240020000, .force 1 61 (.force 5 53 (.force 9 13 (.force 11 56 (.force 10 8 (.force 31 16 (.force 27 23 (.force 42 58 (.fork 43 40 59))))))))),
    (0x20000000, .force 1 61 (.force 5 53 (.force 9 13 (.force 45 33 (.force 6 3 (.force 11 56 (.force 10 8 (.force 31 16 (.force 27 23 (.force 42 58 (.fork 43 40 59))))))))))),
    (0x2222000000000000, .force 16 31 (.force 18 17 (.force 33 45 (.force 48 3 (.force 36 24 (.force 52 4 (.fork 56 11 60)))))))]
    [1, 5, 6, 45, 54] (by decide +kernel)
    ⟨moveForcesPacked 56 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000401289088_8008003000420841)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_20002488021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_20002488201,
     moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6092440001_41004291008),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_200020002488001,
     True.intro⟩

public theorem win_2004381000_1004012400001 : Winning 27 0x2004381000 0x1004012400001 :=
  nodePacked 41 1 false
    [(0xdfbcdd9d0980efbc, .force 16 31 (.force 1 61 (.force 17 18 (.fork 33 45 49)))),
    (0x200260060000, .force 1 61 (.force 5 53 (.force 13 9 (.force 11 56 (.force 15 14 (.force 3 7 (.force 51 35 (.force 27 39 (.fork 31 16 23)))))))))]
    [1, 6, 16, 31, 49, 54, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_1020002480011,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_1020002480201,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_1020002490001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_1020082480001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_11020002480001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_201020002480001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014220008_81020002480001,
     True.intro⟩

public theorem win_2004381000_40004012400001 : Winning 27 0x2004381000 0x40004012400001 :=
  nodePacked 6 1 false
    [(0xff0eff8fe8876f0e, .force 5 53 (.force 48 15 (.force 36 24 (.fork 4 7 52)))),
    (0xb00010010000b0, .force 3 9 (.force 16 31 (.force 18 17 (.fork 48 15 33)))),
    (0x1000000008000, .force 5 53 (.force 9 3 (.force 1 13 (.force 16 31 (.force 17 18 (.force 33 49 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400212_2200020002220000 : Winning 27 0x2004400212 0x2200020002220000 :=
  nodePacked 29 0 false
    [(0xddcdfddfd99ddd0d, .force 5 13 (.fork 7 6 52)),
    (0x100000000020e0, .force 15 48 (.force 30 18 (.force 28 31 (.force 60 45 (.force 12 44 (.force 0 8 (.force 46 63 (.force 62 14 (.fork 2 3 42)))))))))]
    [49, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006800052_d0004000700000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006800052_e0004000700000,
     True.intro⟩

public theorem win_2004400212_2200020022200000 : Winning 27 0x2004400212 0x2200020022200000 :=
  nodePacked 17 0 false
    [(0xddedddddd99ddd0d, .force 49 33 (.force 7 52 (.fork 5 6 13))),
    (0x100000000000e0, .force 18 30 (.force 48 15 (.fork 33 3 49))),
    (0x200200000000, .force 13 5 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 12 6 14)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420212_2200020022202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420212_2202020022200000,
     True.intro⟩

public theorem win_2004400212_2202020002200000 : Winning 27 0x2004400212 0x2202020002200000 :=
  nodePacked 53 0 false
    [(0xddcdfddfd99ddd0d, .force 7 52 (.fork 5 6 13)),
    (0x100000000020e0, .force 18 30 (.force 48 15 (.force 3 33 (.force 0 2 (.force 32 16 (.force 42 47 (.fork 58 10 63)))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2444280004_4000444000404040,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2444280004_4040444000404000,
     True.intro⟩

public theorem win_2004400212_2220020002200000 : Winning 27 0x2004400212 0x2220020002200000 :=
  nodePacked 49 0 false
    [(0xdd0dfddfd99ddd0d, .force 7 52 (.fork 5 6 13)),
    (0xd00000200020e0, .force 17 33 (.force 18 30 (.force 19 16 (.force 48 15 (.force 51 50 (.force 3 35 (.fork 0 2 34)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2404284004_4000444040400040,
     True.intro⟩

public theorem win_2004400230_210020002200002 : Winning 27 0x2004400230 0x210020002200002 :=
  nodePacked 61 0 false
    [(0xdde6fd9d99996d05, .force 18 30 (.force 6 7 (.force 3 12 (.fork 48 15 33)))),
    (0x1000000009008, .force 30 18 (.force 6 7 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))),
    (0xc0, .force 30 18 (.force 15 48 (.force 60 45 (.force 63 62 (.force 47 31 (.force 42 32 (.fork 10 0 58))))))),
    (0x8004240040000, .force 15 48 (.force 0 10 (.force 6 7 (.fork 12 3 8))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6014060004_22e84000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6014060004_22784000,
     True.intro⟩

public theorem win_2004400230_210020002220000 : Winning 27 0x2004400230 0x210020002220000 :=
  nodePacked 29 0 false
    [(0xdde6fd9d99996d05, .force 6 7 (.force 3 12 (.force 18 30 (.fork 48 15 33)))),
    (0x80042400400c8, .force 15 48 (.force 0 10 (.force 12 8 (.fork 13 1 14)))),
    (0x2001000000009000, .force 1 13 (.force 6 7 (.force 30 18 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006800062_42004000700010,
     True.intro⟩

public theorem win_2004400230_210020022200000 : Winning 27 0x2004400230 0x210020022200000 :=
  nodePacked 17 0 false
    [(0x11000000000015c1, .force 1 13 (.force 18 30 (.force 33 49 (.fork 48 3 15)))),
    (0xcceefddfd99d6804, .force 15 48 (.force 0 10 (.force 6 7 (.fork 12 3 8)))),
    (0x1000000008008, .force 1 13 (.force 6 7 (.force 30 18 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420230_210020022200002,
     moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420232_2210020022202000),
     True.intro⟩

public theorem win_2004408011_1001044400200000 : Winning 27 0x2004408011 0x1001044400200000 :=
  nodePacked 46 1 false
    [(0xeeeebb9bfb9f7b0e, .force 5 10 (.fork 7 6 52)),
    (0x4e0, .force 12 8 (.force 14 13 (.fork 30 18 62))),
    (0x100000000000000, .force 52 7 (.force 12 8 (.force 14 13 (.fork 30 18 62))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_600210100a_b020000e00000,
     True.intro⟩

public theorem win_2004408011_1001444000200000 : Winning 27 0x2004408011 0x1001444000200000 :=
  nodePacked 34 1 false
    [(0xeeeebb9bfb9f7b0e, .force 5 10 (.fork 7 6 52)),
    (0x4e0, .force 12 8 (.force 51 17 (.force 27 39 (.force 25 24 (.fork 13 14 49))))),
    (0x100000000000000, .force 52 7 (.force 10 5 (.force 12 8 (.force 14 13 (.force 2 6 (.fork 18 30 50))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404408011_1011444000200000,
     True.intro⟩

public theorem win_2004408011_1011044000200000 : Winning 27 0x2004408011 0x1011044000200000 :=
  nodePacked 56 1 false
    [(0x20001b0800000cea, .force 12 8 (.force 18 30 (.force 13 14 (.force 25 49 (.force 27 24 (.force 19 28 (.force 51 39 (.fork 17 16 34)))))))),
    (0xceeea093fb9f7304, .force 5 10 (.force 11 41 (.fork 7 3 6)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1002004401810_4022208088,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1002004401810_4002228088,
     True.intro⟩

public theorem win_2004408081_11000002200c00 : Winning 27 0x2004408081 0x11000002200c00 :=
  nodePacked 60 1 false
    [(0xefeedfdf9999707e, .fork 30 18 45),
    (0x40000, .force 45 30 (.fork 41 3 33)),
    (0x200040000000, .force 40 20 (.force 41 3 (.force 42 43 (.force 47 32 (.force 63 31 (.fork 62 2 61))))))]
    [8, 9, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_1002202408008_8008200024042000,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_1002202408008_a008200004042000,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_1002202408008_8808200004042000,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_1002202408008_8088200004042000,
     True.intro⟩

public theorem win_20044080a0_1011000080200400 : Winning 27 0x20044080a0 0x1011000080200400 :=
  nodePacked 56 0 false
    [(0xeeeefddf7b9f7357, .fork 11 3 41),
    (0x20000000808, .force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408101_1044400002004 : Winning 27 0x2004408101 0x1044400002004 :=
  nodePacked 46 1 false
    [(0x1104000000000a0a, .force 18 30 (.force 4 12 (.force 5 10 (.fork 7 6 52)))),
    (0xeeeabb9bfbbb5050, .force 10 5 (.force 7 52 (.fork 11 3 9))),
    (0x100000000004a0, .force 12 4 (.force 63 29 (.force 47 31 (.force 45 44 (.fork 30 18 60)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_600210100c_8008000e00180,
     True.intro⟩

public theorem win_2004408101_1444000002004 : Winning 27 0x2004408101 0x1444000002004 :=
  nodePacked 34 1 false
    [(0xeeee999bbbbb5672, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x1110220040040888, .force 4 12 (.force 5 10 (.force 21 53 (.force 23 20 (.force 51 17 (.force 27 39 (.fork 31 16 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004418400_1840100200001 : Winning 27 0x2004418400 0x1840100200001 :=
  nodePacked 63 1 false
    [(0x6eee59debb9a7376, .force 7 52 (.force 30 18 (.force 3 11 (.fork 60 41 45)))),
    (0x1110220000000888, .force 18 30 (.force 19 17 (.force 25 28 (.force 27 24 (.force 51 39 (.force 12 38 (.fork 13 14 49))))))),
    (0x40040000, .force 7 52 (.force 3 11 (.force 23 43 (.force 39 55 (.force 27 51 (.force 19 31 (.fork 25 24 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004420210_200020022200002 : Winning 27 0x2004420210 0x200020022200002 :=
  nodePacked 61 0 false
    [(0xcceefddfd99d6505, .force 15 48 (.force 7 52 (.force 6 5 (.fork 3 11 12)))),
    (0x1001000000008008, .force 18 30 (.force 52 7 (.force 36 20 (.force 38 39 (.force 54 6 (.force 50 14 (.force 2 34 (.fork 62 42 58)))))))),
    (0x1100000000018e0, .force 18 30 (.force 19 16 (.force 48 15 (.force 3 33 (.force 51 35 (.force 50 49 (.fork 34 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004420210_2200020022200000 : Winning 27 0x2004420210 0x2200020022200000 :=
  nodePacked 1 0 false
    [(0xddedddddd99ddd0d, .force 49 33 (.force 7 52 (.fork 5 6 13))),
    (0x100000000000e0, .force 18 30 (.force 48 15 (.fork 33 3 49))),
    (0x200200000000, .force 13 5 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 12 6 14)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420212_2200020022202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420212_2202020022200000,
     True.intro⟩

public theorem win_2004421010_8000400022200001 : Winning 27 0x2004421010 0x8000400022200001 :=
  nodePacked 42 1 false
    [(0x3bcebbdfd99dab0a, .force 10 58 (.force 7 52 (.force 6 5 (.fork 2 14 62)))),
    (0x4421000000004444, .force 32 47 (.force 52 7 (.force 36 20 (.force 44 40 (.force 60 28 (.force 38 39 (.fork 41 3 35))))))),
    (0x100000000000a0, .force 10 58 (.force 2 62 (.force 14 6 (.fork 15 13 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004422010_2000200022200002 : Winning 27 0x2004422010 0x2000200022200002 :=
  nodePacked 41 0 false
    [(0xceeedddfd99d5765, .force 7 52 (.force 11 56 (.fork 3 15 60))),
    (0x1101000000008808, .force 7 52 (.force 6 5 (.force 30 18 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42))))))),
    (0x10000000000080, .force 15 48 (.force 12 14 (.force 0 8 (.force 10 5 (.force 42 58 (.force 40 43 (.fork 60 3 20)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004422010_2000220022200000 : Winning 27 0x2004422010 0x2000220022200000 :=
  nodePacked 1 0 false
    [(0xddefdddfd99ddd0d, .force 7 52 (.fork 5 6 9)),
    (0x100000000000e0, .force 33 49 (.force 48 15 (.fork 18 3 30))),
    (0x200000000000000, .force 9 5 (.force 15 48 (.force 12 14 (.force 0 8 (.fork 3 2 6)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004422012_2000220022200200,
     True.intro⟩

end TicTacToe.Qubic
