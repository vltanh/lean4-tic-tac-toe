module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2402620640_444020089021 : Winning 24 0x2402620640 0x444020089021 :=
  nodePacked 63 1 false
    [(0x2002200200000012, .force 8 11 (.force 23 20 (.force 41 57 (.fork 3 43 60)))),
    (0x5dfd9999dd95088c, .force 41 57 (.force 1 61 (.fork 49 13 33))),
    (0x2000, .force 14 2 (.force 23 20 (.force 3 43 (.fork 41 57 60)))),
    (0x4000, .force 13 49 (.force 41 57 (.force 61 1 (.fork 60 3 62)))),
    (0x200020000000000, .force 7 52 (.force 23 20 (.force 39 55 (.force 43 3 (.force 35 47 (.force 33 32 (.fork 49 1 13)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_27401268000_d00820e000018,
     True.intro⟩

public theorem win_242240c009_8008444004001404 : Winning 24 0x242240c009 0x8008444004001404 :=
  nodePacked 58 1 false
    [(0x7367bb9bd9bf2372, .fork 7 11 52),
    (0x10000000000880, .force 21 17 (.force 20 23 (.fork 60 40 41)))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_102c041280009_800000e45b000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_102c041280009_800000e45d000,
     True.intro⟩

public theorem win_242240c009_8088444004001004 : Winning 24 0x242240c009 0x8088444004001004 :=
  nodePacked 59 1 false
    [(0x7367bb9bd99d2372, .force 21 17 (.fork 7 11 52)),
    (0x410000000020880, .force 10 5 (.force 13 49 (.force 41 60 (.fork 45 33 61))))]
    [10, 21] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_102c001284009_800000e45b000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_102c001284009_800200e41b000,
     True.intro⟩

public theorem win_242240c009_8808444004001004 : Winning 24 0x242240c009 0x8808444004001004 :=
  nodePacked 55 1 false
    [(0x7767bb9bd9bf2352, .force 10 5 (.fork 7 11 52)),
    (0x100000000008a0, .force 21 17 (.force 20 23 (.fork 60 40 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c180601408_8488842004808000,
     True.intro⟩

public theorem win_2426400411_8088444000201020 : Winning 24 0x2426400411 0x8088444000201020 :=
  nodePacked 59 1 false
    [(0x7777bb9b0993ebce, .force 30 18 (.fork 28 19 31)),
    (0xd00c0000, .force 27 24 (.force 11 43 (.force 9 8 (.fork 41 56 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426404402_800001802a221 : Winning 24 0x2426404402 0x800001802a221 :=
  nodePacked 39 2 false
    [(0xfff3ff0bc1bd19dc, .fork 38 36 50),
    (0x4005000000000, .force 42 58 (.fork 2 6 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426404600_800001002a027 : Winning 24 0x2426404600 0x800001002a027 :=
  nodePacked 3 4 false
    [(0xedf5fd59c1bd19d0, .fork 41 57 60),
    (0x1200028000000000, .force 27 24 (.force 8 11 (.fork 42 58 59)))]
    [27, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404608_800001802a027,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404608_800021002a027,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404608_a00001002a027,
     True.intro⟩

public theorem win_2426404600_800001802a023 : Winning 24 0x2426404600 0x800001802a023 :=
  nodePacked 39 2 false
    [(0x4005000000008, .force 2 6 (.fork 42 58 62)),
    (0xfff1ff09c1bd19d0, .fork 38 36 50)]
    [2, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246202600_100008104504e,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246202600_100048104504c,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246202600_500008104504c,
     True.intro⟩

public theorem win_2426404600_800021002a023 : Winning 24 0x2426404600 0x800021002a023 :=
  nodePacked 49 2 false
    [(0xbbf5fb59c1bd1908, .force 2 6 (.fork 42 58 62)),
    (0x44000480000000d0, .force 27 24 (.force 18 30 (.fork 50 2 38)))]
    [2, 27] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_16c12c40000_10080001011b0081,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_16c12c40000_10480000011b0081,
     True.intro⟩

public theorem win_2426404600_a00001002a023 : Winning 24 0x2426404600 0xa00001002a023 :=
  nodePacked 33 2 false
    [(0x8, .force 2 6 (.fork 18 30 50)),
    (0xfff1ff19c1b91990, .force 50 38 (.fork 2 6 18)),
    (0xc000040040, .force 27 24 (.fork 41 45 57))]
    [2, 27, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2626404600_a00001002a027,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2626404600_a00001802a023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2626404600_e00001002a023,
     True.intro⟩

public theorem win_244e210008_800c0000810c8004 : Winning 24 0x244e210008 0x800c0000810c8004 :=
  nodePacked 47 0 false
    [(0x37717bd010900ff1, .force 49 13 (.force 32 42 (.force 33 35 (.fork 17 1 29)))),
    (0x4000000a20427002, .force 42 32 (.force 59 8 (.force 11 43 (.force 56 41 (.fork 58 10 57))))),
    (0x40100000000, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))]
    [49, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_21816c40001_119000040190018,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_21816c40001_1b000040190018,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_21816c40001_1d000040190018,
     True.intro⟩

public theorem win_244e210008_808c0000810c0004 : Winning 24 0x244e210008 0x808c0000810c0004 :=
  nodePacked 59 0 false
    [(0x777077db30d27773, .force 11 43 (.fork 15 7 48)),
    (0x1080000000880, .force 49 13 (.force 17 29 (.force 42 8 (.force 33 1 (.fork 32 35 47))))),
    (0x800000000000, .force 15 48 (.force 49 13 (.fork 11 7 43)))]
    [15, 49] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101401a620002_10800002109010d,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101401a621002_10800002109011d),
     True.intro⟩

public theorem win_244e210008_880c0000810c0004 : Winning 24 0x244e210008 0x880c0000810c0004 :=
  nodePacked 55 0 false
    [(0x77607f0b30426763, .force 38 4 (.force 39 36 (.force 7 23 (.fork 15 11 48)))),
    (0x1100d000901890, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x800000000000, .force 15 48 (.force 49 13 (.force 38 4 (.force 7 11 (.fork 39 23 36)))))]
    [15, 49] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101401a620004_10800002109010b,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101401a621004_10800002109011b),
     True.intro⟩

public theorem win_25022080c8_8004000421831 : Winning 24 0x25022080c8 0x8004000421831 :=
  nodePacked 8 1 false
    [(0xf7f77b9afd9d6606, .fork 42 47 59),
    (0x800840000000000, .force 33 35 (.fork 48 18 26))]
    [] (by decide +kernel)
    True.intro

public theorem win_25022080c8_8004000421921 : Winning 24 0x25022080c8 0x8004000421921 :=
  nodePacked 4 1 false
    [(0xfff6ed90f9996006, .force 33 35 (.fork 48 18 26)),
    (0x120a00040000, .force 47 42 (.force 31 63 (.fork 26 16 48))),
    (0x1000004000000, .force 35 33 (.force 47 42 (.force 43 39 (.fork 63 23 31))))]
    [9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_25022080d8_8004000421b21,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_25022080d8_8004000421d21,
     True.intro⟩

public theorem win_250aa40008_90000040b8021 : Winning 24 0x250aa40008 0x90000040b8021 :=
  nodePacked 10 1 false
    [(0xeff2ddd0b1007bd2, .force 50 2 (.force 33 35 (.force 41 45 (.fork 22 20 60)))),
    (0x1004220a40500004, .force 49 13 (.force 42 47 (.force 59 8 (.fork 43 11 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2602608204_100a02000012000b : Winning 24 0x2602608204 0x100a02000012000b :=
  nodePacked 40 4 false
    [(0xdb178d0fd807df0, .force 50 18 (.force 42 62 (.fork 32 35 47))),
    (0x4000000050000, .force 48 26 (.force 42 62 (.fork 32 35 47))),
    (0x80000, .force 35 32 (.force 42 62 (.force 8 59 (.force 24 56 (.fork 26 27 48))))),
    (0x900000000, .force 19 28 (.force 42 62 (.force 8 59 (.force 10 11 (.fork 26 48 58))))),
    (0xe000840000000000, .force 26 48 (.force 50 18 (.force 38 14 (.force 36 39 (.fork 32 35 44)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12602608204_104a02000012000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12602608204_120a02000012000b,
     True.intro⟩

public theorem win_2602608204_104a02000002000b : Winning 24 0x2602608204 0x104a02000002000b :=
  nodePacked 57 4 false
    [(0xdb178d0fd807df0, .force 50 18 (.force 42 62 (.fork 32 35 47))),
    (0x10000050000, .force 20 23 (.force 42 62 (.fork 32 35 47))),
    (0x80000, .force 35 32 (.force 42 62 (.force 8 59 (.force 10 11 (.fork 26 48 58))))),
    (0x800100000000, .force 50 18 (.force 42 62 (.force 38 46 (.fork 26 14 48)))),
    (0x4000040800000000, .force 19 28 (.force 50 18 (.force 26 48 (.force 27 24 (.fork 23 20 31))))),
    (0xa004000000000000, .force 48 26 (.force 19 28 (.force 32 35 (.fork 42 47 62))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_20c06b48000_12080100004b0009,
     True.intro⟩

public theorem win_2602608204_120a02000002000b : Winning 24 0x2602608204 0x120a02000002000b :=
  nodePacked 54 4 false
    [(0xed00fcd1fd857d50, .force 53 5 (.fork 52 7 55)),
    (0x910000000000a0, .force 50 18 (.fork 62 42 58)),
    (0x80000, .force 35 32 (.force 53 5 (.fork 52 7 55))),
    (0x800000000, .force 19 28 (.force 53 5 (.fork 52 7 55))),
    (0x10000000000, .force 20 23 (.force 53 5 (.fork 52 7 55))),
    (0x4000000000000, .force 48 26 (.force 53 5 (.fork 52 7 55)))]
    [20, 53] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_30c06a48000_12080000005b0009,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_30c06a48000_10080000015b0009,
     True.intro⟩

public theorem win_2606380004_a08000182000b : Winning 24 0x2606380004 0xa08000182000b :=
  nodePacked 63 4 false
    [(0x7bd4f759f0457350, .force 48 15 (.fork 53 5 58)),
    (0x421008008008ca0, .force 50 18 (.force 41 45 (.force 38 14 (.fork 35 32 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2606380004_800a00000182000b : Winning 24 0x2606380004 0x800a00000182000b :=
  nodePacked 43 4 false
    [(0x7770f7d9a801fff0, .force 22 28 (.fork 18 30 50)),
    (0x4000010440000, .force 48 15 (.force 32 35 (.force 41 45 (.fork 42 40 47)))),
    (0x1000040000000, .force 50 18 (.force 22 28 (.force 38 14 (.fork 42 46 62))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14606c10002_101500000814000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14606c10002_110500000814000d,
     True.intro⟩

public theorem win_2606700004_a08000182000b : Winning 24 0x2606700004 0xa08000182000b :=
  nodePacked 63 4 false
    [(0x7ff0f7d9a801fff0, .force 19 28 (.fork 18 30 50)),
    (0x4000050040000, .force 48 15 (.fork 53 5 58)),
    (0x80000, .force 35 32 (.fork 18 30 50)),
    (0x1000000000000, .force 50 18 (.force 42 62 (.fork 32 35 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2606700004_800a00000182000b : Winning 24 0x2606700004 0x800a00000182000b :=
  nodePacked 43 4 false
    [(0x7770f7d9a801fff0, .force 19 28 (.fork 18 30 50)),
    (0x4000040040000, .force 48 15 (.force 42 62 (.fork 32 35 47))),
    (0x10080000, .force 35 32 (.fork 18 30 50)),
    (0x1000000000000, .force 50 18 (.force 38 14 (.fork 42 46 62)))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14606e00002_101500000814000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14606e00002_110500000814000d,
     True.intro⟩

public theorem win_2646300400_1008210008028021 : Winning 24 0x2646300400 0x1008210008028021 :=
  nodePacked 39 1 false
    [(0xedb7de59b1097bde, .fork 22 18 23),
    (0xc40000, .force 42 58 (.fork 38 36 46))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626c00200_8021480001041048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626c00200_8401480001041048,
     True.intro⟩

public theorem win_2646300400_1048210000028021 : Winning 24 0x2646300400 0x1048210000028021 :=
  nodePacked 57 1 false
    [(0xedb7de59b1097bde, .fork 22 18 23),
    (0x8000c40000, .force 27 24 (.force 42 58 (.fork 32 35 47)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1c443600020_1048200008128401,
     True.intro⟩

public theorem win_2646300400_1208210000028021 : Winning 24 0x2646300400 0x1208210000028021 :=
  nodePacked 54 1 false
    [(0xedb7de59b1097bde, .fork 22 18 23),
    (0x8000c40000, .force 27 24 (.force 42 58 (.fork 32 35 47)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym137 (by decide +kernel) (by decide +kernel) win_56021a40040_8021481200001208,
     True.intro⟩

public theorem win_2800601889_1012400400c042 : Winning 24 0x2800601889 0x1012400400c042 :=
  nodePacked 50 2 false
    [(0x80000c1000900010, .force 51 19 (.force 34 17 (.force 48 49 (.fork 33 18 32)))),
    (0x7febe187fb0f2320, .force 23 20 (.fork 63 42 43))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000802684809_10c024014040006,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000802684809_10c024414040002,
     True.intro⟩

public theorem win_2800601889_14124004008042 : Winning 24 0x2800601889 0x14124004008042 :=
  nodePacked 14 2 false
    [(0x7febe187fb0f2724, .force 23 20 (.fork 63 42 43)),
    (0x81000900010, .force 19 51 (.force 25 28 (.force 29 17 (.fork 63 42 46)))),
    (0x8000040000000000, .force 5 53 (.force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800603228_20124002108042 : Winning 24 0x2800603228 0x20124002108042 :=
  nodePacked 48 0 false
    [(0xefd4cd1531804d95, .force 18 33 (.force 19 51 (.force 26 30 (.fork 16 17 31)))),
    (0x10000, .force 33 18 (.force 32 34 (.force 42 47 (.force 52 7 (.force 60 56 (.force 63 0 (.fork 62 2 61))))))),
    (0x100a00804c0a0000, .force 33 18 (.force 32 34 (.force 42 47 (.fork 0 16 63)))),
    (0x200080000000, .force 33 18 (.force 32 34 (.force 0 16 (.fork 42 47 63))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002800603228_20124002148042,
     moveForcesPacked 51 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_100e00240220b_a0210080190a4),
     True.intro⟩

public theorem win_2800603228_20124002808042 : Winning 24 0x2800603228 0x20124002808042 :=
  nodePacked 48 0 false
    [(0x8004c40500000005, .force 18 33 (.force 19 51 (.force 26 30 (.fork 16 17 31)))),
    (0x7fda2990fd104d90, .force 33 18 (.force 32 34 (.force 0 16 (.fork 42 47 63)))),
    (0x10000, .force 33 18 (.force 32 34 (.force 42 47 (.force 52 7 (.force 60 56 (.force 63 0 (.fork 62 2 61))))))),
    (0x2000e0000, .force 52 7 (.force 36 24 (.force 4 20 (.force 0 8 (.force 42 63 (.fork 32 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28022010e8_20124000428210 : Winning 24 0x28022010e8 0x20124000428210 :=
  nodePacked 43 0 false
    [(0x7f5f05177d1d6d07, .force 39 47 (.fork 23 55 63)),
    (0x8080000000800000, .force 47 39 (.force 32 42 (.force 51 19 (.force 49 13 (.force 48 50 (.fork 33 18 34)))))),
    (0xe08080000000, .force 63 23 (.force 42 0 (.force 59 8 (.fork 51 19 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802207009_2124004008a10 : Winning 24 0x2802207009 0x2124004008a10 :=
  nodePacked 56 1 false
    [(0x8000440220020002, .force 19 51 (.force 22 28 (.force 20 23 (.force 52 7 (.fork 60 40 48))))),
    (0x7efda995d9dd00e4, .force 29 17 (.fork 63 42 46))]
    [8, 10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2060014001889_10000200248a206,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2060014001889_10000200248a224,
     True.intro⟩

public theorem win_2802207009_102124004008210 : Winning 24 0x2802207009 0x102124004008210 :=
  nodePacked 11 1 false
    [(0xfef5ed93d9d505e6, .force 17 29 (.fork 51 19 34)),
    (0x80004200a0000, .force 42 63 (.force 47 32 (.force 59 8 (.fork 43 27 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e48004_808800000418008a : Winning 24 0x2802e48004 0x808800000418008a :=
  nodePacked 59 0 false
    [(0x3777fbd7f9037e71, .fork 42 8 62),
    (0x4000040000000100, .force 5 53 (.force 10 0 (.force 14 6 (.fork 13 12 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e48004_880800000418008a : Winning 24 0x2802e48004 0x880800000418008a :=
  nodePacked 55 0 false
    [(0x7737bd0f9037f71, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x7004840700000000, .force 53 5 (.force 54 52 (.fork 38 4 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_280421900a_8021124080004001 : Winning 24 0x280421900a 0x8021124080004001 :=
  nodePacked 58 2 false
    [(0x7b9ee9977b9e2004, .force 11 7 (.force 9 6 (.fork 10 8 42))),
    (0x40040000400ff0, .force 19 51 (.force 17 18 (.force 49 33 (.fork 25 13 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2804219018_8021124080000801 : Winning 24 0x2804219018 0x8021124080000801 :=
  nodePacked 58 1 false
    [(0x7bdea0937bde01a2, .force 14 13 (.force 10 42 (.fork 6 2 9))),
    (0x4d0400000644, .force 13 14 (.force 51 19 (.force 27 39 (.fork 25 24 49)))),
    (0x6000, .force 42 10 (.force 47 32 (.force 51 19 (.fork 39 27 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280440901c_81124000200842 : Winning 24 0x280440901c 0x81124000200842 :=
  nodePacked 61 0 false
    [(0x4400040000000521, .force 30 18 (.force 13 14 (.fork 45 29 60))),
    (0x9b7ee997fb9f6280, .force 42 62 (.force 0 8 (.fork 10 5 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2804649040_d004042080088 : Winning 24 0x2804649040 0xd004042080088 :=
  nodePacked 49 0 false
    [(0x840180010401, .force 5 53 (.force 13 14 (.force 1 9 (.force 41 61 (.fork 33 17 45))))),
    (0x7fd07b9639926b16, .force 31 16 (.force 5 53 (.force 63 47 (.fork 0 10 42)))),
    (0x8020000000000020, .force 14 13 (.force 2 10 (.force 42 62 (.force 32 47 (.force 33 34 (.force 41 45 (.fork 1 17 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280600910a_2001124000204210 : Winning 24 0x280600910a 0x2001124000204210 :=
  nodePacked 55 0 false
    [(0xdf76ed17f0d72ce5, .force 27 24 (.fork 51 19 39)),
    (0x8008009080000, .force 42 59 (.force 0 2 (.fork 10 5 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806481012_7080124010200000 : Winning 24 0x2806481012 0x7080124010200000 :=
  nodePacked 63 0 false
    [(0xf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 0 8 (.fork 3 2 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806481012_b080124010200000 : Winning 24 0x2806481012 0xb080124010200000 :=
  nodePacked 62 0 false
    [(0x109, .force 42 2 (.force 24 27 (.fork 48 15 36))),
    (0x800000000000004, .force 51 3 (.force 27 24 (.fork 15 39 48))),
    (0x777ed97e997eee0, .force 0 8 (.fork 3 2 51))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2140012604808_110d024804080000,
     True.intro⟩

public theorem win_2807281001_1001124018010008 : Winning 24 0x2807281001 0x1001124018010008 :=
  nodePacked 22 1 false
    [(0x66eee995e092eee6, .force 8 4 (.fork 42 59 63)),
    (0x200000110, .force 18 30 (.force 29 17 (.fork 63 42 46))),
    (0x8900040000000000, .force 52 7 (.force 4 8 (.fork 20 23 36)))]
    [18, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807681001_1001124018050008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807681001_1011124018010008,
     True.intro⟩

public theorem win_2807281001_1011124018010000 : Winning 24 0x2807281001 0x1011124018010000 :=
  nodePacked 56 1 false
    [(0xeeeeec97e096eee6, .fork 8 4 40),
    (0x10000400110, .force 3 51 (.force 29 17 (.fork 63 42 46)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1022a00606001_e20400408100a,
     True.intro⟩

public theorem win_2807281001_1101124018010000 : Winning 24 0x2807281001 0x1101124018010000 :=
  nodePacked 52 1 false
    [(0xeeeeed87e006ee6e, .force 22 7 (.force 4 8 (.fork 20 23 36))),
    (0x1000d00190, .force 3 51 (.force 29 17 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a601840_1000124050008088 : Winning 24 0x280a601840 0x1000124050008088 :=
  nodePacked 45 0 false
    [(0xcffdcd97859d4737, .force 29 17 (.fork 13 49 61)),
    (0x2002000000022000, .force 23 20 (.force 31 19 (.fork 26 16 24)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26400381204_100011101240000b,
     True.intro⟩

public theorem win_280a601840_1000324010008088 : Winning 24 0x280a601840 0x1000324010008088 :=
  nodePacked 30 0 false
    [(0xefff0d97a09b6737, .fork 26 18 24),
    (0x5040000, .force 29 17 (.force 59 43 (.force 42 8 (.fork 63 0 46))))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284a601840_1000724010008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_284a601840_1000b24010008088,
     True.intro⟩

public theorem win_280a608012_80000040822e8 : Winning 24 0x280a608012 0x80000040822e8 :=
  nodePacked 12 0 false
    [(0xdff0ddd5d1954d05, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x2007220220020000, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a608012_80000040830e8 : Winning 24 0x280a608012 0x80000040830e8 :=
  nodePacked 9 0 false
    [(0xddf7fdd7f1974d05, .fork 41 57 61),
    (0x2200020000000000, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a641800_820002408a088 : Winning 24 0x280a641800 0x820002408a088 :=
  nodePacked 61 0 false
    [(0x3, .force 59 43 (.force 42 8 (.force 2 62 (.force 32 47 (.fork 34 33 50))))),
    (0xcdd0ddd791934104, .force 53 5 (.force 57 49 (.fork 41 1 9))),
    (0x227020000000670, .force 59 43 (.force 42 8 (.force 62 2 (.fork 63 0 60))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1062822004030_70022b101,
     transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1062822004030_800070020b101,
     True.intro⟩

public theorem win_280a641800_80800002408a088 : Winning 24 0x280a641800 0x80800002408a088 :=
  nodePacked 38 0 false
    [(0x1740020000000731, .force 39 36 (.force 47 43 (.force 42 32 (.force 2 62 (.fork 34 46 50))))),
    (0x4037c997d1934046, .force 41 44 (.force 9 57 (.force 8 10 (.fork 4 0 55)))),
    (0x40000000000, .force 41 44 (.force 6 54 (.force 33 45 (.force 61 1 (.force 34 32 (.force 2 50 (.force 10 14 (.fork 9 8 57)))))))),
    (0x100000000000, .force 23 20 (.force 36 39 (.force 48 24 (.force 53 5 (.force 4 55 (.force 63 58 (.fork 0 8 42))))))),
    (0x8000000000000000, .force 55 4 (.force 6 54 (.force 36 39 (.force 44 41 (.force 32 40 (.force 34 33 (.fork 42 46 47)))))))]
    [45, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6105628100_101400042015011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6105628100_111000042015011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6105628100_4101000042015011,
     True.intro⟩

public theorem win_280a641800_200800002408a088 : Winning 24 0x280a641800 0x200800002408a088 :=
  nodePacked 45 0 false
    [(0x57f751d0d1134677, .force 59 43 (.force 42 8 (.force 33 41 (.fork 32 34 47)))),
    (0x60200000100, .force 20 23 (.force 43 59 (.force 39 47 (.force 36 38 (.force 52 4 (.force 48 24 (.force 60 56 (.force 40 0 (.fork 44 28 32))))))))),
    (0x8800880500800000, .force 41 33 (.force 9 57 (.force 8 10 (.force 38 44 (.fork 4 0 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281220804a_1048124000403000 : Winning 24 0x281220804a 0x1048124000403000 :=
  nodePacked 57 0 false
    [(0xed07ed97ed9f4705, .force 5 53 (.fork 7 4 11)),
    (0xb00000000008b0, .force 29 17 (.force 31 30 (.fork 26 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812208248_1048124000403000 : Winning 24 0x2812208248 0x1048124000403000 :=
  nodePacked 57 0 false
    [(0xed07ed97ed9f4507, .force 5 53 (.fork 7 4 11)),
    (0xb00000000008b0, .force 29 17 (.force 31 30 (.fork 26 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2812e48000_80080000e0181008 : Winning 24 0x2812e48000 0x80080000e0181008 :=
  nodePacked 46 0 false
    [(0x7747bf070d036d07, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x10009000000090, .force 5 53 (.force 0 10 (.force 48 26 (.force 32 16 (.force 34 33 (.fork 42 38 47)))))),
    (0x4000000000, .force 5 53 (.force 0 10 (.force 48 26 (.force 32 16 (.force 34 33 (.force 42 47 (.fork 2 50 62))))))),
    (0x20000000000000, .force 7 52 (.force 13 49 (.force 55 39 (.force 4 38 (.force 5 6 (.force 9 1 (.force 0 10 (.force 48 26 (.force 32 16 (.force 33 34 (.fork 41 45 57)))))))))))]
    [5, 6, 9, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28186320008_9000028898201,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28186320008_9000028898021,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28186320008_9000028898401,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28186320008_b000028898001,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_28186320008_d000028898001,
     True.intro⟩

public theorem win_2812e48000_80084000e0180008 : Winning 24 0x2812e48000 0x80084000e0180008 :=
  nodePacked 12 0 false
    [(0x3775bfd70d030ff7, .fork 13 14 49),
    (0x2000000002000, .force 48 26 (.force 52 7 (.fork 60 44 56))),
    (0x4000000000000000, .force 14 13 (.force 48 26 (.force 52 7 (.fork 60 44 56))))]
    [14, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e49000_80084000e0184008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e49000_80884000e0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e49000_88084000e0180008,
     True.intro⟩

public theorem win_2812e48000_80880000e0180008 : Winning 24 0x2812e48000 0x80880000e0180008 :=
  nodePacked 59 0 false
    [(0x37733bd00d036ef3, .force 42 8 (.force 32 47 (.force 34 33 (.fork 2 50 62)))),
    (0x4004840700000104, .force 52 7 (.force 48 26 (.force 60 56 (.force 13 49 (.fork 12 14 44)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100281a620004_100800002119000b,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100281a620004_801002119000b,
     True.intro⟩

public theorem win_2812e48000_88080000e0180008 : Winning 24 0x2812e48000 0x88080000e0180008 :=
  nodePacked 55 0 false
    [(0x7767bf570d036f77, .fork 7 39 52),
    (0x10008000000080, .force 13 49 (.force 12 14 (.force 44 60 (.fork 38 4 41))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100281a620002_100800002119000d,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100281a620002_801002119000d,
     True.intro⟩

public theorem win_2816401050_10124000288202 : Winning 24 0x2816401050 0x10124000288202 :=
  nodePacked 61 0 false
    [(0xdfedcd9509904dad, .force 13 49 (.force 30 18 (.fork 29 31 45))),
    (0x22002e0072000, .force 5 7 (.force 8 0 (.force 42 59 (.force 2 62 (.fork 10 14 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2816401050_2010124000288200 : Winning 24 0x2816401050 0x2010124000288200 :=
  nodePacked 1 0 false
    [(0xdc00040000004525, .force 24 27 (.force 48 36 (.force 49 13 (.force 33 17 (.fork 18 3 30))))),
    (0x3efe997e9972888, .force 8 0 (.force 42 59 (.force 2 62 (.fork 10 14 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842605800_1112124014000000 : Winning 24 0x2842605800 0x1112124014000000 :=
  nodePacked 48 0 false
    [(0x2eecad95899da7fd, .force 29 17 (.fork 46 62 63)),
    (0xc000400220020002, .force 5 53 (.force 15 13 (.force 0 10 (.force 4 8 (.fork 7 3 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842605800_1114124014000000 : Winning 24 0x2842605800 0x1114124014000000 :=
  nodePacked 48 0 false
    [(0xeee8ed97a99f07ff, .fork 13 15 49),
    (0x200000000a000, .force 29 17 (.fork 46 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2851809008_10008e490080 : Winning 24 0x2851809008 0x10008e490080 :=
  nodePacked 21 0 false
    [(0x84200c0000000421, .force 45 60 (.force 48 36 (.fork 33 18 41))),
    (0x7bdfe3d720106b56, .force 5 53 (.force 0 10 (.fork 63 42 43)))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2851a09008_10008e4b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2851a09008_10008e4d0080,
     True.intro⟩

public theorem win_288a401028_808888800000a040 : Winning 24 0x288a401028 0x808888800000a040 :=
  nodePacked 59 0 false
    [(0x7777775765374f17, .fork 19 23 28),
    (0x10000080, .force 23 19 (.fork 21 20 53)),
    (0x880000, .force 7 52 (.force 26 24 (.fork 21 16 53)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
