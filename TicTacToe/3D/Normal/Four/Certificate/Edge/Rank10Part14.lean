module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_102e400282800_408041a04008088 : Winning 23 0x102e400282800 0x408041a04008088 :=
  nodePacked 10 0 false
    [(0xfbd6f901fbd75055, .force 5 53 (.fork 9 1 8)),
    (0x20000000000322, .force 4 55 (.force 25 49 (.force 17 29 (.force 18 16 (.force 2 50 (.force 6 14 (.fork 22 28 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400026440a2_40000000401864d : Winning 23 0x10400026440a2 0x40000000401864d :=
  nodePacked 12 4 false
    [(0xfbcefbdff99a2010, .fork 37 52 53),
    (0x30002000000800, .force 8 59 (.force 17 29 (.force 49 33 (.fork 51 38 50))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10400026450a2_40000000401874d,
     True.intro⟩

public theorem win_1040002845013_4000400044710104 : Winning 23 0x1040002845013 0x4000400044710104 :=
  nodePacked 31 3 false
    [(0xbff6bb3f20020ee8, .force 27 19 (.force 15 13 (.fork 51 38 39))),
    (0x800000a000, .force 19 27 (.force 3 33 (.fork 51 35 38))),
    (0x8004018080000, .force 24 36 (.force 3 33 (.force 63 43 (.fork 15 13 47))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104004c502128_1000100104d415,
     True.intro⟩

public theorem win_1040006805013_4004400040740104 : Winning 23 0x1040006805013 0x4004400040740104 :=
  nodePacked 34 3 false
    [(0xbbbabbebb00baee8, .fork 24 27 36),
    (0x40001009000000, .force 58 10 (.fork 51 17 38))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040406805013_4404400040740104,
     True.intro⟩

public theorem win_1040006c04a10_40000012094e8 : Winning 23 0x1040006c04a10 0x40000012094e8 :=
  nodePacked 0 1 false
    [(0xfcdaf9dff81f2106, .fork 41 56 57),
    (0x300020000000000, .force 30 18 (.fork 62 2 46))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040006c04a11_40020012094e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040006c04a11_240000012094e8,
     True.intro⟩

public theorem win_1040006c04a10_40020012090e8 : Winning 23 0x1040006c04a10 0x40020012090e8 :=
  nodePacked 53 0 false
    [(0xfbdafbdff81f2007, .fork 10 8 58),
    (0x400000000000100, .fork 41 56 57)]
    [10] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_1118480201809_80008e4900028010,
     True.intro⟩

public theorem win_1040006c04a10_240000012090e8 : Winning 23 0x1040006c04a10 0x240000012090e8 :=
  nodePacked 37 0 false
    [(0xfbdafbdff81f2007, .fork 10 8 58),
    (0x400000000000100, .fork 41 56 57)]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1042006c04a10_240000012094e8,
     True.intro⟩

public theorem win_1040006c04a20_40000012091d8 : Winning 23 0x1040006c04a20 0x40000012091d8 :=
  nodePacked 0 1 false
    [(0xbe7ababbb81b2402, .force 30 18 (.fork 62 2 46)),
    (0x4000410440040004, .force 56 41 (.force 32 16 (.force 37 47 (.fork 13 1 49))))]
    [38, 55, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040006c04a21_40040012091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040006c04a21_840000012091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040006c04a21_1040000012091d8,
     True.intro⟩

public theorem win_1040006c04a20_40040012090d8 : Winning 23 0x1040006c04a20 0x40040012090d8 :=
  nodePacked 55 0 false
    [(0xf77afbbff81f2007, .fork 8 10 59),
    (0x800000000000400, .fork 41 56 57)]
    [8] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1048090121089_800040be88100,
     True.intro⟩

public theorem win_1040006c04a20_840000012090d8 : Winning 23 0x1040006c04a20 0x840000012090d8 :=
  nodePacked 38 0 false
    [(0xf77afbbff81f2007, .fork 8 10 59),
    (0x800000000000400, .fork 41 56 57)]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044006c04a20_840000012091d8,
     True.intro⟩

public theorem win_104000c602160_100180d407 : Winning 23 0x104000c602160 0x100180d407 :=
  nodePacked 3 4 false
    [(0xfffefbedb21b0a90, .fork 18 30 33),
    (0x240040000, .force 37 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_104002840021b_800080002220d44 : Winning 23 0x104002840021b 0x800080002220d44 :=
  nodePacked 14 5 false
    [(0xe6eef0efd08db0a0, .force 60 41 (.force 20 40 (.fork 52 36 56))),
    (0x1110031001100000, .force 18 33 (.force 32 16 (.force 26 30 (.fork 37 15 47)))),
    (0x4000000, .force 41 60 (.force 13 5 (.force 45 61 (.fork 33 18 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104002840041b_8000a0002220b04 : Winning 23 0x104002840041b 0x8000a0002220b04 :=
  nodePacked 57 5 false
    [(0xf1fef1fd9199f0e0, .force 26 58 (.fork 18 30 33)),
    (0x400000240040000, .force 5 15 (.force 7 6 (.force 37 52 (.fork 32 16 47))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_104084e011082_a0002010e8809,
     True.intro⟩

public theorem win_104011c502100_100011100100d401 : Winning 23 0x104011c502100 0x100011100100d401 :=
  nodePacked 5 1 false
    [(0x7fe8aeea0a70ada, .force 2 62 (.fork 25 19 59)),
    (0xe800600002080000, .force 30 18 (.force 21 23 (.fork 37 47 53)))]
    [2, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502120_100011100100d405,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502120_100011104100d401,
     True.intro⟩

public theorem win_104011c502100_100011104100d001 : Winning 23 0x104011c502100 0x100011104100d001 :=
  nodePacked 45 1 false
    [(0xa3fe8aeea0a70afe, .force 10 58 (.fork 25 19 59)),
    (0xc00400002080000, .force 62 2 (.force 21 23 (.force 37 47 (.force 41 33 (.fork 61 1 29)))))]
    [10, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a0084_8000e08048c09,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a0084_808000e08048809,
     True.intro⟩

public theorem win_1040404c0c201_840048200000144c : Winning 23 0x1040404c0c201 0x840048200000144c :=
  nodePacked 29 1 false
    [(0x7bf0b39bdb3d29b2, .force 51 17 (.fork 50 38 49)),
    (0xe004000020000, .force 16 32 (.fork 21 20 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040424c08201_840048200000144c : Winning 23 0x1040424c08201 0x840048200000144c :=
  nodePacked 14 1 false
    [(0x7bf0b39bdb3d29b2, .force 51 17 (.fork 50 38 49)),
    (0xe004000020000, .force 16 32 (.fork 21 20 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404c4421080_800040020085c808 : Winning 23 0x10404c4421080 0x800040020085c808 :=
  nodePacked 43 0 false
    [(0x800500b000001, .force 28 29 (.force 60 44 (.fork 52 37 56))),
    (0x7ff6b3a930382776, .force 24 36 (.force 25 27 (.fork 51 0 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404c4421080_800048020005c808 : Winning 23 0x10404c4421080 0x800048020005c808 :=
  nodePacked 23 0 false
    [(0x7ff6b3e130302777, .force 27 19 (.fork 24 25 36)),
    (0x8001803080000, .force 28 29 (.force 60 44 (.fork 52 37 56)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404c4c21080_800048020805c808,
     True.intro⟩

public theorem win_1040812205801_8104124005000110 : Winning 23 0x1040812205801 0x8104124005000110 :=
  nodePacked 40 1 false
    [(0x6efae8b7e807a6ee, .force 22 19 (.fork 20 23 60)),
    (0x1000000000d80000, .force 17 29 (.force 32 16 (.fork 34 33 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040824c11010_880040022e0009 : Winning 23 0x1040824c11010 0x880040022e0009 :=
  nodePacked 34 1 false
    [(0x2, .force 2 62 (.force 63 46 (.fork 58 10 53))),
    (0x7b56bbb3d910ebe0, .force 63 46 (.fork 58 10 53)),
    (0x420400000000400, .force 32 33 (.fork 37 15 47))]
    [2, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11010_880040022e000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11010_80880040022e0009,
     True.intro⟩

public theorem win_1040824c11010_80880040022e0008 : Winning 23 0x1040824c11010 0x80880040022e0008 :=
  nodePacked 59 0 false
    [(0x7776fbb6d910eee6, .fork 0 8 32),
    (0x100000100, .force 36 24 (.force 52 20 (.fork 37 7 15)))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441081009_d00400e448004,
     True.intro⟩

public theorem win_1040886410024_40280020002e0009 : Winning 23 0x1040886410024 0x40280020002e0009 :=
  nodePacked 34 1 false
    [(0xbb92bb937990bb92, .force 10 58 (.force 38 46 (.fork 14 6 50))),
    (0x40, .force 27 24 (.force 59 8 (.force 11 43 (.force 58 10 (.fork 56 41 57))))),
    (0x444404000004400, .force 8 59 (.force 24 27 (.force 32 33 (.force 36 12 (.fork 40 44 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10408a4411010_880040022e0009 : Winning 23 0x10408a4411010 0x880040022e0009 :=
  nodePacked 34 1 false
    [(0x420400000000402, .force 2 62 (.force 24 36 (.fork 28 20 30))),
    (0x7b56bbb35990ebe0, .force 63 46 (.fork 58 10 53))]
    [2, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040ca4411010_880040022e000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040ca4411010_80880040022e0009,
     True.intro⟩

public theorem win_10408a4411010_80880040022e0008 : Winning 23 0x10408a4411010 0x80880040022e0008 :=
  nodePacked 59 0 false
    [(0x7776f3b65910eee6, .fork 0 8 32),
    (0x100000100, .force 28 30 (.fork 24 20 36))]
    [0, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441021009_d00400e448004,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441021009_d00000e4c8004,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204a441021009_d00001e448004,
     True.intro⟩

public theorem win_1040c24c10002_80040022e000d : Winning 23 0x1040c24c10002 0x80040022e000d :=
  nodePacked 12 4 false
    [(0xff767b90d9106fe0, .force 32 33 (.fork 37 15 47)),
    (0x802300008000, .force 63 46 (.fork 58 10 53))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11002_80040022e001d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11002_880040022e000d,
     True.intro⟩

public theorem win_1040c24c11000_80040022e000d : Winning 23 0x1040c24c11000 0x80040022e000d :=
  nodePacked 1 4 false
    [(0xff767b90d9106fe0, .force 32 33 (.fork 37 15 47)),
    (0x802300008000, .force 63 46 (.fork 58 10 53))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11002_80040022e001d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11002_880040022e000d,
     True.intro⟩

public theorem win_1040c24c11000_80040022e0019 : Winning 23 0x1040c24c11000 0x80040022e0019 :=
  nodePacked 55 1 false
    [(0x8420400000000402, .force 2 62 (.force 7 39 (.fork 37 15 52))),
    (0x7b56bbb3d910ebe0, .force 63 46 (.fork 58 10 53))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_11c42c0401800_d100e22004008000,
     True.intro⟩

public theorem win_1040c24c11000_880040022e0009 : Winning 23 0x1040c24c11000 0x880040022e0009 :=
  nodePacked 4 1 false
    [(0x2, .force 2 62 (.force 63 46 (.fork 58 10 53))),
    (0x7b56bbb3d910ebe0, .force 63 46 (.fork 58 10 53)),
    (0x420400000000400, .force 32 33 (.fork 37 15 47))]
    [2, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11010_880040022e000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040c24c11010_80880040022e0009,
     True.intro⟩

public theorem win_1041486400480_40000e00004880d : Winning 23 0x1041486400480 0x40000e00004880d :=
  nodePacked 1 4 false
    [(0xfbf6fb0b70bb6370, .fork 24 12 27),
    (0x8000000001000, .force 27 24 (.fork 19 23 28)),
    (0x1000000, .force 28 19 (.force 29 30 (.fork 21 16 17)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1041486400482_40000e00804880d,
     True.intro⟩

public theorem win_1041486400480_40000e008048809 : Winning 23 0x1041486400480 0x40000e008048809 :=
  nodePacked 51 1 false
    [(0x10080002, .force 2 62 (.force 6 14 (.force 4 5 (.force 20 52 (.fork 21 16 23))))),
    (0xe3f6d30b01907370, .force 28 19 (.force 29 30 (.fork 21 16 17))),
    (0x80000010000, .force 59 8 (.force 12 24 (.force 63 55 (.force 29 46 (.fork 28 19 30))))),
    (0x1000200060020000, .force 16 21 (.force 28 19 (.fork 24 12 20))),
    (0x200000, .force 28 19 (.force 12 24 (.force 59 8 (.force 29 30 (.fork 63 46 55)))))]
    [2, 59] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1082480203109_8000870102008212,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_1082480203109_8000871102008012,
     True.intro⟩

public theorem win_1042004601c40_40000410001c08d : Winning 23 0x1042004601c40 0x40000410001c08d :=
  nodePacked 1 4 false
    [(0xdafef99efb9e2330, .fork 41 56 61),
    (0x2100020000000000, .force 5 53 (.fork 9 8 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042004601c40_42000400001c08d : Winning 23 0x1042004601c40 0x42000400001c08d :=
  nodePacked 1 4 false
    [(0xdadef99ffb9e2330, .fork 41 56 61),
    (0x2100020000000000, .force 8 9 (.force 24 36 (.fork 25 27 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042810604880_1114124006001000 : Winning 23 0x1042810604880 0x1114124006001000 :=
  nodePacked 51 0 false
    [(0xece2e997e0972577, .fork 3 15 19),
    (0x88008, .force 53 5 (.fork 63 0 58))]
    [9, 24, 27, 57] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_9014020c28201_b0004e0400001048,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_9014020c28201_90005e0400001048,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_9014020c28201_90004e0410001048,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_9014020c28201_d0004e0400001048,
     True.intro⟩

public theorem win_10440062a2002_800282001011d : Winning 23 0x10440062a2002 0x800282001011d :=
  nodePacked 12 5 false
    [(0xfff6fb87d0d4cee0, .fork 24 27 36),
    (0x1009000000, .fork 14 15 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_10440062a2002_88800282001000d : Winning 23 0x10440062a2002 0x88800282001000d :=
  nodePacked 63 4 false
    [(0x7356fb97d9d4dbf0, .fork 58 10 53),
    (0x420000000000400, .force 41 61 (.fork 9 5 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440062a2004_800282001011b : Winning 23 0x10440062a2004 0x800282001011b :=
  nodePacked 12 5 false
    [(0xfff2fb97d9d40ee0, .fork 14 15 50),
    (0x400000000c000, .fork 22 28 62)]
    [] (by decide +kernel)
    True.intro

public theorem win_10440062a2004_88800282001000b : Winning 23 0x10440062a2004 0x88800282001000b :=
  nodePacked 63 4 false
    [(0x7356fb97d9d4dbf0, .fork 58 10 53),
    (0x420000000000400, .fork 22 28 62)]
    [] (by decide +kernel)
    True.intro

public theorem win_10440062a3000_800282001011b : Winning 23 0x10440062a3000 0x800282001011b :=
  nodePacked 2 5 false
    [(0xfff2fb97d9d40ee0, .fork 14 15 50),
    (0x400000000c000, .fork 22 28 62)]
    [] (by decide +kernel)
    True.intro

public theorem win_10440062a3000_800282001011d : Winning 23 0x10440062a3000 0x800282001011d :=
  nodePacked 1 5 false
    [(0xfff6fb87d0d4cee0, .fork 24 27 36),
    (0x1009000000, .fork 14 15 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_1044006c21002_80002012c010d : Winning 23 0x1044006c21002 0x80002012c010d :=
  nodePacked 35 4 false
    [(0xfed2d891f8110ed0, .force 15 37 (.fork 14 13 50)),
    (0x22200000a020, .force 46 34 (.force 50 14 (.force 63 29 (.fork 58 10 53)))),
    (0x24000000004000, .force 34 46 (.force 37 15 (.force 7 52 (.fork 39 36 55)))),
    (0x400000000, .force 50 14 (.force 37 15 (.force 7 52 (.fork 39 36 55))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806c21002_80102012c010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806c21002_1080002012c010d,
     True.intro⟩

public theorem win_1044006c21002_801020124010d : Winning 23 0x1044006c21002 0x801020124010d :=
  nodePacked 56 4 false
    [(0xeee2eab1e811eef0, .force 60 52 (.fork 28 19 44)),
    (0x410000000, .force 50 14 (.force 37 15 (.fork 52 7 60))),
    (0x10100800000000, .force 19 28 (.force 15 37 (.fork 14 13 50))),
    (0x4000000000000, .force 34 46 (.force 60 52 (.fork 28 19 44)))]
    [19, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1062826000038_70020b341,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1062826000038_8000700209341,
     True.intro⟩

public theorem win_1044006c21002_84000012c010d : Winning 23 0x1044006c21002 0x84000012c010d :=
  nodePacked 35 4 false
    [(0xfed2ba93f8110ed0, .force 15 37 (.fork 14 13 50)),
    (0x20000400000020, .force 50 14 (.force 49 33 (.fork 37 13 15))),
    (0x200000e000, .force 41 44 (.force 49 33 (.force 57 9 (.force 53 61 (.fork 58 10 63)))))]
    [40, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806c21002_84100012c010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806c21002_c4000012c010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044806c21002_1084000012c010d,
     True.intro⟩

public theorem win_1044006c21002_840200124010d : Winning 23 0x1044006c21002 0x840200124010d :=
  nodePacked 41 4 false
    [(0xecc2a993e8116450, .force 56 11 (.force 9 57 (.force 60 52 (.fork 28 19 44)))),
    (0x1110100010008080, .force 40 43 (.force 49 33 (.force 57 9 (.force 53 61 (.fork 58 10 63))))),
    (0x200000000000200, .force 56 11 (.force 10 58 (.force 60 52 (.fork 28 19 44)))),
    (0x800, .force 9 57 (.force 10 58 (.force 33 49 (.force 35 44 (.force 14 50 (.force 34 32 (.fork 13 5 15))))))),
    (0x80000, .force 35 44 (.force 49 33 (.force 57 9 (.force 53 61 (.fork 58 10 63))))),
    (0x400000000, .force 50 14 (.force 56 11 (.force 60 52 (.fork 28 19 44)))),
    (0x800000000, .force 19 28 (.force 49 33 (.force 57 9 (.force 53 61 (.fork 58 10 63)))))]
    [5, 50, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064006c21002_840200124012d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064006c21002_c40200124010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1064006c21002_2840200124010d,
     True.intro⟩

public theorem win_1044006c21002_841000124010d : Winning 23 0x1044006c21002 0x841000124010d :=
  nodePacked 56 4 false
    [(0xeee2aab3e811eef0, .force 60 52 (.fork 28 19 44)),
    (0x10100410000000, .force 50 14 (.force 49 33 (.fork 37 13 15))),
    (0x800000000, .force 19 28 (.force 49 33 (.fork 37 13 15)))]
    [19, 50, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1062826000038_40000070020b301,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1062826000038_400000700209b01,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1062826000038_408000700209301,
     True.intro⟩

public theorem win_1044006c21002_c40000124010d : Winning 23 0x1044006c21002 0xc40000124010d :=
  nodePacked 34 4 false
    [(0xfef0ba91f8114ef0, .force 49 33 (.fork 37 13 15)),
    (0x2000a00002000, .force 19 28 (.force 37 15 (.force 7 52 (.fork 39 36 55)))),
    (0x2000008000, .force 33 49 (.force 28 19 (.force 35 32 (.fork 44 41 60))))]
    [19, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044406c21002_c4000012c010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044406c21002_c41000124010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044406c21002_10c40000124010d,
     True.intro⟩

public theorem win_1044006c21002_10800020124010d : Winning 23 0x1044006c21002 0x10800020124010d :=
  nodePacked 40 4 false
    [(0xfed2d899e8000ed0, .force 19 28 (.force 15 37 (.fork 14 13 50))),
    (0x22201011a020, .force 46 34 (.force 50 14 (.force 63 29 (.fork 58 10 53)))),
    (0x24000000004000, .force 34 46 (.force 37 15 (.force 7 52 (.fork 39 36 55)))),
    (0x400000000, .force 50 14 (.force 37 15 (.force 7 52 (.fork 39 36 55))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054006c21002_1080002012c010d,
     True.intro⟩

public theorem win_1044006c21002_10840000124010d : Winning 23 0x1044006c21002 0x10840000124010d :=
  nodePacked 40 4 false
    [(0xfed2ba9be8000ed0, .force 19 28 (.force 15 37 (.fork 14 13 50))),
    (0x20000410110020, .force 50 14 (.force 49 33 (.fork 37 13 15))),
    (0x200000e000, .force 41 43 (.force 49 33 (.force 57 9 (.force 53 61 (.fork 58 10 63)))))]
    [19, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054006c21002_1084000012c010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054006c21002_10c40000124010d,
     True.intro⟩

public theorem win_1044024e02200_800000200214104e : Winning 23 0x1044024e02200 0x800000200214104e :=
  nodePacked 0 4 false
    [(0x7ffebb9a590a89b0, .force 34 46 (.fork 16 31 32)),
    (0x400, .force 14 50 (.force 34 46 (.fork 16 31 32))),
    (0x400000004000, .force 10 58 (.fork 16 31 32)),
    (0x180010000, .force 10 58 (.force 50 14 (.force 51 49 (.fork 34 17 46)))),
    (0x400000000, .force 50 14 (.force 10 58 (.fork 16 31 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044046202280_40020004dc48 : Winning 23 0x1044046202280 0x40020004dc48 :=
  nodePacked 2 0 false
    [(0x800180010001, .force 5 1 (.fork 37 49 53)),
    (0x7ffe3bbc19da0112, .force 16 31 (.fork 0 32 63)),
    (0x20, .force 0 63 (.force 29 17 (.fork 16 31 32))),
    (0x20000000, .force 63 0 (.force 5 1 (.fork 37 49 53))),
    (0x8000000000000000, .force 29 17 (.fork 31 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044066100009_8000490001e01100 : Winning 23 0x1044066100009 0x8000490001e01100 :=
  nodePacked 56 1 false
    [(0x7afeb29f980f6ad6, .force 10 58 (.fork 15 5 37)),
    (0x400002000008420, .force 2 1 (.force 18 33 (.fork 50 14 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044084802c40_840008042000d208 : Winning 23 0x1044084802c40 0x840008042000d208 :=
  nodePacked 46 0 false
    [(0x7bbeb3bb5b0e01b7, .force 21 16 (.fork 22 20 54)),
    (0x40000000710000, .force 27 19 (.force 25 24 (.force 8 59 (.force 37 49 (.force 47 32 (.force 44 45 (.fork 41 35 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044084802c40_840048040000d208 : Winning 23 0x1044084802c40 0x840048040000d208 :=
  nodePacked 29 0 false
    [(0x6bbea3bb0b3b01b7, .force 30 28 (.fork 22 18 54)),
    (0x1040100010440000, .force 27 19 (.force 25 24 (.fork 21 16 17)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c40_840048044000d208,
     True.intro⟩

public theorem win_1044086602200_840402800801d000 : Winning 23 0x1044086602200 0x840402800801d000 :=
  nodePacked 51 0 false
    [(0x3bb2f93f01900dff, .force 29 17 (.fork 30 18 28)),
    (0x40000000500e0000, .force 54 6 (.force 37 49 (.fork 5 1 53))),
    (0x20000000, .force 46 34 (.force 37 49 (.fork 5 1 53))),
    (0x40000000000000, .force 62 2 (.force 28 19 (.fork 30 18 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044086602200_840c02000801d000 : Winning 23 0x1044086602200 0x840c02000801d000 :=
  nodePacked 39 0 false
    [(0x4000000000900191, .force 54 6 (.fork 37 36 49)),
    (0x3b32b93f510e0c6e, .force 55 4 (.fork 23 7 20)),
    (0x20000000, .force 46 34 (.fork 37 36 49)),
    (0x400000000000, .force 29 17 (.fork 28 19 30)),
    (0x40000000000000, .force 62 2 (.fork 37 36 49)),
    (0x80000000000000, .force 59 8 (.fork 37 36 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044086604200_840402800801b000 : Winning 23 0x1044086604200 0x840402800801b000 :=
  nodePacked 51 0 false
    [(0x3bf2b93b119a0dfb, .force 62 2 (.fork 46 30 34)),
    (0x400400000004, .force 29 17 (.fork 30 18 28)),
    (0x4000000040040000, .force 54 6 (.force 55 4 (.force 52 53 (.fork 60 56 57)))),
    (0x20000000, .force 46 34 (.fork 62 2 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044086604200_840c02000801b000 : Winning 23 0x1044086604200 0x840c02000801b000 :=
  nodePacked 39 0 false
    [(0x3372b93b119a0dfb, .force 62 2 (.fork 30 18 46)),
    (0x800000440040004, .force 55 4 (.fork 23 7 20)),
    (0x20000000, .force 46 34 (.fork 30 18 62)),
    (0x400000000000, .force 29 17 (.fork 28 19 30)),
    (0x80000000000000, .force 59 8 (.force 29 17 (.fork 28 19 30))),
    (0x4000000000000000, .force 54 6 (.force 23 20 (.fork 55 4 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440a4800c40_840048040000d208 : Winning 23 0x10440a4800c40 0x840048040000d208 :=
  nodePacked 13 0 false
    [(0x6bbea3bb0b3b01b7, .force 30 28 (.fork 22 18 54)),
    (0x1040100010440000, .force 27 19 (.force 25 24 (.fork 21 16 17)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c40_840048044000d208,
     True.intro⟩

public theorem win_10440a4802c00_840048040000d208 : Winning 23 0x10440a4802c00 0x840048040000d208 :=
  nodePacked 6 0 false
    [(0x6bbea3bb0b3b01b7, .force 30 28 (.fork 22 18 54)),
    (0x1040100010440000, .force 27 19 (.force 25 24 (.fork 21 16 17)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440a4802c40_840048044000d208,
     True.intro⟩

public theorem win_10440a4802c00_840048044000d008 : Winning 23 0x10440a4802c00 0x840048044000d008 :=
  nodePacked 62 0 false
    [(0x1bfe93bb1b0e01b3, .force 45 61 (.force 21 16 (.fork 22 2 20))),
    (0x2000000000710044, .force 9 8 (.force 41 56 (.force 27 19 (.fork 25 24 57))))]
    [9, 45] (by decide +kernel)
    ⟨transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_10840c4402a04_804000002084d448,
     transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_10840c4402a04_804000000084d468,
     True.intro⟩

public theorem win_1044240602900_110022201400d000 : Winning 23 0x1044240602900 0x110022201400d000 :=
  nodePacked 44 0 false
    [(0x8000400d20010001, .force 4 55 (.force 9 10 (.force 5 1 (.fork 6 7 54)))),
    (0x6efe89908b9e06fe, .force 34 46 (.force 32 35 (.fork 0 16 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044240602900_110032200400d000 : Winning 23 0x1044240602900 0x110032200400d000 :=
  nodePacked 28 0 false
    [(0xe6fe099da99706ff, .fork 25 19 59),
    (0x800800002080000, .force 46 34 (.force 2 62 (.force 3 18 (.fork 0 1 63))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044250602900_110072200400d000,
     True.intro⟩

public theorem win_1044426c00002_800048000024104d : Winning 23 0x1044426c00002 0x800048000024104d :=
  nodePacked 9 4 false
    [(0x10, .force 8 59 (.fork 10 11 58)),
    (0x73feb3bbd91be0a0, .force 10 58 (.fork 8 11 59)),
    (0xc00000000000c00, .force 14 50 (.force 27 24 (.fork 19 28 31)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044426c00202_800048000024114d,
     True.intro⟩

public theorem win_1044426c00002_800048000024110d : Winning 23 0x1044426c00002 0x800048000024110d :=
  nodePacked 4 5 false
    [(0x7efeb2bb4013eca0, .force 27 24 (.fork 19 28 31)),
    (0x100010099080200, .force 6 54 (.force 7 5 (.fork 37 15 52)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044426c00012_800048000024114d,
     True.intro⟩

end TicTacToe.Qubic
