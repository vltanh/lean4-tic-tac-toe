module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_16006c00002_100000800010808d : Winning 25 0x16006c00002 0x100000800010808d :=
  nodePacked 11 4 false
    [(0xefffde1f20267350, .force 27 24 (.fork 19 28 31)),
    (0x200090090000, .force 30 18 (.force 56 41 (.fork 24 8 27))),
    (0x9000000, .force 51 12 (.force 13 49 (.force 41 56 (.fork 9 5 57))))]
    [5, 10, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00802_10000080001080ad,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00802_100000800010848d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00802_100000804010808d,
     True.intro⟩

public theorem win_16006c00002_100000800010840d : Winning 25 0x16006c00002 0x100000800010840d :=
  nodePacked 5 4 false
    [(0x258000000000010, .force 27 24 (.fork 19 28 31)),
    (0x40, .force 14 50 (.fork 13 9 49)),
    (0xeda7de1fb12f7300, .force 6 54 (.fork 7 4 52)),
    (0x800, .force 7 52 (.fork 6 4 54)),
    (0x8000000, .force 51 12 (.fork 13 9 49)),
    (0x200000000000, .force 30 18 (.fork 13 9 49))]
    [7, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00022_100000800010848d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00022_100000804010840d,
     True.intro⟩

public theorem win_16006c00002_100000804010800d : Winning 25 0x16006c00002 0x100000804010800d :=
  nodePacked 45 4 false
    [(0xefffde1f20267350, .force 27 24 (.fork 19 28 31)),
    (0x91090800, .force 7 52 (.force 33 41 (.fork 49 13 17))),
    (0x8000000, .force 51 12 (.force 33 41 (.fork 49 13 17)))]
    [5, 7, 10] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426400010_8200008029121,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426400010_820000802b101,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426400010_8200008029501,
     True.intro⟩

public theorem win_16008c20020_1008008440108001 : Winning 25 0x16008c20020 0x1008008440108001 :=
  nodePacked 45 1 false
    [(0xeca6de0bb72d7f0e, .force 7 52 (.fork 6 4 54)),
    (0x1110010000000d0, .force 21 53 (.force 25 29 (.fork 19 28 31))),
    (0x200000000000000, .force 54 6 (.force 52 7 (.fork 53 21 55)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_28642300020_1208210008028001,
     True.intro⟩

public theorem win_16008c20020_1008208400108001 : Winning 25 0x16008c20020 0x1008208400108001 :=
  nodePacked 30 1 false
    [(0xedb7de1b33207fde, .force 18 26 (.fork 19 16 31)),
    (0x2000000840d0000, .force 54 6 (.force 53 21 (.fork 52 7 55)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16048c20020_1048208400108001,
     True.intro⟩

public theorem win_16008c20020_1048008400108001 : Winning 25 0x16008c20020 0x1048008400108001 :=
  nodePacked 57 1 false
    [(0xec06de1bb70d7f0e, .force 7 52 (.force 4 6 (.fork 21 53 55))),
    (0x1b10000002000d0, .force 19 31 (.force 25 28 (.force 9 41 (.fork 13 1 49))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym46 (by decide +kernel) (by decide +kernel) win_18443600400_1208000008128021,
     transportedSparse sym46 (by decide +kernel) (by decide +kernel) win_18443600400_1048000008128021,
     True.intro⟩

public theorem win_1600c200104_8000e0002004a00 : Winning 25 0x1600c200104 0x8000e0002004a00 :=
  nodePacked 57 0 false
    [(0xf5f6f00ff1df34fb, .force 39 36 (.fork 15 48 51)),
    (0x9000000008000, .force 39 36 (.force 55 4 (.force 31 16 (.fork 23 7 19)))),
    (0x9000000000, .force 16 31 (.force 48 15 (.force 0 32 (.fork 4 12 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600c200104_a000e0002004800 : Winning 25 0x1600c200104 0xa000e0002004800 :=
  nodePacked 9 0 false
    [(0xf0f6f00ff1df34fb, .force 15 48 (.fork 39 36 51)),
    (0x1009000008000, .force 4 55 (.force 5 53 (.force 12 0 (.fork 6 3 7)))),
    (0x408000000000000, .force 56 24 (.force 31 16 (.force 23 19 (.force 39 36 (.fork 55 4 7)))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1600c200304_b000e0002004800,
     True.intro⟩

public theorem win_1600c280100_8000e0082000a00 : Winning 25 0x1600c280100 0x8000e0082000a00 :=
  nodePacked 57 0 false
    [(0xf5f6f00f71d774ff, .force 39 36 (.fork 15 48 51)),
    (0x1009000008000, .force 4 55 (.force 0 12 (.force 20 60 (.force 5 53 (.force 22 23 (.fork 7 6 52)))))),
    (0x8000000000000, .force 24 56 (.force 36 39 (.fork 48 12 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600c280100_a000e0082000800 : Winning 25 0x1600c280100 0xa000e0082000800 :=
  nodePacked 9 0 false
    [(0xf0f6f00f71d774ff, .force 15 48 (.fork 39 36 51)),
    (0x401009000008000, .force 56 24 (.force 5 53 (.force 4 55 (.force 12 0 (.fork 6 3 7))))),
    (0x8000000000000, .force 36 39 (.force 48 15 (.fork 24 12 56)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1600c280300_b000e0082000800,
     True.intro⟩

public theorem win_16014200900_8000e000a010200 : Winning 25 0x16014200900 0x8000e000a010200 :=
  nodePacked 57 0 false
    [(0xf4f6f00fe0de64ff, .force 24 56 (.force 48 15 (.fork 36 12 39))),
    (0x1000000009000, .force 53 5 (.force 55 4 (.force 52 54 (.force 39 36 (.fork 7 22 23))))),
    (0x108009001000000, .force 5 53 (.force 15 48 (.force 0 10 (.fork 4 12 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1601c200100_8000e0002010a00 : Winning 25 0x1601c200100 0x8000e0002010a00 :=
  nodePacked 57 0 false
    [(0xf5f6f00fe1de74ff, .force 39 36 (.fork 15 48 51)),
    (0x1000000008000, .force 4 55 (.force 0 12 (.force 20 60 (.fork 36 39 52)))),
    (0x8009000000000, .force 15 48 (.force 5 53 (.force 0 10 (.fork 4 12 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1601c200100_a000e0002010800 : Winning 25 0x1601c200100 0xa000e0002010800 :=
  nodePacked 9 0 false
    [(0xf0f6f00fe1de74ff, .force 39 36 (.fork 15 48 51)),
    (0x400000000008000, .force 56 24 (.force 4 55 (.force 0 12 (.force 20 60 (.fork 36 39 52))))),
    (0x9009000000000, .force 5 53 (.force 13 1 (.force 14 50 (.force 12 15 (.fork 4 0 55)))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1601c200300_b000e0002010800,
     True.intro⟩

public theorem win_160404a0002_104800080010000d : Winning 25 0x160404a0002 0x104800080010000d :=
  nodePacked 57 4 false
    [(0xedb7fe97bba0fff0, .fork 18 16 26),
    (0x4050000, .force 33 49 (.force 41 45 (.fork 25 9 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_16082400c00_7000e0004080000 : Winning 25 0x16082400c00 0x7000e0004080000 :=
  nodePacked 59 0 false
    [(0x7077700f71b763ff, .force 51 12 (.force 63 55 (.force 15 47 (.fork 39 27 36)))),
    (0x8088809008009000, .force 13 49 (.force 9 8 (.force 7 52 (.force 5 1 (.fork 6 4 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16082400c00_d000e0004080000 : Winning 25 0x16082400c00 0xd000e0004080000 :=
  nodePacked 57 0 false
    [(0xe0b7f09f79b7e3bf, .force 54 6 (.fork 51 12 60)),
    (0x40000000000040, .force 13 49 (.force 12 51 (.force 15 14 (.fork 7 3 52)))),
    (0x1008000000001000, .force 54 6 (.force 52 7 (.force 49 13 (.fork 53 55 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16104a04000_1084000000118021 : Winning 25 0x16104a04000 0x1084000000118021 :=
  nodePacked 10 1 false
    [(0xeb7b5a9eaa4e3bde, .fork 42 47 58),
    (0x400840000000000, .fork 36 39 44)]
    [24, 28, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084000001118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084000010118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084000040118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084200000118021,
     True.intro⟩

public theorem win_16104a04000_1084000001118001 : Winning 25 0x16104a04000 0x1084000001118001 :=
  nodePacked 28 1 false
    [(0xef7bce0eaa4e3bde, .fork 36 39 44),
    (0x109000000400, .force 5 53 (.force 42 47 (.force 43 41 (.force 46 34 (.force 30 62 (.force 29 31 (.fork 63 3 12)))))))]
    [5, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16114a04000_1084000001118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16114a04000_1084000041118001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16114a04000_1084200001118001,
     True.intro⟩

public theorem win_16104a04000_1084000010118001 : Winning 25 0x16104a04000 0x1084000010118001 :=
  nodePacked 24 1 false
    [(0xef7bce0eaa4e2bde, .fork 36 39 44),
    (0x1000000400, .force 5 53 (.force 8 56 (.force 42 47 (.fork 25 27 59)))),
    (0x8000001000, .force 44 36 (.force 41 35 (.fork 42 43 47)))]
    [5, 30, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105a04000_1084000010118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105a04000_1084000050118001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105a04000_1084100010118001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16105a04000_1084200010118001,
     True.intro⟩

public theorem win_16104a04000_1084000040118001 : Winning 25 0x16104a04000 0x1084000040118001 :=
  nodePacked 45 1 false
    [(0xef7bce0eaa4e3bde, .fork 36 39 44),
    (0x109000000400, .force 5 53 (.force 41 33 (.fork 42 43 47)))]
    [5, 24, 28] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24434c00800_8104580000001048,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24434c00800_8104780000001008,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24434c00800_8104d80000001008,
     True.intro⟩

public theorem win_16104a04000_1084200000118001 : Winning 25 0x16104a04000 0x1084200000118001 :=
  nodePacked 30 1 false
    [(0xef7bce0eaa4e3bde, .fork 36 39 44),
    (0x109000000400, .force 5 53 (.force 42 47 (.fork 46 34 62)))]
    [5, 24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04000_1084200000118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04000_1084200001118001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04000_1084200010118001,
     True.intro⟩

public theorem win_1640c200008_80e8000408004 : Winning 25 0x1640c200008 0x80e8000408004 :=
  nodePacked 62 0 false
    [(0xbb037013f39f0b83, .force 55 4 (.force 50 14 (.force 54 58 (.fork 53 5 52)))),
    (0x4f0000000003470, .force 31 16 (.force 25 24 (.force 14 50 (.force 30 46 (.fork 29 17 28))))),
    (0x4000000004000, .force 55 4 (.force 25 24 (.force 17 29 (.force 16 31 (.force 18 19 (.force 33 48 (.fork 49 1 13)))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_1024442300080_18002004470001,
     transportedSparse sym78 (by decide +kernel) (by decide +kernel) win_1024442300080_180020044e0001,
     True.intro⟩

public theorem win_1640c200008_80e8800408000 : Winning 25 0x1640c200008 0x80e8800408000 :=
  nodePacked 47 0 false
    [(0xbff3701300903ff3, .force 25 24 (.force 17 29 (.force 16 31 (.force 18 19 (.fork 50 2 14))))),
    (0x40000e0074000, .force 4 55 (.force 24 25 (.force 5 53 (.force 8 56 (.force 12 0 (.fork 6 7 9)))))),
    (0x13080000, .force 5 53 (.force 4 55 (.force 16 31 (.force 50 14 (.force 2 18 (.force 0 1 (.force 32 48 (.force 36 44 (.fork 20 52 60)))))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24225480001_1040002270108,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24225480001_801040002270008,
     True.intro⟩

public theorem win_1640c200008_88e8000408000 : Winning 25 0x1640c200008 0x88e8000408000 :=
  nodePacked 35 0 false
    [(0x5000000054001, .force 25 24 (.force 17 29 (.force 33 32 (.fork 49 1 13)))),
    (0x3ff27010739a3ff2, .force 33 32 (.force 18 48 (.fork 50 2 14))),
    (0x300000000, .force 25 24 (.force 5 53 (.force 13 49 (.force 1 9 (.force 2 0 (.fork 50 14 18)))))),
    (0x8000000000000000, .force 31 16 (.force 33 32 (.force 50 14 (.fork 18 2 48))))]
    [2, 31, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16c0c200008_88e8000408004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16c0c200008_88e8080408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16c0c200008_40088e8000408000,
     True.intro⟩

public theorem win_1640c200008_40080e8000408000 : Winning 25 0x1640c200008 0x40080e8000408000 :=
  nodePacked 2 0 false
    [(0xbff37013f39b3ff3, .fork 50 14 18),
    (0x4000000044000, .force 1 0 (.force 5 53 (.force 13 9 (.fork 25 24 49))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1640c20000c_40080e8800408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1640c20000c_40088e8000408000,
     True.intro⟩

public theorem win_16800211040_1101100400421 : Winning 25 0x16800211040 0x1101100400421 :=
  nodePacked 15 1 false
    [(0xfffaee867b9e0b9e, .force 26 31 (.fork 14 13 50)),
    (0x4000084006000, .force 51 25 (.fork 3 9 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_16800211040_1101100408021 : Winning 25 0x16800211040 0x1101100408021 :=
  nodePacked 10 1 false
    [(0xfff6ee86ed966996, .force 51 25 (.fork 3 9 19)),
    (0x8000012080208, .force 26 31 (.fork 14 2 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_16840420002_104800000018000d : Winning 25 0x16840420002 0x104800000018000d :=
  nodePacked 57 4 false
    [(0xedb7ec06bfa5fff0, .force 44 41 (.fork 36 32 39)),
    (0x129100000000, .force 49 33 (.force 25 13 (.force 21 29 (.fork 53 5 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_17000628000_1048008400100021 : Winning 25 0x17000628000 0x1048008400100021 :=
  nodePacked 57 1 false
    [(0x120922002202, .force 26 48 (.force 16 31 (.fork 18 19 30))),
    (0xedb7ec02dd8d5ddc, .force 25 29 (.force 41 9 (.fork 44 32 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_17004281000_1000008012500009 : Winning 25 0x17004281000 0x1000008012500009 :=
  nodePacked 41 1 false
    [(0xffefc0fe8866ff4, .force 1 61 (.fork 48 15 24)),
    (0xe001000001008000, .force 16 31 (.fork 44 32 35)),
    (0x10000, .force 24 48 (.force 32 44 (.fork 56 8 11)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2410ea08000_80008c200100000b,
     True.intro⟩

public theorem win_17004281000_1000028012500001 : Winning 25 0x17004281000 0x1000028012500001 :=
  nodePacked 3 1 false
    [(0xeffefc0fe8866db6, .force 9 6 (.fork 48 15 24)),
    (0x10040, .force 24 48 (.force 32 44 (.force 35 51 (.force 34 33 (.fork 42 46 47))))),
    (0x1000001008000, .force 16 31 (.force 4 55 (.force 5 53 (.fork 6 7 9))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_17004281008_1000028012500201,
     True.intro⟩

public theorem win_18443600000_1008000008128021 : Winning 25 0x18443600000 0x1008000008128021 :=
  nodePacked 10 1 false
    [(0xedb7fe7300807bd6, .force 28 19 (.force 31 29 (.fork 26 16 18))),
    (0x8b40d0008, .force 8 56 (.force 42 59 (.force 46 38 (.fork 62 2 14))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18443600400_1048000008128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18443600400_1208000008128021,
     True.intro⟩

public theorem win_18443600000_1008000008128401 : Winning 25 0x18443600000 0x1008000008128401 :=
  nodePacked 5 1 false
    [(0xedb7fe7300807bd6, .force 28 19 (.force 31 29 (.fork 26 16 18))),
    (0x8b40d0008, .force 37 53 (.force 7 52 (.force 38 36 (.fork 4 6 55))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18443600020_1048000008128401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18443600020_1208000008128401,
     True.intro⟩

public theorem win_18443600000_1048000008128001 : Winning 25 0x18443600000 0x1048000008128001 :=
  nodePacked 57 1 false
    [(0xe4b7f07bb48d70de, .force 41 9 (.force 42 43 (.fork 8 56 59))),
    (0x9000e0000000b00, .force 28 19 (.force 31 29 (.fork 26 16 18)))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_18446a00020_1208000008128401,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_18446a00020_1048000008128401,
     True.intro⟩

public theorem win_18443600000_1208000008128001 : Winning 25 0x18443600000 0x1208000008128001 :=
  nodePacked 54 1 false
    [(0xe4b7ba3bb48d7a9e, .force 38 6 (.force 42 46 (.fork 8 56 59))),
    (0x900444000000140, .force 28 19 (.force 31 29 (.fork 26 16 18)))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_18446a00400_1208000008128021,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_18446a00400_1048000008128021,
     True.intro⟩

public theorem win_20802642001_80400041a0408 : Winning 25 0x20802642001 0x80400041a0408 :=
  nodePacked 58 1 false
    [(0x2200000000000222, .force 38 44 (.force 55 4 (.force 37 49 (.force 33 45 (.force 34 32 (.force 50 2 (.fork 54 6 62))))))),
    (0xd9f7f9f7f981d9d4, .force 1 61 (.fork 9 5 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_20802642001_4080400041a0008 : Winning 25 0x20802642001 0x4080400041a0008 :=
  nodePacked 10 1 false
    [(0x27002200008022, .force 9 57 (.force 38 44 (.force 4 55 (.fork 8 11 12)))),
    (0xfbd0f9d5f9815bd4, .force 37 49 (.fork 5 15 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_20804248201_b000200080828 : Winning 25 0x20804248201 0xb000200080828 :=
  nodePacked 50 1 false
    [(0xfff0edb5fbd135d4, .fork 38 14 44),
    (0x104000024000, .force 1 61 (.force 31 16 (.fork 63 42 47)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301c02_10000180bd,
     True.intro⟩

public theorem win_20804248201_b000200080c08 : Winning 25 0x20804248201 0xb000200080c08 :=
  nodePacked 50 1 false
    [(0xfff0edb5fbd131f4, .fork 38 14 44),
    (0x104000024000, .force 1 61 (.force 31 16 (.fork 63 42 47)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301c02_10180bd,
     True.intro⟩

public theorem win_20804248201_d000200080828 : Winning 25 0x20804248201 0xd000200080828 :=
  nodePacked 49 1 false
    [(0x7ff079f57bd275d6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 61 1 (.fork 57 25 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_20804248201_d000200080c08 : Winning 25 0x20804248201 0xd000200080c08 :=
  nodePacked 49 1 false
    [(0x7ff079f57bd271f6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 61 1 (.fork 57 25 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_20806201401_80400010b0208 : Winning 25 0x20806201401 0x80400010b0208 :=
  nodePacked 18 1 false
    [(0xff77e9b7e8c0e8e6, .force 38 44 (.fork 4 8 55)),
    (0x80104000000110, .force 15 5 (.force 13 14 (.fork 37 48 49)))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20806241401_80400011b0208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20806241401_80400110b0208,
     True.intro⟩

public theorem win_20806221020_8006020080209 : Winning 25 0x20806221020 0x8006020080209 :=
  nodePacked 59 1 false
    [(0x804, .force 1 61 (.force 8 42 (.force 24 27 (.force 40 56 (.force 36 48 (.force 32 44 (.fork 33 34 49))))))),
    (0xf6f7f507d0d5e5d0, .force 11 56 (.fork 27 24 43)),
    (0x80009000000, .force 56 11 (.force 58 57 (.fork 42 8 10))),
    (0x100000000000000, .force 27 24 (.force 43 11 (.fork 42 8 40)))]
    [1, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_102e400202800_8041a04008088,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_102e400202800_408041204008088,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_102e400202800_8041204008488,
     True.intro⟩

public theorem win_20807a08000_1208000088480008 : Winning 25 0x20807a08000 0x1208000088480008 :=
  nodePacked 54 0 false
    [(0xed36ed0760176f07, .force 38 44 (.force 55 4 (.force 39 7 (.fork 37 36 48)))),
    (0x8010d0100010f0, .force 61 1 (.force 29 17 (.force 13 45 (.fork 37 48 49)))),
    (0x1002000000000, .force 61 1 (.force 29 17 (.force 13 45 (.force 14 12 (.fork 38 44 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20812049001_12080000004b0008 : Winning 25 0x20812049001 0x12080000004b0008 :=
  nodePacked 54 1 false
    [(0xeda2ed87e0b00f76, .force 14 13 (.force 38 44 (.force 26 50 (.force 48 37 (.fork 24 27 36))))),
    (0x1510700d006080, .force 8 4 (.force 42 59 (.force 43 40 (.force 47 39 (.fork 63 21 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20906208200_8200846480000000 : Winning 25 0x20906208200 0x8200846480000000 :=
  nodePacked 46 0 false
    [(0x70e7390270977577, .force 11 56 (.force 3 7 (.force 51 19 (.fork 27 24 39)))),
    (0x18000009480088, .force 11 56 (.force 1 61 (.force 5 13 (.fork 10 0 8)))),
    (0xd00000000000800, .force 27 24 (.force 1 61 (.force 13 5 (.force 12 14 (.force 3 6 (.fork 51 19 39))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_26018210028_28000847480000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_26018210028_280008074c0000,
     True.intro⟩

public theorem win_20906208200_8200847080000000 : Winning 25 0x20906208200 0x8200847080000000 :=
  nodePacked 39 0 false
    [(0x7df7790070df7dff, .force 34 33 (.fork 27 24 51)),
    (0x8000209000000, .force 1 61 (.force 11 56 (.force 5 13 (.fork 10 0 8))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_26001291020_102010001e440000,
     True.intro⟩

public theorem win_20906208200_820084e080000000 : Winning 25 0x20906208200 0x820084e080000000 :=
  nodePacked 36 0 false
    [(0x74ff2002705774ff, .force 24 27 (.force 56 11 (.fork 40 8 44))),
    (0x900590009880900, .force 34 33 (.force 1 61 (.force 5 13 (.force 0 10 (.fork 17 29 51)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21906208200_820084e480000000,
     True.intro⟩

public theorem win_20a04208201_90000000d0828 : Winning 25 0x20a04208201 0x90000000d0828 :=
  nodePacked 17 1 false
    [(0xfdf0fdf5d9d075d6, .fork 25 29 57),
    (0x204000022000000, .force 49 1 (.force 34 32 (.force 38 44 (.fork 42 46 63))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04228201_b0000000d0828,
     True.intro⟩

public theorem win_20a04208201_90000000d0c08 : Winning 25 0x20a04208201 0x90000000d0c08 :=
  nodePacked 17 1 false
    [(0xfdf0fdf5d9d071f6, .fork 25 29 57),
    (0x204000022000000, .force 49 1 (.force 34 32 (.force 38 44 (.fork 42 46 63))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04228201_b0000000d0c08,
     True.intro⟩

public theorem win_20a04208201_b0000000c0828 : Winning 25 0x20a04208201 0xb0000000c0828 :=
  nodePacked 50 1 false
    [(0xfff0edb5fbd035d6, .fork 38 14 44),
    (0x104000024000, .force 16 31 (.force 32 34 (.force 42 63 (.fork 37 45 47))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301822_100001c48d,
     True.intro⟩

public theorem win_20a04208201_b0000000c0c08 : Winning 25 0x20a04208201 0xb0000000c0c08 :=
  nodePacked 50 1 false
    [(0xfff0edb5fbd031f6, .fork 38 14 44),
    (0x104000024000, .force 16 31 (.force 1 61 (.force 5 13 (.fork 37 45 53))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301822_101c48d,
     True.intro⟩

public theorem win_20a04208201_d0000000c0828 : Winning 25 0x20a04208201 0xd0000000c0828 :=
  nodePacked 49 1 false
    [(0x20002, .force 16 31 (.force 37 45 (.fork 25 13 57))),
    (0xdff0fdf0fbd075d4, .force 34 32 (.fork 1 17 61)),
    (0x2000000100010000, .force 17 1 (.fork 25 29 57))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_10040043010a2_1000018e0d,
     True.intro⟩

public theorem win_20a04208201_d0000000c0c08 : Winning 25 0x20a04208201 0xd0000000c0c08 :=
  nodePacked 49 1 false
    [(0x20002, .force 16 31 (.force 37 45 (.fork 25 13 57))),
    (0xdff0fdf0fbd071f4, .force 34 32 (.fork 1 17 61)),
    (0x2000000100010000, .force 17 1 (.fork 25 29 57))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_10040043010a2_1018e0d,
     True.intro⟩

public theorem win_20c06201200_8200446120000000 : Winning 25 0x20c06201200 0x8200446120000000 :=
  nodePacked 47 0 false
    [(0x70ff3002d0dfe4ff, .force 11 56 (.force 27 24 (.fork 43 39 59))),
    (0xd00090009000900, .force 3 6 (.force 22 60 (.fork 19 28 51))),
    (0x1000000000, .force 39 43 (.force 27 24 (.force 51 15 (.fork 3 6 19))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_26001298020_2800801e440000,
     True.intro⟩

public theorem win_20c06201200_8200447020000000 : Winning 25 0x20c06201200 0x8200447020000000 :=
  nodePacked 39 0 false
    [(0x70ff3002d0dfe4ff, .force 11 56 (.force 27 24 (.fork 43 47 59))),
    (0xd00010109000900, .force 47 43 (.force 3 6 (.force 22 60 (.fork 19 28 51)))),
    (0x880000000000, .force 32 33 (.force 3 6 (.force 51 19 (.fork 27 15 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c06201200_820044e020000000 : Winning 25 0x20c06201200 0x820044e020000000 :=
  nodePacked 36 0 false
    [(0x7dfe3902d0dfedff, .fork 24 27 48),
    (0x1800009000000, .force 32 33 (.force 3 6 (.force 44 40 (.fork 60 22 28))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21c06201200_820044e120000000,
     True.intro⟩

public theorem win_21806201020_800e008080208 : Winning 25 0x21806201020 0x800e008080208 :=
  nodePacked 15 0 false
    [(0x7ff7390651d06dd7, .force 31 16 (.force 63 47 (.fork 29 17 46))),
    (0x8000c40120070000, .force 0 10 (.force 8 4 (.force 56 11 (.fork 24 40 48))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21806209020_800e088080208,
     True.intro⟩

public theorem win_21904602000_8ce400000002 : Winning 25 0x21904602000 0x8ce400000002 :=
  nodePacked 46 0 false
    [(0x8000110000900001, .force 30 18 (.force 14 62 (.force 15 12 (.fork 60 3 45)))),
    (0x100000000000000c, .force 40 44 (.force 16 31 (.force 56 11 (.force 24 8 (.fork 20 23 28))))),
    (0x6fff2002fb0fdff0, .force 40 44 (.force 60 3 (.fork 20 0 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_21904602000_20008ce400000000 : Winning 25 0x21904602000 0x20008ce400000000 :=
  nodePacked 46 0 false
    [(0x9000000000000009, .force 23 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0x4fff2002fb0fdff6, .force 40 44 (.force 60 3 (.fork 20 0 23))),
    (0x110000900000, .force 3 60 (.force 18 30 (.force 48 33 (.fork 16 0 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22800e18000_8088000004180088 : Winning 25 0x22800e18000 0x8088000004180088 :=
  nodePacked 59 0 false
    [(0x427000000000421, .force 38 44 (.force 39 36 (.force 47 43 (.force 33 45 (.fork 32 34 42))))),
    (0x7350ddd0fb067b56, .force 33 45 (.force 32 34 (.force 0 48 (.fork 5 10 53)))),
    (0x200700000000, .force 5 53 (.force 1 61 (.force 13 9 (.force 12 14 (.force 0 10 (.force 8 4 (.fork 25 42 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22800e18000_8808000004180088 : Winning 25 0x22800e18000 0x8808000004180088 :=
  nodePacked 55 0 false
    [(0x7777ed97fb067f67, .fork 38 4 44),
    (0x104000000010, .force 5 53 (.force 33 45 (.force 32 34 (.fork 0 10 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22804600102_2108044000081008 : Winning 25 0x22804600102 0x2108044000081008 :=
  nodePacked 25 0 false
    [(0xdcd5b993f997cc95, .force 5 53 (.fork 9 13 57)),
    (0x222000000000020, .force 16 31 (.force 33 45 (.force 48 15 (.fork 32 0 34)))),
    (0x40, .force 9 57 (.force 10 11 (.force 15 48 (.fork 5 0 13)))),
    (0x2000, .force 9 57 (.force 10 11 (.force 15 48 (.fork 5 0 53))))]
    [9, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22806600102_2108044000081208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22806600102_2108044400081008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22806600102_2108444000081008,
     True.intro⟩

public theorem win_22804600102_2108044002080008 : Winning 25 0x22804600102 0x2108044002080008 :=
  nodePacked 12 0 false
    [(0xdcd4b993f9970cd5, .force 5 53 (.force 13 9 (.fork 15 14 48))),
    (0x22300000000e220, .force 4 0 (.force 20 23 (.fork 52 7 36)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22804601102_2108044402080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22804601102_2108444002080008,
     True.intro⟩

end TicTacToe.Qubic
