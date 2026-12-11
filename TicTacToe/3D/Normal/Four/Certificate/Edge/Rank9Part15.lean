module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_24434c00800_8104780000001008 : Winning 24 0x24434c00800 0x8104780000001008 :=
  nodePacked 47 0 false
    [(0x7efb05bb0b3be5b7, .fork 30 18 31),
    (0xc0040200, .force 6 54 (.force 21 20 (.fork 25 17 19)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524280800_2108000008078021,
     True.intro⟩

public theorem win_24434c00800_8104d80000001008 : Winning 24 0x24434c00800 0x8104d80000001008 :=
  nodePacked 45 0 false
    [(0x7efb05330b3b65b7, .fork 30 18 31),
    (0x40000200, .force 6 54 (.force 21 20 (.fork 25 17 19))),
    (0x48000, .force 31 30 (.fork 21 16 20))]
    [6, 31, 35, 39] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240800_21080000080b8021,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240800_21080008080b8001,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240800_21080000880b8001,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240800_21080000088b8001,
     True.intro⟩

public theorem win_24624600008_100a000080120007 : Winning 24 0x24624600008 0x100a000080120007 :=
  nodePacked 40 4 false
    [(0xedb1b0b95b8dbbb0, .force 50 14 (.fork 42 43 46)),
    (0x4000000004440, .force 48 18 (.fork 35 32 44)),
    (0x2004c0000000000, .force 54 6 (.fork 18 30 48))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26465208000_c021401800007000,
     True.intro⟩

public theorem win_24624600008_104a000080020007 : Winning 24 0x24624600008 0x104a000080020007 :=
  nodePacked 57 4 false
    [(0xedb1ecb05b8dbbb0, .force 50 14 (.fork 35 32 44)),
    (0x110900004440, .force 20 23 (.fork 18 30 48)),
    (0x4000000000000, .force 48 18 (.fork 35 32 44))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_56003c21000_1048100410110081,
     True.intro⟩

public theorem win_24816204001_9004102020001110 : Winning 24 0x24816204001 0x9004102020001110 :=
  nodePacked 46 1 false
    [(0x2000000089110002, .force 62 30 (.force 22 19 (.fork 42 2 34))),
    (0x4ffbad9740ceaeec, .force 61 1 (.force 24 27 (.fork 16 20 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24816204001_b004102000001110 : Winning 24 0x24816204001 0xb004102000001110 :=
  nodePacked 62 1 false
    [(0xffbed9740ccaeee, .force 29 17 (.force 24 27 (.fork 16 20 31))),
    (0xa9130000, .force 46 30 (.force 22 19 (.fork 42 2 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2520c600200_111000081041048 : Winning 24 0x2520c600200 0x111000081041048 :=
  nodePacked 60 0 false
    [(0xeeeedc0d729becb7, .fork 37 39 45),
    (0x20a000000000, .force 44 35 (.force 40 32 (.fork 20 0 23)))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_102642c200400_20080081000b8021,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_102642c200400_2008008100078021,
     True.intro⟩

public theorem win_25806208010_81140011007000 : Winning 24 0x25806208010 0x81140011007000 :=
  nodePacked 60 0 false
    [(0xef0ee9a7e80f0fe7, .force 20 52 (.fork 22 3 23)),
    (0x70000000c00008, .force 45 30 (.fork 37 33 39)),
    (0x100000, .force 16 31 (.force 37 39 (.fork 45 30 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_25806208010_1081140001007000 : Winning 24 0x25806208010 0x1081140001007000 :=
  nodePacked 28 0 false
    [(0xee7ee9a708dc07ef, .force 56 11 (.force 29 17 (.fork 31 16 30))),
    (0x1000000e0030800, .force 52 20 (.force 22 19 (.fork 37 7 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_25816200010_1081140001007000 : Winning 24 0x25816200010 0x1081140001007000 :=
  nodePacked 15 0 false
    [(0xee7ee9a708dc07ef, .force 56 11 (.force 29 17 (.fork 31 16 30))),
    (0x1000000e0030800, .force 52 20 (.force 22 19 (.fork 37 7 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348102_2000000044401071 : Winning 24 0x26000348102 0x2000000044401071 :=
  nodePacked 7 2 false
    [(0xdffedd9dbb8b6604, .force 3 11 (.fork 33 45 48)),
    (0x800, .force 36 39 (.force 44 35 (.force 32 40 (.force 45 33 (.fork 47 42 46))))),
    (0x1200200000000, .force 3 11 (.force 35 44 (.force 51 19 (.fork 39 27 36))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26000348182_2000000044401079,
     True.intro⟩

public theorem win_26000348102_20000000444010b1 : Winning 24 0x26000348102 0x20000000444010b1 :=
  nodePacked 6 2 false
    [(0xdff0dd0d93894e04, .force 33 45 (.force 39 36 (.force 48 3 (.force 49 17 (.fork 51 27 50))))),
    (0xf000028022008, .force 36 39 (.force 44 35 (.force 32 40 (.force 45 33 (.fork 47 42 46))))),
    (0x200200000000, .force 35 44 (.force 39 36 (.force 47 43 (.force 63 31 (.force 51 27 (.force 59 55 (.fork 42 25 32))))))),
    (0x9000000000, .force 33 45 (.force 17 49 (.force 19 16 (.force 35 44 (.fork 3 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348108_444010b3 : Winning 24 0x26000348108 0x444010b3 :=
  nodePacked 6 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000000, .force 35 44 (.force 51 19 (.fork 39 27 36)))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26000348148_444012b3,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26000348148_444030b3,
     True.intro⟩

public theorem win_26000348108_44401233 : Winning 24 0x26000348108 0x44401233 :=
  nodePacked 13 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000040, .force 7 11 (.force 35 44 (.force 51 19 (.fork 39 27 36))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2600034a108_444012b3,
     True.intro⟩

public theorem win_26000348108_44403033 : Winning 24 0x26000348108 0x44403033 :=
  nodePacked 9 2 false
    [(0xfffffd9fbb8b4004, .fork 11 7 10),
    (0x40, .force 7 11 (.fork 33 45 48)),
    (0xc00, .fork 33 45 48)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26000348308_444030b3,
     True.intro⟩

public theorem win_26000348208_44403033 : Winning 24 0x26000348208 0x44403033 :=
  nodePacked 8 2 false
    [(0xfffffd9fbb8b4004, .fork 11 7 10),
    (0x40, .force 7 11 (.fork 33 45 48)),
    (0xc00, .fork 33 45 48)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26000348308_444030b3,
     True.intro⟩

public theorem win_2600034a008_44401233 : Winning 24 0x2600034a008 0x44401233 :=
  nodePacked 8 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000040, .force 7 11 (.force 35 44 (.force 51 19 (.fork 39 27 36))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2600034a108_444012b3,
     True.intro⟩

public theorem win_26000a31004_802108000200001b : Winning 24 0x26000a31004 0x802108000200001b :=
  nodePacked 58 5 false
    [(0x7bdef59d7050efe0, .force 31 26 (.fork 19 18 27)),
    (0x840c0000, .force 33 45 (.force 22 20 (.force 54 6 (.fork 62 42 50)))),
    (0x209000000, .force 18 19 (.force 50 34 (.fork 26 14 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26001291020_102010001e440000 : Winning 24 0x26001291020 0x102010001e440000 :=
  nodePacked 30 0 false
    [(0xefdeed0fa092efdf, .fork 36 39 48),
    (0x1009000000000, .force 4 55 (.force 1 61 (.force 9 13 (.fork 6 3 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26001298020_2800801e440000 : Winning 24 0x26001298020 0x2800801e440000 :=
  nodePacked 30 0 false
    [(0xefd7dd1da0927fdf, .fork 45 33 60),
    (0x1000200200000000, .force 0 10 (.force 42 63 (.fork 32 47 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_260012c1040_1000876402000 : Winning 24 0x260012c1040 0x1000876402000 :=
  nodePacked 31 0 false
    [(0xdf5efd970893cd0d, .force 61 1 (.force 4 55 (.fork 5 7 53))),
    (0x2020000000000222, .force 45 33 (.force 23 27 (.force 39 36 (.fork 55 4 7)))),
    (0x80000000000090, .force 3 9 (.force 23 27 (.force 63 43 (.force 42 0 (.fork 47 15 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260012c1040_10008d6402000 : Winning 24 0x260012c1040 0x10008d6402000 :=
  nodePacked 29 0 false
    [(0xff5efd970893cf0f, .force 4 55 (.fork 5 7 53)),
    (0xa00000000000b0, .force 1 61 (.force 17 16 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_260012c1040_1100076402000 : Winning 24 0x260012c1040 0x1100076402000 :=
  nodePacked 31 0 false
    [(0xff5ecd9d0893cf0f, .force 45 33 (.force 4 55 (.fork 5 7 53))),
    (0xa00000000000b0, .force 27 23 (.force 39 36 (.force 51 15 (.fork 3 9 35)))),
    (0x200200000000, .force 61 1 (.force 4 55 (.fork 5 7 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_260012c1040_11000d6402000 : Winning 24 0x260012c1040 0x11000d6402000 :=
  nodePacked 29 0 false
    [(0xff5eed9f0893cf0f, .force 4 55 (.fork 5 7 53)),
    (0xa00000000000b0, .force 1 61 (.force 17 16 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26001ac8000_800807e400000 : Winning 24 0x26001ac8000 0x800807e400000 :=
  nodePacked 31 0 false
    [(0x80008d0000000009, .force 1 61 (.force 17 16 (.fork 33 45 49))),
    (0x7ff7701f00137ff6, .force 63 47 (.force 43 3 (.fork 42 0 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26001ac8000_80080de400000 : Winning 24 0x26001ac8000 0x80080de400000 :=
  nodePacked 29 0 false
    [(0xdff7dd1d00135ffd, .force 45 33 (.fork 61 1 13)),
    (0x2000200200002002, .force 5 53 (.force 0 10 (.force 16 17 (.force 32 48 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26006400061_4000080028901a : Winning 24 0x26006400061 0x4000080028901a :=
  nodePacked 51 2 false
    [(0x4000000004004, .force 13 49 (.force 11 56 (.force 9 57 (.force 8 10 (.force 27 24 (.fork 59 42 43)))))),
    (0xb0b3fd97f9970080, .force 11 56 (.force 14 50 (.force 9 57 (.fork 10 2 8)))),
    (0x4f00000000000f00, .force 7 52 (.force 18 30 (.force 34 17 (.fork 50 2 14)))),
    (0x2000, .force 14 50 (.force 2 10 (.force 34 17 (.fork 42 46 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26006400061_40000800289218 : Winning 24 0x26006400061 0x40000800289218 :=
  nodePacked 51 1 false
    [(0x1102200600022002, .force 14 50 (.force 2 10 (.force 62 42 (.fork 30 18 46)))),
    (0xeeb5dd91b9950584, .force 11 56 (.force 17 34 (.force 33 45 (.fork 49 1 13)))),
    (0x800, .force 7 52 (.force 34 17 (.force 18 30 (.fork 50 2 14)))),
    (0x40004000, .force 13 49 (.force 11 56 (.force 27 24 (.force 43 59 (.force 36 39 (.force 34 17 (.fork 42 40 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26006400061_4200080020d018 : Winning 24 0x26006400061 0x4200080020d018 :=
  nodePacked 13 1 false
    [(0x200000000000a02, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.fork 39 36 55))))),
    (0xfcb5fd97f9970584, .force 11 56 (.fork 9 1 57)),
    (0x108000000000000, .force 19 28 (.fork 9 1 57))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_260064002a1_21010001020980a,
     True.intro⟩

public theorem win_26006400061_42000800289018 : Winning 24 0x26006400061 0x42000800289018 :=
  nodePacked 51 1 false
    [(0x440640070082, .force 11 56 (.force 14 50 (.force 9 57 (.fork 10 2 8)))),
    (0xbbb1b991b9902704, .force 14 50 (.force 34 17 (.force 46 42 (.fork 30 18 62)))),
    (0x4400000000000800, .force 7 52 (.force 18 30 (.force 34 17 (.fork 50 2 14)))),
    (0x4000000000000, .force 9 57 (.force 11 56 (.force 8 10 (.force 27 24 (.fork 59 42 43)))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_26006468001_d000040212888,
     True.intro⟩

public theorem win_26006c02001_202200000020022e : Winning 24 0x26006c02001 0x202200000020022e :=
  nodePacked 57 4 false
    [(0xddd0fd95f9150dd0, .force 12 51 (.fork 15 14 48)),
    (0x1000, .force 6 54 (.force 39 36 (.fork 7 52 55))),
    (0xd0008000ac000, .force 33 45 (.force 39 36 (.fork 7 52 55)))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_1064012e00400_18d1b0001,
     True.intro⟩

public theorem win_26008620104_8001407001011 : Winning 24 0x26008620104 0x8001407001011 :=
  nodePacked 48 1 false
    [(0xeee6fd8bf09dee02, .force 52 7 (.fork 60 3 56)),
    (0x11100000000000e8, .force 20 23 (.force 1 61 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26010a21008_8000b02480011 : Winning 24 0x26010a21008 0x8000b02480011 :=
  nodePacked 34 1 false
    [(0x7ff6b090ed14efe6, .force 42 46 (.fork 43 40 63)),
    (0x80004d0000000000, .force 1 61 (.force 9 6 (.fork 5 13 53)))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26410a21008_8000b02490011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26410a21008_9000b02480011,
     True.intro⟩

public theorem win_26010a21008_8000e02480011 : Winning 24 0x26010a21008 0x8000e02480011 :=
  nodePacked 32 1 false
    [(0x7ff77090ed15efe6, .force 42 47 (.fork 43 40 63)),
    (0x80008d0000000000, .force 1 61 (.force 9 6 (.fork 5 13 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26010a28008_8008b02480001 : Winning 24 0x26010a28008 0x8008b02480001 :=
  nodePacked 34 1 false
    [(0x7776b010ed147ff6, .force 43 63 (.fork 42 40 46)),
    (0x8880450000010000, .force 48 26 (.force 1 61 (.force 5 53 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [43, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26410a28008_8088b02480001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26410a28008_9008b02480001,
     True.intro⟩

public theorem win_26010a28008_8008e02480001 : Winning 24 0x26010a28008 0x8008e02480001 :=
  nodePacked 32 1 false
    [(0x7ff771106d157ff6, .force 63 43 (.fork 47 31 42)),
    (0x840080000000, .force 43 63 (.force 11 7 (.fork 26 48 56))),
    (0x8000080000000000, .force 47 42 (.force 11 7 (.fork 26 48 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26010a28008_8088a02480001 : Winning 24 0x26010a28008 0x8088a02480001 :=
  nodePacked 47 1 false
    [(0xfef67510e9157776, .force 11 7 (.fork 26 48 56)),
    (0x100000400000880, .force 32 42 (.force 31 63 (.fork 26 16 48))),
    (0x1000004000000, .force 5 53 (.force 7 11 (.fork 4 6 55)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_6282a018008_8000b88084201000,
     True.intro⟩

public theorem win_26011840208_100008e490080 : Winning 24 0x26011840208 0x100008e490080 :=
  nodePacked 21 0 false
    [(0xeffeed966012ed36, .force 44 35 (.fork 12 6 60)),
    (0x1000100800001040, .force 1 61 (.fork 5 13 53))]
    [0, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26011a40208_100008e490081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26011a40208_100018e490080,
     True.intro⟩

public theorem win_26011a48000_800884e480000 : Winning 24 0x26011a48000 0x800884e480000 :=
  nodePacked 3 0 false
    [(0xfff65515a0137ff7, .fork 33 45 48),
    (0x1a00200000000, .force 43 63 (.force 1 61 (.force 0 2 (.fork 5 10 53))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26011a48008_808884e480000,
     True.intro⟩

public theorem win_26018210028_280008074c0000 : Winning 24 0x26018210028 0x280008074c0000 :=
  nodePacked 30 0 false
    [(0xdfd7dd950092dfd5, .force 29 31 (.force 61 1 (.fork 45 13 33))),
    (0x20002002a0002002, .force 4 55 (.force 6 7 (.force 12 9 (.force 0 8 (.force 60 44 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26018210028_28000847480000 : Winning 24 0x26018210028 0x28000847480000 :=
  nodePacked 18 0 false
    [(0xffd6dd95a092ffd7, .fork 33 45 48),
    (0x1200200000000, .force 1 61 (.force 4 55 (.force 6 7 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26018250020_28000847480000 : Winning 24 0x26018250020 0x28000847480000 :=
  nodePacked 3 0 false
    [(0xffd6dd95a092ffd7, .fork 33 45 48),
    (0x1200200000000, .force 1 61 (.force 4 55 (.force 6 7 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26018250020_1020200047480000 : Winning 24 0x26018250020 0x1020200047480000 :=
  nodePacked 15 0 false
    [(0xefd7dd0fa0927fdf, .fork 39 36 51),
    (0x8009000000000, .force 0 10 (.force 42 63 (.fork 32 47 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26018348000_1000201047401000 : Winning 24 0x26018348000 0x1000201047401000 :=
  nodePacked 48 0 false
    [(0xeff6cd05a0836ff7, .force 3 33 (.force 51 39 (.fork 35 19 44))),
    (0x8108a00080008, .force 5 53 (.force 0 10 (.force 32 16 (.fork 42 47 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2601e001008_800800008140e800 : Winning 24 0x2601e001008 0x800800008140e800 :=
  nodePacked 47 0 false
    [(0x75777d9f60bf05b7, .fork 9 6 57),
    (0x200000000000240, .fork 44 35 60)]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_62800e18001_880800000418008e,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_62800e18001_808800000418008e,
     True.intro⟩

public theorem win_2601e001008_800880000140e800 : Winning 24 0x2601e001008 0x800880000140e800 :=
  nodePacked 31 0 false
    [(0x75777d9f60bf05b7, .fork 9 6 57),
    (0x200000000000240, .fork 44 35 60)]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609e001008_808880000140e800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609e001008_880880000140e800,
     True.intro⟩

public theorem win_2601e001008_808800000140e800 : Winning 24 0x2601e001008 0x808800000140e800 :=
  nodePacked 59 0 false
    [(0x67776d9760bf07f7, .fork 44 35 60),
    (0x1000100800000000, .fork 9 6 57)]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym109 (by decide +kernel) (by decide +kernel) win_10440062a3000_800282001011b,
     transportedSparse sym109 (by decide +kernel) (by decide +kernel) win_10440062a3000_800282001011d,
     True.intro⟩

public theorem win_2601e001008_880800000140e800 : Winning 24 0x2601e001008 0x880800000140e800 :=
  nodePacked 55 0 false
    [(0x75777d9f60bf05b7, .fork 9 6 57),
    (0x200000000000240, .fork 44 35 60)]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym109 (by decide +kernel) (by decide +kernel) win_1044806223000_800202009011b,
     transportedSparse sym109 (by decide +kernel) (by decide +kernel) win_1044806223000_800202009011d,
     True.intro⟩

public theorem win_26038248000_1000201047401000 : Winning 24 0x26038248000 0x1000201047401000 :=
  nodePacked 48 0 false
    [(0xeff6cd0580936ff7, .force 51 39 (.force 3 33 (.fork 35 19 44))),
    (0x8108a00080008, .force 53 5 (.force 63 58 (.force 47 31 (.fork 42 0 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2603c100004_4000082eb0000 : Winning 24 0x2603c100004 0x4000082eb0000 :=
  nodePacked 18 0 false
    [(0xfffadd9d41007ff3, .force 33 45 (.fork 48 3 15)),
    (0x1200200008008, .force 11 56 (.force 35 44 (.force 39 36 (.fork 43 47 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26048290020_1020100017440000 : Winning 24 0x26048290020 0x1020100017440000 :=
  nodePacked 12 0 false
    [(0xef5fed0f2012ef4f, .force 23 31 (.force 55 4 (.fork 39 7 36))),
    (0x80009080800090, .force 1 61 (.force 9 13 (.force 3 6 (.force 0 2 (.force 51 35 (.force 34 17 (.fork 42 46 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26080420901_8800840022209000 : Winning 24 0x26080420901 0x8800840022209000 :=
  nodePacked 46 1 false
    [(0x67f729934d9506f6, .force 51 34 (.force 35 44 (.fork 3 19 60))),
    (0x1000100c10080008, .force 26 56 (.force 14 50 (.fork 30 18 62)))]
    [13, 14, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2810360c004_5007004011011,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2810360c004_5007004011101,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2810360c004_d007004011001,
     True.intro⟩

public theorem win_26080420901_8808840022208000 : Winning 24 0x26080420901 0x8808840022208000 :=
  nodePacked 55 1 false
    [(0x7767390f5d1d667e, .force 39 36 (.fork 7 23 52)),
    (0x10401000800080, .force 12 4 (.force 44 35 (.fork 60 3 28)))]
    [12, 39] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_202810260c004_d007004011001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_202810260c004_d007004030001,
     True.intro⟩

public theorem win_26080421801_8000c40022208100 : Winning 24 0x26080421801 0x8000c40022208100 :=
  nodePacked 59 1 false
    [(0x67bf199d5d9d64b6, .force 45 33 (.force 6 54 (.fork 3 9 60))),
    (0x1040200200000248, .force 44 35 (.force 7 52 (.force 39 36 (.force 27 43 (.fork 23 19 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260810c1040_1000076422000 : Winning 24 0x260810c1040 0x1000076422000 :=
  nodePacked 21 0 false
    [(0xdff6cd970891cdb7, .force 35 44 (.fork 3 9 51)),
    (0x2008100800000208, .force 45 33 (.force 4 55 (.fork 5 7 53))),
    (0x200000000000, .force 61 1 (.force 35 44 (.fork 3 9 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_260810c1040_1200076402000 : Winning 24 0x260810c1040 0x1200076402000 :=
  nodePacked 61 0 false
    [(0x4b5edd9f08934f0d, .force 21 1 (.force 5 53 (.fork 4 7 55))),
    (0x84a00000002000b2, .force 17 16 (.force 35 44 (.fork 3 9 51)))]
    [15, 60] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20620c0180401_100000020467000a,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20620c0180401_1001000204670002,
     True.intro⟩

public theorem win_26082440401_c88040004210008 : Winning 24 0x26082440401 0xc88040004210008 :=
  nodePacked 63 1 false
    [(0x70776997799a7bd6, .force 35 44 (.fork 15 5 47)),
    (0x100800000008020, .force 57 9 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 28 19 30))))),
    (0x100800000000, .force 19 28 (.fork 15 5 47))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1054202608800_100222024007001,
     True.intro⟩

public theorem win_26082440401_8488040004210008 : Winning 24 0x26082440401 0x8488040004210008 :=
  nodePacked 59 1 false
    [(0x6116f19f6002f0f6, .force 19 28 (.force 9 57 (.force 11 8 (.fork 27 23 43)))),
    (0x1200000011180b00, .force 35 44 (.force 7 52 (.force 5 15 (.fork 6 4 54)))),
    (0x40000008000000, .force 13 49 (.force 45 33 (.force 29 61 (.fork 28 19 30))))]
    [23, 43, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1054202602800_10022200400d401,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1054202602800_10022200400d021,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1054202602800_110022200400d001,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1054202602800_10022204400d001,
     True.intro⟩

public theorem win_26084424100_8104800022208001 : Winning 24 0x26084424100 0x8104800022208001 :=
  nodePacked 42 1 false
    [(0x3efb399b19993ada, .force 46 34 (.fork 30 18 62)),
    (0x4000000000000004, .force 35 44 (.force 18 30 (.force 19 16 (.fork 3 51 60)))),
    (0x440040020, .force 10 58 (.fork 2 6 62))]
    [10, 46] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_61806602800_210800e000081208,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_61806602800_210800e008081008,
     True.intro⟩

public theorem win_26084424100_8104800022209000 : Winning 24 0x26084424100 0x8104800022209000 :=
  nodePacked 46 0 false
    [(0x40040001, .force 42 34 (.force 2 62 (.fork 10 6 58))),
    (0x3efb399f19992efe, .fork 30 18 62),
    (0x4000000000000000, .force 33 45 (.force 35 44 (.fork 34 32 42)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_56016800102_1802120000701001,
     True.intro⟩

public theorem win_26084424100_8104840022208000 : Winning 24 0x26084424100 0x8104840022208000 :=
  nodePacked 0 1 false
    [(0x2abb799f599d2ca6, .force 12 4 (.force 6 54 (.fork 3 9 60))),
    (0x5440000000000258, .force 34 51 (.force 35 44 (.fork 33 32 45)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26084424101_8104840022209000,
     True.intro⟩

public theorem win_26084424100_8104c00022208000 : Winning 24 0x26084424100 0x8104c00022208000 :=
  nodePacked 12 0 false
    [(0x6efb2117499d2ef6, .force 44 35 (.fork 60 3 28)),
    (0x100000000008, .force 45 33 (.force 6 54 (.force 7 52 (.fork 4 0 5)))),
    (0x10000c8810000000, .force 0 4 (.force 6 54 (.force 2 10 (.fork 3 1 9))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26084425100_8104c00022208001,
     True.intro⟩

public theorem win_2609e000008_800880000140e800 : Winning 24 0x2609e000008 0x800880000140e800 :=
  nodePacked 12 0 false
    [(0x75777d9f60bf05b7, .fork 9 6 57),
    (0x200000000000240, .fork 44 35 60)]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609e001008_808880000140e800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2609e001008_880880000140e800,
     True.intro⟩

public theorem win_2609e000008_800e800001408800 : Winning 24 0x2609e000008 0x800e800001408800 :=
  nodePacked 48 0 false
    [(0x77705d9d60bb77f7, .fork 33 18 45),
    (0x200200040000, .force 21 16 (.fork 29 17 30))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102609e000008_808e800001408800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102609e000008_880e800001408800,
     True.intro⟩

end TicTacToe.Qubic
