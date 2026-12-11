module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200a401028_800880800000a200 : Winning 26 0x200a401028 0x800880800000a200 :=
  nodePacked 31 0 false
    [(0x7777775765374dd7, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 53))]
    [35, 43, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_800880880000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_800888800000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_808880800000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_880880800000a200,
     True.intro⟩

public theorem win_200a401028_808800800000a040 : Winning 26 0x200a401028 0x808800800000a040 :=
  nodePacked 59 0 false
    [(0x67776d5f65374f17, .force 28 19 (.fork 60 41 44)),
    (0x10880000, .force 7 52 (.force 11 43 (.force 26 24 (.fork 41 56 60)))),
    (0x1000120000000000, .force 19 28 (.force 21 53 (.fork 23 20 31)))]
    [7, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c00_10000180b9,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c00_10000180ad,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c00_10000180ab,
     True.intro⟩

public theorem win_200a401028_808800800000a200 : Winning 26 0x200a401028 0x808800800000a200 :=
  nodePacked 59 0 false
    [(0x67776d5f65374d57, .force 28 19 (.fork 60 41 44)),
    (0x1000120010880000, .force 7 52 (.force 4 6 (.fork 8 0 42)))]
    [7, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c00_10180b9,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c00_10180ad,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c00_10180ab,
     True.intro⟩

public theorem win_200a401028_880800800000a040 : Winning 26 0x200a401028 0x880800800000a040 :=
  nodePacked 55 0 false
    [(0x77077f5f759f4f17, .force 52 7 (.fork 53 21 54)),
    (0x70000000200080, .force 28 19 (.fork 60 41 44))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415008_4444005080400,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415008_404444005080000,
     True.intro⟩

public theorem win_200a401028_880800800000a200 : Winning 26 0x200a401028 0x880800800000a200 :=
  nodePacked 55 0 false
    [(0x77077f5f759f4d57, .force 52 7 (.fork 53 21 54)),
    (0x70000000200080, .force 28 19 (.fork 60 41 44))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415008_4444015000400,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415008_404444015000000,
     True.intro⟩

public theorem win_200a413000_6000084a80000 : Winning 26 0x200a413000 0x6000084a80000 :=
  nodePacked 48 0 false
    [(0xfff0ff077016cff7, .force 38 51 (.fork 36 24 39)),
    (0x8009801000008, .force 0 32 (.force 4 8 (.force 7 52 (.force 5 6 (.fork 15 10 14))))),
    (0x4000000000, .force 14 15 (.force 24 36 (.force 28 20 (.force 60 44 (.fork 52 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600009_8040004120420 : Winning 26 0x200a600009 0x8040004120420 :=
  nodePacked 58 1 false
    [(0x3240020000000006, .force 19 28 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 31 63))))),
    (0xc9b7f9dff18dfbd0, .force 41 60 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600009_408040004120020 : Winning 26 0x200a600009 0x408040004120020 :=
  nodePacked 10 1 false
    [(0x3000020000000006, .force 7 52 (.force 11 15 (.force 19 28 (.force 23 31 (.fork 43 59 63))))),
    (0xcbf7f9dff18dfbd0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600018_800c00080b000 : Winning 26 0x200a600018 0x800c00080b000 :=
  nodePacked 14 0 false
    [(0xffc7ff1ff51f0f07, .force 7 52 (.fork 5 6 53)),
    (0x30000000000060, .force 28 19 (.force 29 17 (.force 30 31 (.fork 26 18 24))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a604018_800c00080b080,
     True.intro⟩

public theorem win_200a600041_800c00000b020 : Winning 26 0x200a600041 0x800c00000b020 :=
  nodePacked 14 1 false
    [(0xc000040000000404, .force 23 20 (.fork 19 28 31)),
    (0x3ff7fb1ff59f0998, .force 2 10 (.fork 42 62 63))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a604041_800c00000b022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a604041_800c00000b220,
     True.intro⟩

public theorem win_200a600048_800c000809080 : Winning 26 0x200a600048 0x800c000809080 :=
  nodePacked 55 0 false
    [(0xcd50fd1ff51f4d15, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 60 61)))),
    (0x3227020000000222, .force 29 17 (.force 28 19 (.force 30 31 (.fork 26 18 24))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5004601480_1002000018071,
     True.intro⟩

public theorem win_200a600048_800c00080b000 : Winning 26 0x200a600048 0x800c00080b000 :=
  nodePacked 14 0 false
    [(0xffc7ff1ff51f0f07, .force 7 52 (.fork 5 4 53)),
    (0x30000000000030, .force 41 60 (.force 1 61 (.fork 2 0 10)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a604048_800c00080b080,
     True.intro⟩

public theorem win_200a600201_8020004808820 : Winning 26 0x200a600201 0x8020004808820 :=
  nodePacked 56 1 false
    [(0xeee6fdde01107556, .force 19 28 (.force 17 29 (.force 16 18 (.force 48 32 (.fork 52 7 60))))),
    (0x1000000000000008, .force 7 52 (.force 19 28 (.force 49 13 (.force 17 29 (.force 33 1 (.force 16 18 (.force 32 48 (.fork 42 47 63)))))))),
    (0x110001700f0000, .force 42 63 (.force 2 62 (.force 3 1 (.force 12 6 (.fork 8 4 59))))),
    (0x80000000, .force 19 28 (.force 42 63 (.force 47 32 (.force 2 62 (.force 3 1 (.force 12 6 (.fork 8 4 59)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_26010a28000_8008a02480001,
     True.intro⟩

public theorem win_200a600201_108020004808020 : Winning 26 0x200a600201 0x108020004808020 :=
  nodePacked 11 1 false
    [(0x76f7f9dff11f70de, .force 8 10 (.fork 42 59 63)),
    (0x800000000000500, .force 17 29 (.force 19 28 (.force 16 18 (.force 32 48 (.fork 42 47 63))))),
    (0x8000040000000000, .force 7 52 (.force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.force 12 6 (.fork 8 4 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a600401_1008040044108000 : Winning 26 0x200a600401 0x1008040044108000 :=
  nodePacked 45 1 false
    [(0xcdb5dbdf918d5bfe, .force 29 17 (.fork 13 49 61)),
    (0x2002000020022000, .force 5 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 55 38 (.force 23 39 (.fork 19 28 31)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5024600208_8401020003041000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5024600208_8021020003041000,
     True.intro⟩

public theorem win_200a600401_1008240004108000 : Winning 26 0x200a600401 0x1008240004108000 :=
  nodePacked 30 1 false
    [(0xedb7dbdf01857bfe, .force 29 17 (.fork 28 19 31)),
    (0xb0020000, .force 5 53 (.force 13 49 (.force 1 9 (.force 2 3 (.force 6 14 (.fork 7 4 52)))))),
    (0x80000, .force 5 53 (.force 13 49 (.force 7 52 (.force 4 6 (.force 8 12 (.fork 9 1 11))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a600401_1048240004108000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204a600401_1048048004028000,
     True.intro⟩

public theorem win_200a600401_1048040004108000 : Winning 26 0x200a600401 0x1048040004108000 :=
  nodePacked 57 1 false
    [(0xcd95dbdfb18f5bde, .force 53 5 (.fork 49 13 61)),
    (0x2022000000002020, .force 19 28 (.force 9 41 (.force 23 31 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 8 11 12)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_26008328000_1208210006000001,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_26008328000_1048210006000001,
     True.intro⟩

public theorem win_200a600401_1208040004108000 : Winning 26 0x200a600401 0x1208040004108000 :=
  nodePacked 54 1 false
    [(0xed07dbdfb18f7b5e, .force 53 5 (.fork 52 7 55)),
    (0xb00000000000a0, .force 17 29 (.force 49 13 (.force 1 33 (.force 6 38 (.fork 2 3 14)))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5224600008_8021422000801000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5224600008_8401422000801000,
     True.intro⟩

public theorem win_200a600840_24810008088 : Winning 26 0x200a600840 0x24810008088 :=
  nodePacked 44 0 false
    [(0x2222000200022223, .force 26 24 (.force 59 43 (.force 42 8 (.force 2 62 (.fork 10 14 58))))),
    (0x404, .force 26 24 (.force 5 53 (.force 13 49 (.force 29 17 (.force 59 43 (.force 42 8 (.force 47 32 (.fork 45 46 61)))))))),
    (0xd5d5e195e5955010, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.fork 59 42 43))))),
    (0x800080000000100, .force 26 24 (.force 13 49 (.force 29 17 (.force 45 61 (.force 47 46 (.force 42 32 (.force 2 62 (.fork 10 14 58)))))))),
    (0x40000000000, .force 26 24 (.force 16 31 (.force 30 18 (.force 43 59 (.force 13 49 (.force 29 17 (.force 45 61 (.force 46 47 (.force 63 12 (.force 14 62 (.force 10 2 (.force 9 8 (.fork 5 1 53)))))))))))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2842604200_12401008b000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2842604200_100012400008b000,
     True.intro⟩

public theorem win_200a600840_124010008088 : Winning 26 0x200a600840 0x124010008088 :=
  nodePacked 35 0 false
    [(0xefffed9760066737, .force 23 20 (.force 31 19 (.fork 26 16 24))),
    (0x85990000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.fork 59 42 43)))))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a600840_124010009088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a600840_1000124010008088,
     True.intro⟩

public theorem win_200a601020_2800800002a001 : Winning 26 0x200a601020 0x2800800002a001 :=
  nodePacked 34 1 false
    [(0xffd7ff5b65054fde, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 7 52 (.force 4 6 (.force 26 24 (.force 18 30 (.force 2 50 (.force 42 62 (.fork 38 46 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601020_2800840002a000 : Winning 26 0x200a601020 0x2800840002a000 :=
  nodePacked 0 1 false
    [(0xffc7ff5bf59d4e0e, .force 4 8 (.fork 7 6 52)),
    (0x100000000001d0, .force 19 28 (.fork 23 20 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601200_8020004808802 : Winning 26 0x200a601200 0x8020004808802 :=
  nodePacked 56 0 false
    [(0xeee6ed97e1176575, .force 28 19 (.force 60 44 (.fork 52 7 48))),
    (0x1001104810080008, .force 7 52 (.force 29 17 (.force 63 46 (.force 5 53 (.force 4 6 (.fork 0 8 42)))))),
    (0x10000000000080, .force 3 6 (.force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 61 62 (.fork 13 45 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601200_802000480a800 : Winning 26 0x200a601200 0x802000480a800 :=
  nodePacked 56 0 false
    [(0xeee6ed97e1174577, .force 28 19 (.force 60 44 (.fork 52 7 48))),
    (0x1001104810080008, .force 7 52 (.force 29 17 (.force 63 46 (.force 5 53 (.force 4 6 (.fork 0 8 42)))))),
    (0x10000000000080, .force 3 6 (.force 28 19 (.force 29 17 (.force 60 44 (.force 63 46 (.force 62 61 (.fork 42 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601200_28020004808800 : Winning 26 0x200a601200 0x28020004808800 :=
  nodePacked 56 0 false
    [(0xeec6ed97e1176577, .force 28 19 (.force 60 44 (.fork 52 7 48))),
    (0x1000010080008, .force 7 52 (.force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.force 5 6 (.fork 13 1 49))))))),
    (0x1010104800000080, .force 3 6 (.force 19 28 (.force 49 13 (.force 17 29 (.force 33 1 (.fork 18 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601200_108020004808002 : Winning 26 0x200a601200 0x108020004808002 :=
  nodePacked 11 0 false
    [(0x400000000000021, .force 59 43 (.fork 8 10 42)),
    (0xf2f7f1dff11f60dc, .force 8 10 (.fork 59 42 43)),
    (0x8000c0000000500, .force 5 53 (.force 7 52 (.fork 6 3 4)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601200_10802000480a000 : Winning 26 0x200a601200 0x10802000480a000 :=
  nodePacked 11 0 false
    [(0x400000000000021, .force 59 43 (.fork 8 10 42)),
    (0xf2f7f1dff11f40de, .force 8 10 (.fork 59 42 43)),
    (0x8000c0000000500, .force 5 53 (.force 7 52 (.fork 6 3 4)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601200_128020004808000 : Winning 26 0x200a601200 0x128020004808000 :=
  nodePacked 11 0 false
    [(0xf6d7f0dff11f60b7, .force 3 6 (.force 59 43 (.fork 8 10 42))),
    (0x8000d0000000548, .force 7 52 (.force 13 49 (.force 29 17 (.force 61 45 (.force 63 46 (.force 60 62 (.fork 28 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a601800_108020004820001 : Winning 26 0x200a601800 0x108020004820001 :=
  nodePacked 34 1 false
    [(0x100700020000e002, .force 5 53 (.force 19 28 (.force 59 43 (.force 42 8 (.force 38 46 (.force 4 55 (.fork 6 7 54))))))),
    (0xeee0fdd9f11d0774, .force 7 52 (.force 13 49 (.fork 15 3 14))),
    (0x8, .force 13 49 (.force 5 53 (.force 7 52 (.force 6 4 (.force 14 15 (.force 2 10 (.force 42 62 (.fork 38 46 54)))))))),
    (0x10000000000080, .force 5 53 (.force 13 49 (.force 14 15 (.force 59 43 (.force 42 8 (.force 46 38 (.fork 62 2 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610001_8040005120400 : Winning 26 0x200a610001 0x8040005120400 :=
  nodePacked 58 1 false
    [(0x7bd6fbdef08cfbde, .force 48 32 (.fork 53 5 63)),
    (0x20, .force 49 13 (.force 48 32 (.force 19 28 (.force 52 7 (.force 56 60 (.force 57 59 (.fork 53 61 63))))))),
    (0x8001000100000000, .force 19 28 (.force 23 31 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38)))))),
    (0x20000000000000, .force 49 13 (.force 48 32 (.force 52 7 (.force 56 60 (.force 57 59 (.force 41 9 (.force 33 45 (.force 3 18 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610001_408040005120000 : Winning 26 0x200a610001 0x408040005120000 :=
  nodePacked 10 1 false
    [(0xfbd7fbdff08c7bde, .fork 5 15 53),
    (0x20, .force 7 52 (.force 19 28 (.force 23 31 (.force 55 39 (.force 4 38 (.force 8 12 (.force 11 9 (.force 3 15 (.fork 43 59 63))))))))),
    (0x8000, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61))))),
    (0x20000000000000, .force 5 15 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610002_b100000d : Winning 26 0x200a610002 0xb100000d :=
  nodePacked 30 4 false
    [(0xffddffdf049eddd0, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 41 61 (.force 45 33 (.force 15 60 (.fork 26 18 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610004_9100001b : Winning 26 0x200a610004 0x9100001b :=
  nodePacked 12 5 false
    [(0xfff5ff1f049e0fe0, .force 51 38 (.force 15 39 (.fork 13 14 49))),
    (0x2000000006000, .force 7 52 (.force 51 38 (.force 39 15 (.fork 23 20 55)))),
    (0x8040008000, .force 29 17 (.force 62 42 (.force 63 46 (.force 61 60 (.fork 13 45 49))))),
    (0x8004000000000, .force 13 49 (.force 14 15 (.force 62 42 (.force 46 30 (.fork 29 17 63)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a611004_b100001b,
     True.intro⟩

public theorem win_200a610004_9100008b : Winning 26 0x200a610004 0x9100008b :=
  nodePacked 15 4 false
    [(0xff70ff5f001e5f70, .force 48 26 (.force 51 39 (.fork 49 13 50))),
    (0x82000000802000, .force 42 62 (.force 39 51 (.force 47 32 (.force 59 8 (.fork 43 11 35))))),
    (0x5000044000000, .force 29 17 (.force 51 39 (.force 12 38 (.fork 13 14 49)))),
    (0x8008000000000, .force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.fork 26 48 50)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a618004_b100008b,
     True.intro⟩

public theorem win_200a610004_b100000b : Winning 26 0x200a610004 0xb100000b :=
  nodePacked 30 4 false
    [(0xf00080009002f0, .force 13 49 (.force 26 18 (.force 62 42 (.force 14 46 (.fork 15 12 48))))),
    (0xff0fff1f040eed00, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x4000001000, .force 7 52 (.force 23 20 (.force 26 18 (.force 39 55 (.fork 15 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610008_9008004808080 : Winning 26 0x200a610008 0x9008004808080 :=
  nodePacked 55 0 false
    [(0xff70ff5fc1107f77, .force 19 28 (.fork 17 18 29)),
    (0x40000300e0000, .force 49 13 (.force 53 5 (.force 54 52 (.fork 38 4 6))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5014600081_100200111d000,
     True.intro⟩

public theorem win_200a610008_b000014100020 : Winning 26 0x200a610008 0xb000014100020 :=
  nodePacked 50 0 false
    [(0x8000000000000001, .force 17 29 (.force 18 19 (.force 2 34 (.force 42 62 (.force 59 8 (.force 11 43 (.fork 7 15 52))))))),
    (0x4000040000000006, .force 17 29 (.force 19 18 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 31 63)))))),
    (0x3ff0fbdb0180ffd0, .force 17 29 (.force 18 19 (.force 2 34 (.force 42 62 (.fork 0 1 63))))),
    (0x4e00e0000, .force 7 52 (.force 11 15 (.force 59 43 (.force 42 8 (.force 2 62 (.fork 0 1 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610008_b008004808000 : Winning 26 0x200a610008 0xb008004808000 :=
  nodePacked 50 0 false
    [(0xff70ff5fc1107f77, .force 19 28 (.fork 17 18 29)),
    (0x300e0000, .force 7 52 (.force 5 53 (.force 6 4 (.force 9 12 (.fork 41 57 60))))),
    (0x80000000000000, .force 7 52 (.force 19 28 (.fork 17 18 29)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004602081_100200111d000,
     True.intro⟩

public theorem win_200a620004_800002408000b : Winning 26 0x200a620004 0x800002408000b :=
  nodePacked 35 4 false
    [(0xb7f67356d194f6f0, .force 42 62 (.force 47 32 (.force 43 39 (.fork 59 8 11)))),
    (0x48018c0100010900, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x8000000000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a620400_8000024108021 : Winning 26 0x200a620400 0x8000024108021 :=
  nodePacked 60 1 false
    [(0x2000200200004002, .force 13 49 (.force 3 41 (.force 28 19 (.force 12 44 (.force 6 9 (.force 38 54 (.force 36 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0xcff5ddddd18d0bd4, .force 49 13 (.force 1 33 (.fork 41 3 61))),
    (0x8, .force 49 13 (.force 1 33 (.force 61 41 (.force 53 57 (.force 63 62 (.force 48 58 (.fork 52 7 56))))))),
    (0x2000000003000, .force 41 3 (.force 19 28 (.force 7 52 (.force 9 57 (.force 8 11 (.force 42 59 (.force 47 32 (.force 43 40 (.force 39 35 (.fork 23 31 55))))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1004024e00200_8000002002141048,
     True.intro⟩

public theorem win_200a620400_8000024808021 : Winning 26 0x200a620400 0x8000024808021 :=
  nodePacked 41 1 false
    [(0x2002000000002002, .force 3 60 (.force 19 28 (.force 18 16 (.fork 33 45 48)))),
    (0xdff5ddddd11d5bdc, .force 1 61 (.fork 33 45 49)),
    (0x200200000000, .force 9 57 (.force 8 11 (.force 7 52 (.force 42 59 (.force 2 62 (.force 6 14 (.fork 3 12 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630000_80000a1080009 : Winning 26 0x200a630000 0x80000a1080009 :=
  nodePacked 35 1 false
    [(0xddd4ddd50490dfd0, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.force 49 13 (.fork 33 1 34))))))),
    (0x2203220200042000, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))]
    [1, 2, 28, 30, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630000_80000a108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630000_80000a108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630000_80000b1080009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630000_80000e1080009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a630000_280000a1080009,
     True.intro⟩

public theorem win_200a630000_80000b1040001 : Winning 26 0x200a630000 0x80000b1040001 :=
  nodePacked 30 1 false
    [(0x220322020000200a, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xddd4dddd0498dfd4, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 52 7 (.force 49 13 (.force 20 23 (.force 4 36 (.force 55 38 (.force 1 33 (.force 61 41 (.fork 53 54 57))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a630000_280000b1040001,
     True.intro⟩

public theorem win_200a630000_80000b1080001 : Winning 26 0x200a630000 0x80000b1080001 :=
  nodePacked 30 1 false
    [(0x2202220200002002, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xddd5ddd50494dfd4, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20000000000020, .force 7 52 (.force 26 18 (.force 15 48 (.force 3 11 (.fork 60 41 45)))))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a630000_80000b1080009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a630000_80008b1080001,
     True.intro⟩

public theorem win_200a630000_80000e1080001 : Winning 26 0x200a630000 0x80000e1080001 :=
  nodePacked 28 1 false
    [(0x2202220200002002, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xddd5ddd50494dfd4, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 52 7 (.force 49 13 (.force 20 23 (.force 4 36 (.force 55 38 (.force 1 33 (.force 61 41 (.fork 53 54 57))))))))]
    [3, 35, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a630000_80000e1080009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a630000_80008e1080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a630000_280000e1080001,
     True.intro⟩

public theorem win_200a630000_80008a1080001 : Winning 26 0x200a630000 0x80008a1080001 :=
  nodePacked 3 1 false
    [(0x3002220700002002, .force 7 52 (.force 11 15 (.force 43 59 (.fork 23 20 63)))),
    (0xcff5ddd00494dff4, .force 49 13 (.force 1 33 (.fork 41 60 61)))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a630008_80008b1080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a630008_80008e1080001,
     True.intro⟩

public theorem win_200a630000_280000a1040001 : Winning 26 0x200a630000 0x280000a1040001 :=
  nodePacked 3 1 false
    [(0x3002220200082002, .force 7 52 (.force 11 15 (.force 43 59 (.fork 23 20 63)))),
    (0xcfd5dddd4490dff4, .force 28 19 (.force 49 13 (.force 1 33 (.fork 41 60 61))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a630008_280000b1040001,
     True.intro⟩

public theorem win_200a630000_280000a1080001 : Winning 26 0x200a630000 0x280000a1080001 :=
  nodePacked 3 1 false
    [(0x3002220200002002, .force 7 52 (.force 11 15 (.force 43 59 (.fork 23 20 63)))),
    (0xcfd5dddd0494dff4, .force 49 13 (.force 1 33 (.fork 41 60 61)))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a630008_280000b1080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a630008_280000e1080001,
     True.intro⟩

public theorem win_200a640001_b008004028000 : Winning 26 0x200a640001 0xb008004028000 :=
  nodePacked 50 1 false
    [(0xfff0ff5d61017ffc, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 2 34 (.fork 42 62 63))]
    [1, 33] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004602028_100200100d044,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004602028_100200100d440,
     True.intro⟩

public theorem win_200a640008_9008004808080 : Winning 26 0x200a640008 0x9008004808080 :=
  nodePacked 55 0 false
    [(0xff70ff5fc1107f77, .force 19 28 (.fork 17 16 29)),
    (0x40000300b0000, .force 49 13 (.force 53 5 (.force 61 57 (.fork 41 1 60))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004601024_100200001c441,
     True.intro⟩

public theorem win_200a640008_b008004088000 : Winning 26 0x200a640008 0xb008004088000 :=
  nodePacked 50 0 false
    [(0x1, .force 23 20 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 2 34 62))))),
    (0xc000040400020006, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x3ff0fb5bf1917ff0, .force 2 34 (.force 42 62 (.fork 0 1 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a640008_b008004808000 : Winning 26 0x200a640008 0xb008004808000 :=
  nodePacked 50 0 false
    [(0xff70ff5fc1107f77, .force 19 28 (.fork 17 16 29)),
    (0x300b0000, .force 41 60 (.force 1 61 (.fork 2 0 34))),
    (0x80000000000000, .force 7 52 (.force 19 28 (.fork 17 16 29)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004602021_100200111d000,
     True.intro⟩

public theorem win_200a640008_1008000044888000 : Winning 26 0x200a640008 0x1008000044888000 :=
  nodePacked 45 0 false
    [(0xedb6ddddb1137ff7, .fork 33 41 48),
    (0x1020200000000, .force 29 17 (.fork 13 49 61))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_500c601020_800a400008051,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_500c601020_800a000028051,
     True.intro⟩

public theorem win_200a640008_1008200004888000 : Winning 26 0x200a640008 0x1008200004888000 :=
  nodePacked 30 0 false
    [(0xcca4dfdd91115ff5, .force 17 29 (.force 33 48 (.fork 49 1 13))),
    (0x2002000000022002, .force 5 53 (.force 48 33 (.force 7 52 (.force 6 4 (.force 12 9 (.force 36 24 (.fork 38 39 54))))))),
    (0x110000020000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 6 12 (.force 4 7 (.fork 38 54 55)))))),
    (0x1000200000000, .force 29 17 (.force 49 13 (.force 52 7 (.force 53 5 (.force 55 54 (.force 57 61 (.force 4 38 (.force 9 41 (.force 12 6 (.force 0 8 (.fork 63 42 46)))))))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a640008_1048200004888000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a640008_1208200004888000,
     True.intro⟩

public theorem win_200a640008_1048000004888000 : Winning 26 0x200a640008 0x1048000004888000 :=
  nodePacked 57 0 false
    [(0xedb6ddddb1137df7, .force 41 9 (.fork 33 45 48)),
    (0x1020200000200, .force 49 13 (.fork 53 5 61))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004621020_800a400008051,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004621020_8002408008051,
     True.intro⟩

public theorem win_200a640008_1208000004888000 : Winning 26 0x200a640008 0x1208000004888000 :=
  nodePacked 54 0 false
    [(0xed07df5fb1137f57, .force 52 7 (.fork 53 5 55)),
    (0xb00080000000a0, .force 17 29 (.force 49 13 (.fork 33 1 48)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5024600021_8021402000101010,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5024600021_8401402000101010,
     True.intro⟩

public theorem win_200a700004_1011004080880000 : Winning 26 0x200a700004 0x1011004080880000 :=
  nodePacked 56 0 false
    [(0xa6eafa9f7007befb, .force 24 26 (.force 8 40 (.fork 42 59 62))),
    (0x4804050005004100, .force 49 13 (.force 53 5 (.force 17 29 (.force 61 57 (.fork 1 33 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a780000_80200b0840000 : Winning 26 0x200a780000 0x80200b0840000 :=
  nodePacked 30 0 false
    [(0xff07fd0f0503ff4f, .force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))),
    (0xd000c000000090, .force 26 24 (.force 15 48 (.force 5 53 (.force 0 10 (.fork 60 40 45))))),
    (0x20000000000020, .force 52 7 (.force 26 24 (.force 48 15 (.force 60 56 (.force 4 36 (.force 0 40 (.force 8 12 (.fork 42 59 63)))))))),
    (0x1000000000, .force 52 7 (.force 53 5 (.force 26 24 (.force 48 15 (.force 63 58 (.force 0 42 (.fork 60 40 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200ae01000_b008004108000 : Winning 26 0x200ae01000 0xb008004108000 :=
  nodePacked 50 0 false
    [(0xfff0ff5f61076fff, .fork 19 28 31),
    (0x90080000, .force 29 17 (.force 63 46 (.force 3 43 (.force 9 6 (.fork 41 57 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c280300_a00070002010000 : Winning 26 0x200c280300 0xa00070002010000 :=
  nodePacked 43 0 false
    [(0x20000100000c21, .force 23 31 (.force 3 63 (.force 51 35 (.fork 15 39 48)))),
    (0xf0def0def1d670de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 23 31 (.force 5 53 (.force 1 13 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))]
    [56, 58] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014160004_a2e84000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014160004_2ae84000,
     True.intro⟩

public theorem win_200c280300_a000e0002010000 : Winning 26 0x200c280300 0xa000e0002010000 :=
  nodePacked 40 0 false
    [(0x420000100000c21, .force 56 24 (.force 23 31 (.force 48 15 (.force 52 60 (.fork 22 7 20))))),
    (0xf0def0def1d670de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 5 53 (.force 23 31 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2454200044_4044444000410000,
     True.intro⟩

public theorem win_200c280300_b00060002010000 : Winning 26 0x200c280300 0xb00060002010000 :=
  nodePacked 58 0 false
    [(0x70def0dff1d67cdf, .force 48 15 (.fork 53 5 63)),
    (0x8020000000000020, .force 11 10 (.force 15 48 (.force 3 7 (.fork 51 35 39)))),
    (0x1000000008000, .force 23 31 (.force 53 5 (.force 22 20 (.force 52 7 (.force 54 55 (.force 50 62 (.fork 38 6 14)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_601c140004_a2e84000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_601c140004_82ea4000,
     True.intro⟩

public theorem win_200c280300_e00060002010000 : Winning 26 0x200c280300 0xe00060002010000 :=
  nodePacked 56 0 false
    [(0x8020000100000c21, .force 23 31 (.force 22 20 (.force 52 7 (.fork 48 15 60)))),
    (0x70def0def1d670de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 23 31 (.force 22 20 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))),
    (0x80000000000, .force 40 24 (.force 10 11 (.force 5 53 (.fork 15 0 48))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6092820002_45712000,
     True.intro⟩

public theorem win_200c600018_8000020002848200 : Winning 26 0x200c600018 0x8000020002848200 :=
  nodePacked 57 0 false
    [(0x7d6f7d0f710b7d67, .force 52 7 (.force 36 20 (.fork 38 39 55))),
    (0x10000000000080, .force 38 55 (.force 39 36 (.force 50 14 (.force 54 6 (.force 53 5 (.force 49 61 (.fork 51 48 60))))))),
    (0x8080d000100000, .force 31 16 (.force 7 52 (.fork 5 6 53)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_14486400008_d0e0000040040,
     True.intro⟩

end TicTacToe.Qubic
