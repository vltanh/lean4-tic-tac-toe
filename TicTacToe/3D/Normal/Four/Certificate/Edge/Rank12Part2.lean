module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1004107409023_8043008312414 : Winning 21 0x1004107409023 0x8043008312414 :=
  nodePacked 52 3 false
    [(0xeea6eb8ee0864b88, .force 6 54 (.force 60 56 (.fork 28 19 44))),
    (0x40000000000040, .force 14 50 (.force 60 56 (.fork 30 18 45))),
    (0x1100100010080000, .force 18 30 (.force 3 33 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004107409023_18043008212414 : Winning 21 0x1004107409023 0x18043008212414 :=
  nodePacked 20 3 false
    [(0xefe6e08ee0860b88, .force 60 40 (.fork 28 19 44)),
    (0x40, .force 14 50 (.force 60 40 (.fork 30 18 45))),
    (0x1b0010084000, .force 6 54 (.force 18 30 (.fork 3 9 33))),
    (0x1000000000000000, .force 18 30 (.force 3 33 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100428722100a_a02b028450001 : Winning 21 0x100428722100a 0xa02b028450001 :=
  nodePacked 15 2 false
    [(0xffe0fd0d50980f74, .fork 14 13 50),
    (0x14000000006000, .force 7 11 (.force 4 55 (.fork 6 5 9)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100428722900a_a02b028450081,
     True.intro⟩

public theorem win_100430242c00b_400a072000052204 : Winning 21 0x100430242c00b 0x400a072000052204 :=
  nodePacked 43 4 false
    [(0x1ff4d090dd081df0, .force 34 35 (.force 21 29 (.fork 23 20 63))),
    (0xa000200820b00000, .force 6 54 (.force 5 10 (.fork 7 4 11))),
    (0x400000000, .force 50 26 (.force 21 29 (.fork 23 20 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100430242c00b_400a0e2000052204 : Winning 21 0x100430242c00b 0x400a0e2000052204 :=
  nodePacked 40 4 false
    [(0x8ff45010dd081df0, .force 34 35 (.force 21 29 (.fork 20 23 60))),
    (0x3000200020b00000, .force 28 19 (.force 36 44 (.force 24 12 (.fork 26 27 50)))),
    (0x808c00000000, .force 50 26 (.force 21 29 (.fork 20 23 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100430602d003_e063000212208 : Winning 21 0x100430602d003 0xe063000212208 :=
  nodePacked 60 2 false
    [(0xeec0f884f0040cc4, .force 40 20 (.force 24 27 (.fork 8 4 56))),
    (0x110000009900110, .force 30 45 (.force 22 18 (.fork 28 19 44))),
    (0x480000, .force 35 34 (.force 8 4 (.force 24 27 (.fork 40 20 56)))),
    (0x20000000000000, .force 5 10 (.force 40 20 (.force 24 27 (.fork 8 4 56))))]
    [5, 35, 40] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_10262b0708008_b010200046843001,
     transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_10262b0708008_9010200047843001,
     transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_10262b0708008_9010200046843011,
     True.intro⟩

public theorem win_100440215a00d_c020304e04042 : Winning 21 0x100440215a00d 0xc020304e04042 :=
  nodePacked 61 4 false
    [(0xcef0dcb8990817b0, .force 45 29 (.fork 60 30 40)),
    (0x20000, .force 49 37 (.force 45 29 (.fork 60 30 40))),
    (0x1000210060000000, .force 37 49 (.force 17 19 (.force 36 39 (.fork 24 12 28)))),
    (0x2000000000000, .force 17 19 (.force 45 29 (.fork 60 30 40))),
    (0x100000000000000, .force 11 7 (.force 45 29 (.fork 60 30 40)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1015082ea8002_104800803c10008d,
     True.intro⟩

public theorem win_100440215a00d_200c000304e04042 : Winning 21 0x100440215a00d 0x200c000304e04042 :=
  nodePacked 41 4 false
    [(0x8ff2b0b831001fb0, .force 17 19 (.force 42 46 (.fork 40 43 60))),
    (0x880a0000, .force 49 37 (.force 42 46 (.fork 40 43 60))),
    (0x50004d0040000000, .force 44 35 (.force 24 28 (.force 36 12 (.fork 37 39 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100440285a00d_c020304704042 : Winning 21 0x100440285a00d 0xc020304704042 :=
  nodePacked 61 4 false
    [(0xef0d0b8990817b0, .force 45 29 (.force 63 43 (.fork 60 30 62))),
    (0x20000, .force 49 37 (.force 45 29 (.force 63 43 (.fork 53 57 58)))),
    (0xd0002c0060000000, .force 37 49 (.force 17 19 (.force 39 36 (.fork 7 11 55)))),
    (0x2010000000000, .force 17 19 (.force 45 29 (.force 60 30 (.fork 63 43 62)))),
    (0x100000000000000, .force 11 7 (.force 43 63 (.force 59 27 (.fork 42 8 46))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1015082ea8004_104800803c10008b,
     True.intro⟩

public theorem win_100440285a00d_200c000304704042 : Winning 21 0x100440285a00d 0x200c000304704042 :=
  nodePacked 41 4 false
    [(0x1ff2b0b8b9001fb0, .force 17 19 (.force 42 46 (.fork 43 40 63))),
    (0x20000, .force 49 37 (.force 42 46 (.fork 43 40 63))),
    (0xc0004d0040080000, .force 9 57 (.force 10 5 (.fork 11 7 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004c05a19004_80032880e000b : Winning 21 0x1004c05a19004 0x80032880e000b :=
  nodePacked 49 4 false
    [(0xfff4dd8162006ff0, .fork 20 22 28),
    (0x200010500000, .force 41 44 (.fork 14 13 50))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3004c05a19004_80232880e000b,
     True.intro⟩

public theorem win_1005018601189_1110010087110810 : Winning 21 0x1005018601189 0x1110010087110810 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .fork 6 9 54),
    (0xceeefcaf608ee660, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1006092444601_4180529b008 : Winning 21 0x1006092444601 0x4180529b008 :=
  nodePacked 51 1 false
    [(0xfeb6fa87689200b2, .force 11 8 (.fork 6 2 54)),
    (0x140010000000944, .force 7 52 (.force 17 34 (.force 49 50 (.force 33 1 (.fork 41 45 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006092444601_804100529b008 : Winning 21 0x1006092444601 0x804100529b008 :=
  nodePacked 35 1 false
    [(0xfcf6e807609200f6, .force 11 8 (.fork 41 44 57)),
    (0x300130000000900, .force 7 52 (.fork 6 2 54))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006892444601_804100d29b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006892444601_804900529b008,
     True.intro⟩

public theorem win_1006094222608_2810a49d001 : Winning 21 0x1006094222608 0x2810a49d001 :=
  nodePacked 51 1 false
    [(0x820080000000922, .force 4 55 (.force 18 33 (.force 50 49 (.force 34 2 (.fork 42 46 58))))),
    (0xf7d6f51e619400d4, .force 8 11 (.fork 5 1 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006094222608_802810249d001 : Winning 21 0x1006094222608 0x802810249d001 :=
  nodePacked 27 1 false
    [(0x22, .force 58 42 (.force 63 53 (.force 43 23 (.fork 11 8 59)))),
    (0x7756fd1e61140944, .force 4 55 (.fork 5 1 53)),
    (0x88a0000000800090, .force 8 11 (.force 1 5 (.fork 33 18 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100609c220608_802810249d001 : Winning 21 0x100609c220608 0x802810249d001 :=
  nodePacked 13 1 false
    [(0x22, .force 58 42 (.force 63 53 (.force 43 23 (.fork 11 8 59)))),
    (0x7756fd1e61140944, .force 4 55 (.fork 5 1 53)),
    (0x88a0000000800090, .force 8 11 (.force 1 5 (.fork 33 18 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006220601684_1200040202a03b : Winning 21 0x1006220601684 0x1200040202a03b :=
  nodePacked 51 6 false
    [(0xffe4ff09dc9d4940, .fork 36 24 39),
    (0x9001000000, .force 20 23 (.fork 6 14 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006220601684_1a00000202a03b : Winning 21 0x1006220601684 0x1a00000202a03b :=
  nodePacked 34 6 false
    [(0xffe4ff01d4954940, .fork 36 24 39),
    (0x1080000, .force 35 32 (.fork 46 42 63)),
    (0x8000000, .force 39 36 (.force 20 23 (.fork 46 42 63))),
    (0x1000000000, .force 20 23 (.fork 46 42 63))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006620601684_1a00080202a03b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006620601684_1a00800202a03b,
     True.intro⟩

public theorem win_100640211b005_a040105e04440 : Winning 21 0x100640211b005 0xa040105e04440 :=
  nodePacked 58 1 false
    [(0x400020000000a, .force 36 39 (.fork 4 8 52)),
    (0xfbf0fb98f80a0bb0, .force 18 50 (.fork 3 1 33))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_104213820d041_8040804047512400,
     True.intro⟩

public theorem win_100640211b005_a040105e44040 : Winning 21 0x100640211b005 0xa040105e44040 :=
  nodePacked 30 1 false
    [(0xebf4da9ab80a0bba, .fork 60 40 45),
    (0x1400210000000000, .force 10 5 (.force 36 39 (.fork 4 8 52)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100644211b005_a040105e44440,
     True.intro⟩

public theorem win_100640281b005_a040105704440 : Winning 21 0x100640281b005 0xa040105704440 :=
  nodePacked 58 1 false
    [(0x400020000000a, .force 63 53 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))),
    (0xfbf0fb98f80a0bb0, .force 18 50 (.fork 3 1 33))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_b01604200884c_40e040c443480,
     True.intro⟩

public theorem win_100640281b005_a040105744040 : Winning 21 0x100640281b005 0xa040105744040 :=
  nodePacked 30 1 false
    [(0x400000000000002, .force 10 5 (.force 39 36 (.force 7 55 (.force 11 3 (.fork 8 4 9))))),
    (0x8, .force 45 60 (.force 41 33 (.force 29 61 (.force 31 28 (.fork 63 46 47))))),
    (0xebf4f992b8020990, .force 1 3 (.fork 5 9 10)),
    (0x1000020800080220, .force 39 36 (.force 7 55 (.fork 3 1 11)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100644281b005_a040105744440,
     True.intro⟩

public theorem win_100644201b005_a040105644440 : Winning 21 0x100644201b005 0xa040105644440 :=
  nodePacked 58 1 false
    [(0x59d43b9a080a0bba, .force 63 53 (.force 29 46 (.fork 31 28 47))),
    (0xa220c000b0000000, .force 60 45 (.force 4 8 (.force 36 39 (.fork 20 40 52))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_104213824d001_8000804047512440,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_104213824d001_8040804047512400,
     True.intro⟩

public theorem win_100644201b005_a040105744040 : Winning 21 0x100644201b005 0xa040105744040 :=
  nodePacked 23 1 false
    [(0x400000000000002, .force 10 5 (.force 39 36 (.force 7 55 (.force 11 3 (.fork 8 4 9))))),
    (0x8, .force 45 60 (.force 41 33 (.force 29 61 (.force 31 28 (.fork 63 46 47))))),
    (0xebf4f992b8020990, .force 1 3 (.fork 5 9 10)),
    (0x1000020800080220, .force 39 36 (.force 7 55 (.fork 3 1 11)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100644281b005_a040105744440,
     True.intro⟩

public theorem win_100644201b005_a040105e44040 : Winning 21 0x100644201b005 0xa040105e44040 :=
  nodePacked 20 1 false
    [(0xebf4da9ab80a0bba, .fork 60 40 45),
    (0x1400210000000000, .force 10 5 (.force 36 39 (.fork 4 8 52)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100644211b005_a040105e44440,
     True.intro⟩

public theorem win_100688aa4000a_808a888204488000 : Winning 21 0x100688aa4000a 0x808a888204488000 :=
  nodePacked 59 0 false
    [(0x5774651571137ff5, .fork 41 44 61),
    (0x2000120000000000, .force 2 0 (.force 34 50 (.fork 42 8 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006892440601_804100529b008 : Winning 21 0x1006892440601 0x804100529b008 :=
  nodePacked 14 1 false
    [(0xfcf6e807609200f6, .force 11 8 (.fork 41 44 57)),
    (0x300130000000900, .force 7 52 (.fork 6 2 54))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006892444601_804100d29b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006892444601_804900529b008,
     True.intro⟩

public theorem win_1006892440601_804100d299008 : Winning 21 0x1006892440601 0x804100d299008 :=
  nodePacked 39 1 false
    [(0xfcf6e807609200f6, .force 11 8 (.fork 41 44 57)),
    (0x300110000000900, .force 7 52 (.force 13 49 (.force 5 1 (.fork 6 4 54)))),
    (0x20000004000, .force 13 49 (.force 6 54 (.force 7 52 (.fork 5 1 4))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100e892440601_804100d29b008,
     True.intro⟩

public theorem win_1006892440601_8049005299008 : Winning 21 0x1006892440601 0x8049005299008 :=
  nodePacked 27 1 false
    [(0xfcf6e807609200f6, .force 11 8 (.fork 41 44 57)),
    (0x100130000000900, .force 7 52 (.force 13 49 (.force 6 54 (.fork 5 1 4)))),
    (0x200000000004000, .force 13 49 (.force 5 1 (.force 7 52 (.fork 6 4 54))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100689a440601_804900529b008,
     True.intro⟩

public theorem win_1008a86111009_8020108ee8002 : Winning 21 0x1008a86111009 0x8020108ee8002 :=
  nodePacked 61 2 false
    [(0xdff6fd6460006ff4, .fork 24 28 36),
    (0x1011000000, .force 9 6 (.force 8 4 (.force 10 11 (.fork 42 58 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1009380620809_800720088d0082 : Winning 21 0x1009380620809 0x800720088d0082 :=
  nodePacked 43 2 false
    [(0xff7e70407710f774, .fork 35 34 47),
    (0x800c00000000, .force 12 24 (.force 8 4 (.fork 9 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a00264220b_a02020c019824 : Winning 21 0x100a00264220b 0xa02020c019824 :=
  nodePacked 56 4 false
    [(0xe6e4f55df19a4550, .fork 52 7 60),
    (0x1010000000000080, .force 23 20 (.fork 63 42 43))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_206308202840b_9000205313824,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_206308202840b_9000215213824,
     True.intro⟩

public theorem win_100a00264220b_10a02020c019024 : Winning 21 0x100a00264220b 0x10a02020c019024 :=
  nodePacked 11 4 false
    [(0xfe64fd5df10a4550, .force 7 52 (.fork 23 20 55)),
    (0x90000000900080, .force 8 10 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a0be202001_8002001141439020 : Winning 21 0x100a0be202001 0x8002001141439020 :=
  nodePacked 41 1 false
    [(0x5ffccc4c00904fdc, .fork 45 33 61),
    (0x40000, .force 19 23 (.fork 61 1 45)),
    (0x200000000, .force 1 61 (.force 11 56 (.force 59 43 (.force 8 42 (.fork 9 10 57))))),
    (0x2000000000000000, .force 11 56 (.force 59 43 (.force 8 42 (.fork 9 10 57))))]
    [1, 19, 40, 44, 45] (by decide +kernel)
    ⟨moveForcesPacked 33 45 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1016081019589_1100849106004870),
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1016081019509_1100849106104030,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1016081019509_1100849906004030,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1016081019509_11008c9106004030,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1016081019509_1100849106004830,
     True.intro⟩

public theorem win_1014426c00203_b0004e0000241048 : Winning 21 0x1014426c00203 0xb0004e0000241048 :=
  nodePacked 62 2 false
    [(0xffea09bc91b4994, .force 5 13 (.fork 15 10 37)),
    (0x10200000a420, .force 28 19 (.force 24 27 (.fork 16 20 32)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_18256000a40c08_1101028144508021,
     True.intro⟩

public theorem win_101481a621002_98800002109010d : Winning 21 0x101481a621002 0x98800002109010d :=
  nodePacked 63 4 false
    [(0x6206ecb7c494eef0, .force 58 53 (.fork 44 41 60)),
    (0x1070120000000000, .force 49 33 (.force 37 13 (.force 39 36 (.force 47 43 (.fork 15 26 31)))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_9148083401031_4020407470300100,
     True.intro⟩

public theorem win_101481a621002_818800002109010d : Winning 21 0x101481a621002 0x818800002109010d :=
  nodePacked 59 4 false
    [(0x7676e0b7c4946070, .force 43 11 (.fork 41 42 44)),
    (0x80000008e80, .force 23 20 (.force 33 49 (.force 32 34 (.fork 44 36 41)))),
    (0x20000000000, .force 23 20 (.force 33 49 (.force 32 34 (.fork 44 36 60)))),
    (0x40000000000, .force 43 11 (.fork 41 44 61)),
    (0x100000000000, .force 43 11 (.fork 41 42 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_101481a621004_98800002109010b : Winning 21 0x101481a621004 0x98800002109010b :=
  nodePacked 63 4 false
    [(0x6076ecb7c494eef0, .fork 44 41 60),
    (0x1200120000000000, .force 58 53 (.force 54 6 (.fork 62 42 50)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_b204114248208_20402b203130010,
     True.intro⟩

public theorem win_101481a621004_818800002109010b : Winning 21 0x101481a621004 0x818800002109010b :=
  nodePacked 59 4 false
    [(0x6676e4b7c414eef0, .fork 44 41 60),
    (0x1000100000800000, .force 43 11 (.fork 42 41 62)),
    (0x20000000000, .force 23 20 (.force 42 62 (.force 34 46 (.force 32 33 (.fork 44 36 60))))),
    (0x80000000000, .force 23 20 (.force 42 62 (.force 34 46 (.force 32 33 (.fork 44 36 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1015082ea8000_100800803c10008b : Winning 21 0x1015082ea8000 0x100800803c10008b :=
  nodePacked 2 4 false
    [(0xdb6e02640047f70, .force 44 32 (.force 42 62 (.fork 41 35 43))),
    (0x10000, .force 24 12 (.force 44 32 (.force 42 62 (.fork 8 56 59)))),
    (0x2000000001000000, .force 16 18 (.force 44 32 (.force 41 35 (.fork 42 43 62)))),
    (0xc0001e0900000000, .force 12 24 (.force 16 18 (.force 14 13 (.fork 6 10 54)))),
    (0x200000000000000, .force 54 6 (.force 62 42 (.force 58 50 (.fork 63 47 53))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1015082ea8004_104800803c10008b,
     True.intro⟩

public theorem win_1015082ea8000_100800803c10008d : Winning 21 0x1015082ea8000 0x100800803c10008d :=
  nodePacked 1 4 false
    [(0xcdb6ec2640047f70, .force 44 32 (.fork 41 35 61)),
    (0x10000, .force 24 12 (.force 44 32 (.fork 41 35 61))),
    (0x1000000, .force 16 18 (.force 44 32 (.fork 41 35 61))),
    (0x2000120900000000, .force 12 24 (.force 16 18 (.force 13 14 (.fork 49 33 37)))),
    (0x200000000000000, .force 54 6 (.force 44 32 (.fork 41 35 61)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1015082ea8002_104800803c10008d,
     True.intro⟩

public theorem win_1015082ea8000_104800803c100089 : Winning 21 0x1015082ea8000 0x104800803c100089 :=
  nodePacked 57 1 false
    [(0xedb6ec2640047d70, .force 44 32 (.fork 41 9 35)),
    (0x20101000200, .force 16 18 (.force 63 47 (.force 53 58 (.force 49 61 (.fork 37 5 13))))),
    (0x10000, .force 24 12 (.force 44 32 (.fork 41 9 35))),
    (0x100800000000, .force 12 24 (.force 16 18 (.force 55 4 (.force 41 9 (.force 13 14 (.force 49 37 (.fork 61 1 53)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_108c032718200_b0100010058a1048,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_108c032718200_d0100010058a1048,
     True.intro⟩

public theorem win_1015600e88004_104e00800012008b : Winning 21 0x1015600e88004 0x104e00800012008b :=
  nodePacked 57 4 false
    [(0xadb0ea20ff057f70, .force 62 42 (.fork 32 35 44)),
    (0x140900000000, .force 31 27 (.fork 26 16 37))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020808164_c00048110000720b,
     True.intro⟩

public theorem win_101681a621000_10810002109011b : Winning 21 0x101681a621000 0x10810002109011b :=
  nodePacked 2 5 false
    [(0xfef4ee97c0940ee0, .force 13 49 (.fork 15 14 26)),
    (0x200000400e000, .force 42 62 (.force 47 32 (.fork 39 36 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101681a621000_10810002109011d : Winning 21 0x101681a621000 0x10810002109011d :=
  nodePacked 1 5 false
    [(0xfef4ee95c494cee0, .fork 49 13 33),
    (0x2000200002000, .force 39 36 (.force 43 47 (.fork 41 42 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101681a621000_18810002109010b : Winning 21 0x101681a621000 0x18810002109010b :=
  nodePacked 2 4 false
    [(0x7674ee97c0940ef0, .force 13 49 (.fork 15 14 26)),
    (0x200000400e000, .force 39 36 (.force 42 62 (.fork 43 41 47)))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621004_98810002109010b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621004_818810002109010b,
     True.intro⟩

public theorem win_101681a621000_18810002109010d : Winning 21 0x101681a621000 0x18810002109010d :=
  nodePacked 1 4 false
    [(0x7674ee95c494cef0, .fork 49 13 33),
    (0x2000200002000, .force 39 36 (.force 43 47 (.fork 41 42 61)))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621002_98810002109010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621002_818810002109010d,
     True.intro⟩

public theorem win_101681a621000_988100021090109 : Winning 21 0x101681a621000 0x988100021090109 :=
  nodePacked 63 1 false
    [(0x7056ee97c494eed0, .fork 53 5 58),
    (0x20000000000020, .force 13 49 (.fork 15 14 26)),
    (0x200000000000000, .force 58 53 (.force 15 26 (.fork 13 14 49)))]
    [1, 2, 58] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184421008_808a801a0001e002,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184421008_880a801a0001e002,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184421008_800a801a0001e202,
     True.intro⟩

public theorem win_101681a621000_8188100021090109 : Winning 21 0x101681a621000 0x8188100021090109 :=
  nodePacked 59 1 false
    [(0x76766607c414e6f0, .force 39 36 (.fork 43 11 47)),
    (0x889000000800, .force 23 20 (.force 13 49 (.fork 15 14 26))),
    (0x800000, .force 43 11 (.fork 39 36 47))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184422008_808a801a0001d002,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184422008_880a801a0001d002,
     True.intro⟩

public theorem win_1017000c04382_101010800010145d : Winning 21 0x1017000c04382 0x101010800010145d :=
  nodePacked 28 5 false
    [(0x20, .force 15 26 (.force 25 19 (.force 42 59 (.fork 41 43 57)))),
    (0xefeaee0feb2f2800, .fork 26 15 50),
    (0x4000004008000, .force 5 13 (.force 21 53 (.force 25 19 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010c00382_101010800010145d : Winning 21 0x1017010c00382 0x101010800010145d :=
  nodePacked 14 5 false
    [(0x20, .force 15 26 (.force 25 19 (.force 42 59 (.fork 41 43 57)))),
    (0xefeaee0feb2f2800, .fork 26 15 50),
    (0x4000004008000, .force 5 13 (.force 21 53 (.force 25 19 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101a432202003_8002101b80029020 : Winning 21 0x101a432202003 0x8002101b80029020 :=
  nodePacked 47 2 false
    [(0x5ffc4c004ddd4fdc, .fork 61 41 45),
    (0x4000000000, .force 41 61 (.force 3 2 (.fork 22 19 60))),
    (0x2000200000000000, .force 22 19 (.fork 20 23 60))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_10e08c4120901_81008100130d8408,
     True.intro⟩

public theorem win_101a432202003_8002121b00029020 : Winning 21 0x101a432202003 0x8002121b00029020 :=
  nodePacked 38 2 false
    [(0x7f6c64004d054f44, .force 55 4 (.force 7 23 (.fork 22 19 52))),
    (0x90880000880098, .force 31 30 (.force 16 26 (.fork 20 24 60))),
    (0x500000, .force 31 30 (.force 26 16 (.force 50 14 (.fork 2 3 18))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101e432202003_8002121b80029020,
     True.intro⟩

public theorem win_1020806628064_8002020090e8b : Winning 21 0x1020806628064 0x8002020090e8b :=
  nodePacked 8 4 false
    [(0xb7f6f9d7d9947010, .fork 42 59 62),
    (0x4800040000000000, .fork 38 44 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c26410052_80002400e1b09 : Winning 21 0x1020c26410052 0x80002400e1b09 :=
  nodePacked 10 2 false
    [(0xdff6fdd1199060a4, .force 15 37 (.fork 21 31 61)),
    (0x2000002080208000, .force 7 5 (.fork 38 44 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c26440052_80001400b1b09 : Winning 21 0x1020c26440052 0x80001400b1b09 :=
  nodePacked 10 2 false
    [(0xffb6edb299b0e004, .force 7 5 (.fork 38 44 54)),
    (0x401040000000a0, .force 15 37 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024104748808_1180842240810081 : Winning 21 0x1024104748808 0x1180842240810081 :=
  nodePacked 39 1 false
    [(0xee76691433027776, .force 51 27 (.fork 35 19 44)),
    (0x8100888080000, .force 14 50 (.force 12 13 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102420228300d_e000484474002 : Winning 21 0x102420228300d 0xe000484474002 :=
  nodePacked 30 4 false
    [(0x80000000000110, .fork 9 6 57),
    (0xff70fdb939908ee0, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_102424208300d_e000404674002 : Winning 21 0x102424208300d 0xe000404674002 :=
  nodePacked 31 4 false
    [(0xfdf0fdb939008db0, .fork 9 6 57),
    (0x200000000100240, .force 23 27 (.force 37 45 (.fork 36 24 39)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10242c208300d_e000404e74002,
     True.intro⟩

public theorem win_102424208300d_e000484474002 : Winning 21 0x102424208300d 0xe000484474002 :=
  nodePacked 21 4 false
    [(0x80000000000110, .fork 9 6 57),
    (0xff70fdb939908ee0, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_102428208300d_e000404674002 : Winning 21 0x102428208300d 0xe000404674002 :=
  nodePacked 30 4 false
    [(0xfdf0fdb939008db0, .fork 9 6 57),
    (0x200000000100240, .force 23 27 (.force 37 45 (.fork 36 24 39)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10242c208300d_e000404e74002,
     True.intro⟩

public theorem win_1024604682024_a00200207101b : Winning 21 0x1024604682024 0xa00200207101b :=
  nodePacked 8 6 false
    [(0xfff4ed90f990cc80, .fork 35 32 44),
    (0x100900000200, .force 6 54 (.fork 42 46 62))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682124_a00200207105b,
     True.intro⟩

public theorem win_1024604682024_a00200207104b : Winning 21 0x1024604682024 0xa00200207104b :=
  nodePacked 9 4 false
    [(0xbff4b999f990cc80, .fork 42 46 62),
    (0x4000440000000100, .force 4 55 (.fork 35 32 44))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682224_a00200207105b,
     True.intro⟩

end TicTacToe.Qubic
