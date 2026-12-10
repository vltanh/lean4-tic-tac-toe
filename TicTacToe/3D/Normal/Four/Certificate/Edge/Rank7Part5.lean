module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20020180d_1022000008442 : Winning 26 0x20020180d 0x1022000008442 :=
  nodePacked 26 4 false
    [(0x84004400044110, .force 63 42 (.force 43 23 (.force 27 59 (.force 25 24 (.fork 29 17 46))))),
    (0x7f7ab999fbdb22a0, .force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 42 46 63))))),
    (0x8000440000000000, .force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201a09_222002002060 : Winning 26 0x200201a09 0x222002002060 :=
  nodePacked 49 1 false
    [(0x1001000044028086, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27))))),
    (0xcffcdddd99dd4510, .force 7 15 (.fork 1 2 17))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5000604418_8000000000b0a3,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5000604418_8000000000b2a1,
     True.intro⟩

public theorem win_200201a09_2222002000060 : Winning 26 0x200201a09 0x2222002000060 :=
  nodePacked 13 1 false
    [(0xfffdddddfddf0506, .fork 15 7 14),
    (0x10, .force 7 15 (.force 10 8 (.force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32)))))),
    (0xc080, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209148_2220000002b0 : Winning 26 0x200209148 0x2220000002b0 :=
  nodePacked 25 0 false
    [(0x8800440020020003, .force 13 14 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x77ef99dddd9d4c04, .force 29 17 (.force 42 59 (.fork 63 0 46)))]
    [13, 22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_2220000022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_2220004002b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_102220000002b0,
     True.intro⟩

public theorem win_200209188_222000000870 : Winning 26 0x200209188 0x222000000870 :=
  nodePacked 26 0 false
    [(0x8420d400800b0401, .force 48 18 (.force 24 36 (.force 25 27 (.force 38 51 (.fork 14 13 50))))),
    (0x7bde09dd7bd06206, .force 31 16 (.force 48 18 (.force 63 47 (.force 42 0 (.fork 58 10 53))))),
    (0x1000000040000, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209188_222000400830 : Winning 26 0x200209188 0x222000400830 :=
  nodePacked 26 0 false
    [(0x8420d40180010401, .force 48 18 (.force 24 36 (.force 25 27 (.force 38 51 (.fork 14 13 50))))),
    (0x7bde09dc7b9a6246, .force 31 16 (.force 63 47 (.force 42 0 (.force 58 10 (.fork 48 18 53))))),
    (0x1000000040000, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209188_226000000830 : Winning 26 0x200209188 0x226000000830 :=
  nodePacked 39 0 false
    [(0x7e774515f3576647, .force 23 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))),
    (0x8008800008080000, .force 23 55 (.force 20 22 (.force 48 18 (.force 24 36 (.force 56 40 (.force 60 52 (.fork 28 16 44))))))),
    (0x80080000800000, .force 14 13 (.force 27 51 (.force 48 18 (.force 24 36 (.force 25 26 (.force 56 40 (.force 42 59 (.force 63 0 (.fork 29 17 46)))))))))]
    [26, 35, 44, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400409811_4460020001c0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400409811_4461000001c0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400409811_c460000001c0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400409811_8004460000001c0,
     True.intro⟩

public theorem win_200209188_a22000000830 : Winning 26 0x200209188 0xa22000000830 :=
  nodePacked 42 0 false
    [(0x8000080020020001, .force 13 14 (.force 48 18 (.force 24 36 (.force 56 40 (.force 25 59 (.force 27 26 (.fork 51 38 39))))))),
    (0x76ff01ddd1dd6646, .force 25 59 (.force 29 17 (.fork 63 0 46))),
    (0x80000000a000000, .force 13 14 (.force 9 6 (.force 0 63 (.force 2 1 (.force 18 48 (.force 34 50 (.force 35 32 (.fork 51 17 19))))))))]
    [26, 44, 46, 56] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200480500b_40000712024,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200480500b_10712024,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200480500b_1712024,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200480500b_4000000000712024,
     True.intro⟩

public theorem win_200409405_1040004044028 : Winning 26 0x200409405 0x1040004044028 :=
  nodePacked 60 1 false
    [(0x6432f03df80b2a02, .force 4 8 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.fork 51 25 57)))))),
    (0x30001100010, .force 30 45 (.force 28 44 (.force 31 29 (.force 19 25 (.force 27 23 (.force 51 39 (.force 17 34 (.force 49 1 (.force 57 54 (.force 61 53 (.fork 63 47 62))))))))))),
    (0x8bc8088002a001c0, .force 44 28 (.force 40 20 (.force 32 36 (.force 35 34 (.force 45 30 (.fork 41 37 38))))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_10020026c4000_c004014020009,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_10020026c4000_c004414020008,
     True.intro⟩

public theorem win_200438048_b000d00000001 : Winning 26 0x200438048 0xb000d00000001 :=
  nodePacked 50 1 false
    [(0xffb0ffb0bbb03fb6, .force 18 19 (.force 26 30 (.fork 38 14 54))),
    (0x400040440c4000, .force 7 11 (.force 37 52 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200601089_80044400008014 : Winning 26 0x200601089 0x80044400008014 :=
  nodePacked 46 1 false
    [(0x7f7bb3b9df0b6f62, .force 63 29 (.fork 23 20 43)),
    (0x8004080020900000, .force 18 48 (.force 41 60 (.fork 37 45 52)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_6020049018_10400044404081,
     True.intro⟩

public theorem win_200601089_80444000008014 : Winning 26 0x200601089 0x80444000008014 :=
  nodePacked 34 1 false
    [(0xef7fb8b9ff0f6f62, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 48 18 (.fork 32 16 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_200601405_1040004048048 : Winning 26 0x200601405 0x1040004048048 :=
  nodePacked 37 1 false
    [(0x77eef3cdf90b6222, .force 4 8 (.force 20 23 (.fork 52 7 36))),
    (0x10001000900110, .force 41 45 (.force 1 61 (.force 17 49 (.force 51 34 (.fork 25 29 38))))),
    (0x8800080002000800, .force 7 52 (.force 23 20 (.force 55 39 (.fork 4 8 38))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2200601405_10400040480c8,
     True.intro⟩

public theorem win_20060404c_4044222000000400 : Winning 26 0x20060404c 0x4044222000000400 :=
  nodePacked 58 0 false
    [(0x80000c0000900003, .force 18 48 (.force 26 30 (.force 16 31 (.force 19 17 (.force 51 35 (.force 12 9 (.fork 25 28 38))))))),
    (0x3bbbd1ddff0fbbb0, .force 23 20 (.force 0 1 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200609108_10222000100030 : Winning 26 0x200609108 0x10222000100030 :=
  nodePacked 36 0 false
    [(0xfeeeddcdfa8b6647, .force 7 11 (.fork 48 18 24)),
    (0x101000005040880, .force 6 9 (.force 38 54 (.force 25 51 (.force 29 17 (.force 42 59 (.fork 46 34 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200609808_2220000000e1 : Winning 26 0x200609808 0x2220000000e1 :=
  nodePacked 4 1 false
    [(0xffeeddcdfe0b6706, .force 48 18 (.force 36 24 (.fork 20 23 52))),
    (0x1000000040000, .force 23 20 (.force 38 55 (.force 43 63 (.force 27 59 (.fork 51 25 39))))),
    (0x10001001900000, .force 14 13 (.force 18 48 (.force 26 30 (.fork 38 50 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a09081_8021002000040028 : Winning 26 0x200a09081 0x8021002000040028 :=
  nodePacked 58 1 false
    [(0x7b5eff1dff5b6e46, .force 4 8 (.fork 55 38 39)),
    (0x8000c000000110, .force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a09081_8401002000040028 : Winning 26 0x200a09081 0x8401002000040028 :=
  nodePacked 53 1 false
    [(0x7b5eff1dff5b6e46, .force 4 8 (.fork 55 38 39)),
    (0x8000c000000110, .force 20 22 (.force 13 14 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001229_222020002050 : Winning 26 0x202001229 0x222020002050 :=
  nodePacked 61 1 false
    [(0xdf37dd00dd95cd86, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x80000000a0000, .force 2 1 (.force 10 15 (.force 8 11 (.force 42 59 (.force 63 21 (.fork 62 22 60)))))),
    (0xc000d100600000, .force 1 2 (.force 17 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))),
    (0x400000000, .force 1 2 (.force 17 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))),
    (0x800000000, .force 1 2 (.force 17 49 (.force 18 48 (.force 19 16 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001229_2000222000002050 : Winning 26 0x202001229 0x2000222000002050 :=
  nodePacked 29 1 false
    [(0x5fff99ddddddcd86, .force 21 17 (.fork 63 42 46)),
    (0x220000, .force 1 2 (.force 10 15 (.force 8 11 (.force 38 51 (.force 42 59 (.fork 46 34 63)))))),
    (0x8000440000000000, .force 17 21 (.fork 1 2 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200801b_122000020304 : Winning 26 0x20200801b 0x122000020304 :=
  nodePacked 38 5 false
    [(0xeff2ed90edf060e0, .force 51 12 (.force 35 19 (.force 32 34 (.fork 48 16 18)))),
    (0x5000d000d0400, .force 11 7 (.force 51 12 (.force 27 39 (.force 55 21 (.fork 59 43 63))))),
    (0x1008000010001800, .force 10 5 (.force 21 55 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200801b_122800000304 : Winning 26 0x20200801b 0x122800000304 :=
  nodePacked 38 5 false
    [(0xfff5ed91fdfd60e0, .force 17 49 (.fork 51 12 34)),
    (0x2000000020400, .force 11 7 (.force 51 12 (.force 27 39 (.force 55 21 (.fork 59 43 63))))),
    (0x8000400001800, .force 10 5 (.force 21 55 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200801b_126000000304 : Winning 26 0x20200801b 0x126000000304 :=
  nodePacked 35 5 false
    [(0xfff5ed00fdfd70e0, .force 17 49 (.fork 34 32 51)),
    (0x500000400, .force 11 7 (.force 19 51 (.force 18 48 (.fork 17 16 49)))),
    (0xa000000020800, .force 10 5 (.force 48 18 (.fork 32 16 34)))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50400108d_84e000000c02,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50400108d_847000000c02,
     True.intro⟩

public theorem win_20200801b_2122000000304 : Winning 26 0x20200801b 0x2122000000304 :=
  nodePacked 38 5 false
    [(0xefe5ed90edb56460, .force 11 7 (.force 51 12 (.force 35 19 (.fork 34 17 32)))),
    (0x1008000010001880, .force 10 5 (.force 48 18 (.force 32 16 (.force 34 35 (.force 21 55 (.fork 42 46 63)))))),
    (0x10000d004a0000, .force 55 21 (.force 51 12 (.force 39 27 (.fork 7 11 23))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008819_22000400780 : Winning 26 0x202008819 0x22000400780 :=
  nodePacked 52 1 false
    [(0xeeeefccdb8ab7066, .force 48 18 (.force 60 56 (.fork 20 36 40))),
    (0x1101011045140000, .force 1 2 (.force 17 49 (.force 21 29 (.force 38 55 (.fork 51 12 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020090a1_222000200602 : Winning 26 0x2020090a1 0x222000200602 :=
  nodePacked 61 2 false
    [(0xdfffddddfddf600c, .fork 4 6 8),
    (0x10, .force 14 13 (.force 38 51 (.force 26 50 (.force 24 27 (.force 48 36 (.fork 3 11 18)))))),
    (0x840, .force 8 4 (.force 59 42 (.force 51 38 (.force 55 63 (.fork 39 23 27))))),
    (0x100, .force 11 3 (.force 14 13 (.force 51 38 (.force 17 34 (.force 39 27 (.force 55 23 (.force 63 59 (.force 46 29 (.fork 62 30 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020090a1_2000222000200600 : Winning 26 0x2020090a1 0x2000222000200600 :=
  nodePacked 1 2 false
    [(0x4154, .force 11 3 (.force 17 49 (.fork 51 34 38))),
    (0xdfffddddfddf0008, .force 13 14 (.fork 4 6 8)),
    (0x800, .force 8 4 (.force 17 49 (.fork 51 34 38)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2020090a3_2000222000202600,
     True.intro⟩

public theorem win_202009121_8222000000610 : Winning 26 0x202009121 0x8222000000610 :=
  nodePacked 21 1 false
    [(0x77f7d9ddfddf68ce, .fork 42 59 63),
    (0x8800040000000000, .force 17 29 (.force 1 49 (.force 3 2 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200b011_2020000224102 : Winning 26 0x20200b011 0x2020000224102 :=
  nodePacked 61 2 false
    [(0x8eec80a58ccc0eec, .force 45 29 (.force 60 30 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))),
    (0x1111011011110000, .force 29 45 (.force 5 10 (.force 63 46 (.force 51 38 (.force 55 59 (.force 39 27 (.fork 7 6 23))))))),
    (0x4000600060000000, .force 5 10 (.force 6 7 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))),
    (0x4800000000, .force 10 5 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))),
    (0x1c0000000000, .force 29 45 (.force 5 10 (.force 6 7 (.force 38 51 (.force 22 54 (.force 28 19 (.force 31 30 (.fork 63 46 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200b011_2002000000224102 : Winning 26 0x20200b011 0x2002000000224102 :=
  nodePacked 41 2 false
    [(0xddddfdfdfddd0004, .force 5 10 (.force 6 7 (.fork 9 3 57))),
    (0xee8, .force 37 45 (.force 26 48 (.force 51 38 (.fork 27 24 39)))),
    (0x20000000000000, .force 57 9 (.force 51 38 (.force 60 54 (.fork 45 30 37))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200022b808_2022020200004082,
     True.intro⟩

public theorem win_20200c00b_62000022204 : Winning 26 0x20200c00b 0x62000022204 :=
  nodePacked 22 4 false
    [(0xfff270d0edb01df0, .force 19 28 (.force 35 51 (.force 48 18 (.fork 32 16 34)))),
    (0xc10090000, .force 18 48 (.force 26 30 (.force 27 24 (.force 38 50 (.fork 51 12 39))))),
    (0x1000000040000, .force 19 28 (.force 51 35 (.force 27 39 (.force 38 12 (.fork 26 24 50))))),
    (0xc000000000000, .force 11 7 (.force 18 48 (.force 19 28 (.force 26 30 (.force 27 24 (.force 43 59 (.fork 23 31 63)))))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_62100022204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_72000022204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_e2000022204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_862000022204,
     True.intro⟩

public theorem win_20200c00b_62000042204 : Winning 26 0x20200c00b 0x62000042204 :=
  nodePacked 50 4 false
    [(0xbff17098f9b90df0, .force 17 49 (.force 51 34 (.fork 38 12 26))),
    (0x2000000021000, .force 11 7 (.force 26 38 (.force 27 24 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))))),
    (0x404000000, .force 11 7 (.force 49 17 (.force 51 48 (.force 27 39 (.force 43 59 (.force 19 35 (.fork 23 31 63))))))),
    (0x4000000000, .force 49 17 (.force 51 48 (.force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))),
    (0x8000000000000, .force 26 38 (.force 27 24 (.force 17 49 (.force 21 29 (.force 31 16 (.force 23 19 (.fork 63 43 47)))))))]
    [22, 32, 40, 43, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5001e88000_1008008010100089,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5001e88000_8008010120089,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5001e88000_800801010008b,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5001e88000_800801010008d,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5001e88000_8008410100089,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_5001e88000_8018010100089,
     True.intro⟩

public theorem win_20200c00b_62000402204 : Winning 26 0x20200c00b 0x62000402204 :=
  nodePacked 62 4 false
    [(0xbfe070d0fdb01d70, .force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))),
    (0x1d0008000d0000, .force 7 11 (.force 17 49 (.force 30 46 (.force 60 45 (.force 63 61 (.force 29 21 (.fork 31 28 47))))))),
    (0x2000000020000, .force 48 18 (.force 30 46 (.force 60 45 (.force 40 20 (.force 56 52 (.force 7 11 (.force 8 24 (.force 4 12 (.fork 5 6 10))))))))),
    (0x400000000, .force 49 17 (.force 48 18 (.force 50 51 (.force 58 54 (.force 63 53 (.force 60 61 (.fork 30 45 46)))))))]
    [7, 32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000e88000_1048008000100089,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000e88000_1008008000120089,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000e88000_100800800010008b,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000e88000_100800800010008d,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000e88000_1008008400100089,
     True.intro⟩

public theorem win_20200c00b_62100002204 : Winning 26 0x20200c00b 0x62100002204 :=
  nodePacked 47 4 false
    [(0xbff070d0fdb01df0, .force 17 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))),
    (0x70004000f0000, .force 11 7 (.force 63 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))),
    (0x8000800000000, .force 31 63 (.force 17 49 (.force 21 29 (.force 16 26 (.fork 18 19 48)))))]
    [22, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000181819_400126001a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000181819_326001a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000181819_126201a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000181819_8000000126001a0,
     True.intro⟩

public theorem win_20200c00b_72000002204 : Winning 26 0x20200c00b 0x72000002204 :=
  nodePacked 43 4 false
    [(0xbff470d0fdb81df0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x3000c00070000, .force 11 7 (.force 27 59 (.force 26 24 (.force 51 39 (.fork 38 12 50))))),
    (0x8000000000000, .force 63 23 (.force 47 31 (.force 35 39 (.force 32 34 (.fork 48 16 18)))))]
    [22, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000121819_400226001a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000121819_326001a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000121819_226801a0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2000121819_8000000226001a0,
     True.intro⟩

public theorem win_20200c00b_e2000002204 : Winning 26 0x20200c00b 0xe2000002204 :=
  nodePacked 40 4 false
    [(0xbff470d0fdb81df0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x9000800050000, .force 17 49 (.force 29 21 (.force 60 20 (.force 30 45 (.force 62 46 (.force 63 61 (.fork 31 28 47))))))),
    (0x2000400020000, .force 7 11 (.force 18 48 (.force 60 20 (.force 30 45 (.force 26 22 (.force 62 46 (.force 38 50 (.force 51 12 (.fork 27 24 39)))))))))]
    [22, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1400409811_4460020001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1400409811_4461000001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1400409811_c460000001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1400409811_8004460000001c0,
     True.intro⟩

public theorem win_20200c00b_862000002204 : Winning 26 0x20200c00b 0x862000002204 :=
  nodePacked 32 4 false
    [(0xbffe70dcfdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 17 49 (.fork 34 35 51))]
    [22, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30200c00b_862000402204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30200c00b_872000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30200c00b_8e2000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30200c00b_4000862000002204,
     True.intro⟩

public theorem win_20200c00b_2062000002204 : Winning 26 0x20200c00b 0x2062000002204 :=
  nodePacked 22 4 false
    [(0xfff070d0edb21df0, .force 19 28 (.force 35 51 (.force 48 18 (.fork 32 16 34)))),
    (0xc10090000, .force 18 48 (.force 26 30 (.force 27 24 (.force 38 50 (.fork 51 12 39))))),
    (0x5000000040000, .force 7 11 (.force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.fork 5 4 10))))))]
    [32, 40, 43, 47, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_2062100002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_2072000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_20e2000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_2862000002204,
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21240c00b_a062000082204),
     True.intro⟩

public theorem win_20200c00b_4000062000002204 : Winning 26 0x20200c00b 0x4000062000002204 :=
  nodePacked 22 4 false
    [(0xbffc70dcedb01df0, .force 17 49 (.force 19 28 (.fork 18 16 48))),
    (0x1000000050000, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0x20000100a0000, .force 18 48 (.force 26 30 (.force 27 24 (.force 38 50 (.fork 51 12 39)))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_4000062100002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_4000072000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_40000e2000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240c00b_4000862000002204,
     True.intro⟩

public theorem win_202089028_8222000200202 : Winning 26 0x202089028 0x8222000200202 :=
  nodePacked 61 0 false
    [(0x100000004000d51, .force 28 22 (.force 60 44 (.force 63 62 (.force 23 43 (.fork 31 27 47))))),
    (0xdef7ddddf9d76004, .force 7 11 (.force 4 6 (.fork 0 8 10))),
    (0x80, .force 0 10 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 28 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202089028_2008222000200200 : Winning 26 0x202089028 0x2008222000200200 :=
  nodePacked 1 0 false
    [(0x20000405, .force 13 14 (.force 18 48 (.fork 17 16 49))),
    (0xdff7ddddddd749d0, .fork 0 2 10)]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20208902a_2008222000202200,
     True.intro⟩

public theorem win_20220180a_222020002220 : Winning 26 0x20220180a 0x222020002220 :=
  nodePacked 61 0 false
    [(0x8800040000000115, .force 49 17 (.force 48 18 (.fork 51 38 50))),
    (0x57ffd9dddddfc4c0, .force 0 2 (.force 42 63 (.fork 8 4 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202201828_222020002202 : Winning 26 0x202201828 0x222020002202 :=
  nodePacked 61 0 false
    [(0x5777dd9ddddf4505, .force 38 51 (.force 4 55 (.fork 7 6 15))),
    (0x8800000000008090, .force 48 18 (.force 24 36 (.force 26 27 (.force 16 31 (.force 32 0 (.force 35 34 (.fork 51 19 38))))))),
    (0x88004000000040, .force 15 7 (.force 0 10 (.force 8 4 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208019_222000000322 : Winning 26 0x202208019 0x222000000322 :=
  nodePacked 13 2 false
    [(0xff77dd9dfddf00c4, .force 12 14 (.fork 38 51 55)),
    (0x88004000005400, .force 11 7 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220a019_222000000b22,
     True.intro⟩

public theorem win_202208019_222000000b20 : Winning 26 0x202208019 0x222000000b20 :=
  nodePacked 10 1 false
    [(0x2000020020004, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32)))),
    (0xfefdddddd9dd70c0, .force 1 2 (.fork 17 29 49))]
    [1, 26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208419_222000000b22,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208419_222004000b20,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208419_100222000000b20,
     True.intro⟩

public theorem win_202208019_222020002300 : Winning 26 0x202208019 0x222020002300 :=
  nodePacked 61 1 false
    [(0x2000400020006, .force 5 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51)))))),
    (0x88004000001020, .force 1 2 (.force 49 17 (.force 53 57 (.force 48 18 (.fork 63 42 58))))),
    (0xdf75dd99dddd48c0, .force 10 5 (.force 1 2 (.force 17 49 (.force 38 55 (.fork 51 12 34))))),
    (0x400, .force 11 7 (.force 1 2 (.force 17 49 (.force 51 34 (.fork 38 12 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208019_2000222020000300 : Winning 26 0x202208019 0x2000222020000300 :=
  nodePacked 13 1 false
    [(0x5466, .force 11 7 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0xdfffdddddddf0880, .force 10 5 (.force 2 1 (.fork 14 6 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208083_222020002220 : Winning 26 0x202208083 0x222020002220 :=
  nodePacked 61 2 false
    [(0x80c, .force 17 49 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59))))),
    (0xdfffdddddddf5550, .fork 3 2 11)]
    [] (by decide +kernel)
    True.intro

public theorem win_202208281_222020002022 : Winning 26 0x202208281 0x222020002022 :=
  nodePacked 61 2 false
    [(0x47ffd9dddd9f5054, .force 11 3 (.force 8 10 (.fork 42 59 63))),
    (0x8, .force 42 63 (.force 8 59 (.force 12 4 (.force 10 11 (.force 26 58 (.force 27 24 (.fork 51 38 39))))))),
    (0x9800040000000500, .force 3 11 (.force 12 6 (.force 51 38 (.force 35 19 (.fork 34 17 32))))),
    (0x800, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 34 17 (.force 35 32 (.fork 3 6 19))))))),
    (0x400000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 34 17 (.force 35 32 (.fork 3 6 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20220900a_8000222020002001 : Winning 26 0x20220900a 0x8000222020002001 :=
  nodePacked 61 2 false
    [(0x5ff0dd9dddd04ff4, .force 48 18 (.force 49 17 (.fork 51 38 50))),
    (0x70000000f0000, .force 7 11 (.force 6 9 (.force 4 5 (.fork 38 51 55)))),
    (0x4000000000, .force 9 6 (.force 49 17 (.force 53 57 (.force 11 7 (.force 8 10 (.force 59 42 (.force 48 18 (.force 51 50 (.fork 27 39 43))))))))),
    (0x8000000000000, .force 48 18 (.force 24 36 (.force 27 26 (.force 11 7 (.force 59 43 (.force 9 6 (.fork 8 10 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202209108_2220000002b0 : Winning 26 0x202209108 0x2220000002b0 :=
  nodePacked 6 0 false
    [(0x8800440020020003, .force 13 14 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x77ef99dddd9d4c04, .force 29 17 (.force 42 59 (.fork 63 0 46)))]
    [13, 22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_2220000022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_2220004002b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_102220000002b0,
     True.intro⟩

public theorem win_202209108_222000002230 : Winning 26 0x202209108 0x222000002230 :=
  nodePacked 1 0 false
    [(0xdffddddddddd4c05, .fork 17 29 49),
    (0x2000000020040, .force 7 11 (.force 0 2 (.fork 42 59 63))),
    (0x2000000000000000, .force 29 17 (.force 0 2 (.fork 42 59 63)))]
    [7, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220910a_2220000022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220910a_222020002230,
     True.intro⟩

public theorem win_202209108_222020002030 : Winning 26 0x202209108 0x222020002030 :=
  nodePacked 61 0 false
    [(0xdee6dd0d908b4405, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x2, .force 9 6 (.force 7 11 (.force 51 38 (.force 39 27 (.force 55 23 (.fork 59 42 63)))))),
    (0x500040, .force 7 11 (.force 51 38 (.force 39 27 (.force 55 23 (.fork 59 42 63))))),
    (0x11900d04d040800, .force 42 59 (.force 63 0 (.force 62 60 (.force 22 2 (.fork 23 20 43)))))]
    [7, 9] (by decide +kernel)
    ⟨moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2000416c00009_d0000011d0004),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5000609402_80000040dd,
     True.intro⟩

public theorem win_202209108_722000000030 : Winning 26 0x202209108 0x722000000030 :=
  nodePacked 47 0 false
    [(0x8800040880000001, .force 38 51 (.force 48 18 (.force 24 36 (.force 14 13 (.fork 26 27 50))))),
    (0x76ff099579df6646, .force 7 11 (.force 63 31 (.fork 42 0 59))),
    (0x100000004000880, .force 6 9 (.force 63 31 (.fork 42 0 59)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5000649002_c00840000008d,
     True.intro⟩

public theorem win_202209108_e22000000030 : Winning 26 0x202209108 0xe22000000030 :=
  nodePacked 44 0 false
    [(0xefb7099ced974c85, .force 6 9 (.force 28 60 (.force 22 19 (.fork 38 51 54)))),
    (0x2042, .force 7 11 (.force 28 60 (.force 19 22 (.fork 51 35 38)))),
    (0x1048004110480200, .force 42 59 (.force 17 29 (.force 1 49 (.fork 0 2 63))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_180060900c_8ce000000022,
     True.intro⟩

public theorem win_20222040a_2022020008021 : Winning 26 0x20222040a 0x2022020008021 :=
  nodePacked 26 2 false
    [(0xfff0fddd59d07bd4, .force 18 48 (.fork 16 19 31)),
    (0x8000080090000, .force 42 58 (.force 8 59 (.force 9 11 (.force 12 6 (.force 48 18 (.fork 24 27 36)))))),
    (0x40000, .force 31 16 (.force 27 24 (.force 23 19 (.force 42 58 (.force 43 63 (.fork 59 8 11)))))),
    (0x5000000000000, .force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240208a_2000222020200020 : Winning 26 0x20240208a 0x2000222020200020 :=
  nodePacked 53 0 false
    [(0xdfdcdddd0d90df55, .force 19 28 (.force 17 49 (.fork 18 16 48))),
    (0x30000d00f0000, .force 15 11 (.force 12 14 (.force 38 51 (.fork 6 9 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202408019_222000000780 : Winning 26 0x202408019 0x222000000780 :=
  nodePacked 11 1 false
    [(0xfff6ddd0edb27066, .force 19 28 (.force 35 51 (.force 32 34 (.fork 48 16 18)))),
    (0x9000d100d0000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2026a0040_9002030040008 : Winning 26 0x2026a0040 0x9002030040008 :=
  nodePacked 31 0 false
    [(0xfff0ffdd41017fb7, .fork 23 20 27),
    (0x8008000, .force 26 16 (.force 38 54 (.force 1 49 (.force 50 14 (.force 4 55 (.force 41 61 (.force 5 7 (.force 11 56 (.fork 9 13 57))))))))),
    (0x900000, .force 26 16 (.force 24 27 (.force 38 54 (.force 1 49 (.force 50 14 (.force 4 55 (.force 41 61 (.force 56 11 (.force 8 40 (.force 0 12 (.fork 42 59 63))))))))))),
    (0x4000000000000, .force 49 1 (.fork 23 20 27))]
    [26, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2826a0040_9002034040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2826a0040_b002030040008,
     True.intro⟩

public theorem win_202e20001_100042014000c : Winning 26 0x202e20001 0x100042014000c :=
  nodePacked 50 1 false
    [(0x2002200000002002, .force 19 28 (.force 31 27 (.force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))))),
    (0x9000f0000000f0, .force 1 49 (.force 19 28 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.fork 27 11 31))))))),
    (0x4a48df09dd09df00, .force 49 1 (.force 37 13 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x1120000000000000, .force 1 49 (.force 19 28 (.force 31 27 (.force 63 42 (.force 15 47 (.force 5 10 (.force 9 13 (.fork 41 57 61)))))))),
    (0x8400000000000000, .force 28 19 (.force 49 1 (.force 37 13 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001d01_1040000048218 : Winning 26 0x204001d01 0x1040000048218 :=
  nodePacked 60 1 false
    [(0xeeeef8edfaeb60e6, .force 40 20 (.fork 56 24 41)),
    (0x10011001100000, .force 41 56 (.force 44 28 (.force 38 35 (.force 14 50 (.force 51 25 (.force 54 57 (.fork 6 2 22))))))),
    (0x20000000000, .force 44 28 (.force 40 20 (.force 24 56 (.force 25 27 (.force 51 38 (.force 34 17 (.fork 32 35 36)))))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2800603220_20124002008042,
     True.intro⟩

public theorem win_20400d402_1004000042228 : Winning 26 0x20400d402 0x1004000042228 :=
  nodePacked 63 0 false
    [(0xffe0fbd1bfb09d5, .force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))),
    (0x7000f000e0000000, .force 42 58 (.force 17 49 (.force 0 21 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040a8c00_8000d0000000b : Winning 26 0x2040a8c00 0x8000d0000000b :=
  nodePacked 2 4 false
    [(0xfef6ddd0fbf473f0, .force 41 56 (.fork 37 45 48)),
    (0x10000, .force 48 37 (.force 42 58 (.force 22 62 (.force 25 28 (.fork 8 9 59))))),
    (0x101222000000000, .force 16 18 (.force 8 9 (.force 21 31 (.force 25 29 (.fork 42 58 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204201809_1222040008020 : Winning 26 0x204201809 0x1222040008020 :=
  nodePacked 60 1 false
    [(0xeffeddddbbdf6006, .force 9 6 (.fork 8 4 10)),
    (0x7d0, .force 20 40 (.force 16 31 (.fork 28 24 44)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
