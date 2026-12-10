module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10141012820a5_40b2042012510000 : Winning 21 0x10141012820a5 0x40b2042012510000 :=
  nodePacked 54 1 false
    [(0x950cea8eec86ce5a, .fork 36 12 44),
    (0x800100000001000, .force 8 56 (.fork 1 3 9)),
    (0x1000000000, .force 4 6 (.fork 8 12 56))]
    [8, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20110442a1185_40100421b2502010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20110442a1185_40102420b2502010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20110442a1185_60100420b2502010,
     True.intro⟩

public theorem win_10141012820a5_40d2042012510000 : Winning 21 0x10141012820a5 0x40d2042012510000 :=
  nodePacked 53 1 false
    [(0xb308ea8eec86ce5a, .fork 36 12 44),
    (0x101000001000, .force 4 6 (.fork 1 3 9)),
    (0x4000000000000, .force 58 63 (.fork 36 12 44)),
    (0x800000000000000, .force 8 56 (.fork 12 4 36))]
    [8, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20110242a1185_40100421d2502010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20110242a1185_40104420d2502010,
     True.intro⟩

public theorem win_1015002604382_111000000010147d : Winning 21 0x1015002604382 0x111000000010147d :=
  nodePacked 15 11 false
    [(0xeceeeca6fd8f2800, .force 44 32 (.fork 41 35 57)),
    (0x120100000000, .force 28 19 (.fork 37 26 39)),
    (0x800000000, .force 44 32 (.fork 41 57 61)),
    (0x200000000000000, .force 44 32 (.fork 41 35 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1015113200085_5010142000511018 : Winning 21 0x1015113200085 0x5010142000511018 :=
  nodePacked 41 1 false
    [(0xeeee88ee08ee422, .force 26 27 (.fork 56 8 11)),
    (0x10000000c000940, .force 9 57 (.force 17 29 (.force 51 34 (.force 49 50 (.fork 1 33 61))))),
    (0x8000000000000000, .force 61 1 (.force 26 27 (.fork 56 8 11)))]
    [9, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10247006c2101_80a04280203104a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10247006c2101_88a04280203100a,
     True.intro⟩

public theorem win_1015113200085_7010142000511010 : Winning 21 0x1015113200085 0x7010142000511010 :=
  nodePacked 63 1 false
    [(0x2, .force 17 29 (.force 26 27 (.force 51 34 (.fork 50 14 49)))),
    (0xeeee88ee08e6660, .force 26 27 (.force 56 8 (.force 3 1 (.fork 11 15 41)))),
    (0x10002000c008900, .force 3 1 (.force 17 29 (.force 34 51 (.fork 33 18 35))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_90120d44a1400_1020040023358021,
     True.intro⟩

public theorem win_1015113200085_d010142000511010 : Winning 21 0x1015113200085 0xd010142000511010 :=
  nodePacked 61 1 false
    [(0x2, .force 26 27 (.force 50 14 (.force 51 49 (.fork 17 29 34)))),
    (0xe0008, .force 41 1 (.force 56 8 (.fork 26 11 27))),
    (0xfeee88ecc80ef60, .force 29 17 (.fork 1 3 41)),
    (0x20000000000, .force 3 1 (.force 33 18 (.force 34 35 (.fork 17 29 51))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_20201806017c1_800084200280a83a,
     True.intro⟩

public theorem win_1016004202709_200e010a00d802 : Winning 21 0x1016004202709 0x200e010a00d802 :=
  nodePacked 59 2 false
    [(0x66d6701e604600f4, .force 16 31 (.force 24 56 (.fork 20 28 60))),
    (0x8000800080990000, .force 56 24 (.force 52 60 (.force 22 7 (.fork 18 30 33)))),
    (0x1108000011000000, .force 39 36 (.force 55 4 (.force 23 7 (.force 18 33 (.fork 22 20 30)))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20260148e8009_d201003710082,
     True.intro⟩

public theorem win_1016004202709_8200e010200d802 : Winning 21 0x1016004202709 0x8200e010200d802 :=
  nodePacked 27 2 false
    [(0xe6cef09ef0cf00f4, .force 56 24 (.fork 60 20 52)),
    (0x1110000001100000, .force 31 16 (.force 23 19 (.force 39 36 (.fork 55 4 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1016008202709_9000e010200d802 : Winning 21 0x1016008202709 0x9000e010200d802 :=
  nodePacked 26 2 false
    [(0xe06e4006a1cf00e4, .force 36 39 (.force 20 60 (.fork 4 52 55))),
    (0x90909010000010, .force 18 33 (.force 22 30 (.fork 20 23 60))),
    (0x1000200840100000, .force 31 16 (.force 23 19 (.force 39 36 (.fork 55 4 7))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101600c202709_b000e010200d802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101600c202709_d000e010200d802,
     True.intro⟩

public theorem win_1017000604382_101010800010145d : Winning 21 0x1017000604382 0x101010800010145d :=
  nodePacked 28 5 false
    [(0x20000000002020, .force 15 26 (.force 41 61 (.fork 25 19 57))),
    (0xefceee0fef8f8800, .fork 5 13 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010600382_101010800010145d : Winning 21 0x1017010600382 0x101010800010145d :=
  nodePacked 14 5 false
    [(0x20000000002020, .force 15 26 (.force 41 61 (.fork 25 19 57))),
    (0xefceee0fef8f8800, .fork 5 13 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_101a80220488c_48880e000840b000 : Winning 21 0x101a80220488c 0x48880e000840b000 :=
  nodePacked 63 0 false
    [(0x3356f057f59f0753, .fork 53 5 58),
    (0x420000000000020, .force 38 36 (.force 18 33 (.fork 50 26 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10208a6804940_8100c88009009208 : Winning 21 0x10208a6804940 0x8100c88009009208 :=
  nodePacked 51 0 false
    [(0x7ef60577505c24b7, .fork 21 16 17),
    (0x200000230000, .force 44 38 (.force 10 2 (.fork 42 58 59)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90208a6804940_8100d88009009208,
     True.intro⟩

public theorem win_10208a6804940_8100d88001009208 : Winning 21 0x10208a6804940 0x8100d88001009208 :=
  nodePacked 45 0 false
    [(0x6efe0577405424b7, .force 27 19 (.fork 21 16 17)),
    (0x10000000002b0000, .force 28 30 (.force 10 2 (.fork 42 58 59)))]
    [27, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_110c0a4c04a04_8004e80840049048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_110c0a4c04a04_8004e808000c9048,
     True.intro⟩

public theorem win_10228a0a010e0_802088c00840a018 : Winning 21 0x10228a0a010e0 0x802088c00840a018 :=
  nodePacked 51 0 false
    [(0x77c27507020a0707, .force 16 26 (.force 24 36 (.fork 28 20 30))),
    (0x14001015154000, .force 33 45 (.force 34 32 (.fork 17 0 25))),
    (0x40000000, .force 1 61 (.force 49 50 (.fork 17 25 33)))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_10450028820ab_b0002000729214,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_10450028820ab_d0002000729214,
     True.intro⟩

public theorem win_1024004c4c818_11841022400010c4 : Winning 21 0x1024004c4c818 0x11841022400010c4 :=
  nodePacked 28 0 false
    [(0xee70ed1521330723, .force 19 25 (.force 27 31 (.fork 51 35 39))),
    (0xa00888a082000, .force 21 20 (.force 63 43 (.force 58 53 (.fork 42 0 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024224186021_6012002278006 : Winning 21 0x1024224186021 0x6012002278006 :=
  nodePacked 34 3 false
    [(0xfff8ec90d9c01fd8, .fork 35 32 44),
    (0x100900000000, .force 56 11 (.force 52 60 (.force 36 4 (.force 12 24 (.fork 46 42 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024224186021_6012402278002 : Winning 21 0x1024224186021 0x6012402278002 :=
  nodePacked 2 3 false
    [(0x1110001000000888, .force 45 61 (.force 44 35 (.force 46 47 (.force 62 30 (.force 6 10 (.fork 22 42 54)))))),
    (0xeee0ec80d9801750, .force 56 11 (.force 35 44 (.force 60 52 (.fork 3 22 51)))),
    (0x8100900400000, .force 56 11 (.force 6 10 (.force 52 60 (.fork 4 7 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024224186021_2006012002270006 : Winning 21 0x1024224186021 0x2006012002270006 :=
  nodePacked 34 3 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .fork 35 32 44)]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024624186021_2026012002270006,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024624186021_2206012002270006,
     True.intro⟩

public theorem win_1024224186021_2006012402270002 : Winning 21 0x1024224186021 0x2006012402270002 :=
  nodePacked 2 3 false
    [(0xddd8fc99d9c01b98, .fork 10 6 15),
    (0x8440, .force 35 44 (.force 3 51 (.force 56 11 (.fork 60 22 52))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024224186025_2026012402270002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024224186025_2206012402270002,
     True.intro⟩

public theorem win_1024224186021_2026012002270002 : Winning 21 0x1024224186021 0x2026012002270002 :=
  nodePacked 57 2 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .force 56 11 (.force 60 52 (.force 54 51 (.fork 22 3 6))))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_212403c140029_b82eb0402,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_212403c140029_e82eb0402,
     True.intro⟩

public theorem win_1024224186021_2206012002270002 : Winning 21 0x1024224186021 0x2206012002270002 :=
  nodePacked 53 2 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .force 56 11 (.force 60 52 (.force 35 44 (.fork 3 22 51))))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2124034940029_b8a6b0402,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2124034940029_e8a6b0402,
     True.intro⟩

public theorem win_10242244020e1_206200200222001e : Winning 21 0x10242244020e1 0x206200200222001e :=
  nodePacked 57 8 false
    [(0xdd08fd9dd99d0b00, .force 15 10 (.fork 14 12 50)),
    (0x400000000d400, .force 35 44 (.fork 32 16 34))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_20262458a1001_12001b2712002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_20262458a1001_20012001b2710002,
     True.intro⟩

public theorem win_10242244020e1_224200200222001e : Winning 21 0x10242244020e1 0x224200200222001e :=
  nodePacked 53 8 false
    [(0xcd94ed90d99cdf00, .force 35 44 (.fork 32 16 34)),
    (0x100d00010000, .force 15 10 (.fork 14 12 50))]
    [51, 60] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_20262258a1001_10012001d2710002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_20262258a1001_12001d2718002,
     True.intro⟩

public theorem win_1024488521009_1048100017250002 : Winning 21 0x1024488521009 0x1048100017250002 :=
  nodePacked 57 2 false
    [(0x6db6a1bb4000eff4, .force 23 19 (.force 63 43 (.fork 46 29 42))),
    (0x8000480020880000, .force 6 9 (.force 4 8 (.force 52 36 (.fork 7 5 37)))),
    (0x40000000000, .force 23 19 (.force 9 6 (.force 8 4 (.force 43 63 (.fork 11 10 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102448e180028_1008000051878401 : Winning 21 0x102448e180028 0x1008000051878401 :=
  nodePacked 45 1 false
    [(0xedb609b320607bd6, .force 44 35 (.fork 46 42 47)),
    (0x800000000, .force 11 56 (.force 59 43 (.fork 42 8 46))),
    (0x40c40000000000, .force 57 9 (.force 33 37 (.fork 35 32 44)))]
    [44, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_103c0d4421020_10080008291d8401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_103c0d4421020_10480000291d8401,
     True.intro⟩

public theorem win_102448e180028_1008080011878401 : Winning 21 0x102448e180028 0x1008080011878401 :=
  nodePacked 6 1 false
    [(0xedb6c5bb20606996, .fork 9 12 57),
    (0x200000000000200, .force 54 22 (.force 4 7 (.force 52 36 (.fork 55 21 53)))),
    (0x1000, .force 44 35 (.force 4 7 (.force 52 36 (.force 54 22 (.fork 55 21 53))))),
    (0x100000000000, .force 12 9 (.force 4 7 (.force 52 36 (.force 54 22 (.fork 55 21 53))))),
    (0x40000000000000, .force 57 9 (.force 4 7 (.force 36 52 (.force 42 46 (.force 44 35 (.force 32 40 (.fork 37 39 47)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102448e180068_1008080051878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102448e180068_1008280011878401,
     True.intro⟩

public theorem win_102448e180028_1008100011878401 : Winning 21 0x102448e180028 0x1008100011878401 :=
  nodePacked 12 1 false
    [(0xedb6cdbb20606996, .fork 9 6 57),
    (0x240, .force 11 56 (.force 59 43 (.fork 42 8 46))),
    (0x40000000000000, .force 57 9 (.force 11 56 (.force 59 43 (.fork 42 8 46))))]
    [30, 45, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102448e181028_1008100051878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102448e181028_1008300011878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102448e181028_1208100011878401,
     True.intro⟩

public theorem win_102448e180028_1008200011878401 : Winning 21 0x102448e180028 0x1008200011878401 :=
  nodePacked 30 1 false
    [(0xadb289b320603bd6, .force 44 35 (.force 14 50 (.fork 46 42 62))),
    (0x4004400000004000, .force 11 56 (.force 43 59 (.force 40 42 (.force 44 35 (.force 36 32 (.force 4 52 (.force 6 7 (.fork 9 12 57)))))))),
    (0x40000800000000, .force 57 9 (.force 14 50 (.fork 46 42 62)))]
    [42, 44, 57] (by decide +kernel)
    ⟨moveForcesPacked 44 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10348dc421020_10081480211d8401),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10244ce180028_1008300011878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10244ce180028_1208200011878401,
     True.intro⟩

public theorem win_102448e180028_1208000011878401 : Winning 21 0x102448e180028 0x1208000011878401 :=
  nodePacked 54 1 false
    [(0xe4b680b3206072d6, .force 44 35 (.force 42 46 (.force 43 40 (.fork 11 56 59)))),
    (0x9004d0800000900, .force 6 22 (.force 4 7 (.force 52 36 (.fork 55 21 53))))]
    [30, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2062221c08043_a021281000023228,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2062221c08043_e001281000023228,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2062221c08043_a401281000023228,
     True.intro⟩

public theorem win_1026008222548_a0080028090b3 : Winning 21 0x1026008222548 0xa0080028090b3 :=
  nodePacked 55 2 false
    [(0xff74dd1df5594a04, .fork 33 18 45),
    (0x200200040000, .fork 22 54 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008222548_8a0080020090b3 : Winning 21 0x1026008222548 0x8a0080020090b3 :=
  nodePacked 23 2 false
    [(0x7734fd1ff50d4a04, .fork 22 20 54),
    (0x100000, .fork 22 54 60),
    (0x800000000400000, .force 63 43 (.fork 33 18 45)),
    (0x40000000000000, .fork 22 20 60)]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008a22548_808a0080020090b3,
     True.intro⟩

public theorem win_102600a201429_2a048004418144 : Winning 21 0x102600a201429 0x2a048004418144 :=
  nodePacked 62 1 false
    [(0xbdd4d91db19a6892, .force 57 9 (.fork 33 18 45)),
    (0x200200200000200, .force 61 1 (.force 17 29 (.force 44 35 (.fork 60 28 63)))),
    (0x40000000, .force 18 33 (.force 44 35 (.force 60 28 (.fork 61 1 63))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_180e4026808009_800041a0006811a2,
     True.intro⟩

public theorem win_102600a201429_2a048004458140 : Winning 21 0x102600a201429 0x2a048004458140 :=
  nodePacked 30 1 false
    [(0x2000000000000002, .force 57 9 (.force 44 35 (.force 28 60 (.fork 29 17 31)))),
    (0x9dd4f91f91986a90, .force 17 29 (.fork 1 2 61)),
    (0x200000020000000, .force 61 1 (.force 44 35 (.force 36 24 (.force 40 32 (.fork 60 20 28))))),
    (0x4000000000000000, .force 2 1 (.force 44 35 (.force 28 60 (.fork 29 17 31))))]
    [2, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1026048601429_1030240007018304,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1026048601429_1030240007118204,
     True.intro⟩

public theorem win_1026290408098_10102010042d1840 : Winning 21 0x1026290408098 0x10102010042d1840 :=
  nodePacked 17 0 false
    [(0x6fea09806b906723, .force 35 44 (.force 32 34 (.fork 47 42 63))),
    (0x100000004, .force 63 47 (.force 23 43 (.force 39 55 (.force 49 1 (.fork 51 27 50))))),
    (0x4500c00000000, .force 1 49 (.force 2 0 (.force 42 62 (.fork 47 32 63)))),
    (0x8000840000000000, .force 1 49 (.force 0 2 (.force 34 51 (.fork 35 32 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10280a6804940_8100c80801089208 : Winning 21 0x10280a6804940 0x8100c80801089208 :=
  nodePacked 51 0 false
    [(0x7ef00537587724b7, .fork 50 38 49),
    (0x6004000000000, .fork 21 16 17)]
    [44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90280a6804940_8100d80801089208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_90280a6804940_8100e80801089208,
     True.intro⟩

public theorem win_10280a6804940_8100d80801009208 : Winning 21 0x10280a6804940 0x8100d80801009208 :=
  nodePacked 45 0 false
    [(0x7ef60577085424b7, .force 28 30 (.fork 21 16 17)),
    (0x8000040230000, .force 19 27 (.force 13 61 (.fork 37 33 49)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c0a4c04a04_8004d80810049048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c0a4c04a04_8004d808000c9048,
     True.intro⟩

public theorem win_10280a6804940_8100e80801009208 : Winning 21 0x10280a6804940 0x8100e80801009208 :=
  nodePacked 44 0 false
    [(0x7ef60577084424b7, .force 30 28 (.fork 21 16 17)),
    (0x8000010330000, .force 19 27 (.force 10 2 (.fork 42 58 59)))]
    [19, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11280a6804940_8100e80801089208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11280a6804940_8100e80841009208,
     True.intro⟩

public theorem win_102c4c1420009_104820000e258002 : Winning 21 0x102c4c1420009 0x104820000e258002 :=
  nodePacked 57 2 false
    [(0xedb6dd0b30986ff4, .fork 36 12 37),
    (0x3000001000, .force 42 46 (.force 43 40 (.fork 35 44 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404cc581020_1008008010878481 : Winning 21 0x10404cc581020 0x1008008010878481 :=
  nodePacked 55 1 false
    [(0xed36fb6b20206356, .fork 24 25 36),
    (0x1003000000, .force 62 2 (.fork 46 14 38))]
    [3, 11, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111149181_100530026b2010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111149181_100530224b2010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111149181_100530024b2014,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111149181_40100530024b2010,
     True.intro⟩

public theorem win_10404cc581020_1048008010878401 : Winning 21 0x10404cc581020 0x1048008010878401 :=
  nodePacked 57 1 false
    [(0xed36fb6b20206b5e, .fork 24 25 36),
    (0x1003000000, .force 62 2 (.fork 46 14 38))]
    [7, 55] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_380401020078d_8000c2102482862,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_380401020078d_80004210a482862,
     True.intro⟩

public theorem win_10404cc581020_1088008010878401 : Winning 21 0x10404cc581020 0x1088008010878401 :=
  nodePacked 7 1 false
    [(0x6536fb6b20206b5e, .fork 24 25 36),
    (0x1003000000, .force 6 4 (.fork 38 46 54))]
    [54, 57, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc5810a0_10c8008010878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc5810a0_1288008010878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc5810a0_1888008010878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10404cc5810a0_9088008010878401,
     True.intro⟩

public theorem win_10404cc581020_1208008010878401 : Winning 21 0x10404cc581020 0x1208008010878401 :=
  nodePacked 54 1 false
    [(0xed36bb3b23206b1e, .fork 38 6 46),
    (0x404000000040, .fork 24 25 36)]
    [7, 55] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111109185_40100530024b2010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111109185_40100530024d2010,
     True.intro⟩

public theorem win_104069e080028_8000001d78403 : Winning 21 0x104069e080028 0x8000001d78403 :=
  nodePacked 21 2 false
    [(0xefd67ad060007bd4, .force 32 35 (.fork 37 47 53)),
    (0x800900000000, .force 29 30 (.force 37 53 (.force 45 41 (.fork 13 49 61)))),
    (0x20002000000000, .force 38 46 (.force 59 8 (.force 11 43 (.force 35 32 (.fork 41 44 56)))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104069e280028_8010001d78403,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104069e280028_1008000001d78403,
     True.intro⟩

public theorem win_10418b2614000_41241448a1800 : Winning 21 0x10418b2614000 0x41241448a1800 :=
  nodePacked 56 0 false
    [(0xf6fae8a60804a6ff, .force 24 20 (.fork 8 40 59)),
    (0x800010001100100, .force 60 52 (.force 62 2 (.fork 63 0 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10418b2614000_1041241448a1000 : Winning 21 0x10418b2614000 0x1041241448a1000 :=
  nodePacked 11 0 false
    [(0xb0fae9a60914a0b3, .force 8 59 (.force 10 9 (.fork 2 6 62))),
    (0x460000000000064c, .force 59 8 (.force 43 27 (.force 47 39 (.fork 63 0 15)))),
    (0x800000000000100, .force 2 62 (.force 0 63 (.force 3 1 (.force 10 6 (.fork 15 5 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042006804079_40000400171b084 : Winning 21 0x1042006804079 0x40000400171b084 :=
  nodePacked 28 1 false
    [(0x4bfad09988000f02, .force 33 18 (.force 41 45 (.fork 43 40 63))),
    (0x30042006400e0000, .force 43 63 (.force 59 8 (.force 11 27 (.fork 41 40 56)))),
    (0x20020000000, .force 33 18 (.force 59 8 (.force 63 43 (.force 51 55 (.force 32 47 (.fork 35 19 34)))))),
    (0x90000000000, .force 32 47 (.force 33 18 (.force 41 45 (.force 56 11 (.force 57 9 (.force 60 52 (.force 51 54 (.fork 34 17 35)))))))),
    (0x8000000000000000, .force 33 18 (.force 41 45 (.force 9 57 (.force 43 40 (.force 47 32 (.force 35 39 (.force 19 51 (.force 27 31 (.fork 11 56 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10421844a1005_4008801022258408 : Winning 21 0x10421844a1005 0x4008801022258408 :=
  nodePacked 41 1 false
    [(0xb6f670ce51106372, .force 27 23 (.force 43 40 (.fork 11 56 59))),
    (0x80, .force 11 56 (.force 27 23 (.fork 43 40 59))),
    (0x100000000000800, .force 7 52 (.force 33 45 (.force 35 34 (.force 44 38 (.force 60 28 (.fork 40 20 43)))))),
    (0x800090000800000, .force 33 45 (.force 35 34 (.force 44 38 (.force 60 28 (.fork 52 7 56)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1046196100109_1800800241e19400,
     True.intro⟩

public theorem win_10440c2821029_80018047d0410 : Winning 21 0x10440c2821029 0x80018047d0410 :=
  nodePacked 52 1 false
    [(0xeee6eba70900ebc6, .force 28 29 (.fork 60 44 56)),
    (0x1100100020000000, .force 9 6 (.fork 1 2 13))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8501029_10001002172b0402,
     True.intro⟩

public theorem win_10440c3821021_80010147d0410 : Winning 21 0x10440c3821021 0x80010147d0410 :=
  nodePacked 52 1 false
    [(0xe4a6f8a72800eac6, .force 56 60 (.fork 8 40 59)),
    (0x1b40030000000100, .force 46 34 (.force 14 62 (.force 15 13 (.fork 63 29 47))))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8540029_10000002172b1402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8540029_10001002172b0402,
     True.intro⟩

public theorem win_10448c2121021_8080004ed0418 : Winning 21 0x10448c2121021 0x8080004ed0418 :=
  nodePacked 63 1 false
    [(0x7ff6a1b70900ebc6, .force 41 44 (.fork 29 28 46)),
    (0x520030000000, .force 60 40 (.fork 15 45 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_10448c2121021_8008000004ed0418 : Winning 21 0x10448c2121021 0x8008000004ed0418 :=
  nodePacked 43 1 false
    [(0x7776e0b73900ebc6, .fork 41 40 44),
    (0x80110000000000, .force 59 8 (.force 39 47 (.fork 36 24 37))),
    (0x20000000000, .force 60 40 (.fork 28 29 44))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c48c2121021_8808000004ed0418,
     True.intro⟩

public theorem win_10448c2821021_80010047d0418 : Winning 21 0x10448c2821021 0x80010047d0418 :=
  nodePacked 52 1 false
    [(0xefe6e9a70900ebc6, .force 28 29 (.fork 44 41 60)),
    (0x100020000000, .force 46 34 (.force 14 62 (.force 13 15 (.force 1 9 (.fork 49 33 37))))),
    (0x1000000000000000, .force 41 44 (.force 46 34 (.fork 29 28 63)))]
    [28, 41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_31600a8500029_10000002172b1402,
     moveForcesPacked 60 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_b1600a8500029_1004004217231402),
     True.intro⟩

public theorem win_10448c2821021_80200047d0418 : Winning 21 0x10448c2821021 0x80200047d0418 :=
  nodePacked 60 1 false
    [(0xcee6e9a70900e3c4, .fork 28 29 44),
    (0x800, .force 56 52 (.force 36 24 (.fork 28 29 44))),
    (0x100020000000, .force 46 34 (.force 14 62 (.fork 15 13 45))),
    (0x10000000000000, .force 36 24 (.fork 28 29 44))]
    [1, 28, 36, 56, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91600a8500029_1000004017231412,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_b1600a8540029_10040042172b1402)),
     moveForcesPacked 52 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_b1600a8500029_1004004217231402),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91600a8500029_1004004017231402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_91600a8500029_1080004017231402,
     True.intro⟩

public theorem win_1044e24081208_1008420102270042 : Winning 21 0x1044e24081208 0x1008420102270042 :=
  nodePacked 61 0 false
    [(0xcdb299b0d9d00db5, .force 14 50 (.fork 13 15 45)),
    (0x4200000006000, .force 36 24 (.fork 37 15 39)),
    (0x8000, .force 58 10 (.force 63 53 (.force 43 23 (.force 36 24 (.fork 39 37 47)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_112d1a4004009_8006c92802019000,
     transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_112d1a4004009_8004c9280201b000,
     True.intro⟩

public theorem win_1044e24081208_1048420102270040 : Winning 21 0x1044e24081208 0x1048420102270040 :=
  nodePacked 57 0 false
    [(0x89b2b990d9d00db5, .force 14 50 (.fork 15 13 37)),
    (0x4404000000006000, .force 36 24 (.fork 37 15 39)),
    (0x8000, .force 58 10 (.force 36 24 (.force 63 53 (.force 43 23 (.fork 39 37 47))))),
    (0x2000000000, .force 10 58 (.force 11 8 (.force 15 7 (.fork 14 13 50))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_112d184006009_8006c92802019000,
     transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_112d184006009_8006892822019000,
     True.intro⟩

public theorem win_1044e24081208_1208420102270040 : Winning 21 0x1044e24081208 0x1208420102270040 :=
  nodePacked 54 0 false
    [(0x89b2b9b0d9d0a9b1, .force 58 10 (.fork 50 14 62)),
    (0x4404000000004404, .force 36 24 (.fork 37 15 39))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_312d184004009_8004c9280201b000,
     transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_312d184004009_800489282201b000,
     True.intro⟩

public theorem win_1044e24081208_3008420102270040 : Winning 21 0x1044e24081208 0x3008420102270040 :=
  nodePacked 1 0 false
    [(0xdb2b9b0d9d00d95, .force 14 50 (.fork 13 5 15)),
    (0x400000000e020, .force 10 58 (.force 0 2 (.fork 8 4 11)))]
    [54, 57, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044e2408120a_3048420102270040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044e2408120a_3208420102270040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044e2408120a_7008420102270040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044e2408120a_b008420102270040,
     True.intro⟩

public theorem win_10450928010a1_18002045710410 : Winning 21 0x10450928010a1 0x18002045710410 :=
  nodePacked 18 1 false
    [(0x400440060000400e, .force 19 27 (.force 44 60 (.force 41 35 (.fork 40 32 43)))),
    (0xbfe2bb89280aab40, .force 34 46 (.force 2 50 (.fork 3 1 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045092841021_8400045714410 : Winning 21 0x1045092841021 0x8400045714410 :=
  nodePacked 62 1 false
    [(0xff6a3ad280aab82, .force 3 33 (.force 63 43 (.fork 60 44 61))),
    (0xa000000200000008, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0x1000180000000000, .force 3 33 (.force 37 39 (.force 13 49 (.fork 1 2 9))))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_18126400059402_1001b020040ed,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_18126400059402_1001b020040dd,
     True.intro⟩

public theorem win_1045092841021_18002045710410 : Winning 21 0x1045092841021 0x18002045710410 :=
  nodePacked 7 1 false
    [(0x400440060000400e, .force 19 27 (.force 44 60 (.force 41 35 (.fork 40 32 43)))),
    (0xbfe2bb89280aab40, .force 34 46 (.force 2 50 (.fork 3 1 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045092841021_4008400045710410 : Winning 21 0x1045092841021 0x4008400045710410 :=
  nodePacked 14 1 false
    [(0xbff4bb0f200a0bce, .force 37 39 (.fork 13 15 49)),
    (0x200a00800a000, .force 3 33 (.force 9 6 (.force 41 57 (.fork 44 35 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045092841021_8808000045710410 : Winning 21 0x1045092841021 0x8808000045710410 :=
  nodePacked 55 1 false
    [(0x7776fb0f280aeb4e, .fork 39 7 37),
    (0xa000000080, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10450d2801021_80000257d0410 : Winning 21 0x10450d2801021 0x80000257d0410 :=
  nodePacked 17 1 false
    [(0xedb6e0a60800ebc6, .force 44 60 (.force 40 32 (.fork 41 35 43))),
    (0x12401b0100000000, .force 37 39 (.force 13 49 (.force 46 34 (.fork 14 15 62))))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10450d2821021_80000257d0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10450d2821021_80008257d0410,
     True.intro⟩

end TicTacToe.Qubic
