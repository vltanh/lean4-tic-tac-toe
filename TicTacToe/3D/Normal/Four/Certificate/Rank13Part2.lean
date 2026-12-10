module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank14

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_101600c202709_b000e010200d802 : Winning 20 0x101600c202709 0xb000e010200d802 :=
  nodePacked 58 2 false
    [(0x70def09ef1df00d4, .fork 53 5 63),
    (0x8020000000000020, .force 31 16 (.force 23 19 (.fork 20 22 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101600c202709_d000e010200d802 : Winning 20 0x101600c202709 0xd000e010200d802 :=
  nodePacked 57 2 false
    [(0xe06e4006a1cf00e4, .force 36 39 (.force 20 60 (.fork 4 52 55))),
    (0x90909010000010, .force 18 33 (.force 22 30 (.fork 20 23 60))),
    (0x1000200840100000, .force 39 36 (.force 31 16 (.force 23 19 (.fork 55 4 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024224186025_2026012402270002 : Winning 20 0x1024224186025 0x2026012402270002 :=
  nodePacked 57 3 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .force 56 11 (.force 60 52 (.force 54 51 (.fork 22 3 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024224186025_2206012402270002 : Winning 20 0x1024224186025 0x2206012402270002 :=
  nodePacked 53 3 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .force 56 11 (.force 60 52 (.force 35 44 (.fork 3 22 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102448e180068_1008080051878401 : Winning 20 0x102448e180068 0x1008080051878401 :=
  nodePacked 45 1 false
    [(0xedb6013320607b96, .force 44 35 (.fork 46 42 47)),
    (0x100800000000, .force 12 9 (.force 7 4 (.force 37 33 (.fork 22 52 54)))),
    (0x40c48000000000, .force 57 9 (.force 33 37 (.fork 35 32 44))),
    (0x200000000000000, .force 54 22 (.force 44 35 (.fork 46 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102448e180068_1008280011878401 : Winning 20 0x102448e180068 0x1008280011878401 :=
  nodePacked 30 1 false
    [(0xedb6c5bb20606996, .fork 9 12 57),
    (0x200000000000200, .force 54 22 (.force 14 50 (.fork 46 42 62))),
    (0x1000, .force 44 35 (.force 14 50 (.fork 46 42 62))),
    (0x100000000000, .force 12 9 (.force 14 50 (.fork 46 42 62))),
    (0x40000000000000, .force 57 9 (.force 14 50 (.fork 46 42 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102448e181028_1008100051878401 : Winning 20 0x102448e181028 0x1008100051878401 :=
  nodePacked 45 1 false
    [(0xedb6cdbb20606996, .fork 9 6 57),
    (0x240, .force 11 56 (.force 59 43 (.fork 42 8 46))),
    (0x40000000000000, .force 57 9 (.force 11 56 (.force 59 43 (.fork 42 8 46))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_103c0d4421028_10480008291d8401,
     True.intro⟩

public theorem win_102448e181028_1008300011878401 : Winning 20 0x102448e181028 0x1008300011878401 :=
  nodePacked 30 1 false
    [(0xedb60dbb20606996, .fork 9 6 57),
    (0x800000000240, .force 46 42 (.fork 14 50 62)),
    (0x40000000000000, .force 57 9 (.force 14 50 (.fork 46 42 62)))]
    [46, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10244ce181028_1008700011878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10244ce181028_1208300011878401,
     True.intro⟩

public theorem win_102448e181028_1208100011878401 : Winning 20 0x102448e181028 0x1208100011878401 :=
  nodePacked 54 1 false
    [(0xedb6cdbb20206996, .fork 6 9 22),
    (0x400240, .force 11 56 (.force 59 43 (.fork 42 8 46)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_18047022848211_88a14082001010e8,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_18047022848211_8c814082001010e8,
     True.intro⟩

public theorem win_10244ce180028_1008300011878401 : Winning 20 0x10244ce180028 0x1008300011878401 :=
  nodePacked 12 1 false
    [(0xedb60dbb20606996, .fork 9 6 57),
    (0x800000000240, .force 46 42 (.fork 14 50 62)),
    (0x40000000000000, .force 57 9 (.force 14 50 (.fork 46 42 62)))]
    [46, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10244ce181028_1008700011878401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10244ce181028_1208300011878401,
     True.intro⟩

public theorem win_10244ce180028_1208200011878401 : Winning 20 0x10244ce180028 0x1208200011878401 :=
  nodePacked 54 1 false
    [(0xadb289b320603bd6, .force 44 35 (.force 14 50 (.fork 46 42 62))),
    (0x4004440800004000, .force 6 22 (.force 4 7 (.force 52 36 (.fork 55 21 53))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_22062221c08043_e401281000023228,
     True.intro⟩

public theorem win_1024624186021_2026012002270006 : Winning 20 0x1024624186021 0x2026012002270006 :=
  nodePacked 57 3 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .fork 35 32 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_1024624186021_2206012002270006 : Winning 20 0x1024624186021 0x2206012002270006 :=
  nodePacked 53 3 false
    [(0xddd8fc99d9c00bd8, .fork 15 10 12),
    (0x9400, .fork 35 32 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_10247006c2101_80a04280203104a : Winning 20 0x10247006c2101 0x80a04280203104a :=
  nodePacked 9 2 false
    [(0x4000044004004, .force 20 23 (.force 60 40 (.force 52 56 (.fork 4 36 55)))),
    (0x7770f990b9908cb0, .force 26 30 (.fork 50 2 14)),
    (0x8000000000000000, .force 55 4 (.force 26 30 (.fork 50 2 14)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10247006c2301_88a04280203104a,
     True.intro⟩

public theorem win_10247006c2101_88a04280203100a : Winning 20 0x10247006c2101 0x88a04280203100a :=
  nodePacked 63 2 false
    [(0x4000000000204, .force 6 54 (.force 20 23 (.force 60 40 (.force 26 30 (.fork 56 11 52))))),
    (0x7770f990b9908cb0, .force 50 2 (.fork 26 14 30)),
    (0x44004000, .force 50 2 (.force 58 53 (.fork 54 6 62)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1806401020b624_10000128024840db,
     True.intro⟩

public theorem win_10247006c2201_a04280203114a : Winning 20 0x10247006c2201 0xa04280203114a :=
  nodePacked 59 2 false
    [(0x4000044004004, .force 4 55 (.force 20 23 (.force 52 36 (.fork 60 40 56)))),
    (0xf7f0f990b9908cb0, .force 26 30 (.fork 50 2 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_10247006c2201_80a04280203104a : Winning 20 0x10247006c2201 0x80a04280203104a :=
  nodePacked 8 2 false
    [(0x4000044004004, .force 20 23 (.force 60 40 (.force 52 56 (.fork 4 36 55)))),
    (0x7770f990b9908cb0, .force 26 30 (.fork 50 2 14)),
    (0x8000000000000000, .force 55 4 (.force 26 30 (.fork 50 2 14)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10247006c2301_88a04280203104a,
     True.intro⟩

public theorem win_1026008a22548_808a0080020090b3 : Winning 20 0x1026008a22548 0x808a0080020090b3 :=
  nodePacked 59 2 false
    [(0x7774351f555d4004, .fork 11 9 43),
    (0x880000000a00, .force 31 19 (.fork 22 20 54))]
    [29, 31, 46] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20364112c8201_1209101b0200300a,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20364112c8201_1109101b0200300a,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20364112c8201_1049101b0200300a,
     True.intro⟩

public theorem win_1026048601429_1030240007018304 : Winning 20 0x1026048601429 0x1030240007018304 :=
  nodePacked 59 1 false
    [(0x668ed09fa00e6092, .force 54 6 (.force 43 11 (.fork 23 20 63))),
    (0x40080000800840, .force 55 4 (.force 35 44 (.fork 51 19 63))),
    (0x8000000010000000, .force 20 23 (.force 43 11 (.force 39 36 (.fork 35 44 47))))]
    [20, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18461006208249_8a0008e8204010a4,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18461006208249_8a0000e820c010a4,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18461006208249_8a8000e8204010a4,
     True.intro⟩

public theorem win_1026048601429_1030240007118204 : Winning 20 0x1026048601429 0x1030240007118204 :=
  nodePacked 28 1 false
    [(0xe70ed99fa08e68c2, .fork 4 8 55),
    (0x10, .force 36 39 (.force 35 44 (.force 19 51 (.fork 31 23 29)))),
    (0x40000000000000, .force 55 4 (.force 36 39 (.force 31 29 (.force 19 23 (.fork 35 44 51))))),
    (0x80000000000000, .force 54 6 (.force 35 44 (.force 19 51 (.fork 31 23 29)))),
    (0x800000000000000, .force 8 4 (.force 36 39 (.force 31 29 (.force 19 23 (.fork 35 44 51)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102604a281429_2a048004478144,
     True.intro⟩

public theorem win_10348d4421020_10081400211d8401 : Winning 20 0x10348d4421020 0x10081400211d8401 :=
  nodePacked 21 1 false
    [(0x6536e83702806b0e, .force 4 55 (.fork 6 7 54)),
    (0x88800000000000d0, .force 37 53 (.force 33 45 (.fork 1 49 61))),
    (0x200000000000000, .force 54 6 (.force 55 4 (.fork 53 37 52)))]
    [27, 39, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10348d4621020_10081400291d8401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10348d4621020_10081480211d8401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10348d4621020_10481400211d8401,
     True.intro⟩

public theorem win_103c0d4421020_10080008291d8401 : Winning 20 0x103c0d4421020 0x10080008291d8401 :=
  nodePacked 3 1 false
    [(0xedb6fc3702a06996, .fork 6 9 54),
    (0x240, .force 14 50 (.force 62 46 (.fork 42 2 43))),
    (0x200000000000000, .force 54 6 (.force 14 50 (.force 62 46 (.fork 42 2 43))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_103c0d4421028_10480008291d8401,
     True.intro⟩

public theorem win_103c0d4421020_10480000291d8401 : Winning 20 0x103c0d4421020 0x10480000291d8401 :=
  nodePacked 57 1 false
    [(0xedb6603702a06bde, .force 35 44 (.fork 43 42 47)),
    (0x9c0000000000, .force 37 36 (.force 9 25 (.force 1 13 (.fork 33 45 49))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_244a1004648205_e401000441805448,
     True.intro⟩

public theorem win_10404cc5810a0_10c8008010878401 : Winning 20 0x10404cc5810a0 0x10c8008010878401 :=
  nodePacked 57 1 false
    [(0x6526fb4b22206b4e, .force 52 37 (.fork 36 4 24)),
    (0x3001000010, .force 62 2 (.fork 46 14 38))]
    [52, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210ac82862,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210b482862,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_388401020078d_80004210e482862,
     True.intro⟩

public theorem win_10404cc5810a0_1288008010878401 : Winning 20 0x10404cc5810a0 0x1288008010878401 :=
  nodePacked 54 1 false
    [(0x6536fb6b20206b5e, .fork 24 25 36),
    (0x1003000000, .fork 6 4 38)]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111129185_40100530424d2010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024111129185_40100530064d2010,
     True.intro⟩

public theorem win_10404cc5810a0_1888008010878401 : Winning 20 0x10404cc5810a0 0x1888008010878401 :=
  nodePacked 63 1 false
    [(0x6536bb3b03206b5e, .fork 46 29 38),
    (0x404020000000, .fork 24 25 36)]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024115129181_100530424d2014,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024115129181_40100530424d2010,
     True.intro⟩

public theorem win_10404cc5810a0_9088008010878401 : Winning 20 0x10404cc5810a0 0x9088008010878401 :=
  nodePacked 59 1 false
    [(0x536f37b2020605e, .force 43 11 (.fork 25 8 24)),
    (0x2000000003000b00, .force 62 2 (.fork 46 14 38))]
    [43, 54, 57, 62] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024151129181_100530864d2010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024151129181_100530064d2014,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024151129181_40100530064d2010,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_2024151129181_100530064d2410,
     True.intro⟩

public theorem win_104069e280028_8010001d78403 : Winning 20 0x104069e280028 0x8010001d78403 :=
  nodePacked 60 2 false
    [(0xeec67ac060007b44, .force 56 52 (.force 32 35 (.fork 37 47 53))),
    (0x130803900000090, .force 8 59 (.force 29 30 (.force 46 38 (.fork 12 44 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104069e280028_1008000001d78403 : Winning 20 0x104069e280028 0x1008000001d78403 :=
  nodePacked 40 2 false
    [(0xe5b6d0f9200072d4, .force 43 41 (.fork 59 8 11)),
    (0x8002a0000000900, .force 30 29 (.force 32 35 (.fork 37 47 53)))]
    [30, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_105069e280028_1008000041d78403,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_105069e280028_1048000001d78403,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_105069e280028_1208000001d78403,
     True.intro⟩

public theorem win_10407c182000b_a0108147d0004 : Winning 20 0x10407c182000b 0xa0108147d0004 :=
  nodePacked 25 4 false
    [(0x7ff472d028007ff0, .force 63 43 (.fork 47 15 37)),
    (0x8000882000008000, .force 12 36 (.fork 8 4 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_104203b412009_8002404584985000 : Winning 20 0x104203b412009 0x8002404584985000 :=
  nodePacked 50 1 false
    [(0x1ff8199800220ff6, .force 33 18 (.fork 45 41 61)),
    (0x2000220040040000, .force 62 2 (.force 7 52 (.force 59 8 (.fork 11 15 43))))]
    [15, 33, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_352d104204009_800489282203b000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_352d104204009_8004892822073000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_352d104204009_80048928a2033000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_352d104204009_a004892822033000,
     True.intro⟩

public theorem win_104203b412009_8002404584989000 : Winning 20 0x104203b412009 0x8002404584989000 :=
  nodePacked 47 1 false
    [(0x4000000000040006, .force 52 7 (.fork 60 41 56)),
    (0x3ff83b9840220ff0, .force 33 18 (.fork 2 1 62))]
    [14, 33, 50] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_12a4b84201801_8100d02400d18088,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_12a4b84201801_8100d02401d18008,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_12a4b84201801_8110d02400d18008,
     True.intro⟩

public theorem win_104203b412009_8002404784981000 : Winning 20 0x104203b412009 0x8002404784981000 :=
  nodePacked 35 1 false
    [(0x1200020000040226, .force 17 21 (.force 7 52 (.force 59 8 (.fork 11 15 43)))),
    (0x6df8399040220dd0, .force 1 2 (.force 9 5 (.fork 41 57 60)))]
    [14, 15, 47, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104283b412009_8002404784985000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104283b412009_8002404784989000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104283b412009_8002c04784981000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104283b412009_8006404784981000,
     True.intro⟩

public theorem win_104203b412009_8002c04584981000 : Winning 20 0x104203b412009 0x8002c04584981000 :=
  nodePacked 15 1 false
    [(0x4000100000040006, .force 45 61 (.fork 60 30 41)),
    (0x3ff80b9840220ff0, .force 33 18 (.fork 2 1 62))]
    [14, 33, 45, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b41a009_8002c04584985000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b41a009_8002c04784981000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b41a009_8002e04584981000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b41a009_8006c04584981000,
     True.intro⟩

public theorem win_104203b412009_8006404584981000 : Winning 20 0x104203b412009 0x8006404584981000 :=
  nodePacked 14 1 false
    [(0x4000000000000002, .force 52 7 (.fork 60 41 56)),
    (0x3ff83b9040260ff0, .fork 2 1 62),
    (0x800000000, .force 33 18 (.fork 2 1 62))]
    [2, 15, 33, 47] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b456009_8006404784981004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b416009_8006404584989000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b416009_8006404784981000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104203b416009_8006c04584981000,
     True.intro⟩

public theorem win_10440c3821029_80018147d0410 : Winning 20 0x10440c3821029 0x80018147d0410 :=
  nodePacked 52 1 false
    [(0x6246, .force 63 43 (.fork 46 29 34)),
    (0xffe6fba728008980, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_10448c3821021_80010147d0418 : Winning 20 0x10448c3821021 0x80010147d0418 :=
  nodePacked 52 1 false
    [(0xf6e6e0a72800eac6, .force 41 44 (.force 40 43 (.fork 8 56 59))),
    (0x900190000000100, .force 46 34 (.force 14 62 (.force 15 13 (.fork 63 29 47))))]
    [41] (by decide +kernel)
    ⟨moveForcesPacked 60 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_b1600a8540029_10040042172b1402),
     True.intro⟩

public theorem win_1044e2408120a_3048420102270040 : Winning 20 0x1044e2408120a 0x3048420102270040 :=
  nodePacked 57 0 false
    [(0xdb6b900c8c06db5, .force 36 24 (.fork 37 15 39)),
    (0xb011108000, .force 10 58 (.force 8 11 (.fork 0 2 4)))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84001881_8110d02400d18008,
     transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84001881_8110d02400e18008,
     True.intro⟩

public theorem win_1044e2408120a_3208420102270040 : Winning 20 0x1044e2408120a 0x3208420102270040 :=
  nodePacked 54 0 false
    [(0x990b9b0d9d0a9b1, .force 58 10 (.fork 50 14 62)),
    (0x404000000004404, .force 36 24 (.fork 37 15 39))]
    [49, 53, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_352d184004009_8004a9282201b000,
     transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_352d184004009_a00489282201b000,
     transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_352d184004009_800489282203b000,
     transportedSparse sym124 (by decide +kernel) (by decide +kernel) win_352d184004009_800489282221b000,
     True.intro⟩

public theorem win_1044e2408120a_7008420102270040 : Winning 20 0x1044e2408120a 0x7008420102270040 :=
  nodePacked 63 0 false
    [(0x992b9b0d9d0a9b5, .force 14 50 (.fork 58 10 53)),
    (0x424000000000400, .force 36 24 (.fork 37 15 39))]
    [14, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84201801_8100d02401d18008,
     transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84201801_8110d02400d18008,
     transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84201801_8100d02400d18088,
     True.intro⟩

public theorem win_1044e2408120a_b008420102270040 : Winning 20 0x1044e2408120a 0xb008420102270040 :=
  nodePacked 62 0 false
    [(0x400005, .force 14 50 (.fork 15 13 37)),
    (0x536b9b0d990edb0, .fork 2 0 22)]
    [54, 55, 57, 59] (by decide +kernel)
    ⟨transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84101801_8110d02400e18008,
     transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84101801_8120d02400e18008,
     transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84101801_8100d02400e18088,
     transportedSparse sym60 (by decide +kernel) (by decide +kernel) win_12a4b84101801_8100d02400e18028,
     True.intro⟩

public theorem win_10450028820ab_b0002000729214 : Winning 20 0x10450028820ab 0xb0002000729214 :=
  nodePacked 54 6 false
    [(0x7f0ebb8099004d40, .force 33 18 (.force 34 46 (.fork 32 16 35))),
    (0xf44050000, .force 43 63 (.force 59 8 (.fork 27 11 31))),
    (0x8000400020000000, .force 32 16 (.force 44 40 (.fork 35 41 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10450028820ab_d0002000729214 : Winning 20 0x10450028820ab 0xd0002000729214 :=
  nodePacked 53 6 false
    [(0x7b0ef38ffd054d40, .fork 63 43 58),
    (0x8400080000000000, .force 32 16 (.force 44 40 (.fork 35 41 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10450d2821021_80000257d0418 : Winning 20 0x10450d2821021 0x80000257d0418 :=
  nodePacked 35 1 false
    [(0xffe660070800eb46, .force 41 44 (.force 39 37 (.fork 43 40 47))),
    (0x10190000000080, .force 34 46 (.force 32 33 (.fork 37 39 47))),
    (0x82a000000000, .force 60 44 (.force 15 45 (.force 46 34 (.fork 14 13 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10450d2821021_80008257d0410 : Winning 20 0x10450d2821021 0x80008257d0410 :=
  nodePacked 3 1 false
    [(0x6246, .force 37 39 (.force 63 43 (.fork 47 15 32))),
    (0xfff6fba708008980, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046028208a49_8100421007001582 : Winning 20 0x1046028208a49 0x8100421007001582 :=
  nodePacked 40 2 false
    [(0x7efe388ed0de6034, .fork 32 16 47),
    (0x800100010000, .force 22 54 (.fork 20 23 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046028208a49_8100431007001482 : Winning 20 0x1046028208a49 0x8100431007001482 :=
  nodePacked 8 2 false
    [(0x7efe388ed0de6034, .fork 32 16 47),
    (0x800000010000, .force 53 5 (.force 55 4 (.fork 54 22 52)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046028208b49_8100431107001482,
     True.intro⟩

public theorem win_1046196100109_1800800241e19400 : Winning 20 0x1046196100109 0x1800800241e19400 :=
  nodePacked 45 1 false
    [(0x27f01b9808000af6, .force 34 46 (.force 51 17 (.fork 49 13 50))),
    (0x2000000002000, .force 14 50 (.force 36 39 (.force 44 40 (.force 35 41 (.force 51 19 (.fork 34 17 46)))))),
    (0x4000, .force 13 49 (.force 36 39 (.force 44 40 (.force 35 41 (.force 51 19 (.fork 34 17 46)))))),
    (0xc004400420060000, .force 1 2 (.force 13 49 (.force 9 5 (.force 36 39 (.force 40 44 (.fork 41 43 57)))))),
    (0x8000000080000, .force 2 1 (.force 34 46 (.fork 50 14 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1067890500102_1000118104211059 : Winning 20 0x1067890500102 0x1000118104211059 :=
  nodePacked 9 2 false
    [(0xedeee8066986ec24, .force 7 52 (.fork 25 19 57)),
    (0x10000002000080, .force 5 13 (.force 46 34 (.force 62 2 (.fork 30 14 29)))),
    (0x80000, .force 7 52 (.fork 25 57 59)),
    (0x200000000000000, .force 7 52 (.fork 25 19 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_1067890500202_1000118104211059 : Winning 20 0x1067890500202 0x1000118104211059 :=
  nodePacked 8 2 false
    [(0xedeee8066986ec24, .force 7 52 (.fork 25 19 57)),
    (0x10000002000080, .force 5 13 (.force 46 34 (.force 62 2 (.fork 30 14 29)))),
    (0x80000, .force 7 52 (.fork 25 57 59)),
    (0x200000000000000, .force 7 52 (.fork 25 19 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_10820424d1881_81100201b4828008 : Winning 20 0x10820424d1881 0x81100201b4828008 :=
  nodePacked 47 1 false
    [(0x5ee0559e09304776, .force 49 13 (.fork 51 38 50)),
    (0x200e204000002000, .force 8 4 (.fork 59 27 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_10820424d1881_81108201b4820008 : Winning 20 0x10820424d1881 0x81108201b4820008 :=
  nodePacked 15 1 false
    [(0x7eec75de09300776, .fork 13 14 49),
    (0x2000000006000, .force 59 27 (.fork 8 4 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_10820424d9081_80108201b4820808 : Winning 20 0x10820424d9081 0x80108201b4820808 :=
  nodePacked 56 1 false
    [(0x7eec75de09300776, .fork 13 14 49),
    (0x2000000006000, .force 36 24 (.fork 38 39 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_10820424d9081_81108201b4820008 : Winning 20 0x10820424d9081 0x81108201b4820008 :=
  nodePacked 11 1 false
    [(0x7eec75de09300776, .fork 13 14 49),
    (0x2000000006000, .force 59 27 (.fork 8 4 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c48c2121021_8808000004ed0418 : Winning 20 0x10c48c2121021 0x8808000004ed0418 :=
  nodePacked 55 1 false
    [(0x7776e0b73900ebc6, .fork 41 40 44),
    (0x110000000000, .force 39 47 (.fork 36 24 37)),
    (0x20000000000, .force 60 40 (.fork 28 29 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c80844a1281_88800002a248d08 : Winning 20 0x10c80844a1281 0x88800002a248d08 :=
  nodePacked 63 1 false
    [(0x7776731651906066, .force 47 35 (.fork 32 16 37)),
    (0x802900010000, .force 40 41 (.force 60 20 (.fork 62 2 61)))]
    [4, 38] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_14046092861009_b00900d710014,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_14046092861009_b00100d718014,
     True.intro⟩

public theorem win_10c80e4401850_8880004012a4c088 : Winning 20 0x10c80e4401850 0x8880004012a4c088 :=
  nodePacked 51 0 false
    [(0x7676f03f091b2727, .fork 41 40 56),
    (0x100030000000000, .force 8 0 (.fork 10 9 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_10ca0e4401840_80c0004012a4c088 : Winning 20 0x10ca0e4401840 0x80c0004012a4c088 :=
  nodePacked 4 0 false
    [(0x7606f01f091b2727, .fork 41 40 56),
    (0x108030000000000, .force 59 27 (.fork 47 32 35))]
    [52, 53, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10ca0e4401850_80d0004012a4c088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10ca0e4401850_80e0004012a4c088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10ca0e4401850_88c0004012a4c088,
     True.intro⟩

public theorem win_10ca0e4401840_80d0000012a4c088 : Winning 20 0x10ca0e4401840 0x80d0000012a4c088 :=
  nodePacked 53 0 false
    [(0x7706f30f081b2727, .fork 36 24 38),
    (0x8001001000000, .force 59 27 (.fork 47 32 35))]
    [4, 38, 59] (by decide +kernel)
    ⟨moveForcesPacked 38 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_12e30a6004448_8400d14b00409804),
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_12c30a6004448_8400d34100409804,
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_12c30a6004448_8400d14110409804,
     True.intro⟩

public theorem win_10ca0e4401840_80e0000012a4c088 : Winning 20 0x10ca0e4401840 0x80e0000012a4c088 :=
  nodePacked 52 0 false
    [(0x770e7316011b2727, .force 59 27 (.fork 47 32 35)),
    (0x800908000010, .force 38 36 (.fork 41 40 56))]
    [38, 59] (by decide +kernel)
    ⟨transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_12c21a6004448_8400d35000409804,
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_12c21a6004448_8400d15010409804,
     True.intro⟩

public theorem win_10ca0e4401840_88c0000012a4c088 : Winning 20 0x10ca0e4401840 0x88c0000012a4c088 :=
  nodePacked 51 0 false
    [(0x7606f01f091b2727, .fork 41 40 56),
    (0x100030000000010, .force 38 36 (.fork 47 32 35))]
    [38, 52, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_9035072208120_1130002084523011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_9035072208120_11b0000084523011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_9035072208120_1170000084523011,
     True.intro⟩

public theorem win_110c0a4c04a04_8004e808000c9048 : Winning 20 0x110c0a4c04a04 0x8004e808000c9048 :=
  nodePacked 51 0 false
    [(0x7ff207370b0025b3, .force 30 28 (.fork 21 16 20)),
    (0x20000, .force 16 21 (.force 10 8 (.fork 42 58 62))),
    (0x10300000, .force 7 55 (.fork 37 36 52))]
    [16, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_910c0a4c04a04_8004e808000d9048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_910c0a4c04a04_8004e808400c9048,
     True.intro⟩

public theorem win_110c0a4c04a04_8004e80840049048 : Winning 20 0x110c0a4c04a04 0x8004e80840049048 :=
  nodePacked 60 0 false
    [(0x6ee205371b3325b3, .fork 56 41 52),
    (0x118020000000000, .force 19 27 (.fork 21 16 20))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_92208a6804940_8100d88019009208,
     True.intro⟩

public theorem win_11280a6804940_8100e80801089208 : Winning 20 0x11280a6804940 0x8100e80801089208 :=
  nodePacked 51 0 false
    [(0x6ef00537187724b7, .fork 50 38 49),
    (0x1006004000000000, .force 30 28 (.fork 21 16 17))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91280a6804940_8100e80841089208,
     True.intro⟩

end TicTacToe.Qubic
