module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10425b105_7042083004018 : Winning 22 0x10425b105 0x7042083004018 :=
  nodePacked 51 1 false
    [(0xfff0fbda78d00ee2, .fork 17 19 34),
    (0x400020000, .force 30 22 (.force 60 45 (.force 40 20 (.fork 44 28 36)))),
    (0x80000, .force 10 5 (.force 11 9 (.force 41 56 (.force 61 1 (.force 45 29 (.fork 30 22 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_109608c19_e00141100e4 : Winning 22 0x109608c19 0xe00141100e4 :=
  nodePacked 40 1 false
    [(0xfffff0fee28e6002, .fork 8 9 12),
    (0x100, .force 38 55 (.force 39 51 (.fork 36 37 44))),
    (0x200, .fork 8 12 56),
    (0x1000, .fork 8 9 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_109608c49_610141100b4 : Winning 22 0x109608c49 0x610141100b4 :=
  nodePacked 52 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 35 19 (.fork 34 17 33)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009380620809_800720088d0082,
     True.intro⟩

public theorem win_109608c49_e00141100b4 : Winning 22 0x109608c49 0xe00141100b4 :=
  nodePacked 40 1 false
    [(0xfeeff0eee28e7002, .fork 8 9 56),
    (0x110000000000300, .force 36 44 (.force 38 54 (.fork 39 37 51)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54224d601_4442040b2122,
     True.intro⟩

public theorem win_109608c49_100600141100b4 : Winning 22 0x109608c49 0x100600141100b4 :=
  nodePacked 36 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 39 51 (.fork 38 37 54)),
    (0x80000000000, .force 40 44 (.fork 12 9 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_118608c19_e00051100e4 : Winning 22 0x118608c19 0xe00051100e4 :=
  nodePacked 40 1 false
    [(0xfffff0fee28e6002, .fork 8 9 12),
    (0x1300, .force 51 39 (.fork 19 25 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_118608c49_610051100b4 : Winning 22 0x118608c49 0x610051100b4 :=
  nodePacked 52 1 false
    [(0xffeef0eee28e6002, .fork 9 8 12),
    (0x1000000000100, .force 12 9 (.force 38 54 (.fork 25 19 51))),
    (0x10000000200, .force 43 59 (.force 23 63 (.fork 19 25 31)))]
    [12, 43] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_101a432202003_8002121b00029020,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_101a432202003_8002101b80029020,
     True.intro⟩

public theorem win_118608c49_e00051100b4 : Winning 22 0x118608c49 0xe00051100b4 :=
  nodePacked 40 1 false
    [(0xffeff0eee28e6002, .fork 9 8 12),
    (0x10000000001300, .force 36 44 (.force 38 54 (.fork 39 37 51)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54228d601_444204072122,
     True.intro⟩

public theorem win_118608c49_100600051100b4 : Winning 22 0x118608c49 0x100600051100b4 :=
  nodePacked 36 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800080002001300, .force 40 44 (.force 39 51 (.fork 38 37 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_34220d601_2044004072122 : Winning 22 0x34220d601 0x2044004072122 :=
  nodePacked 19 2 false
    [(0x400040000040004c, .force 34 35 (.force 45 60 (.fork 41 37 57))),
    (0xbffdbbbcb9900890, .force 46 62 (.fork 6 2 3))]
    [] (by decide +kernel)
    True.intro

public theorem win_34220d601_20440040b2122 : Winning 22 0x34220d601 0x20440040b2122 :=
  nodePacked 18 2 false
    [(0x400000000040004c, .force 45 60 (.fork 41 37 57)),
    (0xbffdbbbcb9900890, .force 46 62 (.fork 6 2 3)),
    (0x400000000000, .force 34 35 (.fork 3 6 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_54220d403_444004072320 : Winning 22 0x54220d403 0x444004072320 :=
  nodePacked 19 2 false
    [(0x4c, .force 60 45 (.fork 28 22 44)),
    (0xffffbbbab9d00890, .fork 2 3 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_54220d403_4440040b2320 : Winning 22 0x54220d403 0x4440040b2320 :=
  nodePacked 18 2 false
    [(0x4, .force 41 61 (.force 45 60 (.fork 33 35 37))),
    (0x8, .fork 2 6 50),
    (0xffffbbbab9d00890, .fork 2 3 6),
    (0x40, .fork 2 3 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_54220d601_444004072122 : Winning 22 0x54220d601 0x444004072122 :=
  nodePacked 19 2 false
    [(0x200000000004c, .force 33 35 (.force 41 57 (.fork 45 37 60))),
    (0xfffdbbb8b9d00890, .fork 6 2 3)]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54228d601_444204072122,
     True.intro⟩

public theorem win_54220d601_4440040b2122 : Winning 22 0x54220d601 0x4440040b2122 :=
  nodePacked 18 2 false
    [(0x6000000000044, .force 33 35 (.force 41 57 (.fork 45 37 60))),
    (0xfff9bbb8b9d00898, .fork 2 6 50)]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54224d601_4442040b2122,
     True.intro⟩

public theorem win_54220d601_444204032122 : Winning 22 0x54220d601 0x444204032122 :=
  nodePacked 49 2 false
    [(0x4c, .force 60 45 (.force 44 28 (.fork 40 20 36))),
    (0xfffdbbb8b9d00890, .fork 6 2 3)]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1081380620809_7a0088d0082,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1081380620809_800720088d0082,
     True.intro⟩

public theorem win_54224d401_4440040b2122 : Winning 22 0x54224d401 0x4440040b2122 :=
  nodePacked 9 2 false
    [(0x6000000000044, .force 33 35 (.force 41 57 (.fork 45 37 60))),
    (0xfff9bbb8b9d00898, .fork 2 6 50)]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54224d601_4442040b2122,
     True.intro⟩

public theorem win_54224d401_4440040b2320 : Winning 22 0x54224d401 0x4440040b2320 :=
  nodePacked 1 2 false
    [(0x4, .force 41 61 (.force 45 60 (.fork 33 35 37))),
    (0x8, .fork 2 6 50),
    (0xffffbbbab9d00890, .fork 2 3 6),
    (0x40, .fork 2 3 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_54228d401_444004072122 : Winning 22 0x54228d401 0x444004072122 :=
  nodePacked 9 2 false
    [(0x200000000004c, .force 33 35 (.force 41 57 (.fork 45 37 60))),
    (0xfffdbbb8b9d00890, .fork 6 2 3)]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_54228d601_444204072122,
     True.intro⟩

public theorem win_54228d401_444004072320 : Winning 22 0x54228d401 0x444004072320 :=
  nodePacked 1 2 false
    [(0x4c, .force 60 45 (.fork 28 22 44)),
    (0xffffbbbab9d00890, .fork 2 3 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_120260914a_102220201022b0 : Winning 22 0x120260914a 0x102220201022b0 :=
  nodePacked 61 0 false
    [(0xdfeeddcddc8b4c05, .fork 48 18 24),
    (0x1000001040000, .fork 38 51 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_1536440018_90100410b1101 : Winning 22 0x1536440018 0x90100410b1101 :=
  nodePacked 56 1 false
    [(0xeef0fcea88a0e6e6, .fork 41 11 60),
    (0x1000020000000800, .force 20 52 (.force 50 2 (.force 21 23 (.fork 38 14 55)))),
    (0x100000, .force 60 41 (.force 50 2 (.force 38 14 (.force 37 39 (.fork 42 46 47))))),
    (0x2000000000000, .force 50 2 (.fork 41 11 60))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1017000c04382_101010800010145d,
     True.intro⟩

public theorem win_1536440018_d0000410b1101 : Winning 22 0x1536440018 0xd0000410b1101 :=
  nodePacked 49 1 false
    [(0xffe0eeca88a0ce66, .force 40 44 (.force 52 20 (.fork 37 7 13))),
    (0x10100000100080, .force 37 13 (.force 42 47 (.fork 38 39 46))),
    (0x2000002000, .force 41 60 (.force 35 33 (.fork 44 38 40)))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1017010c00382_101010800010145d,
     True.intro⟩

public theorem win_1536440108_d0000410b1011 : Winning 22 0x1536440108 0xd0000410b1011 :=
  nodePacked 49 1 false
    [(0xf7f07bca88b00ee6, .force 37 13 (.fork 42 47 59)),
    (0x80084200000e000, .force 44 40 (.force 35 33 (.fork 41 38 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a4ae00009_104823e000108000 : Winning 22 0x1a4ae00009 0x104823e000108000 :=
  nodePacked 57 1 false
    [(0xedb7d005b00b7ff6, .fork 26 18 24),
    (0x40001040000, .force 43 63 (.fork 19 28 31)),
    (0x4000000, .force 48 18 (.fork 63 42 43)),
    (0x80000000000, .force 42 63 (.fork 18 26 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a4ae00009_120823e000108000 : Winning 22 0x1a4ae00009 0x120823e000108000 :=
  nodePacked 54 1 false
    [(0xedb7d005b00b7ff6, .fork 26 18 24),
    (0x80001040000, .force 42 63 (.fork 2 1 62)),
    (0x4000000, .force 48 18 (.fork 63 42 43)),
    (0x40000000000, .force 43 63 (.fork 18 26 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000613b21_102002004200849a : Winning 22 0x2000613b21 0x102002004200849a :=
  nodePacked 45 2 false
    [(0x4ddd99df9d9e4044, .force 29 61 (.fork 63 42 46)),
    (0xa202440020000000, .force 48 32 (.force 24 36 (.fork 20 23 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000613b21_102022000200849a : Winning 22 0x2000613b21 0x102022000200849a :=
  nodePacked 30 2 false
    [(0xefdfdddf399a4044, .fork 26 18 31),
    (0x84040000, .force 48 32 (.force 24 36 (.fork 20 23 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c3180b_be2800a4 : Winning 22 0x2001c3180b 0xbe2800a4 :=
  nodePacked 30 4 false
    [(0x801041100000110, .force 6 9 (.force 41 60 (.fork 33 45 49))),
    (0xf7fefbce0014e640, .force 4 8 (.fork 48 32 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c3180b_de2800a4 : Winning 22 0x2001c3180b 0xde2800a4 :=
  nodePacked 29 4 false
    [(0x801041100000110, .force 6 9 (.fork 63 43 46)),
    (0xf7fefbce0014e640, .force 4 8 (.fork 48 32 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024024bb_12024000208b44 : Winning 22 0x20024024bb 0x12024000208b44 :=
  nodePacked 26 12 false
    [(0xebec4994b99a5000, .force 18 30 (.force 42 58 (.force 48 33 (.fork 32 16 47)))),
    (0x1000200040050000, .force 42 58 (.force 47 32 (.force 19 28 (.force 35 51 (.force 39 43 (.force 23 55 (.fork 27 24 31))))))),
    (0x401840300000000, .force 18 30 (.force 19 28 (.force 17 16 (.fork 51 34 35))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064024bb_12024800208b44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064024bb_12124000208b44,
     True.intro⟩

public theorem win_20024024bb_12024000209a44 : Winning 22 0x20024024bb 0x12024000209a44 :=
  nodePacked 26 8 false
    [(0xebec4994b99a4100, .force 18 30 (.force 42 58 (.force 48 33 (.fork 32 16 47)))),
    (0x40050000, .force 19 28 (.force 35 51 (.force 42 58 (.force 47 32 (.force 39 43 (.force 23 55 (.fork 27 24 31))))))),
    (0x401840300000000, .force 18 30 (.force 19 28 (.force 17 16 (.fork 51 34 35)))),
    (0x1000200000000000, .force 42 58 (.force 32 47 (.force 48 16 (.fork 18 30 33))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064024bb_12024800209a44,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064024bb_12124000209a44,
     True.intro⟩

public theorem win_2002627221_22024820108442 : Winning 22 0x2002627221 0x22024820108442 :=
  nodePacked 44 2 false
    [(0xcddded97cd85099c, .fork 28 19 60),
    (0x1000000010080000, .force 8 4 (.fork 42 59 63))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28027008e9_70124000828610,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28027008e9_b0124000828610,
     True.intro⟩

public theorem win_2002627221_22124020108442 : Winning 22 0x2002627221 0x22124020108442 :=
  nodePacked 35 2 false
    [(0x55cde987dd8d088c, .force 8 4 (.fork 42 59 63)),
    (0x8810041000000110, .force 19 28 (.fork 51 3 34))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802627221_222124020108442,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802627221_2022124020108442,
     True.intro⟩

public theorem win_2002627221_222024020108442 : Winning 22 0x2002627221 0x222024020108442 :=
  nodePacked 61 2 false
    [(0x55cde987dd8d088c, .force 8 4 (.fork 42 59 63)),
    (0x810001000000110, .force 28 19 (.force 63 42 (.fork 60 44 62))),
    (0x8000040000000000, .force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28827e0009_108020674810020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28827e0009_8020674810820,
     True.intro⟩

public theorem win_2002627221_2022024020108442 : Winning 22 0x2002627221 0x2022024020108442 :=
  nodePacked 57 2 false
    [(0x55cde987dd8d088c, .force 8 4 (.fork 42 59 63)),
    (0x8810001000000110, .force 28 19 (.force 51 34 (.fork 60 44 54))),
    (0x40000000000, .force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28427e0009_1080206b4810020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28427e0009_80206b4810820,
     True.intro⟩

public theorem win_20058a500b_b2712024 : Winning 22 0x20058a500b 0xb2712024 :=
  nodePacked 30 4 false
    [(0x9ff7dbd308048fd0, .fork 51 34 35),
    (0x8040c00000000, .force 62 46 (.fork 48 15 36))]
    [45, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203c141819_8082eb01a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203c141819_80000082eb01a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203c141819_800000082eb01a0,
     True.intro⟩

public theorem win_20058a500b_d2712024 : Winning 22 0x20058a500b 0xd2712024 :=
  nodePacked 29 4 false
    [(0x3fffb3df08048fd0, .fork 63 43 46),
    (0x8000480000000000, .fork 51 34 35)]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20258a500b_400d2712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20258a500b_40000000d2712024,
     True.intro⟩

public theorem win_20058a500b_40032712024 : Winning 22 0x20058a500b 0x40032712024 :=
  nodePacked 62 4 false
    [(0x97fedbcf40040ed0, .force 31 27 (.fork 48 15 36)),
    (0x1001088008000, .force 30 46 (.fork 51 34 35)),
    (0x800000000000000, .force 8 4 (.fork 48 15 36))]
    [8, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c302_800048110000145d,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c302_801008110000145d,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c302_800008110010145d,
     True.intro⟩

public theorem win_20058a500b_40092712024 : Winning 22 0x20058a500b 0x40092712024 :=
  nodePacked 62 4 false
    [(0xb7fefbcf08040ed0, .fork 48 15 36),
    (0x1001020008000, .force 30 46 (.fork 51 34 35)),
    (0x800000000000000, .force 8 4 (.fork 48 15 36))]
    [8, 30] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c302_800048110000146d,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c302_80000811000014ed,
     True.intro⟩

public theorem win_20058a500b_200032712024 : Winning 22 0x20058a500b 0x200032712024 :=
  nodePacked 61 4 false
    [(0x9ff7dbd308048fd0, .fork 51 34 35),
    (0x8000c40000000, .force 31 27 (.fork 48 15 36))]
    [31, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000442628382_400002005147d,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000442628382_800400002005107d,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000442628382_440002005107d,
     True.intro⟩

public theorem win_20058a500b_2000000032712024 : Winning 22 0x20058a500b 0x2000000032712024 :=
  nodePacked 45 4 false
    [(0x9ff7dbd308048fd0, .fork 51 34 35),
    (0x8000c40000000, .force 31 27 (.fork 48 15 36))]
    [31, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50c2828189_100000147d0850,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50c2828189_100200047d0850,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50c2828189_1100000047d0850,
     True.intro⟩

public theorem win_20058a500b_4000000032712024 : Winning 22 0x20058a500b 0x4000000032712024 :=
  nodePacked 42 4 false
    [(0x9ffedbcf08040fd0, .fork 48 15 36),
    (0x1001040008000, .force 31 27 (.fork 51 34 35))]
    [31, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000be2800002204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000ae2820002204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c30240c00b_6000ae2800002204,
     True.intro⟩

public theorem win_20058a500b_4000000092712024 : Winning 22 0x20058a500b 0x4000000092712024 :=
  nodePacked 42 4 false
    [(0xbffefbcf08040fd0, .fork 48 15 36),
    (0x1001000008000, .fork 51 34 35)]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000be2800002204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c30240c00b_4000de2800002204,
     True.intro⟩

public theorem win_200a2041ea_2800c00042b011 : Winning 22 0x200a2041ea 0x2800c00042b011 :=
  nodePacked 34 2 false
    [(0x404, .force 24 26 (.force 42 59 (.force 40 56 (.fork 41 43 61)))),
    (0x48000c0000000a00, .force 2 10 (.force 18 50 (.force 41 61 (.fork 33 45 48)))),
    (0xb7d7f31bf59d0000, .force 10 2 (.force 11 9 (.fork 59 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201c12500b_40082e92024 : Winning 22 0x201c12500b 0x40082e92024 :=
  nodePacked 62 4 false
    [(0xa7ffeadf61048ed0, .fork 60 40 44),
    (0x1800110000000000, .force 8 4 (.force 15 48 (.fork 51 34 39)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080a144_800048110000162b,
     True.intro⟩

public theorem win_201c12500b_4000000082e92024 : Winning 22 0x201c12500b 0x4000000082e92024 :=
  nodePacked 42 4 false
    [(0xafffeadf61048fd0, .fork 60 40 44),
    (0x1000110000000000, .force 15 48 (.fork 51 34 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_2021c39003_80000de282008 : Winning 22 0x2021c39003 0x80000de282008 :=
  nodePacked 35 2 false
    [(0xfff6ffc600144ff4, .fork 48 32 36),
    (0x1001100000000, .force 4 8 (.force 7 52 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202588500b_40012732024 : Winning 22 0x202588500b 0x40012732024 :=
  nodePacked 62 4 false
    [(0x37ffb3dfc8048ed0, .fork 63 43 46),
    (0x8800480000000000, .force 8 4 (.fork 48 15 36))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c212_800048110000154d,
     True.intro⟩

public theorem win_202588500b_4000000012732024 : Winning 22 0x202588500b 0x4000000012732024 :=
  nodePacked 42 4 false
    [(0xbffefbcfc8040fd0, .fork 48 15 36),
    (0x1001000008000, .fork 63 43 46)]
    [] (by decide +kernel)
    True.intro

public theorem win_20283c900c_10000d7412001 : Winning 22 0x20283c900c 0x10000d7412001 :=
  nodePacked 32 1 false
    [(0xfff6ff5600824ff2, .fork 51 35 39),
    (0x8008800000000, .force 11 7 (.force 63 46 (.fork 43 23 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20292c900c_100d6512001 : Winning 22 0x20292c900c 0x100d6512001 :=
  nodePacked 60 1 false
    [(0xeffefecd00824ff2, .fork 48 33 36),
    (0x1200000000, .fork 51 35 39)]
    [48] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1004026402a85_8000200024d478,
     True.intro⟩

public theorem win_20292c900c_10000d6512001 : Winning 22 0x20292c900c 0x10000d6512001 :=
  nodePacked 32 1 false
    [(0xeff6fe5600824ff2, .fork 51 35 39),
    (0x8008800000000, .force 46 63 (.force 42 47 (.fork 34 38 50)))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21292c900c_10100d6512001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21292c900c_10010000d6512001,
     True.intro⟩

public theorem win_20292c900c_10000000d6512001 : Winning 22 0x20292c900c 0x10000000d6512001 :=
  nodePacked 40 1 false
    [(0xeffefecd00824ff2, .fork 48 33 36),
    (0x1200000000, .fork 51 35 39)]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2451a49108_900008e4b0081,
     True.intro⟩

public theorem win_202a151089_10000000d4e88020 : Winning 22 0x202a151089 0x10000000d4e88020 :=
  nodePacked 45 1 false
    [(0x4ffd5fdf01024f56, .fork 13 49 61),
    (0x2002800000002000, .force 63 46 (.fork 48 32 33))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50283cc009_10010000d7411040,
     True.intro⟩

public theorem win_202a151089_80000000d4e88020 : Winning 22 0x202a151089 0x80000000d4e88020 :=
  nodePacked 47 1 false
    [(0x6ffe5bde01026f56, .fork 32 42 48),
    (0x1240100000000, .force 60 40 (.force 2 1 (.force 34 50 (.fork 51 17 38))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2083c149003_8008000082eb0208,
     True.intro⟩

public theorem win_202a158019_80d4e81080 : Winning 22 0x202a158019 0x80d4e81080 :=
  nodePacked 55 1 false
    [(0xef7eef5c01026f66, .fork 48 32 33),
    (0x1100300000000, .force 60 40 (.force 5 10 (.force 13 49 (.fork 1 2 9))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10004046251a2_4020002048e4d,
     True.intro⟩

public theorem win_202a158019_10000000d4e81080 : Winning 22 0x202a158019 0x10000000d4e81080 :=
  nodePacked 44 1 false
    [(0xef7eef5c01026f66, .fork 48 32 33),
    (0x81000300000000, .force 39 51 (.fork 36 38 52))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2841c39003_82000be282008,
     True.intro⟩

public theorem win_2049433009_8000b6a88020 : Winning 22 0x2049433009 0x8000b6a88020 :=
  nodePacked 63 1 false
    [(0x7ffe7fce00144fd6, .fork 48 32 36),
    (0x1001100000000, .force 1 2 (.force 33 49 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2049433009_80000000b6a88020 : Winning 22 0x2049433009 0x80000000b6a88020 :=
  nodePacked 47 1 false
    [(0x7ffe7fce00144fd6, .fork 48 32 36),
    (0x1001100000000, .force 1 2 (.force 41 60 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20841a1819_400726401a0 : Winning 22 0x20841a1819 0x400726401a0 :=
  nodePacked 59 1 false
    [(0xb7f7fbd30981e642, .fork 51 34 35),
    (0x4008000c00000000, .force 2 1 (.fork 27 23 43))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1015600e88004_104e00800012008b,
     True.intro⟩

public theorem win_20841a1819_8000000726401a0 : Winning 22 0x20841a1819 0x8000000726401a0 :=
  nodePacked 42 1 false
    [(0xf7f7fbd30981e646, .fork 51 34 35),
    (0x8000c00000000, .force 32 47 (.fork 48 15 16))]
    [] (by decide +kernel)
    True.intro

public theorem win_210462920a_b020402012841 : Winning 22 0x210462920a 0xb020402012841 :=
  nodePacked 50 2 false
    [(0x4440000000004404, .force 47 42 (.force 63 31 (.fork 23 20 43))),
    (0xbbb079daf99c01b0, .force 42 47 (.force 58 10 (.fork 62 2 54))),
    (0x840000000000, .force 7 52 (.force 23 20 (.force 55 39 (.fork 38 4 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210a2e040a_b008024418021 : Winning 22 0x210a2e040a 0xb008024418021 :=
  nodePacked 50 2 false
    [(0x2000200400000004, .force 42 47 (.force 59 8 (.force 43 11 (.fork 23 31 63)))),
    (0x9ff05150d1907bd0, .force 34 2 (.force 33 35 (.fork 41 45 61))),
    (0x40008c0a00000000, .force 2 34 (.force 6 14 (.force 41 61 (.fork 9 12 57)))),
    (0x20000000000, .force 2 34 (.force 6 14 (.force 42 47 (.force 8 59 (.fork 9 11 12)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
