module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1040802681800_1114124014000000 : Winning 24 0x1040802681800 0x1114124014000000 :=
  nodePacked 14 0 false
    [(0x8000400020020001, .force 15 13 (.fork 3 7 51)),
    (0x6eeaa9b7c995a7fe, .force 29 17 (.fork 63 0 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040804603002_e007002080008 : Winning 24 0x1040804603002 0xe007002080008 :=
  nodePacked 39 0 false
    [(0xdff07007f997cff5, .force 43 47 (.fork 41 40 61)),
    (0x20008b0000000000, .force 58 10 (.fork 63 0 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040812205001_8004124005000810 : Winning 24 0x1040812205001 0x8004124005000810 :=
  nodePacked 56 1 false
    [(0x6eeae8b7e807a7ee, .force 22 19 (.force 60 52 (.fork 20 23 40))),
    (0x1010010000d80000, .force 17 29 (.force 32 16 (.fork 34 33 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040812205001_8104124005000010 : Winning 24 0x1040812205001 0x8104124005000010 :=
  nodePacked 11 1 false
    [(0x7efae8a6c890a6ee, .force 16 32 (.force 17 29 (.fork 19 18 22))),
    (0x111204f0000, .force 8 59 (.force 10 9 (.fork 15 5 13)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040812205801_8104124005000110,
     True.intro⟩

public theorem win_1040824c11000_80040022e0009 : Winning 24 0x1040824c11000 0x80040022e0009 :=
  nodePacked 34 1 false
    [(0x2802300008002, .force 2 62 (.force 63 46 (.fork 58 10 53))),
    (0xff747b90d9106fe0, .force 32 33 (.fork 37 15 47))]
    [2, 4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11000_80040022e000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11000_80040022e0019,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11000_880040022e0009,
     True.intro⟩

public theorem win_1040824c11000_80040022e0018 : Winning 24 0x1040824c11000 0x80040022e0018 :=
  nodePacked 55 0 false
    [(0x7b56bbb3d910ebe6, .force 63 46 (.fork 58 10 53)),
    (0x8420400400000400, .force 0 32 (.force 37 15 (.fork 7 39 52)))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_11c4280401800_9100e22004008000,
     True.intro⟩

public theorem win_1040824c11000_880040022e0008 : Winning 24 0x1040824c11000 0x880040022e0008 :=
  nodePacked 4 0 false
    [(0x7776fbb6d910eee6, .fork 0 8 32),
    (0x800000100000100, .force 63 46 (.fork 58 10 53))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040824c11010_880040022e0009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040824c11010_80880040022e0008,
     True.intro⟩

public theorem win_1042008625000_e004407000004 : Winning 24 0x1042008625000 0xe004407000004 :=
  nodePacked 18 0 false
    [(0x8420000000000021, .force 19 16 (.fork 23 20 31)),
    (0x7bd0fb9bf099afda, .force 53 5 (.fork 63 0 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042810600880_1110124004005000 : Winning 24 0x1042810600880 0x1110124004005000 :=
  nodePacked 50 0 false
    [(0xeee0e997eb970777, .force 51 49 (.fork 3 15 19)),
    (0xa000000000008, .force 25 19 (.force 53 5 (.fork 63 0 58))),
    (0x82000, .force 15 3 (.force 5 53 (.fork 0 10 63)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2140012604808_110d024804080000,
     True.intro⟩

public theorem win_1042810600880_1110124006001000 : Winning 24 0x1042810600880 0x1110124006001000 :=
  nodePacked 51 0 false
    [(0xece2e997e0972577, .fork 3 15 19),
    (0x8c008, .force 50 49 (.force 53 5 (.fork 63 0 58)))]
    [9, 24, 27, 50, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_214001260c008_d027804080000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_214001260c008_d026a04080000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_214001260c008_d226804080000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_214001260c008_d026804080800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_214001260c008_d02e804080000,
     True.intro⟩

public theorem win_1042810600880_1114124004001000 : Winning 24 0x1042810600880 0x1114124004001000 :=
  nodePacked 14 0 false
    [(0x8420000000080021, .force 47 32 (.force 39 43 (.fork 23 20 55))),
    (0x6acae997e997a75e, .force 25 19 (.force 53 5 (.fork 63 0 58)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1042810604880_1114124006001000,
     True.intro⟩

public theorem win_1044001602802_200a00e008088 : Winning 24 0x1044001602802 0x200a00e008088 :=
  nodePacked 51 0 false
    [(0x8000400400920001, .force 55 4 (.force 2 62 (.force 6 54 (.force 9 5 (.fork 10 8 14))))),
    (0x7ff4bb1bf00d5774, .force 23 20 (.force 34 46 (.fork 0 17 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044001602802_a00200e008088 : Winning 24 0x1044001602802 0xa00200e008088 :=
  nodePacked 39 0 false
    [(0x8880001000001111, .force 41 61 (.force 35 44 (.fork 43 40 47))),
    (0x7774fb07f0974664, .force 4 55 (.force 12 36 (.fork 0 8 63)))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1044240602900_110032200400d000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1044240602900_110022201400d000,
     True.intro⟩

public theorem win_10440062a2000_800282001010b : Winning 24 0x10440062a2000 0x800282001010b :=
  nodePacked 2 4 false
    [(0xbff6fb97c994cee0, .fork 22 28 62),
    (0x4000000010401000, .force 4 55 (.force 10 58 (.fork 14 6 50)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440062a2004_800282001011b,
     True.intro⟩

public theorem win_10440062a2000_800282001010d : Winning 24 0x10440062a2000 0x800282001010d :=
  nodePacked 1 4 false
    [(0x2200020000001220, .force 4 55 (.force 27 24 (.force 23 31 (.fork 22 20 28)))),
    (0xddf6f997d9d4ccc0, .force 41 61 (.fork 9 5 57))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440062a2002_800282001011d,
     True.intro⟩

public theorem win_10440062a2000_8002820010119 : Winning 24 0x10440062a2000 0x8002820010119 :=
  nodePacked 12 1 false
    [(0xfff2fb97d9d40ee0, .fork 14 15 50),
    (0x400000000c000, .fork 24 27 36)]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440062a3000_800282001011b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440062a3000_800282001011d,
     True.intro⟩

public theorem win_10440062a2000_80800282001000b : Winning 24 0x10440062a2000 0x80800282001000b :=
  nodePacked 2 4 false
    [(0x3776fb97c994dff0, .fork 22 28 62),
    (0xc000000010400000, .force 55 4 (.force 50 14 (.fork 34 18 46)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440062a2004_88800282001000b,
     True.intro⟩

public theorem win_10440062a2000_80800282001000d : Winning 24 0x10440062a2000 0x80800282001000d :=
  nodePacked 1 4 false
    [(0x5576f997d9d4ddd0, .force 41 61 (.fork 9 5 57)),
    (0xa200020000000220, .force 55 4 (.force 27 24 (.force 23 31 (.fork 22 20 28))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440062a2002_88800282001000d,
     True.intro⟩

public theorem win_10440062a2000_888002820010009 : Winning 24 0x10440062a2000 0x888002820010009 :=
  nodePacked 63 1 false
    [(0x7356fb97d9d4dbf0, .fork 58 10 53),
    (0x420000000000400, .force 27 24 (.force 23 31 (.fork 22 20 28)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1046082221002_a00002408011d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1046082221002_a00082400011d,
     True.intro⟩

public theorem win_1044042220804_100c000424440001 : Winning 24 0x1044042220804 0x100c000424440001 :=
  nodePacked 41 1 false
    [(0x6532f8bb9989f0fa, .force 8 59 (.fork 9 10 57)),
    (0x800000000100300, .force 40 43 (.force 44 35 (.force 32 36 (.force 1 61 (.force 49 33 (.fork 37 13 47)))))),
    (0x80c0000000000400, .force 57 9 (.force 59 8 (.fork 43 27 40)))]
    [40, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1064008704100_1108010407800001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1064008704100_1148010007800001,
     True.intro⟩

public theorem win_1044046200280_40020004d848 : Winning 24 0x1044046200280 0x40020004d848 :=
  nodePacked 13 0 false
    [(0xfffcbbbd09d00131, .force 29 17 (.fork 31 16 28)),
    (0x6, .force 10 58 (.force 31 16 (.fork 29 17 28))),
    (0x20000b00b0000, .force 63 0 (.fork 58 10 53))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044046202280_40020004dc48,
     True.intro⟩

public theorem win_1044084802c00_840008040000d208 : Winning 24 0x1044084802c00 0x840008040000d208 :=
  nodePacked 6 0 false
    [(0x7bbeb3bb5b0e01b7, .force 21 16 (.fork 22 20 54)),
    (0x310000, .force 19 27 (.force 22 54 (.force 30 18 (.fork 28 25 29)))),
    (0x40000000400000, .force 16 21 (.force 27 19 (.force 25 24 (.force 37 49 (.fork 32 0 47)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044084802c40_840008042000d208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044084802c40_840048040000d208,
     True.intro⟩

public theorem win_1044084802c00_840008042000d008 : Winning 24 0x1044084802c00 0x840008042000d008 :=
  nodePacked 46 0 false
    [(0x73f6b3b3507700b7, .force 27 19 (.force 25 24 (.fork 8 9 59))),
    (0x80800080b080040, .force 9 8 (.force 21 16 (.force 1 5 (.fork 41 56 61)))),
    (0x100, .force 21 16 (.force 20 22 (.force 4 55 (.force 52 36 (.fork 56 41 60)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_10840c4402840_804000002084d208,
     True.intro⟩

public theorem win_1044084802c00_840048040000d008 : Winning 24 0x1044084802c00 0x840048040000d008 :=
  nodePacked 29 0 false
    [(0x6bfaa3bb0b0a01b3, .force 30 28 (.force 22 18 (.fork 21 16 20))),
    (0x1004100010750044, .force 9 8 (.force 27 19 (.force 25 24 (.fork 41 56 57))))]
    [9, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c00_840048040000d208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c00_840048044000d008,
     True.intro⟩

public theorem win_1044086600200_840402000801b000 : Winning 24 0x1044086600200 0x840402000801b000 :=
  nodePacked 14 0 false
    [(0x3bb2b93b319a0dfb, .force 46 34 (.fork 30 18 62)),
    (0x400400000004, .force 29 17 (.fork 28 19 30)),
    (0x4000000040040000, .force 54 6 (.force 23 20 (.force 55 4 (.force 52 53 (.fork 7 37 39))))),
    (0x40000000000000, .force 62 2 (.fork 30 18 46))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044086604200_840402800801b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044086604200_840c02000801b000,
     True.intro⟩

public theorem win_1044086600200_840402000801d000 : Winning 24 0x1044086600200 0x840402000801d000 :=
  nodePacked 13 0 false
    [(0x3bb2f93f01900dff, .force 29 17 (.fork 28 19 30)),
    (0x40000000500e0000, .force 54 6 (.force 5 1 (.fork 37 49 53))),
    (0x20000000, .force 46 34 (.force 5 1 (.fork 37 49 53))),
    (0x40000000000000, .force 62 2 (.force 28 19 (.fork 29 17 30)))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044086602200_840402800801d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044086602200_840c02000801d000,
     True.intro⟩

public theorem win_1044086600200_8404028008019000 : Winning 24 0x1044086600200 0x8404028008019000 :=
  nodePacked 51 0 false
    [(0x3bb2f93f01900dff, .force 29 17 (.fork 30 18 28)),
    (0x500e0000, .force 55 4 (.force 54 6 (.force 52 53 (.fork 60 56 57)))),
    (0x20000000, .force 46 34 (.force 18 30 (.force 3 33 (.fork 19 28 35)))),
    (0x40000000000000, .force 62 2 (.force 29 17 (.fork 30 18 28))),
    (0x4000000000000000, .force 54 6 (.force 29 17 (.fork 30 18 28)))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1066002a02001_8002001180409420,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1066002a02001_8002801100409420,
     True.intro⟩

public theorem win_1044086600200_840c020008019000 : Winning 24 0x1044086600200 0x840c020008019000 :=
  nodePacked 39 0 false
    [(0x4000000000000001, .force 54 6 (.force 23 20 (.fork 55 4 7))),
    (0x3b32b93f510e0c6e, .force 55 4 (.fork 23 7 20)),
    (0x400000900190, .force 29 17 (.fork 28 19 30)),
    (0x20000000, .force 46 34 (.force 23 20 (.fork 55 4 7))),
    (0x40000000000000, .force 62 2 (.force 29 17 (.fork 28 19 30))),
    (0x80000000000000, .force 59 8 (.force 29 17 (.fork 28 19 30)))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104c086600200_840c02000801b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104c086600200_840c02000801d000,
     True.intro⟩

public theorem win_10440a4800c00_8400480400009208 : Winning 24 0x10440a4800c00 0x8400480400009208 :=
  nodePacked 6 0 false
    [(0x7bfab3bb5b7f21b3, .fork 14 2 50),
    (0x4000000000004, .force 21 16 (.fork 22 20 54))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4800c40_840048040000d208,
     True.intro⟩

public theorem win_10440a4800c00_840048040000d008 : Winning 24 0x10440a4800c00 0x840048040000d008 :=
  nodePacked 13 0 false
    [(0x6bfaa3bb0b0a01b3, .force 30 28 (.force 22 18 (.fork 21 16 20))),
    (0x1004100010750044, .force 9 8 (.force 27 19 (.force 25 24 (.fork 41 56 57))))]
    [9, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c00_840048040000d208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c00_840048044000d008,
     True.intro⟩

public theorem win_1044806222000_800202009010b : Winning 24 0x1044806222000 0x800202009010b :=
  nodePacked 2 4 false
    [(0xbbb6fb97d9948aa0, .force 10 58 (.force 6 14 (.fork 22 54 62))),
    (0x4440000000401440, .force 4 55 (.force 50 14 (.fork 34 18 46))),
    (0x4000, .force 34 46 (.force 18 50 (.fork 22 30 62)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806222004_800202009011b,
     True.intro⟩

public theorem win_1044806222000_800202009010d : Winning 24 0x1044806222000 0x800202009010d :=
  nodePacked 1 4 false
    [(0xdff6e997d9d4cee0, .fork 41 44 61),
    (0x2000120000001000, .force 4 55 (.force 33 49 (.fork 34 32 46)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806222002_800202009011d,
     True.intro⟩

public theorem win_1044806222000_8002020090119 : Winning 24 0x1044806222000 0x8002020090119 :=
  nodePacked 12 1 false
    [(0xfff6fb87d0d4cee0, .fork 24 27 36),
    (0x1009000000, .fork 14 15 50)]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806223000_800202009011b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806223000_800202009011d,
     True.intro⟩

public theorem win_1044806222000_80800202009000b : Winning 24 0x1044806222000 0x80800202009000b :=
  nodePacked 2 4 false
    [(0x7772bb93d9d09ff0, .force 50 14 (.fork 34 18 46)),
    (0x4000, .force 34 46 (.force 18 50 (.fork 22 30 62))),
    (0x8004400400040000, .force 55 4 (.force 10 58 (.force 6 14 (.fork 22 54 62))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806222004_88800202009000b,
     True.intro⟩

public theorem win_1044806222000_80800202009000d : Winning 24 0x1044806222000 0x80800202009000d :=
  nodePacked 1 4 false
    [(0x5776e997d9d4dff0, .fork 41 44 61),
    (0xa000120000000000, .force 55 4 (.force 33 49 (.fork 34 32 46)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806222002_88800202009000d,
     True.intro⟩

public theorem win_1044806222000_888002020090009 : Winning 24 0x1044806222000 0x888002020090009 :=
  nodePacked 63 1 false
    [(0x7356fb97d9d4dbf0, .fork 58 10 53),
    (0x420000000000400, .force 41 44 (.force 1 61 (.fork 9 5 57)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1046082221004_a00002408011b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1046082221004_a00082400011b,
     True.intro⟩

public theorem win_1044c60400200_800c400000841048 : Winning 24 0x1044c60400200 0x800c400000841048 :=
  nodePacked 43 0 false
    [(0x7772a0b39f3bedb7, .fork 41 40 44),
    (0x130000000000, .force 32 33 (.fork 47 37 39))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_107c020800300_800048110000104d,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_107c020800300_800048110000104b,
     True.intro⟩

public theorem win_1044c60400200_800c480000041048 : Winning 24 0x1044c60400200 0x800c480000041048 :=
  nodePacked 23 0 false
    [(0x7772b3b30d00edb7, .force 21 20 (.force 25 17 (.fork 28 19 31))),
    (0x923b0000, .force 32 33 (.force 44 41 (.force 36 40 (.fork 37 39 47))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044c60c00200_808c480000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044c60c00200_880c480000041048,
     True.intro⟩

public theorem win_1044c60400200_808c400000041048 : Winning 24 0x1044c60400200 0x808c400000041048 :=
  nodePacked 59 0 false
    [(0x92080111, .force 44 41 (.force 32 33 (.force 36 40 (.fork 37 39 47)))),
    (0x7772b3b30d33eca6, .force 25 8 (.fork 28 19 31))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_107c020800102_800048110000104d,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_107c020800102_800048110000120d,
     True.intro⟩

public theorem win_1044c60400200_880c400000041048 : Winning 24 0x1044c60400200 0x880c400000041048 :=
  nodePacked 55 0 false
    [(0x922b01b1, .force 32 33 (.force 47 37 (.force 43 39 (.fork 41 40 44)))),
    (0x7772b3b30d10ec06, .force 21 4 (.force 25 17 (.fork 28 19 31)))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_107c020800104_800048110000104b,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_107c020800104_800048110000120b,
     True.intro⟩

public theorem win_1046002a02001_8002001100409420 : Winning 24 0x1046002a02001 0x8002001100409420 :=
  nodePacked 41 1 false
    [(0x2000200200020002, .force 8 59 (.force 40 43 (.force 56 24 (.fork 60 20 52)))),
    (0x5ffc488c5d1d4bdc, .force 29 17 (.fork 45 33 61)),
    (0x20000000, .force 46 34 (.force 33 45 (.force 3 18 (.fork 1 2 61)))),
    (0x10000000000, .force 44 35 (.force 29 17 (.fork 45 33 61))),
    (0x100000000000, .force 40 43 (.force 29 17 (.fork 45 33 61)))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1066002a02001_8002001180409420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1066002a02001_8002801100409420,
     True.intro⟩

public theorem win_1046002a02001_8002801000409420 : Winning 24 0x1046002a02001 0x8002801000409420 :=
  nodePacked 31 1 false
    [(0x7ffc3b8a791e4bde, .force 46 34 (.fork 16 26 32)),
    (0x10000, .force 4 55 (.force 27 19 (.force 26 24 (.force 14 50 (.force 46 34 (.force 30 62 (.fork 29 17 28))))))),
    (0x4000000, .force 16 32 (.force 19 27 (.fork 17 18 29))),
    (0x100000000, .force 16 26 (.force 19 27 (.fork 17 18 29))),
    (0x400400000000, .force 29 17 (.fork 16 26 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046028c00001_c008402228004 : Winning 24 0x1046028c00001 0xc008402228004 :=
  nodePacked 18 1 false
    [(0xfff27b1ad5187ffa, .fork 32 16 47),
    (0x800100010000, .force 30 26 (.fork 31 19 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046080500802_7110020004210000 : Winning 24 0x1046080500802 0x7110020004210000 :=
  nodePacked 63 0 false
    [(0xeee799e7b8e77fd, .fork 47 15 32),
    (0x800100008000, .force 36 39 (.force 46 34 (.fork 12 24 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048186000808_8088820008408100 : Winning 24 0x1048186000808 0x8088820008408100 :=
  nodePacked 59 0 false
    [(0x210001, .force 10 58 (.force 33 18 (.force 34 35 (.force 38 46 (.force 14 50 (.force 6 2 (.force 12 9 (.fork 36 24 37)))))))),
    (0x7776797e719e76f6, .fork 16 0 21)]
    [] (by decide +kernel)
    True.intro

public theorem win_1048186000808_8808820008408100 : Winning 24 0x1048186000808 0x8808820008408100 :=
  nodePacked 55 0 false
    [(0x210001, .force 10 58 (.force 23 7 (.force 33 18 (.force 34 35 (.force 38 46 (.force 14 50 (.force 6 2 (.force 12 9 (.fork 36 24 37))))))))),
    (0x7776797e719e76f6, .fork 16 0 21)]
    [] (by decide +kernel)
    True.intro

public theorem win_1054002602800_10002200400d021 : Winning 24 0x1054002602800 0x10002200400d021 :=
  nodePacked 10 1 false
    [(0xf6fed89df99f00de, .fork 8 9 59),
    (0x800000000000300, .force 4 55 (.force 2 62 (.force 17 29 (.force 19 28 (.force 18 16 (.fork 34 46 50))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054002602c00_10002220400d021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054002602c00_10022200400d021,
     True.intro⟩

public theorem win_1054002602800_10002200400d401 : Winning 24 0x1054002602800 0x10002200400d401 :=
  nodePacked 5 1 false
    [(0xfe3ed89df99f020e, .force 6 54 (.fork 4 7 55)),
    (0x10, .force 8 59 (.force 1 9 (.force 17 29 (.force 19 28 (.force 18 16 (.fork 33 3 49)))))),
    (0xc00000000000c0, .force 2 62 (.force 17 29 (.force 19 28 (.force 18 16 (.fork 34 46 50))))),
    (0x100, .force 4 55 (.fork 6 7 54))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054002602820_10002220400d401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054002602820_10022200400d401,
     True.intro⟩

public theorem win_1054002602800_10002220400d001 : Winning 24 0x1054002602800 0x10002220400d001 :=
  nodePacked 45 1 false
    [(0xd0fed89dd99d02de, .force 8 59 (.fork 29 17 61)),
    (0x2e00000020020100, .force 4 55 (.force 20 23 (.force 36 52 (.force 44 32 (.fork 46 34 47)))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1064008622800_2002007008489,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1064008622800_20020070080a9,
     True.intro⟩

public theorem win_1054002602800_10022200400d001 : Winning 24 0x1054002602800 0x10022200400d001 :=
  nodePacked 33 1 false
    [(0x8e02000020020102, .force 4 55 (.force 2 62 (.force 18 3 (.fork 34 46 50)))),
    (0x60fc989d999d00dc, .force 8 59 (.force 17 29 (.force 1 49 (.fork 9 5 10)))),
    (0x400000000200, .force 19 28 (.force 23 20 (.force 27 31 (.fork 59 8 43))))]
    [5, 10, 30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054202602800_10022200400d021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054202602800_10022200400d401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054202602800_10022204400d001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054202602800_110022200400d001,
     True.intro⟩

public theorem win_1054002608800_100022204007001 : Winning 24 0x1054002608800 0x100022204007001 :=
  nodePacked 45 1 false
    [(0xfe0ed89df99f0706, .force 4 55 (.force 6 54 (.fork 7 3 5))),
    (0xf00000000000f8, .force 8 59 (.force 28 19 (.force 30 60 (.fork 29 17 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1054002608800_100222004007001 : Winning 24 0x1054002608800 0x100222004007001 :=
  nodePacked 33 1 false
    [(0xde7ed89dd99b0766, .force 4 55 (.fork 3 7 18)),
    (0x2000000000040088, .force 29 17 (.force 19 28 (.force 23 20 (.force 27 31 (.fork 59 8 43))))),
    (0x80000000000010, .force 8 59 (.fork 3 7 18))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054202608800_100222024007001,
     True.intro⟩

public theorem win_1056020a00200_80004a1000401048 : Winning 24 0x1056020a00200 0x80004a1000401048 :=
  nodePacked 60 0 false
    [(0x10800100110011, .force 5 53 (.force 25 17 (.fork 13 1 49))),
    (0x6fee308edf0eeda6, .force 0 20 (.fork 32 16 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_1056020a00200_9000481000401048 : Winning 24 0x1056020a00200 0x9000481000401048 :=
  nodePacked 41 0 false
    [(0x200210002007, .force 44 35 (.fork 25 17 57)),
    (0x4ffe808dcf1fcdb0, .force 61 1 (.fork 45 13 33))]
    [44, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1066420a00040_8008480a02001208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1066420a00040_8088480202001208,
     True.intro⟩

public theorem win_1062c20001010_8088004102220001 : Winning 24 0x1062c20001010 0x8088004102220001 :=
  nodePacked 59 1 false
    [(0x7676701251dd63ce, .force 26 15 (.force 11 56 (.fork 43 27 40))),
    (0x880080008c20, .force 36 24 (.force 52 20 (.force 22 7 (.fork 60 3 56)))),
    (0x10001800c000000, .force 33 45 (.force 3 18 (.force 6 9 (.force 7 5 (.fork 22 52 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1064008602010_2080000107110001 : Winning 24 0x1064008602010 0x2080000107110001 :=
  nodePacked 28 1 false
    [(0x100800001006, .force 6 54 (.force 7 5 (.force 52 37 (.fork 60 3 56)))),
    (0x8, .force 6 54 (.force 7 5 (.force 44 35 (.force 52 37 (.fork 60 12 56))))),
    (0xcf7ee9b6e08ecfe0, .force 60 3 (.fork 44 12 35)),
    (0x1000000000000000, .force 40 43 (.force 6 54 (.force 5 7 (.force 9 1 (.force 3 12 (.force 33 18 (.fork 37 45 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1064008622000_2002007000889 : Winning 24 0x1064008622000 0x2002007000889 :=
  nodePacked 15 1 false
    [(0xbbb8f99ff09d0332, .force 2 62 (.force 6 54 (.fork 14 10 12))),
    (0x4444000000005444, .force 1 61 (.force 35 44 (.force 39 51 (.fork 43 40 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1064008622000_2002007008089 : Winning 24 0x1064008622000 0x2002007008089 :=
  nodePacked 11 1 false
    [(0x2a20090000000002, .force 2 62 (.force 34 46 (.force 18 50 (.force 19 16 (.fork 23 20 31))))),
    (0xd5dcf09ff09d5354, .force 1 61 (.fork 43 40 59))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064008622800_20020070080a9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064008622800_2002007008489,
     True.intro⟩

public theorem win_1064014800041_1004110100701000 : Winning 24 0x1064014800041 0x1004110100701000 :=
  nodePacked 36 1 false
    [(0xeffae80eeb0f6fbe, .fork 37 15 39),
    (0xa000008000, .force 10 58 (.force 11 56 (.force 8 9 (.force 59 25 (.force 43 27 (.force 3 63 (.fork 2 1 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1064084200018_1080010102010007 : Winning 24 0x1064084200018 0x1080010102010007 :=
  nodePacked 20 5 false
    [(0xef0ef80e79ce7fe0, .force 36 52 (.fork 37 15 39)),
    (0x7000a000008000, .force 18 33 (.fork 22 23 30)),
    (0x1000000000, .force 44 35 (.force 22 23 (.fork 18 30 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1080058120009_100074d0100 : Winning 24 0x1080058120009 0x100074d0100 :=
  nodePacked 56 1 false
    [(0x70def6ff2000f0f6, .force 59 11 (.force 63 23 (.fork 58 53 57))),
    (0x8620000000a00e00, .force 31 29 (.force 51 34 (.force 15 39 (.fork 60 45 52))))]
    [31, 59] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_2000306284024_100040007220b,
     transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_2000306284024_100000007224b,
     True.intro⟩

public theorem win_1080058120009_100874d0000 : Winning 24 0x1080058120009 0x100874d0000 :=
  nodePacked 21 1 false
    [(0x7efef2ff2000fef6, .fork 63 23 42),
    (0x8000040000800000, .force 51 34 (.force 15 39 (.fork 11 7 59)))]
    [8, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080058320009_100874d0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080058320009_1000100874d0000,
     True.intro⟩

public theorem win_1080058120009_1000100074d0000 : Winning 24 0x1080058120009 0x1000100074d0000 :=
  nodePacked 8 1 false
    [(0xf0fef6ff2080e0a6, .force 11 59 (.force 12 4 (.fork 9 6 10))),
    (0xe00000000201650, .force 31 29 (.force 1 2 (.force 49 33 (.fork 51 34 50))))]
    [11, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080058120109_1000100074d0800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080058120109_1000100874d0000,
     True.intro⟩

public theorem win_1082020201205_2000270200022002 : Winning 24 0x1082020201205 0x2000270200022002 :=
  nodePacked 49 3 false
    [(0xdfdcd0dddbdd49d8, .force 5 53 (.fork 15 10 26)),
    (0x20000004008420, .force 3 6 (.fork 63 23 46))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
