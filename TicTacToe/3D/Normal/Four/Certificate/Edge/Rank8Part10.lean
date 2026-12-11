module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2038409001_1000c7202000 : Winning 25 0x2038409001 0x1000c7202000 :=
  nodePacked 16 1 false
    [(0x10000000000fba, .force 32 48 (.force 39 51 (.force 38 36 (.force 42 47 (.fork 46 34 63))))),
    (0xffefefdf009e4044, .force 10 5 (.force 7 52 (.force 11 3 (.fork 8 4 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2038409001_1000400087200008 : Winning 25 0x2038409001 0x1000400087200008 :=
  nodePacked 16 1 false
    [(0xeaeebbdf409e6a06, .force 5 10 (.force 7 52 (.fork 4 6 8))),
    (0x110040000000190, .force 10 5 (.force 14 13 (.force 6 2 (.force 38 54 (.fork 39 36 51))))),
    (0x401000000000460, .force 4 8 (.force 52 7 (.force 36 20 (.fork 39 38 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2038808009_80000000026b0080 : Winning 25 0x2038808009 0x80000000026b0080 :=
  nodePacked 18 1 false
    [(0x7ffeffdd41107f76, .fork 48 26 33),
    (0x1000004000000, .force 31 30 (.force 1 2 (.force 5 10 (.force 13 9 (.force 39 51 (.force 38 36 (.force 45 61 (.force 41 33 (.force 44 35 (.fork 12 14 60)))))))))),
    (0x280000000, .force 26 48 (.force 39 51 (.force 38 36 (.force 50 14 (.fork 2 1 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2038808009_80000000026e0080 : Winning 25 0x2038808009 0x80000000026e0080 :=
  nodePacked 16 1 false
    [(0x7ffeffde81107f76, .fork 48 26 32),
    (0x1000104000000, .force 30 31 (.force 20 24 (.fork 60 40 45))),
    (0x40000000, .force 26 48 (.force 2 1 (.force 10 5 (.force 39 51 (.force 38 36 (.fork 14 6 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048089108_17410081 : Winning 25 0x2048089108 0x17410081 :=
  nodePacked 20 1 false
    [(0xff76ff5620266e76, .force 31 23 (.fork 51 35 39)),
    (0x88008800800000, .force 14 13 (.force 45 60 (.force 46 62 (.force 47 44 (.fork 63 29 31)))))]
    [31, 32, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048189108_97410081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048189108_117410081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048189108_1000017410081,
     True.intro⟩

public theorem win_2048089108_17500081 : Winning 25 0x2048089108 0x17500081 :=
  nodePacked 16 1 false
    [(0xeff7df57a0066e76, .force 60 45 (.fork 51 35 39)),
    (0x8208800200000, .force 23 31 (.force 9 6 (.force 11 10 (.fork 43 59 63))))]
    [23, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048099108_17d00081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048099108_1000000017500081,
     True.intro⟩

public theorem win_204808d001_17412010 : Winning 25 0x204808d001 0x17412010 :=
  nodePacked 20 1 false
    [(0xefffdedf20860fee, .fork 60 40 45),
    (0x1000210000200000, .force 31 23 (.force 46 62 (.fork 63 29 47)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204818d001_97412010,
     True.intro⟩

public theorem win_204808d001_17502010 : Winning 25 0x204808d001 0x17502010 :=
  nodePacked 16 1 false
    [(0xffe7ff4b20200fee, .force 23 31 (.force 17 18 (.fork 51 34 39))),
    (0x8008480060000, .force 32 48 (.force 5 10 (.force 42 47 (.fork 21 53 63))))]
    [23, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204809d001_17d02010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204809d001_1017502010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204809d001_10000017502010,
     True.intro⟩

public theorem win_204808d001_40016402110 : Winning 25 0x204808d001 0x40016402110 :=
  nodePacked 59 1 false
    [(0xb0000000aee, .force 62 46 (.force 31 23 (.force 63 47 (.fork 60 45 61)))),
    (0xb7fff0dfa1b70000, .force 10 5 (.force 11 43 (.force 3 7 (.fork 6 2 9))))]
    [10, 62] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_10440a4800c00_840048040000d008,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_10440a4800c00_8400480400009208,
     True.intro⟩

public theorem win_204808d001_40016402410 : Winning 25 0x204808d001 0x40016402410 :=
  nodePacked 58 1 false
    [(0x33ff3bdf01070aea, .force 31 23 (.force 63 47 (.fork 46 29 62))),
    (0x80008000a0b00004, .force 62 46 (.force 54 50 (.force 51 39 (.fork 60 45 57)))),
    (0x400000000000, .force 23 31 (.force 51 39 (.force 3 35 (.force 43 63 (.fork 11 7 59)))))]
    [8, 59, 62] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_1044084802c00_840048040000d008,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_1044084802c00_840008042000d008,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_1044084802c00_840008040000d208,
     True.intro⟩

public theorem win_204808d001_800040016402010 : Winning 25 0x204808d001 0x800040016402010 :=
  nodePacked 8 1 false
    [(0xb6fff9dfa1b70002, .force 10 5 (.force 9 11 (.fork 6 2 3))),
    (0x100020000000aec, .force 62 46 (.force 31 23 (.force 63 47 (.fork 60 45 61))))]
    [10, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d101_800040016402410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d101_4800040016402010,
     True.intro⟩

public theorem win_204808d001_4000040016402010 : Winning 25 0x204808d001 0x4000040016402010 :=
  nodePacked 2 1 false
    [(0xb7fffbdfa1b70a8a, .fork 10 5 6),
    (0x60, .force 51 39 (.fork 3 1 35))]
    [8, 10, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d005_4000040016402110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d005_4000040016402410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808d005_4800040016402010,
     True.intro⟩

public theorem win_2048099800_17d00080 : Winning 25 0x2048099800 0x17d00080 :=
  nodePacked 21 0 false
    [(0x20000000000421, .force 14 13 (.force 46 62 (.force 63 29 (.force 47 31 (.fork 45 44 60))))),
    (0x7b5e7b5ea006635e, .force 5 53 (.force 0 10 (.force 32 48 (.fork 42 47 63)))),
    (0x8481840100000000, .force 39 51 (.force 5 53 (.force 13 14 (.force 9 1 (.fork 10 0 8)))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048299800_8017d00080,
     True.intro⟩

public theorem win_2048189800_97410080 : Winning 25 0x2048189800 0x97410080 :=
  nodePacked 21 0 false
    [(0x1020210000000421, .force 14 13 (.force 46 62 (.force 51 39 (.force 59 43 (.fork 63 29 55))))),
    (0xefdfdedf2086635e, .force 5 53 (.force 60 45 (.fork 0 10 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048405009_104800d000008040 : Winning 25 0x2048405009 0x104800d000008040 :=
  nodePacked 57 1 false
    [(0x29b3b30f970f2fb6, .force 46 62 (.force 63 29 (.force 21 42 (.fork 23 20 43)))),
    (0xc4044c0020b00000, .force 18 26 (.force 1 2 (.force 33 48 (.force 49 17 (.force 25 13 (.fork 41 9 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048405009_120800d000008040 : Winning 25 0x2048405009 0x120800d000008040 :=
  nodePacked 54 1 false
    [(0x4000440000000006, .force 26 18 (.force 25 24 (.force 19 28 (.force 23 31 (.force 52 7 (.force 53 55 (.fork 21 5 20))))))),
    (0xadb7bb0fb7bf2fb0, .force 2 1 (.fork 62 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048c28008_b6280080 : Winning 25 0x2048c28008 0xb6280080 :=
  nodePacked 16 0 false
    [(0xefffdddf01147f77, .fork 60 41 45),
    (0x1000220000000000, .force 51 39 (.force 0 34 (.force 1 2 (.force 33 49 (.fork 48 18 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a600401_1048048004028000 : Winning 25 0x204a600401 0x1048048004028000 :=
  nodePacked 57 1 false
    [(0xedb7fb5f21057bfe, .force 23 20 (.fork 19 28 31)),
    (0x90980000, .force 53 5 (.fork 49 13 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a600401_1048240004108000 : Winning 25 0x204a600401 0x1048240004108000 :=
  nodePacked 57 1 false
    [(0xedb7dbdf01857bfe, .force 29 17 (.fork 28 19 31)),
    (0xb00a0000, .force 53 5 (.fork 49 13 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a630000_80000b1080009 : Winning 25 0x204a630000 0x80000b1080009 :=
  nodePacked 35 1 false
    [(0xddd4ddd50490dfd0, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.force 33 34 (.fork 49 1 13))))))),
    (0x2203220200042000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x20000000000000, .force 20 23 (.force 26 18 (.force 52 7 (.force 36 4 (.force 39 38 (.force 43 47 (.force 11 59 (.force 56 41 (.fork 48 15 60)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284a630000_80000b108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284a630000_80000b108000d,
     True.intro⟩

public theorem win_204a630000_80008b1080001 : Winning 25 0x204a630000 0x80008b1080001 :=
  nodePacked 3 1 false
    [(0xefe7ddd704947776, .force 7 52 (.force 15 11 (.fork 60 41 45))),
    (0x1010220000008880, .force 18 26 (.force 33 48 (.fork 49 1 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a630000_280000b1040001 : Winning 25 0x204a630000 0x280000b1040001 :=
  nodePacked 41 1 false
    [(0x2002200200002002, .force 3 60 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 20 63))))),
    (0xdfd5dddd0498dffc, .force 49 13 (.fork 33 1 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a640008_1048200004888000 : Winning 25 0x204a640008 0x1048200004888000 :=
  nodePacked 57 0 false
    [(0xcca4dfdd91115ff5, .force 17 29 (.force 33 48 (.fork 49 1 13))),
    (0x2003000000000002, .force 5 53 (.force 9 41 (.force 6 12 (.fork 7 4 52)))),
    (0x110000220022000, .force 53 5 (.force 61 49 (.fork 41 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a640008_1208200004888000 : Winning 25 0x204a640008 0x1208200004888000 :=
  nodePacked 54 0 false
    [(0xed07df5fb1137f57, .force 52 7 (.fork 53 5 55)),
    (0xa00080000000a0, .force 17 29 (.force 33 48 (.fork 49 1 13))),
    (0x10000000000000, .force 5 53 (.force 6 38 (.force 9 12 (.fork 13 1 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204c611000_9000000091048100 : Winning 25 0x204c611000 0x9000000091048100 :=
  nodePacked 47 0 false
    [(0xabb3a9a229a2afb, .force 42 32 (.force 62 2 (.force 14 46 (.force 50 38 (.fork 58 10 54))))),
    (0x444440500004404, .force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x4000000000, .force 23 20 (.force 42 32 (.force 62 2 (.force 53 5 (.force 52 7 (.force 54 55 (.fork 58 10 50)))))))]
    [40, 56, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20812e48000_80084000c0184008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20812e48000_c0080000c0184008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20812e48000_88080000c0184008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20812e48000_80880000c0184008,
     True.intro⟩

public theorem win_204c611000_9000010091040100 : Winning 25 0x204c611000 0x9000010091040100 :=
  nodePacked 56 0 false
    [(0xeee70df220a6677, .force 20 23 (.force 7 52 (.force 11 41 (.fork 15 3 48)))),
    (0x1000000000008, .force 52 7 (.force 53 5 (.force 55 54 (.force 4 38 (.fork 20 23 36))))),
    (0x108e0000800880, .force 15 48 (.force 51 39 (.force 14 13 (.fork 38 25 50))))]
    [15, 20, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_108010021090009,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_100010021190009,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_10001002109000d,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_10001002109000b,
     True.intro⟩

public theorem win_204c611000_9010000091040100 : Winning 25 0x204c611000 0x9010000091040100 :=
  nodePacked 56 0 false
    [(0xac2ff1d209a0ef7, .force 15 48 (.force 51 39 (.force 14 13 (.fork 38 25 50)))),
    (0x1000000004008, .force 53 5 (.force 41 11 (.force 61 1 (.force 49 57 (.force 13 25 (.fork 45 29 33)))))),
    (0x200002000, .force 53 5 (.force 11 41 (.force 15 48 (.force 3 7 (.force 51 39 (.force 38 25 (.fork 6 9 54))))))),
    (0x42c00c002000000, .force 41 11 (.force 61 1 (.force 45 33 (.force 13 29 (.fork 15 14 48)))))]
    [15, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_108000021090019,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_10000002109001d,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_100401a620100_10000002109001b,
     True.intro⟩

public theorem win_204c611000_9100000091040100 : Winning 25 0x204c611000 0x9100000091040100 :=
  nodePacked 40 0 false
    [(0xac4fe1d209a0e77, .force 15 48 (.force 52 7 (.force 13 14 (.force 25 49 (.fork 51 38 39))))),
    (0x403008202006008, .force 52 7 (.force 53 5 (.force 55 54 (.force 4 38 (.fork 20 23 36))))),
    (0x28004000000000, .force 20 23 (.force 52 7 (.force 36 4 (.force 32 44 (.fork 48 0 15)))))]
    [7, 15, 52, 61, 62] (by decide +kernel)
    ⟨moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100244e210008_800c0000810ca004),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_244e210008_800c0000810c8004,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100244e210008_800e0000810c8004),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_244e210008_808c0000810c0004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_244e210008_880c0000810c0004,
     True.intro⟩

public theorem win_204c611000_b000000091040100 : Winning 25 0x204c611000 0xb000000091040100 :=
  nodePacked 62 0 false
    [(0xefe3edf229a0eff, .force 14 46 (.fork 15 13 48)),
    (0x1400000006000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x800000000000, .force 15 48 (.fork 14 13 46))]
    [15, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_100400080a489_402000704860,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_100400080a489_4000400000704860,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_100400080a489_400040704860,
     True.intro⟩

public theorem win_204c611000_d000000091040100 : Winning 25 0x204c611000 0xd000000091040100 :=
  nodePacked 61 0 false
    [(0xacedcdd029a0ef5, .force 15 48 (.force 41 1 (.force 13 14 (.fork 45 29 33)))),
    (0x420220220006002, .force 20 23 (.force 52 7 (.force 36 4 (.force 39 38 (.fork 15 48 51))))),
    (0x11000000000008, .force 1 41 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [15, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100040040d821_4440048024c0,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100040040d821_804440008024c0,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100040040d821_44c0008024c0,
     True.intro⟩

public theorem win_2058818008_866a0080 : Winning 25 0x2058818008 0x866a0080 :=
  nodePacked 29 0 false
    [(0x6fff87df01146f77, .force 60 45 (.force 63 43 (.fork 12 44 46))),
    (0x8000480000001000, .force 20 24 (.force 45 60 (.force 33 41 (.force 48 18 (.force 0 32 (.force 1 2 (.force 5 10 (.fork 13 9 61)))))))),
    (0x1000300000000000, .force 24 20 (.force 63 43 (.force 12 46 (.force 36 48 (.fork 39 38 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2058818008_a6680080 : Winning 25 0x2058818008 0xa6680080 :=
  nodePacked 17 0 false
    [(0x1, .force 24 20 (.force 39 51 (.force 60 45 (.force 12 44 (.fork 36 38 48))))),
    (0xeff7de5b00047f76, .force 20 24 (.force 51 39 (.force 0 34 (.fork 60 40 45)))),
    (0x8018401100000, .force 45 60 (.force 33 41 (.force 1 49 (.force 48 18 (.fork 0 2 32))))),
    (0x1000200000000000, .force 51 39 (.force 0 34 (.force 1 2 (.force 33 49 (.fork 48 18 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2058828008_26690080 : Winning 25 0x2058828008 0x26690080 :=
  nodePacked 31 0 false
    [(0x7fff77df01147f77, .fork 63 43 47),
    (0x8000880000000000, .force 45 60 (.force 33 41 (.force 1 49 (.force 51 39 (.fork 0 2 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2058828008_a6680080 : Winning 25 0x2058828008 0xa6680080 :=
  nodePacked 16 0 false
    [(0x1, .force 24 20 (.force 39 51 (.force 60 45 (.force 12 44 (.fork 36 38 48))))),
    (0xeff7de5b00047f76, .force 20 24 (.force 51 39 (.force 0 34 (.fork 60 40 45)))),
    (0x8018401100000, .force 45 60 (.force 33 41 (.force 1 49 (.force 48 18 (.fork 0 2 32))))),
    (0x1000200000000000, .force 51 39 (.force 0 34 (.force 1 2 (.force 33 49 (.fork 48 18 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2068889000_96702000 : Winning 25 0x2068889000 0x96702000 :=
  nodePacked 16 0 false
    [(0x7ff7b75701064ff7, .force 51 39 (.force 63 46 (.fork 3 35 43))),
    (0x8000480000000008, .force 17 18 (.force 39 51 (.force 36 38 (.force 48 24 (.force 0 32 (.force 4 8 (.force 5 10 (.fork 7 6 55)))))))),
    (0x8008800000000, .force 18 17 (.force 63 46 (.force 3 43 (.force 33 48 (.fork 45 41 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208004940c_4000840044404020 : Winning 25 0x208004940c 0x4000840044404020 :=
  nodePacked 46 0 false
    [(0xbffb3b9f3bbb2003, .force 11 7 (.fork 9 6 8)),
    (0x4000000bd0, .force 50 34 (.force 48 33 (.force 51 49 (.force 27 39 (.fork 19 23 35)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_10808408309_9000e0002080840,
     True.intro⟩

public theorem win_20800c9028_800000005e400080 : Winning 25 0x20800c9028 0x800000005e400080 :=
  nodePacked 24 0 false
    [(0x7ffeffcd20b36f57, .fork 48 33 36),
    (0x1001200000000, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800c9028_800000005e402000 : Winning 25 0x20800c9028 0x800000005e402000 :=
  nodePacked 24 0 false
    [(0x7ffeffcd20b34fd7, .fork 48 33 36),
    (0x1001200000000, .force 6 9 (.fork 7 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080841089_5718020 : Winning 25 0x2080841089 0x5718020 :=
  nodePacked 28 1 false
    [(0x7fffb7df000a6f56, .force 63 43 (.fork 29 30 46)),
    (0x2000000, .force 27 19 (.force 63 43 (.fork 29 30 46))),
    (0x8000480060000000, .force 1 2 (.force 33 48 (.force 17 49 (.force 51 34 (.fork 19 27 35)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2090841089_d718020,
     True.intro⟩

public theorem win_2080841089_14718020 : Winning 25 0x2080841089 0x14718020 :=
  nodePacked 24 1 false
    [(0xfffeffcd68026f56, .fork 48 33 36),
    (0x1001202000000, .force 19 27 (.force 2 1 (.force 34 50 (.fork 51 17 35))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081841089_14798020,
     True.intro⟩

public theorem win_2081049028_800000004e480080 : Winning 25 0x2081049028 0x800000004e480080 :=
  nodePacked 28 0 false
    [(0x7ffeffcd20b36f57, .fork 48 33 36),
    (0x1001200000000, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081049028_800000004e482000 : Winning 25 0x2081049028 0x800000004e482000 :=
  nodePacked 28 0 false
    [(0x7ffeffcd20b34fd7, .fork 48 33 36),
    (0x1001200000000, .force 6 9 (.fork 7 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081089028_800000001e440080 : Winning 25 0x2081089028 0x800000001e440080 :=
  nodePacked 30 0 false
    [(0x7fbfff9f20b30d15, .force 9 6 (.fork 13 1 14)),
    (0x40004000006242, .force 0 10 (.force 8 4 (.force 60 45 (.fork 40 20 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081089028_800000001e442000 : Winning 25 0x2081089028 0x800000001e442000 :=
  nodePacked 30 0 false
    [(0x40000200fc1, .force 36 48 (.force 45 60 (.force 41 33 (.force 38 39 (.fork 35 44 51))))),
    (0x7ffffbdf20934016, .force 10 0 (.force 11 7 (.fork 9 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081089028_800000005e400080 : Winning 25 0x2081089028 0x800000005e400080 :=
  nodePacked 18 0 false
    [(0x7ffeffcd20b36f57, .fork 48 33 36),
    (0x1001200000000, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081089028_800000005e402000 : Winning 25 0x2081089028 0x800000005e402000 :=
  nodePacked 18 0 false
    [(0x7ffeffcd20b34fd7, .fork 48 33 36),
    (0x1001200000000, .force 6 9 (.fork 7 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082601840_403001a088 : Winning 25 0x2082601840 0x403001a088 :=
  nodePacked 26 0 false
    [(0x8200000000100011, .force 24 27 (.force 56 41 (.force 8 40 (.force 42 59 (.fork 10 9 58))))),
    (0x50ffd99f488e4026, .force 41 56 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63))))),
    (0x100000000000100, .force 18 30 (.force 20 23 (.force 24 27 (.force 48 36 (.force 53 5 (.force 63 58 (.force 0 42 (.force 60 40 (.force 61 62 (.force 57 49 (.fork 41 1 9))))))))))),
    (0xc00040000000600, .force 5 53 (.force 18 30 (.force 20 23 (.force 24 27 (.force 48 36 (.force 56 41 (.force 40 8 (.fork 60 0 52)))))))),
    (0x1000000, .force 20 23 (.force 5 53 (.force 41 56 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63))))))),
    (0x20000000000, .force 18 30 (.force 20 23 (.force 24 27 (.force 48 36 (.force 53 5 (.force 63 58 (.force 0 42 (.force 8 4 (.fork 40 56 60)))))))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2086601840_20403001a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2086601840_200000403001a088,
     True.intro⟩

public theorem win_2082601840_403400a088 : Winning 25 0x2082601840 0x403400a088 :=
  nodePacked 0 1 false
    [(0x57fbdb9f499f0626, .force 8 4 (.fork 42 59 63)),
    (0x110, .force 20 23 (.force 40 60 (.force 42 63 (.force 43 41 (.force 32 47 (.force 48 16 (.fork 36 24 44))))))),
    (0x800040000000000, .force 4 8 (.force 20 23 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44)))))),
    (0x8000000000000000, .force 23 20 (.force 27 19 (.force 59 43 (.fork 8 4 42))))]
    [14, 45, 50, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601841_403400e088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601841_20403400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601841_400403400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601841_200000403400a088,
     True.intro⟩

public theorem win_2082601840_20403000a088 : Winning 25 0x2082601840 0x20403000a088 :=
  nodePacked 61 0 false
    [(0x222020000000623, .force 23 20 (.force 27 19 (.fork 26 16 24))),
    (0xcddddd9f0d9f4114, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_280a608012_80000040822e8,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_280a608012_80000040830e8,
     True.intro⟩

public theorem win_2082601840_200000403000a088 : Winning 25 0x2082601840 0x200000403000a088 :=
  nodePacked 45 0 false
    [(0xdff7df9740064737, .force 23 20 (.force 27 19 (.fork 26 16 24))),
    (0x800080d990000, .force 41 33 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082848003_45710020 : Winning 25 0x2082848003 0x45710020 :=
  nodePacked 28 2 false
    [(0x800088000000000c, .force 13 49 (.force 27 19 (.force 51 39 (.fork 12 14 38)))),
    (0x7fff77df280a7fd0, .force 63 47 (.fork 3 2 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082848003_54710020 : Winning 25 0x2082848003 0x54710020 :=
  nodePacked 24 2 false
    [(0x800088000000000c, .force 27 19 (.force 13 49 (.force 51 39 (.fork 12 14 38)))),
    (0x7fff77df280a7fd0, .force 63 47 (.fork 3 2 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082888009_80c650080 : Winning 25 0x2082888009 0x80c650080 :=
  nodePacked 30 1 false
    [(0x7fff77d731127f76, .fork 63 43 47),
    (0x8000880000000000, .force 13 49 (.force 45 60 (.fork 29 28 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082888009_84c610080 : Winning 25 0x2082888009 0x84c610080 :=
  nodePacked 18 1 false
    [(0x7fff77d731127f76, .fork 63 43 47),
    (0x8000880000000000, .force 33 48 (.force 49 13 (.fork 1 2 17)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2083808003_14750020 : Winning 25 0x2083808003 0x14750020 :=
  nodePacked 30 2 false
    [(0x800088000800000c, .force 13 49 (.force 12 14 (.force 38 51 (.fork 36 39 48)))),
    (0x7fff77df20027fd0, .force 19 27 (.force 63 47 (.fork 3 2 43)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a8448011_172b0020,
     True.intro⟩

public theorem win_2083808003_54710020 : Winning 25 0x2083808003 0x54710020 :=
  nodePacked 18 2 false
    [(0x800088000000000c, .force 27 19 (.force 13 49 (.force 51 39 (.fork 12 14 38)))),
    (0x7fff77df280a7fd0, .force 63 47 (.fork 3 2 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084a81020_802000402a410000 : Winning 25 0x2084a81020 0x802000402a410000 :=
  nodePacked 6 0 false
    [(0x400000000000591, .force 48 15 (.force 3 9 (.force 33 18 (.force 41 45 (.force 51 35 (.force 49 50 (.fork 1 17 61))))))),
    (0x73defb9f51166a0e, .force 4 7 (.force 0 8 (.fork 15 10 48))),
    (0x800040000008000, .force 4 7 (.force 8 0 (.force 9 3 (.force 11 10 (.force 41 56 (.fork 1 13 61))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084a81060_802100402a410000,
     True.intro⟩

public theorem win_2088049028_8000000047480080 : Winning 25 0x2088049028 0x8000000047480080 :=
  nodePacked 28 0 false
    [(0x40000206645, .force 33 48 (.force 39 51 (.force 38 36 (.force 41 45 (.fork 44 35 60))))),
    (0x7ffffbdf20930912, .force 10 0 (.force 14 13 (.fork 6 2 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088049028_8000000047482000 : Winning 25 0x2088049028 0x8000000047482000 :=
  nodePacked 28 0 false
    [(0x7dfffddf20b34507, .force 6 9 (.fork 7 4 11)),
    (0x200020000000ad0, .force 0 10 (.force 2 1 (.force 51 39 (.fork 34 17 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088428011_27310020 : Winning 25 0x2088428011 0x27310020 :=
  nodePacked 28 1 false
    [(0xfff7ff5b408c7fce, .fork 51 34 39),
    (0x8008400000000, .force 7 52 (.force 3 11 (.force 23 19 (.fork 63 43 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088428011_37210020 : Winning 25 0x2088428011 0x37210020 :=
  nodePacked 20 1 false
    [(0xfff7ff5b408c7fce, .fork 51 34 39),
    (0x8008400000000, .fork 52 7 36)]
    [] (by decide +kernel)
    True.intro

public theorem win_2088508011_17230020 : Winning 25 0x2088508011 0x17230020 :=
  nodePacked 29 1 false
    [(0xffefffcf40807f4e, .fork 52 7 36),
    (0x10001000040080, .force 19 23 (.force 63 47 (.fork 12 8 46)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8508011_172b0020,
     True.intro⟩

public theorem win_2088508011_37210020 : Winning 25 0x2088508011 0x37210020 :=
  nodePacked 17 1 false
    [(0xfff7ff5b408c7fce, .fork 51 34 39),
    (0x8008400000000, .fork 52 7 36)]
    [] (by decide +kernel)
    True.intro

public theorem win_208a401028_800880880000a040 : Winning 25 0x208a401028 0x800880880000a040 :=
  nodePacked 43 0 false
    [(0x7777775765374f97, .fork 19 23 28),
    (0x80000010880000, .force 59 11 (.force 26 24 (.fork 21 16 53)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14015208041_1101101100005020,
     True.intro⟩

end TicTacToe.Qubic
