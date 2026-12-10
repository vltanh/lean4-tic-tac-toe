module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002408040_2000024000200200 : Winning 28 0x2002408040 0x2000024000200200 :=
  nodePacked 1 0 false
    [(0x110000000000dad, .force 19 28 (.force 26 48 (.force 49 13 (.force 17 33 (.fork 18 16 30))))),
    (0xde6fed97f99f7000, .force 7 52 (.force 3 11 (.force 0 2 (.fork 5 4 10)))),
    (0x4000000, .force 13 49 (.force 14 12 (.force 7 52 (.force 10 2 (.fork 5 0 4)))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408042_2000024000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408042_2000024800200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408042_2000124000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408042_2080024000200200,
     True.intro⟩

public theorem win_2002410020_40004088400 : Winning 28 0x2002410020 0x40004088400 :=
  nodePacked 58 0 false
    [(0xfb47fb0ff1067b0f, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x9800d0089000d0, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x20000000200000, .force 7 52 (.force 6 4 (.force 13 49 (.force 9 1 (.force 3 12 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410020_400040004088000 : Winning 28 0x2002410020 0x400040004088000 :=
  nodePacked 10 0 false
    [(0x59dcd9dfd99459dd, .force 13 49 (.force 1 9 (.force 21 53 (.force 29 17 (.fork 61 41 45))))),
    (0x2202220020022202, .force 7 52 (.force 4 6 (.force 21 53 (.force 23 20 (.fork 55 38 39))))),
    (0x8021000000200000, .force 7 52 (.force 6 4 (.force 13 49 (.force 9 1 (.force 3 12 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_400040004088000 : Winning 28 0x2002410400 0x400040004088000 :=
  nodePacked 41 0 false
    [(0x200000000001, .force 9 57 (.force 8 11 (.force 13 49 (.force 5 1 (.force 7 52 (.force 6 4 (.fork 3 12 60))))))),
    (0xa002000020222002, .force 9 57 (.force 8 11 (.force 3 60 (.force 12 6 (.force 0 4 (.force 48 32 (.fork 33 18 45))))))),
    (0x59fdd9ddd99459dc, .force 13 49 (.force 45 33 (.force 61 29 (.force 1 21 (.fork 9 5 57))))),
    (0x20, .force 52 7 (.force 13 49 (.force 45 33 (.force 61 29 (.force 1 21 (.force 9 57 (.force 3 60 (.force 6 12 (.fork 2 0 14))))))))),
    (0x200, .force 60 3 (.force 33 45 (.force 49 13 (.force 1 17 (.force 61 21 (.force 57 53 (.force 51 54 (.force 12 38 (.force 28 44 (.force 24 20 (.fork 48 36 50))))))))))),
    (0x200000000, .force 52 7 (.force 9 57 (.force 13 49 (.force 1 5 (.force 3 60 (.force 6 12 (.fork 2 0 14))))))),
    (0x200000000000000, .force 52 7 (.force 13 49 (.force 45 33 (.force 61 29 (.force 1 21 (.force 9 5 (.force 3 60 (.force 6 12 (.fork 2 0 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_400040004208000 : Winning 28 0x2002410400 0x400040004208000 :=
  nodePacked 0 1 false
    [(0x99f089ca899008ee, .force 19 28 (.force 17 18 (.force 48 32 (.force 49 13 (.fork 51 34 50))))),
    (0x620e721460067310, .force 28 19 (.force 20 24 (.force 48 32 (.force 52 7 (.fork 60 40 56))))),
    (0x80000, .force 52 7 (.force 48 32 (.force 60 56 (.force 20 40 (.force 24 28 (.fork 36 4 12)))))),
    (0x10000000, .force 49 13 (.force 48 32 (.force 51 50 (.force 17 34 (.force 18 19 (.fork 33 1 3)))))),
    (0x1000100000000, .force 13 49 (.force 28 19 (.force 20 24 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_420040004008000 : Winning 28 0x2002410400 0x420040004008000 :=
  nodePacked 48 0 false
    [(0x99c08a8f88a608ef, .force 28 19 (.force 49 13 (.force 24 20 (.force 12 36 (.fork 51 38 50))))),
    (0x620c715061107310, .force 19 28 (.force 52 7 (.force 18 17 (.force 3 33 (.fork 60 41 56))))),
    (0x2000000080000, .force 0 32 (.force 52 7 (.force 60 56 (.force 20 40 (.force 24 28 (.fork 36 4 12)))))),
    (0x10000010000000, .force 0 32 (.force 49 13 (.force 51 50 (.force 17 34 (.force 18 19 (.fork 33 1 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8021000080000002 : Winning 28 0x2002418000 0x8021000080000002 :=
  nodePacked 58 0 false
    [(0x7bd0ff1f60260ffd, .force 28 19 (.force 24 20 (.force 27 26 (.force 51 39 (.force 12 38 (.fork 13 14 49)))))),
    (0xe00c009907000, .force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.force 19 28 (.fork 18 17 26)))))),
    (0x14080000, .force 13 49 (.force 7 52 (.force 3 11 (.force 12 14 (.force 9 6 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8021000080000004 : Winning 28 0x2002418000 0x8021000080000004 :=
  nodePacked 58 0 false
    [(0x6acedddf09b07773, .force 19 28 (.force 18 17 (.force 30 26 (.force 60 45 (.force 3 41 (.fork 7 11 52)))))),
    (0x1110220060060888, .force 28 19 (.force 24 20 (.force 27 26 (.force 51 39 (.force 12 38 (.fork 13 14 49)))))),
    (0x14080000, .force 7 52 (.force 13 49 (.force 12 14 (.force 3 11 (.force 6 9 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8021000080000040 : Winning 28 0x2002418000 0x8021000080000040 :=
  nodePacked 58 0 false
    [(0x7bd0ff1f60260fbf, .force 28 19 (.force 24 20 (.force 27 26 (.force 51 39 (.force 12 38 (.fork 13 14 49)))))),
    (0xc00c00d905000, .force 19 28 (.force 17 18 (.force 49 13 (.force 7 52 (.force 3 11 (.force 33 1 (.fork 41 45 60))))))),
    (0x2000010082000, .force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.force 26 18 (.force 42 10 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8021004080000000 : Winning 28 0x2002418000 0x8021004080000000 :=
  nodePacked 58 0 false
    [(0x6b0add9f09b03777, .force 19 28 (.force 18 17 (.force 30 26 (.force 60 45 (.force 7 52 (.fork 3 11 41)))))),
    (0x20000000008, .force 28 19 (.force 20 24 (.force 23 21 (.force 52 7 (.force 13 49 (.force 4 36 (.force 12 14 (.force 0 8 (.fork 60 40 44))))))))),
    (0xd0000020060880, .force 13 49 (.force 12 14 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))))),
    (0x4000004004000, .force 19 28 (.force 17 18 (.force 49 13 (.force 7 52 (.force 3 11 (.force 33 1 (.fork 41 45 60))))))),
    (0x200050080000, .force 7 52 (.force 13 49 (.force 12 14 (.force 3 11 (.force 9 6 (.fork 41 57 60))))))]
    [60] (by decide +kernel)
    ⟨moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1002080041408_8000204610020),
     True.intro⟩

public theorem win_2002418000_8401000080000002 : Winning 28 0x2002418000 0x8401000080000002 :=
  nodePacked 53 0 false
    [(0x7bdeffdd0d907fd5, .force 19 28 (.force 17 18 (.fork 21 5 29))),
    (0x260060008, .force 21 5 (.force 28 19 (.fork 20 23 24))),
    (0x10280020, .force 13 49 (.force 12 14 (.force 52 7 (.force 54 55 (.fork 38 6 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8401000080000004 : Winning 28 0x2002418000 0x8401000080000004 :=
  nodePacked 53 0 false
    [(0x7bdeffdf0d907fdb, .force 21 5 (.force 19 28 (.fork 17 18 29))),
    (0x702e0020, .force 13 49 (.force 12 14 (.force 52 7 (.force 54 55 (.fork 38 6 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8401000080000040 : Winning 28 0x2002418000 0x8401000080000040 :=
  nodePacked 53 0 false
    [(0x7bdeffcf64066f9f, .force 28 19 (.force 20 24 (.fork 21 5 23))),
    (0x1019b81020, .force 7 52 (.force 3 11 (.force 49 13 (.force 57 61 (.fork 41 9 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418000_8401004080000000 : Winning 28 0x2002418000 0x8401004080000000 :=
  nodePacked 53 0 false
    [(0x7bdeff9f64067fdf, .force 28 19 (.force 21 5 (.fork 20 23 24))),
    (0x19b80020, .force 7 52 (.force 3 11 (.force 49 13 (.force 57 61 (.fork 41 9 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_10020102001 : Winning 28 0x2002600002 0x10020102001 :=
  nodePacked 60 2 false
    [(0xcfffdcdfdd8fdff4, .fork 41 3 61),
    (0x200000000008, .force 61 41 (.force 52 7 (.force 53 5 (.force 57 49 (.fork 54 51 55))))),
    (0x20000000000, .force 52 7 (.force 53 5 (.force 54 55 (.force 51 57 (.fork 38 6 12)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002618000_80880421,
     True.intro⟩

public theorem win_2002600002_20044040800 : Winning 28 0x2002600002 0x20044040800 :=
  nodePacked 56 0 false
    [(0xfefdfddd9999d7fd, .force 49 13 (.fork 17 29 33)),
    (0x2000220022000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_24000012001 : Winning 28 0x2002600002 0x24000012001 :=
  nodePacked 48 2 false
    [(0xdffccd9599985ff4, .force 17 29 (.force 33 49 (.force 18 3 (.fork 26 15 30)))),
    (0x4008008, .force 20 23 (.force 52 7 (.force 36 4 (.force 12 24 (.force 28 19 (.fork 60 44 56)))))),
    (0x2002200260060000, .force 20 23 (.force 52 7 (.force 36 4 (.force 26 15 (.fork 24 12 27)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002600018_10004004004003,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002600018_14004004000003,
     True.intro⟩

public theorem win_2002600002_24000022001 : Winning 28 0x2002600002 0x24000022001 :=
  nodePacked 51 2 false
    [(0xeff6ec1700045ffc, .force 19 28 (.force 23 20 (.force 27 31 (.force 15 39 (.fork 26 24 48))))),
    (0x10000e5018000, .force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 3 43 (.fork 19 28 35)))))),
    (0x10018180000, .force 52 7 (.force 53 5 (.force 54 55 (.force 60 57 (.force 48 56 (.force 50 49 (.fork 58 62 63))))))),
    (0x1000000000800000, .force 19 28 (.force 35 3 (.force 52 7 (.force 53 5 (.force 55 54 (.force 63 59 (.force 48 58 (.force 50 49 (.force 15 26 (.force 39 27 (.fork 47 31 43))))))))))),
    (0x8000000000, .force 19 28 (.force 23 20 (.force 52 7 (.force 53 5 (.force 55 54 (.force 63 59 (.fork 3 35 43)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002608002_2020004000821,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002608002_102020004000021,
     True.intro⟩

public theorem win_2002600002_24000082001 : Winning 28 0x2002600002 0x24000082001 :=
  nodePacked 51 2 false
    [(0xcd05cd15dd155b0c, .force 17 29 (.force 49 33 (.force 52 7 (.force 53 5 (.force 54 55 (.fork 57 60 61)))))),
    (0x80008000808450, .force 17 29 (.force 49 33 (.force 48 50 (.force 52 7 (.force 60 56 (.force 57 54 (.fork 53 5 61))))))),
    (0x200000000000020, .force 17 29 (.force 49 33 (.force 23 20 (.force 7 52 (.force 39 55 (.force 15 27 (.fork 48 26 50))))))),
    (0x10000000000080, .force 17 29 (.force 49 33 (.force 48 50 (.force 53 5 (.force 61 57 (.force 63 58 (.force 59 55 (.force 42 8 (.fork 62 2 60))))))))),
    (0x2042200220020000, .force 7 52 (.force 53 5 (.force 23 20 (.force 39 55 (.force 15 27 (.force 48 26 (.force 63 58 (.fork 3 11 43)))))))),
    (0x1020000000000000, .force 17 29 (.force 49 33 (.force 48 50 (.force 20 23 (.force 52 7 (.force 36 4 (.force 26 15 (.fork 24 12 27))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002608002_2020004000881,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002608002_102020004000081,
     True.intro⟩

public theorem win_2002600002_24000102001 : Winning 28 0x2002600002 0x24000102001 :=
  nodePacked 60 2 false
    [(0xeff6cd9301005ffc, .force 28 19 (.force 29 17 (.force 30 31 (.force 15 45 (.fork 26 18 48))))),
    (0x8000000008000, .force 17 29 (.force 52 7 (.force 48 56 (.force 33 49 (.force 19 28 (.fork 18 3 16)))))),
    (0x10004dc0d0000, .force 52 7 (.force 53 5 (.force 54 55 (.force 17 29 (.force 49 33 (.fork 57 51 61)))))),
    (0x200020820000, .force 52 7 (.force 48 56 (.force 26 15 (.force 24 27 (.force 12 36 (.fork 28 19 44))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002618000_4004014000021,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002618000_4014004021,
     True.intro⟩

public theorem win_2002600002_24010002001 : Winning 28 0x2002600002 0x24010002001 :=
  nodePacked 60 2 false
    [(0xceeccd9509995774, .force 52 7 (.force 48 56 (.force 17 29 (.force 33 49 (.force 18 3 (.fork 26 15 30)))))),
    (0x101000004000808, .force 53 5 (.force 52 7 (.force 17 29 (.force 49 33 (.force 54 55 (.fork 57 51 61)))))),
    (0x10000000000080, .force 17 29 (.force 49 33 (.force 53 5 (.force 61 57 (.force 23 20 (.force 63 62 (.force 48 58 (.force 15 26 (.force 31 47 (.force 27 19 (.fork 51 39 50))))))))))),
    (0x8000, .force 52 7 (.force 48 56 (.force 17 29 (.force 49 33 (.force 51 50 (.force 57 54 (.fork 53 5 61))))))),
    (0x20022002e0060000, .force 20 23 (.force 52 7 (.force 48 56 (.force 36 4 (.force 26 15 (.fork 24 12 27))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002618000_4004014002001,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002618000_4014006001,
     True.intro⟩

public theorem win_2002600002_24020002001 : Winning 28 0x2002600002 0x24020002001 :=
  nodePacked 35 2 false
    [(0xcf07dc0704065f64, .force 7 52 (.force 19 28 (.force 51 3 (.force 23 20 (.force 39 55 (.fork 27 15 31)))))),
    (0x8000000000008, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 19 28 (.force 42 32 (.force 59 8 (.force 31 27 (.force 15 63 (.fork 26 16 48)))))))))),
    (0x90001000000090, .force 19 28 (.force 3 51 (.force 23 20 (.force 31 27 (.force 63 43 (.force 15 47 (.fork 26 16 48))))))),
    (0x60000008008000, .force 19 28 (.force 3 51 (.force 7 52 (.force 23 20 (.force 43 63 (.fork 39 47 55)))))),
    (0x1000010001910000, .force 19 28 (.force 51 3 (.force 52 7 (.force 53 5 (.force 55 54 (.force 63 59 (.force 48 58 (.force 50 49 (.force 15 26 (.force 39 27 (.fork 47 31 43))))))))))),
    (0xd0080000, .force 7 52 (.force 23 20 (.force 39 55 (.force 43 47 (.force 3 63 (.force 15 11 (.force 26 48 (.fork 27 24 51)))))))),
    (0x8000000000, .force 19 28 (.force 7 52 (.force 23 20 (.force 31 27 (.force 3 51 (.force 15 11 (.fork 26 16 48)))))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600802_222020004000001,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600802_2022020004000001,
     True.intro⟩

public theorem win_2002600002_24080002001 : Winning 28 0x2002600002 0x24080002001 :=
  nodePacked 35 2 false
    [(0x676774030c045f64, .force 19 28 (.force 3 51 (.force 7 52 (.force 23 20 (.force 43 63 (.fork 39 47 55)))))),
    (0x8808000001098008, .force 17 29 (.force 33 49 (.force 32 34 (.force 7 52 (.force 23 20 (.force 39 55 (.fork 47 42 43))))))),
    (0x90809000000090, .force 19 28 (.force 3 51 (.force 23 20 (.force 53 5 (.force 63 43 (.force 48 58 (.force 18 33 (.fork 17 16 29)))))))),
    (0x470020000, .force 7 52 (.force 23 20 (.force 39 55 (.force 43 47 (.force 3 63 (.force 15 11 (.fork 51 19 27))))))),
    (0x1000090000900000, .force 19 28 (.force 51 3 (.force 52 7 (.force 53 5 (.force 55 54 (.force 29 17 (.force 63 59 (.force 48 58 (.force 12 46 (.force 24 36 (.fork 26 15 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_24800002001 : Winning 28 0x2002600002 0x24800002001 :=
  nodePacked 44 2 false
    [(0xdefbcd97010097fc, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))),
    (0x2104200064064800, .force 20 23 (.force 28 19 (.force 12 60 (.force 52 7 (.force 36 4 (.fork 24 16 48)))))),
    (0x88910000, .force 28 19 (.force 52 7 (.force 60 12 (.force 48 56 (.force 17 29 (.force 49 33 (.force 53 5 (.force 61 57 (.fork 63 58 62)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002610800_110020004080001,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002610800_100020004080081,
     True.intro⟩

public theorem win_2002600002_30000102001 : Winning 28 0x2002600002 0x30000102001 :=
  nodePacked 60 2 false
    [(0xeff6d0db01005ffc, .force 28 19 (.force 29 17 (.force 30 31 (.force 15 45 (.fork 26 18 48))))),
    (0x8000000808000, .force 17 29 (.force 52 7 (.force 48 56 (.force 33 49 (.force 19 28 (.fork 18 3 16)))))),
    (0x12004fc0f0000, .force 52 7 (.force 53 5 (.force 54 55 (.force 51 57 (.fork 38 6 12)))))]
    [42, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002618000_40004080421,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002618000_400000004080421,
     True.intro⟩

public theorem win_2002600002_70000000024 : Winning 28 0x2002600002 0x70000000024 :=
  nodePacked 43 0 false
    [(0xfffdf0dddd9ddfd9, .force 49 13 (.fork 17 29 33)),
    (0x2000220022000, .force 23 20 (.force 63 3 (.force 19 28 (.force 31 27 (.force 15 47 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_70000002001 : Winning 28 0x2002600002 0x70000002001 :=
  nodePacked 43 2 false
    [(0xff0ff08ffd0f5b0c, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0xf00050000084f0, .force 20 23 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x800000, .force 19 28 (.force 17 29 (.force 33 49 (.force 18 16 (.force 48 3 (.fork 26 15 30))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082600400_8420040004080000,
     True.intro⟩

public theorem win_2002600002_b0000000024 : Winning 28 0x2002600002 0xb0000000024 :=
  nodePacked 42 0 false
    [(0xfffdf0dddd9ddfd9, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 0 63 (.force 28 19 (.force 32 47 (.force 16 48 (.fork 20 23 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_b0000002001 : Winning 28 0x2002600002 0xb0000002001 :=
  nodePacked 42 2 false
    [(0xef0fe017fd0fdf0c, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x10f010c8000000f0, .force 20 23 (.force 29 17 (.force 28 19 (.force 16 24 (.fork 31 26 30))))),
    (0x800000, .force 2 62 (.force 19 28 (.force 17 29 (.force 18 16 (.force 34 50 (.force 33 49 (.fork 32 35 47)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004600004_d0000804008,
     True.intro⟩

public theorem win_2002600002_e0000000024 : Winning 28 0x2002600002 0xe0000000024 :=
  nodePacked 40 0 false
    [(0xfffdf0dddd9ddfd9, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 20 23 (.force 0 60 (.force 28 19 (.force 16 24 (.force 48 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_e0000002001 : Winning 28 0x2002600002 0xe0000002001 :=
  nodePacked 40 2 false
    [(0xff0ff01ffd0fdf0c, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xf000c0000000f0, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x100000, .force 5 53 (.force 17 29 (.force 7 52 (.force 4 6 (.force 19 28 (.force 16 18 (.force 31 26 (.force 23 27 (.fork 55 38 39))))))))),
    (0x800000, .force 28 19 (.force 52 7 (.force 29 17 (.force 53 5 (.force 31 30 (.force 16 26 (.force 20 24 (.force 4 36 (.fork 55 38 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_124000002001 : Winning 28 0x2002600002 0x124000002001 :=
  nodePacked 35 2 false
    [(0xfff7ed930800dffc, .force 29 17 (.force 20 23 (.force 28 19 (.force 31 30 (.fork 16 24 26))))),
    (0x8000090090000, .force 17 29 (.force 33 49 (.force 32 34 (.force 7 52 (.force 23 20 (.force 39 55 (.fork 47 42 43))))))),
    (0x60060000, .force 19 28 (.force 51 3 (.force 7 52 (.force 23 20 (.force 39 55 (.fork 27 15 31)))))),
    (0x405900000, .force 17 29 (.force 19 28 (.force 3 51 (.force 33 49 (.fork 18 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1020000012001 : Winning 28 0x2002600002 0x1020000012001 :=
  nodePacked 32 2 false
    [(0xff0efd8efd0e5b0c, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x90001000900090, .force 17 29 (.force 33 49 (.force 34 35 (.force 42 47 (.force 2 62 (.force 50 18 (.force 38 46 (.force 6 54 (.fork 14 10 26))))))))),
    (0x60000000008460, .force 17 29 (.force 33 49 (.force 34 35 (.force 20 23 (.force 52 7 (.force 4 36 (.force 42 47 (.fork 38 46 55)))))))),
    (0x4000000000, .force 42 47 (.force 17 29 (.force 49 33 (.force 52 7 (.force 53 5 (.force 54 55 (.force 59 8 (.force 62 2 (.force 58 50 (.fork 57 56 61))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1020100002001 : Winning 28 0x2002600002 0x1020100002001 :=
  nodePacked 16 2 false
    [(0xfffefddecd90dffc, .force 19 28 (.fork 17 18 29)),
    (0x300e0000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_40124000000040 : Winning 28 0x2002600002 0x40124000000040 :=
  nodePacked 35 0 false
    [(0xff9ded97fd9fdd9d, .force 13 49 (.fork 5 9 53)),
    (0x22000000002220, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1000020000000248 : Winning 28 0x2002600002 0x1000020000000248 :=
  nodePacked 12 0 false
    [(0xeffdfddddd9dcdb5, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 7 52 (.force 23 20 (.force 55 39 (.fork 38 4 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1000020000001208 : Winning 28 0x2002600002 0x1000020000001208 :=
  nodePacked 6 0 false
    [(0xefcfeddfed9fed05, .force 5 53 (.fork 7 4 52)),
    (0x301000000000b0, .force 28 19 (.force 17 29 (.fork 49 13 33)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600042_1000020010001208,
     True.intro⟩

public theorem win_2002600002_1000020000008088 : Winning 28 0x2002600002 0x1000020000008088 :=
  nodePacked 11 0 false
    [(0xefdddddfbd9f5555, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600802_1000020040008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600802_1000220000008088,
     True.intro⟩

public theorem win_2002600002_1000020000100009 : Winning 28 0x2002600002 0x1000020000100009 :=
  nodePacked 40 2 false
    [(0xe020fc00dd80dff4, .force 17 29 (.fork 49 13 33)),
    (0xfdd00df200f0000, .force 5 53 (.fork 13 49 9)),
    (0x2000, .force 5 53 (.force 17 29 (.force 7 52 (.force 4 6 (.force 19 28 (.force 16 18 (.force 31 26 (.force 23 27 (.fork 55 38 39))))))))),
    (0x2000000000000, .force 17 29 (.force 5 53 (.force 19 28 (.force 16 18 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1000020004020800 : Winning 28 0x2002600002 0x1000020004020800 :=
  nodePacked 56 0 false
    [(0xeeddfddff99dd5dd, .force 5 53 (.fork 13 9 49)),
    (0x2000000002220, .force 19 28 (.force 7 52 (.force 23 20 (.force 39 55 (.force 27 31 (.force 51 15 (.fork 38 12 36))))))),
    (0x20000000000000, .force 28 19 (.force 13 49 (.force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1000020010801000 : Winning 28 0x2002600002 0x1000020010801000 :=
  nodePacked 44 0 false
    [(0xefddeddfed1fcddd, .force 5 53 (.fork 13 9 49)),
    (0x20000000000220, .force 49 13 (.fork 17 29 33))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002610800_20000004088088,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002610800_20000014008088,
     True.intro⟩

public theorem win_2002600002_1000020040008008 : Winning 28 0x2002600002 0x1000020040008008 :=
  nodePacked 45 0 false
    [(0xcffddddf9d9d5775, .force 13 49 (.fork 29 17 61)),
    (0x2002000020022800, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200a610000_b008004008000,
     True.intro⟩

public theorem win_2002600002_1000020204000800 : Winning 28 0x2002600002 0x1000020204000800 :=
  nodePacked 56 0 false
    [(0xeeddfdddf99fd5dd, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 20 23 (.force 28 19 (.force 24 16 (.force 8 40 (.force 42 59 (.force 0 63 (.fork 2 3 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1000120010000008 : Winning 28 0x2002600002 0x1000120010000008 :=
  nodePacked 12 0 false
    [(0xeffded95cd9dcff5, .force 49 13 (.fork 17 29 33)),
    (0x2000220022000, .force 5 53 (.force 7 52 (.force 4 6 (.fork 38 51 55))))]
    [35, 38] (by decide +kernel)
    ⟨moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002601002_1008120810000008),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600018_8024800081000,
     True.intro⟩

public theorem win_2002600002_1000120800000008 : Winning 28 0x2002600002 0x1000120800000008 :=
  nodePacked 38 0 false
    [(0xeff5ed95cd95cff5, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 4 55 (.force 5 53 (.fork 6 7 54)))]
    [12, 19, 28, 51] (by decide +kernel)
    ⟨moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_6002612000_700000400d000),
     moveForcesPacked 51 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006608002_1101020000000888),
     moveForcesPacked 12 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002601002_1008120810000008),
     moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006600082_1110020000008808),
     True.intro⟩

public theorem win_2002600002_1000124000000008 : Winning 28 0x2002600002 0x1000124000000008 :=
  nodePacked 35 0 false
    [(0xefdded97ed9fcdd5, .force 5 53 (.fork 13 9 49)),
    (0x22000000003220, .force 28 19 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600802_1110020004000008,
     True.intro⟩

public theorem win_2002600002_1000124000000020 : Winning 28 0x2002600002 0x1000124000000020 :=
  nodePacked 35 0 false
    [(0xeffded95cd95dfdd, .force 28 19 (.force 17 29 (.fork 49 13 33))),
    (0x20002200a2000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 42 32 (.force 0 63 (.fork 2 3 62)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600802_1110020004020000,
     True.intro⟩

public theorem win_2002600002_1000124000000200 : Winning 28 0x2002600002 0x1000124000000200 :=
  nodePacked 35 0 false
    [(0xeffded95cd95ddfd, .force 28 19 (.force 17 29 (.fork 49 13 33))),
    (0x20002200a2000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 42 32 (.force 0 63 (.fork 2 3 62)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600802_1110020204000000,
     True.intro⟩

public theorem win_2002600002_1000220000008008 : Winning 28 0x2002600002 0x1000220000008008 :=
  nodePacked 30 0 false
    [(0xefdddddfbd9f5555, .force 5 53 (.fork 13 9 49)),
    (0x22000000002a20, .force 7 52 (.force 29 17 (.fork 28 19 31)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a600010_800c00000b000,
     True.intro⟩

public theorem win_2002600002_1000220040000008 : Winning 28 0x2002600002 0x1000220040000008 :=
  nodePacked 15 0 false
    [(0xefdddddfbd9f5dd5, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1002020040008000 : Winning 28 0x2002600002 0x1002020040008000 :=
  nodePacked 45 0 false
    [(0xcddddddf9d9d5ddd, .force 5 53 (.force 13 9 (.fork 29 17 61))),
    (0x20000000000020, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x2200000020022200, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1002220000008000 : Winning 28 0x2002600002 0x1002220000008000 :=
  nodePacked 30 0 false
    [(0xeffddddf0d957ffd, .force 28 19 (.fork 29 17 31)),
    (0xb00a0000, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1002220040000000 : Winning 28 0x2002600002 0x1002220040000000 :=
  nodePacked 15 0 false
    [(0xeffcdddf20067ffd, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 31 48)))),
    (0x100009d990000, .force 5 53 (.force 0 10 (.force 2 3 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_1011020020000000 : Winning 28 0x2002600002 0x1011020020000000 :=
  nodePacked 56 0 false
    [(0xeec0fddfdd9fdddd, .force 13 49 (.fork 5 9 53)),
    (0x2e000000002220, .force 20 23 (.force 28 19 (.force 24 16 (.force 8 40 (.force 42 59 (.force 2 62 (.fork 0 3 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2000000000142004 : Winning 28 0x2002600002 0x2000000000142004 :=
  nodePacked 41 0 false
    [(0xceeaddd9b98b5771, .force 45 33 (.force 52 7 (.force 60 3 (.force 48 56 (.fork 15 26 30))))),
    (0x1000200000008, .force 52 7 (.force 28 19 (.force 53 5 (.force 57 9 (.force 54 55 (.force 51 60 (.fork 38 6 12))))))),
    (0x110000044008880, .force 28 19 (.force 57 9 (.force 60 3 (.force 51 54 (.fork 12 38 44))))),
    (0x1000200000000000, .force 29 17 (.force 52 7 (.force 53 5 (.force 9 57 (.force 54 55 (.force 6 38 (.force 12 3 (.force 63 46 (.force 48 58 (.force 24 36 (.fork 26 15 27)))))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2006610000_790000020,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2006610000_b90000020,
     True.intro⟩

public theorem win_2002600002_2000000008102001 : Winning 28 0x2002600002 0x2000000008102001 :=
  nodePacked 60 2 false
    [(0xceeedddd918f5f74, .force 52 7 (.force 48 56 (.force 41 3 (.force 15 26 (.fork 45 30 33))))),
    (0x220000000008, .force 29 17 (.force 28 19 (.force 52 7 (.force 48 56 (.force 31 30 (.fork 26 15 16)))))),
    (0x111000244008080, .force 28 19 (.force 12 44 (.force 41 3 (.force 51 38 (.fork 57 9 54)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002618000_40000080880021,
     True.intro⟩

public theorem win_2002600002_2000000020002005 : Winning 28 0x2002600002 0x2000000020002005 :=
  nodePacked 45 3 false
    [(0x1101020244008808, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0xceeedddd999f5770, .force 52 7 (.force 41 33 (.force 60 3 (.force 48 56 (.fork 15 26 30))))),
    (0x10000000000080, .force 33 41 (.force 17 49 (.force 19 28 (.force 18 16 (.force 48 3 (.fork 26 15 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2000000020002801 : Winning 28 0x2002600002 0x2000000020002801 :=
  nodePacked 45 2 false
    [(0xdd0ddf1fdd0fd70c, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x2e200c000900070, .force 52 7 (.force 41 33 (.force 60 3 (.force 15 30 (.fork 48 26 56))))),
    (0x10000000000080, .force 28 19 (.force 41 33 (.force 60 3 (.force 15 30 (.force 12 44 (.force 57 9 (.fork 51 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2000000020042004 : Winning 28 0x2002600002 0x2000000020042004 :=
  nodePacked 45 0 false
    [(0xceeaddd9999b5771, .force 52 7 (.force 41 33 (.force 60 3 (.force 48 56 (.fork 15 26 30))))),
    (0x1101020244008808, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x10000000000080, .force 20 23 (.force 41 33 (.force 9 57 (.force 3 60 (.force 12 6 (.force 19 28 (.fork 51 35 38)))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200a610000_11180880000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200a610000_101180880000,
     True.intro⟩

public theorem win_2002600002_2000000021002001 : Winning 28 0x2002600002 0x2000000021002001 :=
  nodePacked 45 2 false
    [(0xdd0ddf1fdc0fdf0c, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x2e200c000900070, .force 41 33 (.force 52 7 (.force 60 3 (.force 48 56 (.fork 15 26 30))))),
    (0x10000000000080, .force 28 19 (.force 41 33 (.force 60 3 (.force 12 44 (.force 15 30 (.force 57 9 (.fork 51 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2000000028002001 : Winning 28 0x2002600002 0x2000000028002001 :=
  nodePacked 45 2 false
    [(0xceeedddd919f5774, .force 52 7 (.force 41 33 (.force 60 3 (.force 48 56 (.fork 15 26 30))))),
    (0x1101020244008808, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x10000000000080, .force 41 33 (.force 60 3 (.force 57 9 (.force 51 54 (.force 12 38 (.fork 28 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2000000100012001 : Winning 28 0x2002600002 0x2000000100012001 :=
  nodePacked 48 2 false
    [(0xceeedddc999e5f74, .force 15 26 (.force 52 7 (.force 60 56 (.force 41 3 (.fork 45 30 33))))),
    (0x1100020244008008, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x10200000000080, .force 29 17 (.force 19 28 (.force 53 5 (.force 15 26 (.force 63 58 (.force 31 47 (.fork 23 20 27)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002600018_b0000000000007,
     True.intro⟩

public theorem win_2002600002_2000000120002001 : Winning 28 0x2002600002 0x2000000120002001 :=
  nodePacked 45 2 false
    [(0xceeeddd0999e5774, .force 52 7 (.force 41 33 (.force 60 3 (.force 48 56 (.fork 15 26 30))))),
    (0x1100020e44008808, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x10000000000080, .force 33 41 (.force 17 49 (.force 19 28 (.force 18 16 (.force 48 3 (.fork 26 15 30))))))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200a610000_80880111,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200a610000_80881101,
     True.intro⟩

public theorem win_2002600002_2000000400022001 : Winning 28 0x2002600002 0x2000000400022001 :=
  nodePacked 51 2 false
    [(0xdd05df9bdd9dcf0c, .force 5 53 (.force 7 52 (.force 4 6 (.fork 38 12 55)))),
    (0x2f20040000010f0, .force 19 28 (.force 23 20 (.force 27 31 (.force 15 39 (.fork 26 24 48)))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002608002_2022000000000421,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002608002_2202000000000421,
     True.intro⟩

end TicTacToe.Qubic
