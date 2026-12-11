module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208a401028_800880880000a200 : Winning 25 0x208a401028 0x800880880000a200 :=
  nodePacked 43 0 false
    [(0x7777775765374dd7, .fork 19 23 28),
    (0x80000010880000, .force 59 11 (.force 26 24 (.fork 21 16 53)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14015208041_1101101100005400,
     True.intro⟩

public theorem win_208a401028_800888800000a040 : Winning 25 0x208a401028 0x800888800000a040 :=
  nodePacked 35 0 false
    [(0x7777775765374f97, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 53))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288a401028_808888800000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288a401028_880888800000a040,
     True.intro⟩

public theorem win_208a401028_800888800000a200 : Winning 25 0x208a401028 0x800888800000a200 :=
  nodePacked 35 0 false
    [(0x7777775765374dd7, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 53))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288a401028_808888800000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288a401028_880888800000a200,
     True.intro⟩

public theorem win_208a401028_808880800000a040 : Winning 25 0x208a401028 0x808880800000a040 :=
  nodePacked 59 0 false
    [(0x7777775f65374717, .force 43 11 (.fork 19 23 28)),
    (0x10000880, .force 23 19 (.fork 21 20 53)),
    (0x880000, .force 7 52 (.force 26 24 (.fork 21 16 53)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c04_10000182ab,
     True.intro⟩

public theorem win_208a401028_808880800000a200 : Winning 25 0x208a401028 0x808880800000a200 :=
  nodePacked 59 0 false
    [(0x7757775775074dd7, .force 23 19 (.fork 21 20 53)),
    (0x880000, .force 7 52 (.force 26 24 (.fork 21 16 53))),
    (0x20000800300000, .force 43 11 (.fork 19 23 28))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301c04_10182ab,
     True.intro⟩

public theorem win_208a401028_880880800000a040 : Winning 25 0x208a401028 0x880880800000a040 :=
  nodePacked 55 0 false
    [(0x7777775765374f97, .fork 19 23 28),
    (0x10880000, .force 52 7 (.fork 53 21 54))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415408_444444005080000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415408_4404444005080000,
     True.intro⟩

public theorem win_208a401028_880880800000a200 : Winning 25 0x208a401028 0x880880800000a200 :=
  nodePacked 55 0 false
    [(0x7777775765374dd7, .fork 19 23 28),
    (0x10880000, .force 52 7 (.fork 53 21 54))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415408_444444015000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402415408_4404444015000000,
     True.intro⟩

public theorem win_2092808003_45710020 : Winning 25 0x2092808003 0x45710020 :=
  nodePacked 18 2 false
    [(0x800088000000000c, .force 13 49 (.force 27 19 (.force 51 39 (.fork 12 14 38)))),
    (0x7fff77df280a7fd0, .force 63 47 (.fork 3 2 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098009028_8000000047480080 : Winning 25 0x2098009028 0x8000000047480080 :=
  nodePacked 18 0 false
    [(0x40000206645, .force 33 48 (.force 39 51 (.force 38 36 (.force 41 45 (.fork 44 35 60))))),
    (0x7ffffbdf20930912, .force 10 0 (.force 14 13 (.fork 6 2 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098009028_8000000047482000 : Winning 25 0x2098009028 0x8000000047482000 :=
  nodePacked 18 0 false
    [(0x7dfffddf20b34507, .force 6 9 (.fork 7 4 11)),
    (0x200020000000ad0, .force 0 10 (.force 2 1 (.force 51 39 (.fork 34 17 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098408011_27310020 : Winning 25 0x2098408011 0x27310020 :=
  nodePacked 17 1 false
    [(0xfff7ff5b408c7fce, .fork 51 34 39),
    (0x8008400000000, .force 7 52 (.force 3 11 (.force 23 19 (.fork 63 43 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a8408011_72b0020 : Winning 25 0x20a8408011 0x72b0020 :=
  nodePacked 18 1 false
    [(0x7fff3fdf00906ece, .force 28 30 (.force 63 47 (.fork 12 8 46))),
    (0x8000c00040001100, .force 7 52 (.force 3 11 (.force 41 60 (.fork 33 45 48))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8448011_172b0020,
     True.intro⟩

public theorem win_20a8408011_17230020 : Winning 25 0x20a8408011 0x17230020 :=
  nodePacked 20 1 false
    [(0xffefffcf40807f4e, .fork 52 7 36),
    (0x10001000040080, .force 19 23 (.force 63 47 (.fork 12 8 46)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8508011_172b0020,
     True.intro⟩

public theorem win_20a8448020_172b0000 : Winning 25 0x20a8448020 0x172b0000 :=
  nodePacked 20 0 false
    [(0xff67ff0f40807f4f, .force 52 7 (.force 36 4 (.fork 39 38 51))),
    (0x9800d000000090, .force 0 10 (.force 60 40 (.force 45 30 (.fork 41 3 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20d8808008_26690080 : Winning 25 0x20d8808008 0x26690080 :=
  nodePacked 17 0 false
    [(0x7fff77df01147f77, .fork 63 43 47),
    (0x8000880000000000, .force 45 60 (.force 33 41 (.force 1 49 (.force 51 39 (.fork 0 2 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2100429201_1020022200062 : Winning 25 0x2100429201 0x1020022200062 :=
  nodePacked 61 2 false
    [(0xceeefddcdd996004, .force 7 52 (.force 11 3 (.fork 8 4 10))),
    (0x200040d18, .force 7 52 (.force 14 13 (.force 42 47 (.force 62 2 (.force 30 46 (.fork 60 45 63)))))),
    (0x1110000000000080, .force 4 8 (.force 42 47 (.force 14 13 (.force 2 62 (.force 34 51 (.force 50 18 (.fork 38 26 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2100429201_2001020022200060 : Winning 25 0x2100429201 0x2001020022200060 :=
  nodePacked 1 2 false
    [(0x111000000000088c, .force 4 8 (.force 34 51 (.fork 33 35 49))),
    (0xceeedddedd9d4510, .force 7 52 (.fork 3 2 11)),
    (0x200000000000, .force 13 14 (.force 42 47 (.fork 2 3 62)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2100429203_2001020022202060,
     True.intro⟩

public theorem win_2102600860_2002000000b288 : Winning 25 0x2102600860 0x2002000000b288 :=
  nodePacked 14 0 false
    [(0xbfdf79defd9f0113, .force 2 10 (.fork 42 47 62)),
    (0x4000840000000404, .force 28 19 (.force 29 17 (.force 31 30 (.force 16 26 (.fork 20 23 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102600a20_2002000000b0c8 : Winning 25 0x2102600a20 0x2002000000b0c8 :=
  nodePacked 14 0 false
    [(0xf7df79defd9f0017, .force 8 10 (.fork 42 47 59)),
    (0x800840000000500, .force 28 19 (.force 29 17 (.force 31 30 (.force 16 26 (.fork 20 23 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102601820_2000400400e088 : Winning 25 0x2102601820 0x2000400400e088 :=
  nodePacked 50 0 false
    [(0xc40020020001, .force 28 19 (.force 44 60 (.force 36 40 (.force 20 23 (.fork 24 16 48))))),
    (0x7fdb3b9ed99d0756, .force 29 17 (.force 42 47 (.fork 63 0 46))),
    (0x8000000000000000, .force 17 29 (.force 19 28 (.force 18 16 (.force 2 34 (.fork 42 47 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102601820_2400400000e088 : Winning 25 0x2102601820 0x2400400000e088 :=
  nodePacked 26 0 false
    [(0x8000c40020020001, .force 23 20 (.force 19 28 (.fork 27 24 31))),
    (0x7fdb3b9ed99d0756, .force 29 17 (.force 42 47 (.fork 63 0 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102604820_2000400000b0c8 : Winning 25 0x2102604820 0x2000400000b0c8 :=
  nodePacked 9 0 false
    [(0xf7df7b9efd9f0017, .force 8 10 (.fork 42 47 59)),
    (0x800840000000500, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102604820_2000400000b288 : Winning 25 0x2102604820 0x2000400000b288 :=
  nodePacked 6 0 false
    [(0xbfdf7b9efd9f0113, .force 2 10 (.fork 42 47 62)),
    (0x4000840000000404, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102808049_1004000700230 : Winning 25 0x2102808049 0x1004000700230 :=
  nodePacked 55 1 false
    [(0xff60ff0efd0f5506, .force 13 49 (.fork 7 11 39)),
    (0xe008000002880, .force 1 2 (.force 63 43 (.fork 47 31 42)))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004014120809_40aec8000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004014120809_482ec8000,
     True.intro⟩

public theorem win_2102808049_81004000700220 : Winning 25 0x2102808049 0x81004000700220 :=
  nodePacked 4 1 false
    [(0xff70ff9efd0f0c86, .force 13 49 (.fork 12 8 14)),
    (0xe000000007100, .force 1 2 (.force 63 43 (.fork 47 31 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2104629000_12000a0012011 : Winning 25 0x2104629000 0x12000a0012011 :=
  nodePacked 61 1 false
    [(0x222000200000062, .force 42 47 (.force 7 52 (.force 62 2 (.force 3 11 (.fork 60 41 63))))),
    (0xdddcdddc0b9c4f0c, .force 1 41 (.force 53 5 (.fork 49 33 57))),
    (0x20010000080, .force 30 18 (.force 20 23 (.force 42 47 (.force 58 10 (.force 62 2 (.force 50 54 (.fork 14 38 46)))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1006014c00801_1000100111808c,
     True.intro⟩

public theorem win_2104629000_12000e0010011 : Winning 25 0x2104629000 0x12000e0010011 :=
  nodePacked 28 1 false
    [(0xbffc9fde09940fee, .force 13 14 (.fork 25 19 49)),
    (0x4002400002084000, .force 7 52 (.force 3 11 (.fork 60 41 44)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2106388008_1008088810083,
     True.intro⟩

public theorem win_2105708000_1011200040810001 : Winning 25 0x2105708000 0x1011200040810001 :=
  nodePacked 56 1 false
    [(0xeeee00deba0e76fe, .force 41 11 (.force 42 47 (.fork 40 8 43))),
    (0xd50000000100, .force 53 5 (.force 41 11 (.force 61 1 (.force 49 57 (.fork 25 13 27))))),
    (0xa0000000800, .force 8 40 (.force 42 47 (.fork 25 27 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106440044_1004040010429 : Winning 25 0x2106440044 0x1004040010429 :=
  nodePacked 15 1 false
    [(0xbffe7b9eb9ba7b92, .fork 42 47 62),
    (0x4000840000000000, .force 7 52 (.force 27 24 (.force 39 51 (.force 23 55 (.fork 19 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106440840_100404001008b : Winning 25 0x2106440840 0x100404001008b :=
  nodePacked 2 4 false
    [(0xbffe7b9eb9baf730, .fork 42 47 62),
    (0x4000840000000000, .force 34 50 (.force 33 35 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106440840_100404001008d : Winning 25 0x2106440840 0x100404001008d :=
  nodePacked 1 4 false
    [(0xf3fe7b9eb9baf030, .force 42 47 (.force 8 59 (.fork 10 9 58))),
    (0xc00840000000700, .force 41 56 (.force 49 13 (.fork 33 17 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106448040_120404001000b : Winning 25 0x2106448040 0x120404001000b :=
  nodePacked 2 4 false
    [(0xbffe5b9eb9ba7fb0, .fork 42 47 62),
    (0x4000840000000000, .force 14 10 (.fork 13 12 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106448040_120404001000d : Winning 25 0x2106448040 0x120404001000d :=
  nodePacked 1 4 false
    [(0x1c000000000290, .force 49 13 (.force 17 33 (.force 21 29 (.force 61 41 (.fork 53 5 57))))),
    (0x2000000002020, .force 7 52 (.force 24 27 (.force 42 47 (.force 8 59 (.force 10 58 (.force 11 9 (.fork 56 40 41))))))),
    (0xffe0df9eb9ba5d00, .force 13 49 (.force 5 9 (.fork 7 4 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106448200_9020048030001 : Winning 25 0x2106448200 0x9020048030001 :=
  nodePacked 34 1 false
    [(0x400400000400e, .force 49 13 (.force 42 47 (.force 10 58 (.fork 8 11 59)))),
    (0xfff2399ab1b83df0, .force 50 2 (.force 42 47 (.fork 38 14 46))),
    (0xc40000000000, .force 13 49 (.force 50 2 (.fork 14 12 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106448200_9020448010001 : Winning 25 0x2106448200 0x9020448010001 :=
  nodePacked 17 1 false
    [(0x4000000000002, .force 49 13 (.force 42 47 (.force 10 58 (.fork 8 11 59)))),
    (0x7bd0fdda01985ddc, .force 21 29 (.force 5 53 (.fork 13 1 49))),
    (0x84200000b0202020, .force 7 52 (.force 11 3 (.force 8 10 (.fork 42 47 59))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106468200_b020448010001,
     True.intro⟩

public theorem win_2106448200_b020048010001 : Winning 25 0x2106448200 0xb020048010001 :=
  nodePacked 50 1 false
    [(0xbff079dab1b87dfa, .force 42 47 (.fork 2 34 62)),
    (0x840000000004, .force 14 38 (.force 12 13 (.force 3 6 (.fork 7 11 52)))),
    (0x4000000000020000, .force 34 2 (.force 42 47 (.fork 38 14 46)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006404202820_2004100000d288,
     True.intro⟩

public theorem win_2106600028_12002000000b880 : Winning 25 0x2106600028 0x12002000000b880 :=
  nodePacked 14 0 false
    [(0x80008c0000900001, .force 29 17 (.force 28 19 (.fork 30 18 31))),
    (0x7edf71def90f0756, .force 23 20 (.force 42 47 (.fork 63 0 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2200601405_10400040480c8 : Winning 25 0x2200601405 0x10400040480c8 :=
  nodePacked 11 1 false
    [(0xfffefbddfb9b6002, .fork 8 4 9),
    (0x110, .force 5 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x220, .force 4 8 (.force 20 23 (.force 36 52 (.fork 38 39 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2202608204_100202000012000b : Winning 25 0x2202608204 0x100202000012000b :=
  nodePacked 40 4 false
    [(0xa6e0f8d8f08c7c70, .force 26 48 (.force 24 27 (.force 8 56 (.force 52 7 (.fork 42 59 62))))),
    (0x91500000d010180, .force 42 62 (.force 32 47 (.force 36 44 (.force 38 39 (.fork 34 35 46))))),
    (0x4000040100000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 19 28 (.force 55 38 (.force 23 39 (.force 27 31 (.fork 26 24 48))))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_3402608140_18014000121011,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_3402608140_1018004000121011,
     True.intro⟩

public theorem win_2202608204_100202040002000b : Winning 25 0x2202608204 0x100202040002000b :=
  nodePacked 51 4 false
    [(0x6ff4f5d960047df0, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 31 48)))),
    (0x800108009d890000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 38 4 12))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_20806a48001_12080004004b0008,
     True.intro⟩

public theorem win_2202608204_100a02000002000b : Winning 25 0x2202608204 0x100a02000002000b :=
  nodePacked 34 4 false
    [(0xdb178d0fd807df0, .force 50 18 (.force 42 62 (.fork 32 35 47))),
    (0x4000000050000, .force 48 26 (.force 42 62 (.fork 32 35 47))),
    (0x80000, .force 35 32 (.force 42 62 (.force 8 59 (.force 10 11 (.fork 26 48 58))))),
    (0x10100000000, .force 20 23 (.force 42 62 (.force 8 59 (.force 10 11 (.fork 26 48 58))))),
    (0xe000840800000000, .force 19 28 (.force 26 48 (.force 50 18 (.force 27 24 (.fork 23 20 31)))))]
    [20, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602608204_100a02000012000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602608204_104a02000002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2602608204_120a02000002000b,
     True.intro⟩

public theorem win_2206400051_81044400240008 : Winning 25 0x2206400051 0x81044400240008 :=
  nodePacked 46 1 false
    [(0xff6abb99f99bff02, .fork 7 5 52),
    (0x100000000000a0, .force 8 12 (.force 24 27 (.force 56 40 (.fork 41 11 45))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1640c20000c_40080e8800408000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1640c20000c_40088e8000408000,
     True.intro⟩

public theorem win_2206400051_81444000240008 : Winning 25 0x2206400051 0x81444000240008 :=
  nodePacked 34 1 false
    [(0xff6ebb99f99bff06, .fork 7 5 52),
    (0x100000000000a0, .force 49 13 (.fork 17 1 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2206600440_41040009041008 : Winning 25 0x2206600440 0x41040009041008 :=
  nodePacked 36 0 false
    [(0x7fbcbbcdd099cbb5, .force 17 29 (.fork 49 1 13)),
    (0x8002400020022002, .force 38 39 (.fork 14 2 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_2206600440_41041008041008 : Winning 25 0x2206600440 0x41041008041008 :=
  nodePacked 24 0 false
    [(0xffbefbcd6002ebb7, .force 16 31 (.fork 20 23 28)),
    (0x90990000, .force 17 29 (.fork 49 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2206700004_200040182000b : Winning 25 0x2206700004 0x200040182000b :=
  nodePacked 51 4 false
    [(0x6ff4d5d9b8007ff0, .force 30 18 (.force 45 41 (.fork 15 48 60))),
    (0x10012200400d8000, .force 38 12 (.force 36 39 (.fork 4 52 55)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002708204_8100080242b,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002708204_800000100080242b,
     True.intro⟩

public theorem win_2206700004_208000182000b : Winning 25 0x2206700004 0x208000182000b :=
  nodePacked 63 4 false
    [(0x7bd4f7d9f80d7350, .force 48 15 (.fork 53 5 58)),
    (0x421000000008ca0, .force 18 30 (.force 42 62 (.force 32 47 (.fork 34 35 50))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_102e000604200_100180b422,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_102e000604200_100180b023,
     True.intro⟩

public theorem win_2206700004_a00000182000b : Winning 25 0x2206700004 0xa00000182000b :=
  nodePacked 34 4 false
    [(0x7ff0f7d9a801fff0, .force 19 28 (.fork 18 30 50)),
    (0x4000040040000, .force 48 15 (.force 42 62 (.fork 32 35 47))),
    (0x10080000, .force 35 32 (.fork 18 30 50)),
    (0x1000000000000, .force 50 18 (.force 38 14 (.fork 42 46 62)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606700004_a08000182000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606700004_800a00000182000b,
     True.intro⟩

public theorem win_2206700004_800200000182000b : Winning 25 0x2206700004 0x800200000182000b :=
  nodePacked 43 4 false
    [(0x3ff5d0d9f80dfff0, .force 41 45 (.fork 42 40 62)),
    (0x4000270000000000, .force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14406e00002_100400020814000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14406e00002_100500000814000d,
     True.intro⟩

public theorem win_220a600081_18028000088028 : Winning 25 0x220a600081 0x18028000088028 :=
  nodePacked 35 1 false
    [(0x2000020022002, .force 32 34 (.fork 42 47 63)),
    (0xffe5fd55d5955f54, .force 17 29 (.fork 49 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_220ce08000_8021800080140008 : Winning 25 0x220ce08000 0x8021800080140008 :=
  nodePacked 58 0 false
    [(0x7b507f0573037f67, .force 39 51 (.force 55 7 (.fork 38 4 36))),
    (0x8e00d800080090, .force 41 45 (.force 42 10 (.force 43 40 (.fork 11 56 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2222609000_1011204040022000 : Winning 25 0x2222609000 0x1011204040022000 :=
  nodePacked 56 0 false
    [(0x4e0040000000421, .force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 63 46 47))))),
    (0x6a0e9b9d9d9d4bde, .force 5 53 (.force 0 10 (.fork 63 42 46))),
    (0x8000400000000000, .force 23 20 (.force 19 28 (.force 27 31 (.force 51 39 (.force 3 35 (.force 11 7 (.fork 26 24 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2224c09000_10000022400d8 : Winning 25 0x2224c09000 0x10000022400d8 :=
  nodePacked 5 0 false
    [(0xdd7edd9dd91b0d05, .force 45 41 (.fork 13 14 61)),
    (0x2200220000006202, .force 63 46 (.force 47 31 (.force 42 32 (.fork 10 0 58))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224c09020_10040022400d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224c09020_810000022400d8,
     True.intro⟩

public theorem win_2224c09000_10000022400e8 : Winning 25 0x2224c09000 0x10000022400e8 :=
  nodePacked 4 0 false
    [(0xdffeddddd91b0b03, .force 13 14 (.fork 45 41 61)),
    (0x2000000000006404, .force 63 46 (.force 31 47 (.force 30 28 (.fork 45 41 60)))),
    (0x220000000000, .force 14 13 (.force 38 50 (.force 46 63 (.force 62 30 (.fork 42 2 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2240608210_10000010410e8 : Winning 25 0x2240608210 0x10000010410e8 :=
  nodePacked 36 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x1000220000000000, .fork 38 39 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_2240608210_10010000410e8 : Winning 25 0x2240608210 0x10010000410e8 :=
  nodePacked 24 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x1000220000000000, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2241608200_10010000410e8 : Winning 25 0x2241608200 0x10010000410e8 :=
  nodePacked 4 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x1000220000000000, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242e10000_8021000010160008 : Winning 25 0x2242e10000 0x8021000010160008 :=
  nodePacked 58 0 false
    [(0x70de5ddd29087577, .force 26 31 (.force 41 45 (.force 56 11 (.fork 57 9 59)))),
    (0xb00220000000a80, .force 26 31 (.force 42 10 (.force 62 2 (.force 50 54 (.fork 14 38 46))))),
    (0x800084008000, .force 41 45 (.force 9 57 (.force 7 52 (.force 55 39 (.force 4 38 (.force 5 6 (.fork 13 1 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2246300400_1000210400028021 : Winning 25 0x2246300400 0x1000210400028021 :=
  nodePacked 51 1 false
    [(0xeff7ded9b9097bde, .fork 22 18 23),
    (0xc40000, .force 24 27 (.fork 16 28 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2246300400_1008210000028021 : Winning 25 0x2246300400 0x1008210000028021 :=
  nodePacked 34 1 false
    [(0xedb7de59b1097bde, .fork 22 18 23),
    (0x8000c40000, .force 27 24 (.force 42 58 (.fork 32 35 47)))]
    [27, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300400_1008210008028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300400_1048210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300400_1208210000028021,
     True.intro⟩

public theorem win_2246a01000_8021000028140008 : Winning 25 0x2246a01000 0x8021000028140008 :=
  nodePacked 58 0 false
    [(0x50dedddd914bc5f7, .force 41 45 (.force 57 9 (.fork 56 11 59))),
    (0x2b00220000002a00, .force 38 51 (.force 55 4 (.fork 39 7 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2260018009_200000122e0020 : Winning 25 0x2260018009 0x200000122e0020 :=
  nodePacked 22 1 false
    [(0xefdfdddd8d907fd6, .fork 41 45 60),
    (0x1000220000000000, .fork 48 26 32)]
    [] (by decide +kernel)
    True.intro

public theorem win_2262601000_101120400002a000 : Winning 25 0x2262601000 0x101120400002a000 :=
  nodePacked 56 0 false
    [(0xeeeedf9d0d954fff, .fork 28 19 31),
    (0x90080000, .force 63 46 (.force 42 0 (.force 59 8 (.force 58 57 (.fork 26 10 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2306300004_100000087000b : Winning 25 0x2306300004 0x100000087000b :=
  nodePacked 19 4 false
    [(0x3ffe73d0e900fff0, .force 34 35 (.force 22 28 (.fork 42 47 62))),
    (0x4000000810400000, .force 24 27 (.force 41 45 (.force 42 47 (.force 8 59 (.fork 40 43 56))))),
    (0x840000000000, .force 22 28 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [34, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2306380004_100040087000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2306380004_108000087000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2306380004_800100000087000b,
     True.intro⟩

end TicTacToe.Qubic
