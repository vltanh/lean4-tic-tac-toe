module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100400602d021_c002800212418 : Winning 23 0x100400602d021 0xc002800212418 :=
  nodePacked 19 1 false
    [(0xfff2ff87f0d40bc6, .fork 24 27 36),
    (0x1009000000, .force 28 22 (.force 60 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400602d021_c003000212418 : Winning 23 0x100400602d021 0xc003000212418 :=
  nodePacked 60 1 false
    [(0xeee2ec87e9840346, .force 20 40 (.force 44 28 (.force 56 52 (.fork 41 11 35)))),
    (0x10000100880, .force 52 56 (.force 30 45 (.force 22 18 (.fork 28 19 44)))),
    (0x100010400000, .force 30 45 (.force 24 27 (.force 46 62 (.force 42 34 (.force 8 59 (.fork 56 40 52)))))),
    (0x20000000000, .force 24 27 (.force 44 28 (.force 45 30 (.force 46 47 (.force 42 34 (.force 8 59 (.fork 56 40 52))))))),
    (0x110000000000000, .force 20 40 (.force 30 45 (.force 22 18 (.fork 28 19 44))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1027802209800_a148205000608,
     transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1027802209800_40a148205000208,
     True.intro⟩

public theorem win_100400700d208_c023008402440 : Winning 23 0x100400700d208 0xc023008402440 :=
  nodePacked 60 0 false
    [(0x110010000110101, .force 7 11 (.force 33 18 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))),
    (0xeee2cc8aa0ac0836, .force 45 30 (.force 28 44 (.force 20 16 (.force 40 0 (.fork 56 8 52))))),
    (0x100000000080, .force 52 56 (.force 33 18 (.force 30 45 (.force 46 62 (.force 29 63 (.force 31 28 (.fork 21 16 17))))))),
    (0x540020000, .force 56 52 (.force 7 11 (.force 40 8 (.force 28 44 (.fork 20 0 16))))),
    (0x200010000000, .force 33 18 (.force 56 52 (.force 7 11 (.force 8 40 (.force 4 0 (.force 21 55 (.force 31 16 (.force 63 47 (.fork 29 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400710d001_100c003008212010 : Winning 23 0x100400710d001 0x100c003008212010 :=
  nodePacked 53 1 false
    [(0x112fb8ff0ce0bce, .force 58 63 (.fork 10 5 42)),
    (0x420, .force 63 58 (.force 46 29 (.force 62 30 (.force 42 34 (.force 2 22 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 3 1 7))))))))),
    (0xec80040000000000, .force 10 5 (.force 6 2 (.force 9 3 (.force 11 8 (.fork 41 56 57)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100480740d004_c043108042048,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100480740d004_c843008042048,
     True.intro⟩

public theorem win_1004008203229_800b002008446 : Winning 23 0x1004008203229 0x800b002008446 :=
  nodePacked 14 4 false
    [(0x80000000000110, .force 26 50 (.fork 16 31 32)),
    (0xff76ff0ff5df0880, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008203229_800b00200c442 : Winning 23 0x1004008203229 0x800b00200c442 :=
  nodePacked 2 4 false
    [(0x80000000000110, .force 18 33 (.force 34 50 (.fork 42 46 63))),
    (0xff76ff0ff5df0880, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_10040084b1801_8008100b48088 : Winning 23 0x10040084b1801 0x8008100b48088 :=
  nodePacked 55 1 false
    [(0x7f76f72ee0006776, .force 25 28 (.fork 24 26 36)),
    (0x1005000000, .force 28 25 (.force 54 6 (.force 52 53 (.fork 60 44 56)))),
    (0x8000000012000000, .force 43 59 (.force 24 36 (.force 54 6 (.force 52 53 (.force 56 60 (.fork 8 4 40))))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10042244020e1_204200200222001e,
     True.intro⟩

public theorem win_1004009481824_40080090001080d8 : Winning 23 0x1004009481824 0x40080090001080d8 :=
  nodePacked 52 0 false
    [(0xbf66ff2fe0276703, .fork 25 26 28),
    (0x12000000, .force 56 60 (.force 43 59 (.force 41 26 (.fork 40 8 42)))),
    (0x80000004000000, .force 23 31 (.force 28 25 (.fork 60 44 56)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004424186021_6012002270006,
     True.intro⟩

public theorem win_1004009481824_40080090008080d8 : Winning 23 0x1004009481824 0x40080090008080d8 :=
  nodePacked 55 0 false
    [(0x3f62b72bb0232703, .force 26 25 (.force 50 14 (.fork 18 30 34))),
    (0x8004400444044000, .force 43 59 (.force 28 25 (.force 20 16 (.force 60 44 (.force 56 52 (.fork 40 0 8))))))]
    [20, 25, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004224186021_6012002270006,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004224186021_6012002278002,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004224186021_2006012002270002,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004224186021_6012402270002,
     True.intro⟩

public theorem win_1004009481824_40180090000080d8 : Winning 23 0x1004009481824 0x40180090000080d8 :=
  nodePacked 20 0 false
    [(0xbfe6ff2f76076703, .fork 23 21 31),
    (0x80200000, .fork 28 16 25)]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004009581824_40180090008080d8,
     True.intro⟩

public theorem win_100400c182888_888008000e0d000 : Winning 23 0x100400c182888 0x888008000e0d000 :=
  nodePacked 63 0 false
    [(0x7776fb3dc0000677, .force 18 33 (.force 24 25 (.fork 16 17 28))),
    (0x40230070100, .force 53 58 (.force 25 24 (.force 49 37 (.force 57 61 (.fork 41 9 56))))),
    (0x3000000, .force 18 33 (.force 56 41 (.force 60 52 (.force 0 40 (.fork 16 17 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400c1a2808_108000002e4d000 : Winning 23 0x100400c1a2808 0x108000002e4d000 :=
  nodePacked 0 1 false
    [(0xe4b6c0a6b10007f6, .force 32 16 (.force 40 60 (.force 44 36 (.force 41 35 (.fork 43 42 59))))),
    (0x1900010000, .force 1 2 (.force 9 5 (.force 10 8 (.force 40 60 (.force 42 58 (.fork 43 41 59)))))),
    (0x40000000, .force 1 2 (.force 9 5 (.force 10 8 (.force 32 16 (.force 33 49 (.force 34 35 (.fork 42 46 58))))))),
    (0x1240330000000000, .force 1 2 (.force 9 5 (.force 32 16 (.force 33 49 (.force 34 35 (.force 42 46 (.fork 10 8 58))))))),
    (0x8000c0000000000, .force 32 16 (.force 40 60 (.force 44 36 (.force 35 41 (.force 33 34 (.fork 1 2 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004024c04a04_8004480080049048 : Winning 23 0x1004024c04a04 0x8004480080049048 :=
  nodePacked 47 0 false
    [(0x4400040000000511, .force 21 20 (.force 41 56 (.fork 25 17 57))),
    (0x3bfa33bf5b3b20a2, .force 10 8 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004024c04a04_8004c80000049048 : Winning 23 0x1004024c04a04 0x8004c80000049048 :=
  nodePacked 31 0 false
    [(0x7ffa07375b0a25b3, .fork 21 16 20),
    (0x310000, .force 28 30 (.fork 19 25 27))]
    [35, 39, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2320021006210010,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2302021006210010,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2700021006210010,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2b00021006210010,
     True.intro⟩

public theorem win_10040a1101a01_300021006210012 : Winning 23 0x10040a1101a01 0x300021006210012 :=
  nodePacked 61 2 false
    [(0xfebcaf58cee5ec, .force 63 46 (.fork 60 40 62)),
    (0xd000410000000000, .force 3 6 (.force 10 8 (.fork 15 5 7)))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10840a4404a04_8004d00000849048,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10840a4404a04_8004e00000849048,
     True.intro⟩

public theorem win_10040a1101a01_700021006210010 : Winning 23 0x10040a1101a01 0x700021006210010 :=
  nodePacked 59 1 false
    [(0xc0fee0ae08cee1ec, .force 60 40 (.fork 28 30 44)),
    (0x10001d0150000000, .force 10 8 (.force 3 6 (.fork 15 5 7)))]
    [1, 10, 61] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1028086804940_8100880821009208,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1028086804940_8100880801089208,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1028086804940_8100c80801009208,
     True.intro⟩

public theorem win_10040a1101a01_b00021006210010 : Winning 23 0x10040a1101a01 0xb00021006210010 :=
  nodePacked 58 1 false
    [(0x50deb9af58cee4ec, .fork 63 46 53),
    (0x8020440000000000, .force 8 10 (.force 28 30 (.fork 60 40 44)))]
    [1, 8, 61] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1020886804940_8100888021009208,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1020886804940_8100888009009208,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1020886804940_8100c88001009208,
     True.intro⟩

public theorem win_10040a1101a01_2300021006210010 : Winning 23 0x10040a1101a01 0x2300021006210010 :=
  nodePacked 1 2 false
    [(0x4c, .force 10 8 (.fork 5 13 15)),
    (0xd0dcfdaf58cee5a0, .fork 3 2 6)]
    [49, 53, 58, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2302021006210010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2320021006210010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2700021006210010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040a1101a03_2b00021006210010,
     True.intro⟩

public theorem win_1004104602284_84208004d048 : Winning 23 0x1004104602284 0x84208004d048 :=
  nodePacked 63 0 false
    [(0x7f7e7b1e7b0b0d23, .force 23 20 (.fork 55 4 39)),
    (0x80008000900010, .force 1 5 (.force 41 61 (.force 56 11 (.force 58 53 (.fork 57 25 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004228203024_200240702000b : Winning 23 0x1004228203024 0x200240702000b :=
  nodePacked 51 4 false
    [(0xfff4ff19d0dd0fd0, .fork 15 14 39),
    (0x800000c000, .force 55 4 (.fork 63 46 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004228203024_a00200702000b : Winning 23 0x1004228203024 0xa00200702000b :=
  nodePacked 34 4 false
    [(0x7ff4bb91d0d5cfd0, .fork 46 42 63),
    (0x8000000000080000, .force 35 32 (.force 14 15 (.force 6 10 (.fork 4 7 55)))),
    (0x440000000000, .force 4 55 (.force 14 15 (.fork 6 7 10)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004628203024_a00280702000b,
     True.intro⟩

public theorem win_1004314020181_8100420024d0004 : Winning 23 0x1004314020181 0x8100420024d0004 :=
  nodePacked 62 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x800002000, .force 49 1 (.fork 51 34 50)),
    (0x8000400000000, .force 50 14 (.force 12 4 (.force 36 24 (.fork 44 40 60))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_208801420818c_480084200a482800,
     True.intro⟩

public theorem win_1004314020181_8120420024d0000 : Winning 23 0x1004314020181 0x8120420024d0000 :=
  nodePacked 13 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x8000c00000000, .force 12 4 (.fork 14 15 50))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022181_8120420024d0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022181_48120420024d0000,
     True.intro⟩

public theorem win_1004314020181_48100420024d0000 : Winning 23 0x1004314020181 0x48100420024d0000 :=
  nodePacked 2 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x8000c00002000, .force 49 1 (.force 4 12 (.force 14 50 (.fork 6 5 10))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314020185_48120420024d0000,
     True.intro⟩

public theorem win_1004314022081_120420024d0004 : Winning 23 0x1004314022081 0x120420024d0004 :=
  nodePacked 62 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x800000000, .force 51 34 (.force 50 14 (.force 54 58 (.force 60 57 (.force 44 12 (.fork 40 20 36)))))),
    (0x8000000000000, .force 50 14 (.force 35 34 (.force 44 41 (.force 60 12 (.fork 40 20 36)))))]
    [8, 34, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10184c4481020_1048000008178401,
     moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 58 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_20881d4208188_80084202ac92800)),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10184c4481020_1208000008178401,
     True.intro⟩

public theorem win_1004314022081_120420024d0100 : Winning 23 0x1004314022081 0x120420024d0100 :=
  nodePacked 59 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x8000800000000, .force 14 50 (.force 12 15 (.force 36 24 (.fork 44 40 60))))]
    [2, 34, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_12804004081321_421124020d4,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_12804004081321_421124024d0,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_12804004081321_40000421124020d0,
     True.intro⟩

public theorem win_1004314022081_120424024d0000 : Winning 23 0x1004314022081 0x120424024d0000 :=
  nodePacked 2 1 false
    [(0xf7e8fb98e9b00a1a, .force 14 50 (.force 10 6 (.fork 15 5 12))),
    (0x4000000004460, .force 3 1 (.force 11 15 (.force 41 56 (.force 44 35 (.force 36 40 (.fork 12 24 60)))))),
    (0x9000, .force 14 50 (.force 6 10 (.force 5 4 (.fork 1 3 9))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022085_120424024d0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022085_8120424024d0000,
     True.intro⟩

public theorem win_1004314022081_8120420024d0000 : Winning 23 0x1004314022081 0x8120420024d0000 :=
  nodePacked 8 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x8000c00000000, .force 12 4 (.fork 14 15 50))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022181_8120420024d0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022181_48120420024d0000,
     True.intro⟩

public theorem win_1004314022081_40120420024d0000 : Winning 23 0x1004314022081 0x40120420024d0000 :=
  nodePacked 2 1 false
    [(0xb7e4fb90e9b0de7a, .fork 34 35 51),
    (0x8000c00000000, .force 3 1 (.force 15 11 (.fork 14 12 50)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022085_40120420024d0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004314022085_48120420024d0000,
     True.intro⟩

public theorem win_10044084840a2_c08880000840d : Winning 23 0x10044084840a2 0xc08880000840d :=
  nodePacked 47 4 false
    [(0x8040000000000050, .force 23 31 (.force 42 46 (.fork 37 32 52))),
    (0x7fb27733f7373b00, .fork 6 4 54)]
    [23] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1008880622484_800000809826b,
     True.intro⟩

public theorem win_10044084840a2_c80880000840d : Winning 23 0x10044084840a2 0xc80880000840d :=
  nodePacked 43 4 false
    [(0x8040000000000050, .force 31 23 (.force 59 11 (.force 25 28 (.fork 42 8 46)))),
    (0x7fb2773377b73b00, .fork 6 4 54)]
    [31] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_1008880620684_800000809e02b,
     True.intro⟩

public theorem win_1004414682002_a022202070001 : Winning 23 0x1004414682002 0xa022202070001 :=
  nodePacked 45 2 false
    [(0xddd4dd990100ddfc, .force 29 61 (.force 31 30 (.fork 23 20 27))),
    (0x22200000e8900000, .force 9 5 (.force 14 50 (.force 42 46 (.force 2 62 (.fork 6 10 54)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1038016280090_1010007001510041,
     True.intro⟩

public theorem win_1004614682000_a002002070007 : Winning 23 0x1004614682000 0xa002002070007 :=
  nodePacked 3 4 false
    [(0xeff46990e990dff0, .force 35 32 (.fork 41 44 60)),
    (0x1000960900000000, .force 14 50 (.force 12 15 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004614682000_a00200207000b : Winning 23 0x1004614682000 0xa00200207000b :=
  nodePacked 2 4 false
    [(0xbff4bb99e990dff0, .fork 42 46 62),
    (0x4000440000000000, .force 14 50 (.fork 6 10 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004800204c0d_100060404089042 : Winning 23 0x1004800204c0d 0x100060404089042 :=
  nodePacked 63 4 false
    [(0x888000000000090, .force 43 23 (.force 39 47 (.force 37 36 (.fork 53 5 58)))),
    (0x20, .force 43 23 (.force 39 47 (.force 4 55 (.force 36 37 (.force 32 16 (.force 20 52 (.fork 40 44 60))))))),
    (0x7676f1b373572300, .force 43 23 (.force 55 4 (.fork 59 27 51))),
    (0x88800000, .force 53 58 (.force 55 4 (.force 54 52 (.force 51 59 (.force 57 60 (.fork 49 50 61))))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006024a02228_8020420082109082,
     True.intro⟩

public theorem win_1004800204c0d_100070404009042 : Winning 23 0x1004800204c0d 0x100070404009042 :=
  nodePacked 43 4 false
    [(0x7676f0b3725722b0, .force 51 19 (.force 63 23 (.fork 59 27 55))),
    (0x808000008080000, .force 55 4 (.force 39 47 (.fork 23 7 63))),
    (0x8080000081800000, .force 8 9 (.force 18 33 (.force 16 32 (.fork 19 17 51))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_10060a0a02228_8020e20002009082,
     True.intro⟩

public theorem win_1004800204c0d_1000e0404009042 : Winning 23 0x1004800204c0d 0x1000e0404009042 :=
  nodePacked 40 4 false
    [(0xfef45090fbd023b0, .force 16 32 (.force 18 33 (.fork 19 17 51))),
    (0x100010000, .force 51 19 (.force 49 50 (.force 55 4 (.force 60 20 (.force 57 54 (.force 53 61 (.fork 63 58 59))))))),
    (0xaa022000e0000, .force 4 55 (.force 32 16 (.force 36 44 (.fork 20 52 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004800204c0d_108060404009042 : Winning 23 0x1004800204c0d 0x108060404009042 :=
  nodePacked 39 4 false
    [(0x7ad67003fb5f2390, .force 37 36 (.force 43 47 (.force 63 23 (.fork 53 5 58)))),
    (0x800000800020, .force 36 37 (.force 32 16 (.force 40 44 (.force 4 55 (.fork 20 52 60))))),
    (0x420013000000000, .force 43 47 (.force 32 16 (.force 55 4 (.fork 23 7 63)))),
    (0x8000000000000000, .force 55 4 (.force 7 23 (.force 37 36 (.force 52 22 (.fork 53 5 54)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006020a82228_8020420082409082,
     True.intro⟩

public theorem win_1004816e02000_e000088181048 : Winning 23 0x1004816e02000 0xe000088181048 :=
  nodePacked 9 0 false
    [(0xfdf0ed3761074d05, .force 1 5 (.fork 41 44 57)),
    (0x280000000b2, .force 15 37 (.force 30 18 (.force 45 60 (.fork 29 17 61)))),
    (0x100000000000, .force 1 5 (.fork 41 57 61)),
    (0x200000000000000, .force 1 5 (.fork 41 44 61))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004816e02200_e000088189048,
     True.intro⟩

public theorem win_1004816e02000_e000088189008 : Winning 23 0x1004816e02000 0xe000088189008 :=
  nodePacked 39 0 false
    [(0x77607f0761074d37, .force 7 55 (.fork 37 36 52)),
    (0x810003000000200, .force 6 54 (.fork 55 4 7)),
    (0x8080000000000000, .force 47 43 (.force 29 17 (.force 41 44 (.fork 61 1 45))))]
    [6, 7, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02000_e000088189048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02000_e000088189088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02000_e800088189008,
     True.intro⟩

public theorem win_100481d210040_80200821c1208 : Winning 23 0x100481d210040 0x80200821c1208 :=
  nodePacked 57 0 false
    [(0x6556fd1760026507, .force 4 55 (.force 5 7 (.fork 37 15 53))),
    (0x88a0008000800890, .force 0 32 (.force 14 50 (.force 15 37 (.fork 10 2 5)))),
    (0x1000002000008020, .force 22 54 (.force 0 32 (.force 14 50 (.force 2 10 (.fork 42 62 63)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_202c021224003_200800220e00b020,
     True.intro⟩

public theorem win_1004880620302_8000002091079 : Winning 23 0x1004880620302 0x8000002091079 :=
  nodePacked 7 2 false
    [(0xdff6edb77d946804, .fork 41 44 61),
    (0x2000120000008000, .force 10 11 (.force 23 20 (.force 39 55 (.fork 37 36 52))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620382_8000002091479,
     True.intro⟩

public theorem win_1004880620302_2008000000091079 : Winning 23 0x1004880620302 0x2008000000091079 :=
  nodePacked 7 2 false
    [(0xcdf6edb74d946804, .force 41 44 (.fork 25 29 57)),
    (0x1000000010008000, .force 10 11 (.force 25 29 (.fork 41 44 57))),
    (0x200120022000000, .force 23 20 (.force 39 55 (.fork 37 36 52)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620382_2008000000091479,
     True.intro⟩

public theorem win_1004880628102_800000209105d : Winning 23 0x1004880628102 0x800000209105d :=
  nodePacked 9 5 false
    [(0x2000120000000880, .force 5 13 (.fork 37 26 53)),
    (0xdff6edb77d946000, .force 10 11 (.fork 41 44 61))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628302_800000209107d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628302_800000209145d,
     True.intro⟩

public theorem win_1004880628104_800000209105b : Winning 23 0x1004880628104 0x800000209105b :=
  nodePacked 9 5 false
    [(0xfff0ff9339900c00, .force 26 37 (.force 18 30 (.fork 50 14 34))),
    (0x6002444046000, .force 41 44 (.force 42 62 (.force 43 40 (.fork 47 39 63))))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628304_800000209107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628304_80000020910db,
     True.intro⟩

public theorem win_1004880628202_800000209105d : Winning 23 0x1004880628202 0x800000209105d :=
  nodePacked 8 5 false
    [(0x2000120000000880, .force 5 13 (.fork 37 26 53)),
    (0xdff6edb77d946000, .force 10 11 (.fork 41 44 61))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628302_800000209107d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628302_800000209145d,
     True.intro⟩

public theorem win_1004880628202_800000209144d : Winning 23 0x1004880628202 0x800000209144d :=
  nodePacked 14 4 false
    [(0xfff2ff97799428a0, .fork 26 37 50),
    (0x4002004000100, .force 4 55 (.fork 41 44 61))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100488062c202_800000209145d,
     True.intro⟩

public theorem win_1004880628202_800000209504d : Winning 23 0x1004880628202 0x800000209504d :=
  nodePacked 10 4 false
    [(0xa880120000000010, .force 8 11 (.force 5 13 (.fork 37 26 53))),
    (0x5776edb77d9429a0, .force 4 55 (.fork 41 44 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004880628204_800000209105b : Winning 23 0x1004880628204 0x800000209105b :=
  nodePacked 8 5 false
    [(0xfff0ff9339900c00, .force 26 37 (.force 18 30 (.fork 50 14 34))),
    (0x6002444046000, .force 41 44 (.force 42 62 (.force 43 40 (.fork 47 39 63))))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628304_800000209107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628304_80000020910db,
     True.intro⟩

public theorem win_1004880628300_800000209105b : Winning 23 0x1004880628300 0x800000209105b :=
  nodePacked 2 5 false
    [(0xfff0ff9339900c00, .force 26 37 (.force 18 30 (.fork 50 14 34))),
    (0x6002444046000, .force 41 44 (.force 42 62 (.force 43 40 (.fork 47 39 63))))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628304_800000209107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628304_80000020910db,
     True.intro⟩

public theorem win_1004880628300_800000209105d : Winning 23 0x1004880628300 0x800000209105d :=
  nodePacked 1 5 false
    [(0x2000120000000880, .force 5 13 (.fork 37 26 53)),
    (0xdff6edb77d946000, .force 10 11 (.fork 41 44 61))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628302_800000209107d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628302_800000209145d,
     True.intro⟩

public theorem win_1004880628300_8000002091079 : Winning 23 0x1004880628300 0x8000002091079 :=
  nodePacked 7 1 false
    [(0xffe6ff9779946c00, .fork 37 26 52),
    (0x10002004000000, .force 47 63 (.force 39 43 (.fork 23 20 55)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628380_800000209107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628380_800000209107d,
     True.intro⟩

public theorem win_1004880628300_80000020910d9 : Winning 23 0x1004880628300 0x80000020910d9 :=
  nodePacked 5 1 false
    [(0x20002004000004, .force 1 13 (.force 49 33 (.fork 41 44 61))),
    (0xffd6ff9779946c00, .fork 37 26 53)]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628320_80000020910db,
     True.intro⟩

public theorem win_1004888621080_800b00009800b : Winning 23 0x1004888621080 0x800b00009800b :=
  nodePacked 2 4 false
    [(0x88c0000000000050, .force 29 25 (.force 28 30 (.fork 44 41 60))),
    (0x7736ff0777946b00, .force 4 55 (.fork 6 5 54))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621084_800b00009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621084_800b00009840b,
     True.intro⟩

public theorem win_1004888621080_800b00009800d : Winning 23 0x1004888621080 0x800b00009800d :=
  nodePacked 1 4 false
    [(0xdff6ed0777946b50, .fork 41 44 61),
    (0x2000120000000000, .force 4 55 (.fork 6 5 54))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621082_800b00009802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621082_800b00009840d,
     True.intro⟩

public theorem win_1004888621080_800b000098029 : Winning 23 0x1004888621080 0x800b000098029 :=
  nodePacked 10 1 false
    [(0x11f0120010000050, .force 20 23 (.force 25 29 (.force 26 24 (.force 14 50 (.force 30 18 (.force 42 58 (.fork 62 2 46))))))),
    (0xee06ed0767946b00, .force 54 6 (.force 55 4 (.force 52 53 (.force 60 56 (.fork 44 28 41)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621480_800b00009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004888621480_800b00009802d,
     True.intro⟩

public theorem win_1004888621080_800b000098409 : Winning 23 0x1004888621080 0x800b000098409 :=
  nodePacked 5 1 false
    [(0x40000000000050, .force 29 25 (.force 28 30 (.fork 44 41 60))),
    (0xffb6ff0777946b00, .fork 6 4 54)]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10048886210a0_800b00009840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10048886210a0_800b00009840d,
     True.intro⟩

public theorem win_1005092800409_408040005710004 : Winning 23 0x1005092800409 0x408040005710004 :=
  nodePacked 62 1 false
    [(0x3bd6738d680a7bd2, .force 18 33 (.force 15 5 (.fork 63 43 47))),
    (0x20802200008020, .force 63 43 (.force 60 61 (.force 12 44 (.fork 29 30 46)))),
    (0x8000080000040000, .force 30 29 (.force 15 5 (.force 7 11 (.fork 39 37 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006000202709_2006010200d802 : Winning 23 0x1006000202709 0x2006010200d802 :=
  nodePacked 26 2 false
    [(0xaecc9090b9090074, .force 18 33 (.force 22 30 (.force 52 7 (.force 60 56 (.fork 20 23 40))))),
    (0x10000000000080, .force 55 4 (.force 18 33 (.force 22 30 (.force 6 54 (.force 23 20 (.force 36 39 (.force 31 16 (.force 19 27 (.force 51 35 (.force 34 17 (.force 49 50 (.fork 63 43 59)))))))))))),
    (0x5102600640460000, .force 31 16 (.force 39 36 (.force 55 4 (.force 23 7 (.force 19 27 (.force 35 51 (.fork 43 47 63))))))),
    (0x900000, .force 39 36 (.force 4 55 (.force 16 31 (.force 18 33 (.force 22 30 (.force 52 7 (.force 54 6 (.force 60 56 (.force 51 57 (.fork 17 19 34)))))))))),
    (0x800000000, .force 16 31 (.force 39 36 (.force 55 4 (.force 23 7 (.force 20 22 (.force 40 60 (.fork 24 28 56)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006004202709_2007010200d802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006004202709_200e010200d802,
     True.intro⟩

public theorem win_1006000712180_12001001809031 : Winning 23 0x1006000712180 0x12001001809031 :=
  nodePacked 10 1 false
    [(0x8400000a, .force 6 54 (.force 2 14 (.force 42 62 (.force 25 59 (.force 46 34 (.force 17 29 (.fork 19 18 28))))))),
    (0xe4000000004044, .force 26 31 (.force 18 30 (.force 3 33 (.force 11 9 (.fork 41 56 60))))),
    (0xff08ff8f7a0e0a00, .force 6 54 (.force 14 2 (.fork 26 31 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006000712180_12001005809011 : Winning 23 0x1006000712180 0x12001005809011 :=
  nodePacked 25 1 false
    [(0xefecef8fc8004a4e, .force 19 28 (.fork 17 18 29)),
    (0x10001000100c0400, .force 5 53 (.force 1 9 (.force 29 17 (.fork 61 41 45)))),
    (0x20020000, .force 42 59 (.force 54 6 (.force 62 2 (.force 58 50 (.fork 53 5 63)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006002712180_12001005809031,
     True.intro⟩

public theorem win_1006000a82228_8020020022409082 : Winning 23 0x1006000a82228 0x8020020022409082 :=
  nodePacked 46 0 false
    [(0x37d6309019134c51, .force 33 18 (.force 34 42 (.fork 35 32 51))),
    (0x48088d0d40000104, .force 31 27 (.force 39 36 (.force 18 33 (.fork 16 17 26)))),
    (0x204040000, .force 42 34 (.force 39 36 (.force 47 32 (.fork 35 43 51))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10a20302010e0_8020004082c0a018,
     True.intro⟩

public theorem win_1006000a82228_8020020082409082 : Winning 23 0x1006000a82228 0x8020020082409082 :=
  nodePacked 47 0 false
    [(0x7fd635075d174d55, .force 39 36 (.fork 35 43 51)),
    (0x8009800000000, .force 32 42 (.force 16 0 (.fork 18 17 33))),
    (0x80000000000, .force 33 18 (.force 35 51 (.fork 32 34 42)))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_101c80020440d_80e0404009842,
     transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_101c80020440d_1080e0404009042,
     True.intro⟩

public theorem win_1006000a82228_8020420002409082 : Winning 23 0x1006000a82228 0x8020420002409082 :=
  nodePacked 29 0 false
    [(0x7fd03d9751160d55, .force 51 35 (.force 31 27 (.force 26 16 (.fork 50 14 49)))),
    (0xc800800004000, .force 31 27 (.force 39 36 (.force 18 33 (.fork 16 17 26)))),
    (0x2000008010000, .force 35 51 (.force 39 36 (.force 47 43 (.force 33 18 (.fork 32 34 42))))),
    (0x4000000, .force 18 33 (.force 17 16 (.force 51 35 (.force 34 0 (.fork 50 2 49)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006020a82228_8020420082409082,
     True.intro⟩

end TicTacToe.Qubic
