module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200062a054_2000172b : Winning 24 0x200062a054 0x2000172b :=
  nodePacked 11 7 false
    [(0x7f3fbf9fdf9d4080, .fork 38 54 55),
    (0xc0004000000000, .force 52 7 (.fork 20 23 36))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a854_40002000172b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200062a854_800000002000172b,
     True.intro⟩

public theorem win_200062a054_40002000132b : Winning 24 0x200062a054 0x40002000132b :=
  nodePacked 63 7 false
    [(0x7f3fbf9fdf9d4080, .fork 38 54 55),
    (0xc0004000000800, .force 10 14 (.force 20 23 (.fork 52 7 36)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1080c408309_b000e0012080800,
     True.intro⟩

public theorem win_200062a054_800000002000132b : Winning 24 0x200062a054 0x800000002000132b :=
  nodePacked 46 7 false
    [(0x6f3fbe9fdf0d4080, .force 23 20 (.fork 38 54 55)),
    (0x10c0014000100800, .force 10 14 (.force 26 48 (.fork 42 58 62)))]
    [10, 23] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1081c008309_b000e0002480800,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1081c008309_a000e0002480804,
     True.intro⟩

public theorem win_200062a144_40002000123b : Winning 24 0x200062a144 0x40002000123b :=
  nodePacked 63 7 false
    [(0x37fdbbdfdd9d4c80, .force 25 49 (.fork 42 59 62)),
    (0x4802040002000000, .force 31 47 (.fork 26 16 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_200062a144_800000002000123b : Winning 24 0x200062a144 0x800000002000123b :=
  nodePacked 46 7 false
    [(0x7fbab79fdb1d0880, .force 14 10 (.force 38 54 (.fork 26 48 50))),
    (0x45084004004400, .force 23 20 (.force 25 49 (.fork 42 59 62)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004c01c12_10000000401080ed,
     True.intro⟩

public theorem win_2000a0b228_1020020002004047 : Winning 24 0x2000a0b228 0x1020020002004047 :=
  nodePacked 10 4 false
    [(0xefdffcdffd4f0010, .fork 11 7 8),
    (0x10000000980, .force 20 22 (.force 26 48 (.force 42 58 (.force 63 43 (.fork 31 16 47)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a0b628_1020020002104047,
     True.intro⟩

public theorem win_2000a0b228_1020020002004443 : Winning 24 0x2000a0b228 0x1020020002004443 :=
  nodePacked 2 4 false
    [(0xeecffcdff90f0110, .force 7 11 (.fork 22 20 52)),
    (0x110000000400880, .force 63 43 (.force 31 47 (.fork 26 16 48))),
    (0x10004000000, .force 20 22 (.force 11 7 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a0b22c_1020020002104443,
     True.intro⟩

public theorem win_2000a0b228_1020020002104043 : Winning 24 0x2000a0b228 0x1020020002104043 :=
  nodePacked 40 2 false
    [(0x6fde7457794e0990, .force 63 43 (.force 31 47 (.fork 26 16 48))),
    (0x8000888880010000, .force 11 7 (.force 48 26 (.force 24 36 (.fork 8 10 56)))),
    (0x1000004000000, .force 63 43 (.force 47 31 (.force 46 29 (.force 44 45 (.fork 32 36 42)))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2240201079_1020204000408b80,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2240201079_1020204000408780,
     True.intro⟩

public theorem win_2001839003_9e282008 : Winning 24 0x2001839003 0x9e282008 :=
  nodePacked 22 2 false
    [(0xfff6ffc600144ff4, .fork 48 32 36),
    (0x1001900000000, .force 51 34 (.force 4 8 (.force 5 10 (.fork 7 6 52))))]
    [29, 30, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c39003_be282008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c39003_de282008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c39003_800009e282008,
     True.intro⟩

public theorem win_2001839003_800008e282008 : Winning 24 0x2001839003 0x800008e282008 :=
  nodePacked 35 2 false
    [(0xfff6ffc660144ff4, .fork 48 32 36),
    (0x400000, .force 28 20 (.fork 48 32 36)),
    (0x1001100000000, .force 8 4 (.force 40 56 (.fork 20 28 60)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2801839003_800009e282008,
     True.intro⟩

public theorem win_2001c38011_be280020 : Winning 24 0x2001c38011 0xbe280020 :=
  nodePacked 30 1 false
    [(0xfffeffce00146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 60 45 (.fork 3 11 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002409c11_8440040041e0 : Winning 24 0x2002409c11 0x8440040041e0 :=
  nodePacked 50 1 false
    [(0xaffb0991a9b72206, .force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))),
    (0x810080008, .force 49 13 (.force 48 51 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))),
    (0x5000320240000000, .force 28 19 (.force 49 13 (.force 48 51 (.force 16 32 (.fork 24 20 36)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10080c6221008_84880000280d8000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10080c6221008_8c080000280d8000,
     True.intro⟩

public theorem win_2002409c11_8444040001e0 : Winning 24 0x2002409c11 0x8444040001e0 :=
  nodePacked 46 1 false
    [(0xfff93b9bf9bf020e, .fork 13 14 49),
    (0x2000, .force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))),
    (0x6000000000000, .force 14 13 (.force 28 19 (.force 29 63 (.fork 30 31 62))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400420320d_1e0002004542,
     True.intro⟩

public theorem win_2002409c11_c440040001e0 : Winning 24 0x2002409c11 0xc440040001e0 :=
  nodePacked 34 1 false
    [(0xfff90b9bf9bf020e, .fork 13 14 49),
    (0x2000000002000, .force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))),
    (0x4000000000000, .force 14 13 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))))]
    [14, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402409c11_c440040041e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402409c11_d440040001e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402409c11_e440040001e0,
     True.intro⟩

public theorem win_2002620c12_20000200082e9 : Winning 24 0x2002620c12 0x20000200082e9 :=
  nodePacked 12 2 false
    [(0xff75ff9fdd9d6104, .fork 38 51 55),
    (0x88004000000000, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620c42_20000200081b9 : Winning 24 0x2002620c42 0x20000200081b9 :=
  nodePacked 12 2 false
    [(0xffb5ff9fdd9d6204, .fork 38 51 54),
    (0x48004000000000, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002622c04_20000200080eb : Winning 24 0x2002622c04 0x20000200080eb :=
  nodePacked 4 8 false
    [(0x7f6df70fdd0d4100, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x809008d000901000, .force 9 8 (.force 42 62 (.force 26 58 (.fork 41 56 57))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622c14_20000200082eb,
     True.intro⟩

public theorem win_200280504b_4000782224 : Winning 24 0x200280504b 0x4000782224 :=
  nodePacked 42 4 false
    [(0xf77ffb9ffd078c80, .fork 8 4 59),
    (0x800000000000100, .force 32 47 (.force 48 16 (.force 24 36 (.fork 26 15 27)))),
    (0x80000000000000, .force 4 8 (.force 32 47 (.force 48 16 (.force 24 36 (.fork 26 15 27)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2402409c11_4441040041e0,
     True.intro⟩

public theorem win_200280504b_4010702224 : Winning 24 0x200280504b 0x4010702224 :=
  nodePacked 42 4 false
    [(0xf77ffb9fec0e8c80, .fork 8 4 59),
    (0x800000000000100, .force 32 47 (.force 48 16 (.force 24 36 (.fork 26 15 27)))),
    (0x80000000000000, .force 4 8 (.force 32 47 (.force 48 16 (.force 24 36 (.fork 26 15 27)))))]
    [4, 16, 24] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2402409c11_c440040041e0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2402409c11_d440040001e0,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2402409c11_e440040001e0,
     True.intro⟩

public theorem win_200408920b_1020802202844 : Winning 24 0x200408920b 0x1020802202844 :=
  nodePacked 38 4 false
    [(0x400000000090, .force 39 36 (.force 27 51 (.force 31 23 (.force 47 63 (.force 42 32 (.fork 10 5 58)))))),
    (0x8420000400000020, .force 4 8 (.force 36 39 (.force 20 52 (.force 60 40 (.force 28 44 (.force 30 45 (.force 18 22 (.fork 16 17 24)))))))),
    (0x7bd6b903d1d54100, .force 10 5 (.force 42 58 (.force 34 46 (.force 39 36 (.fork 51 17 27))))),
    (0x40000000400, .force 14 50 (.force 39 36 (.force 51 27 (.force 17 34 (.force 18 16 (.force 30 22 (.force 62 46 (.force 60 45 (.force 57 54 (.force 61 63 (.fork 49 33 53))))))))))),
    (0x8009008000000, .force 10 5 (.force 42 58 (.force 47 32 (.force 63 31 (.fork 46 29 34)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_280600904d_1044400484282,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_280600904d_1444000484282,
     True.intro⟩

public theorem win_200435a004_102028040002b : Winning 24 0x200435a004 0x102028040002b :=
  nodePacked 60 4 false
    [(0xeff0fddd59805fd0, .force 25 49 (.fork 17 19 29)),
    (0xc0000200a0000, .force 49 25 (.force 28 24 (.fork 12 14 44))),
    (0x2000002000000, .force 17 19 (.force 28 24 (.fork 12 14 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200435a004_100100028040002b : Winning 24 0x200435a004 0x100100028040002b :=
  nodePacked 41 4 false
    [(0xeee0fddd59805fd0, .force 25 49 (.fork 17 19 29)),
    (0x20000, .force 49 25 (.force 14 12 (.fork 50 34 38))),
    (0x18000022080000, .force 56 11 (.force 14 12 (.fork 50 34 38))),
    (0x6000000000000, .force 17 19 (.force 24 28 (.fork 25 27 29)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6005238180_d001082001031,
     True.intro⟩

public theorem win_200442d003_1200022302404 : Winning 24 0x200442d003 0x1200022302404 :=
  nodePacked 61 3 false
    [(0xdff2df0bd1890bf8, .force 51 34 (.force 39 27 (.fork 38 36 50))),
    (0xc00d408040000, .force 4 8 (.force 7 52 (.force 6 5 (.fork 3 9 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200442d003_2001000022302404 : Winning 24 0x200442d003 0x2001000022302404 :=
  nodePacked 45 3 false
    [(0xdffcddddd98d0bf8, .fork 33 41 49),
    (0x2020200000000, .fork 30 18 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_200460920a_9020002012841 : Winning 24 0x200460920a 0x9020002012841 :=
  nodePacked 32 2 false
    [(0x77f070da790c44b4, .force 47 42 (.force 63 31 (.fork 23 20 43))),
    (0x88008d0080000100, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x900000, .force 30 18 (.force 60 45 (.force 28 44 (.force 47 42 (.fork 31 29 63)))))]
    [17, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210460920a_9020002032841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210460920a_9020402012841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210460920a_b020002012841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210460920a_d020002012841,
     True.intro⟩

public theorem win_200460920a_9020002022841 : Winning 24 0x200460920a 0x9020002022841 :=
  nodePacked 34 2 false
    [(0xcff00d92099045b4, .force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29)))),
    (0x3000f008f00c0000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x4100000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45)))))]
    [16, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240460920a_9020002032841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240460920a_b020002022841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240460920a_d020002022841,
     True.intro⟩

public theorem win_200460920a_9020402002841 : Winning 24 0x200460920a 0x9020402002841 :=
  nodePacked 17 2 false
    [(0xfff0fddb399045b4, .force 16 31 (.fork 18 19 30)),
    (0x40000c00c0000, .force 49 33 (.force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))))]
    [16, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200462920a_9020402012841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200462920a_b020402002841,
     True.intro⟩

public theorem win_200460920a_b020002002841 : Winning 24 0x200460920a 0xb020002002841 :=
  nodePacked 50 2 false
    [(0xff60fd0af90c0524, .force 20 23 (.force 52 7 (.force 4 36 (.fork 38 14 55)))),
    (0x90009000904090, .force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29)))),
    (0x4100000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45)))))]
    [16, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008016508009_1000007041281020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008016508009_1000007041281010,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008016508009_1080007041281000,
     True.intro⟩

public theorem win_200460920a_d020002002841 : Winning 24 0x200460920a 0xd020002002841 :=
  nodePacked 49 2 false
    [(0xfff0fdd9399045b4, .force 16 31 (.force 17 33 (.fork 18 19 30))),
    (0x2c00c0000, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))),
    (0x400000000, .force 17 33 (.force 16 31 (.fork 18 19 30)))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_10002064a9001_8222018240028,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_10002064a9001_822201824000a,
     True.intro⟩

public theorem win_2004622540_200498b1 : Winning 24 0x2004622540 0x200498b1 :=
  nodePacked 3 1 false
    [(0x73fdbbdfd9994206, .force 25 49 (.fork 42 58 59)),
    (0xc02040002000000, .force 38 54 (.fork 14 2 50))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622548_4000200498b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622548_80000000200498b1,
     True.intro⟩

public theorem win_2004622540_4000200490b1 : Winning 24 0x2004622540 0x4000200490b1 :=
  nodePacked 63 1 false
    [(0x73fdbbdfd9994206, .force 25 49 (.fork 42 58 59)),
    (0xc02040002000008, .force 11 9 (.force 38 54 (.fork 14 2 50)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104000c602160_100180d407,
     True.intro⟩

public theorem win_2004622540_80000000200490b1 : Winning 24 0x2004622540 0x80000000200490b1 :=
  nodePacked 46 1 false
    [(0x7fbb3f9f5b99000a, .force 11 9 (.force 38 54 (.fork 14 2 50))),
    (0x44804000004204, .force 31 16 (.force 25 49 (.fork 42 58 59)))]
    [11, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00612_100000000810704d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00612_100000001810504d,
     True.intro⟩

public theorem win_200580500b_12712024 : Winning 24 0x200580500b 0x12712024 :=
  nodePacked 19 4 false
    [(0xbff6fb5740040fd0, .force 15 48 (.force 51 35 (.fork 27 31 39))),
    (0x9008888008000, .force 8 4 (.force 56 40 (.force 11 41 (.fork 9 6 10))))]
    [17, 29, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200588500b_12732024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200588500b_32712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200588500b_40012712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200588500b_4000000012712024,
     True.intro⟩

public theorem win_200580500b_40010712024 : Winning 24 0x200580500b 0x40010712024 :=
  nodePacked 62 4 false
    [(0xbffefbcfe8060fd0, .fork 48 15 36),
    (0x1001000088000, .force 25 27 (.fork 38 50 51))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_107c00080c002_800008110000144d,
     True.intro⟩

public theorem win_200580500b_4000000010712024 : Winning 24 0x200580500b 0x4000000010712024 :=
  nodePacked 42 4 false
    [(0xbffefbcfe8060fd0, .fork 48 15 36),
    (0x1001000088000, .force 25 27 (.fork 8 4 59))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1c00240c00b_40008e2800002204,
     True.intro⟩

public theorem win_2006398008_1008188800083 : Winning 24 0x2006398008 0x1008188800083 :=
  nodePacked 55 2 false
    [(0xff7eff5e60067f74, .fork 28 22 24),
    (0x11400000, .fork 17 18 29)]
    [] (by decide +kernel)
    True.intro

public theorem win_200648021a_82024810208040 : Winning 24 0x200648021a 0x82024810208040 :=
  nodePacked 44 0 false
    [(0xcc08040000000d25, .force 18 30 (.force 48 33 (.force 52 7 (.force 36 20 (.fork 24 12 27))))),
    (0x3375e997e9977080, .force 2 0 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c01c40_10000000001881b1 : Winning 24 0x2006c01c40 0x10000000001881b1 :=
  nodePacked 40 1 false
    [(0xefa7de8fb927620e, .fork 38 51 54),
    (0x48204000000000, .force 30 18 (.force 2 14 (.fork 42 58 62)))]
    [30, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404608_800001802a027,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404608_800021002a027,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404608_a00001002a027,
     True.intro⟩

public theorem win_2006c01c40_10000000400881b1 : Winning 24 0x2006c01c40 0x10000000400881b1 :=
  nodePacked 45 1 false
    [(0xeeffdcddb927620e, .fork 41 33 56),
    (0x100030200000000, .force 20 21 (.fork 38 51 54))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202601_100008104504e,
     True.intro⟩

public theorem win_2006c02092_1200900810800c : Winning 24 0x2006c02092 0x1200900810800c :=
  nodePacked 51 0 false
    [(0xffe5ff4ff12f5d01, .fork 5 6 9),
    (0x260, .force 19 28 (.force 18 30 (.force 12 38 (.force 0 8 (.fork 17 16 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007c08011_b00d008110000 : Winning 24 0x2007c08011 0xb00d008110000 :=
  nodePacked 50 1 false
    [(0xffe0ff0ff02e7b0e, .force 5 10 (.fork 7 6 52)),
    (0x100000000004e0, .force 18 30 (.force 2 34 (.force 8 12 (.fork 42 59 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008151089_94e88020 : Winning 24 0x2008151089 0x94e88020 :=
  nodePacked 25 1 false
    [(0x7ffe7fdc01026f56, .fork 48 32 33),
    (0x1000300000000, .force 4 8 (.force 36 52 (.fork 38 39 51)))]
    [29, 30, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a151089_b4e88020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a151089_d4e88020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a151089_800094e88020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a151089_8000000094e88020,
     True.intro⟩

public theorem win_2008151089_800084e88020 : Winning 24 0x2008151089 0x800084e88020 :=
  nodePacked 63 1 false
    [(0x7ffe7fdc61026f56, .fork 48 32 33),
    (0x1000302000000, .force 28 24 (.fork 60 40 44))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10400026440a2_40000000401864d,
     True.intro⟩

public theorem win_2008151089_8000000084e88020 : Winning 24 0x2008151089 0x8000000084e88020 :=
  nodePacked 47 1 false
    [(0x7ffe7bde61026f56, .fork 32 42 48),
    (0x1040102000000, .force 28 24 (.fork 60 40 44))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_18384001809_80009e2800008400,
     True.intro⟩

public theorem win_200a115009_84ec2020 : Winning 24 0x200a115009 0x84ec2020 :=
  nodePacked 30 1 false
    [(0x5004150411000006, .force 9 6 (.force 4 8 (.force 36 52 (.fork 38 39 51)))),
    (0xaffbeadb20028fd0, .force 1 2 (.force 28 24 (.fork 60 40 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a115009_c4e82020 : Winning 24 0x200a115009 0xc4e82020 :=
  nodePacked 18 1 false
    [(0x2, .force 9 6 (.fork 48 32 33)),
    (0xefffeedf20028dd4, .force 28 24 (.fork 60 40 44)),
    (0x1000110001000200, .force 1 2 (.fork 48 32 33))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a155009_d4e82020,
     True.intro⟩

public theorem win_200a158003_d4e80020 : Winning 24 0x200a158003 0xd4e80020 :=
  nodePacked 29 2 false
    [(0x100030000000c, .force 13 49 (.force 51 39 (.fork 12 14 38))),
    (0xfffeffdc01027fd0, .force 48 32 (.fork 3 2 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a15800a_d4e82000 : Winning 24 0x200a15800a 0xd4e82000 :=
  nodePacked 29 0 false
    [(0x100000005, .force 33 48 (.force 41 45 (.force 9 57 (.force 12 6 (.fork 51 38 39))))),
    (0xfffeffdc01025ff0, .force 48 33 (.fork 0 2 32)),
    (0x1000200000000, .force 0 2 (.force 10 5 (.force 11 7 (.force 8 9 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a15800a_20000d4e80000 : Winning 24 0x200a15800a 0x20000d4e80000 :=
  nodePacked 29 0 false
    [(0x100000005, .force 33 48 (.force 41 45 (.force 9 57 (.force 13 5 (.fork 12 6 14))))),
    (0xfffcffdc01027ff0, .force 48 33 (.fork 0 2 32)),
    (0x1000200000000, .force 11 7 (.force 0 2 (.force 10 5 (.force 8 9 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a208452_20004003b09 : Winning 24 0x200a208452 0x20004003b09 :=
  nodePacked 56 2 false
    [(0xeedffddff19f4004, .fork 5 7 53),
    (0x200000000000a0, .force 38 55 (.fork 39 36 51))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1008094120809_800000aec9000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1008094120809_800400aec8000,
     True.intro⟩

public theorem win_200a208852_40004003709 : Winning 24 0x200a208852 0x40004003709 :=
  nodePacked 58 2 false
    [(0xfbdffbdff1df4004, .fork 5 7 53),
    (0x200000000000a0, .force 38 55 (.fork 39 36 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a208852_400000004003709 : Winning 24 0x200a208852 0x400000004003709 :=
  nodePacked 42 2 false
    [(0xfbdffbdff1df4004, .fork 5 7 53),
    (0x200000000000a0, .force 38 55 (.fork 39 36 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a413090_12004084a84000 : Winning 24 0x200a413090 0x12004084a84000 :=
  nodePacked 50 0 false
    [(0x1, .force 5 6 (.force 9 1 (.force 41 57 (.force 3 60 (.force 11 15 (.force 59 43 (.fork 8 10 42))))))),
    (0x77e9739f71160006, .force 6 5 (.force 3 9 (.force 11 15 (.force 59 43 (.fork 8 0 42))))),
    (0x808, .force 5 6 (.force 0 8 (.force 9 1 (.force 32 48 (.force 41 57 (.force 33 45 (.force 34 35 (.force 51 17 (.fork 15 10 39))))))))),
    (0x660, .force 0 8 (.force 32 48 (.force 42 47 (.force 2 62 (.force 34 18 (.force 51 17 (.force 15 39 (.fork 3 1 11)))))))),
    (0x100, .force 5 6 (.force 9 1 (.force 41 57 (.force 3 60 (.force 15 11 (.force 33 45 (.force 48 18 (.fork 0 10 32)))))))),
    (0x88008c0000008000, .force 0 8 (.force 48 32 (.force 6 5 (.force 3 9 (.force 33 18 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a680a01_8028010828088 : Winning 24 0x200a680a01 0x8028010828088 :=
  nodePacked 55 1 false
    [(0x7f77f51fe5156066, .force 8 10 (.fork 4 12 38)),
    (0x8000004000001510, .force 43 59 (.force 5 53 (.fork 13 1 49)))]
    [43] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_1026100aa8002_2008000e04440029),
     True.intro⟩

public theorem win_200e301088_b009001880800 : Winning 24 0x200e301088 0xb009001880800 :=
  nodePacked 50 0 false
    [(0xffd0ff4ff047e007, .force 6 9 (.fork 5 4 53)),
    (0x20000000000770, .force 22 52 (.force 18 30 (.force 2 34 (.force 0 1 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e301088_b00d001880000 : Winning 24 0x200e301088 0xb00d001880000 :=
  nodePacked 50 0 false
    [(0xffd0ff0ff047ed07, .force 6 9 (.fork 5 4 53)),
    (0x20000000000270, .force 22 52 (.force 11 15 (.fork 41 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201082500b_40002782024 : Winning 24 0x201082500b 0x40002782024 :=
  nodePacked 62 4 false
    [(0xb0901850000000d0, .force 34 51 (.force 33 49 (.force 32 35 (.fork 48 16 18)))),
    (0xf6fe38fed058e00, .force 8 4 (.force 60 44 (.fork 63 43 61)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_15400e88002_104800800012008d,
     True.intro⟩

public theorem win_201082500b_4000000002782024 : Winning 24 0x201082500b 0x4000000002782024 :=
  nodePacked 42 4 false
    [(0x3ff7b39bcd058fd0, .force 34 51 (.force 63 43 (.fork 46 29 38))),
    (0x8008484420000000, .force 32 47 (.force 33 49 (.fork 48 16 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2013e08008_802008c181800 : Winning 24 0x2013e08008 0x802008c181800 :=
  nodePacked 56 0 false
    [(0xf607f51f60076707, .force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))),
    (0xf000c0000000f0, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.fork 63 42 43)))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1006008001a19_880280004081e0,
     moveForcesPacked 43 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_1008a86011009_8020108ee8000),
     True.intro⟩

public theorem win_2013e08008_80a0088181800 : Winning 24 0x2013e08008 0x80a0088181800 :=
  nodePacked 59 0 false
    [(0xc000000000000707, .force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x100000000000010, .force 26 48 (.force 5 53 (.force 0 10 (.fork 42 8 63)))),
    (0x36f7f1df600760e0, .force 42 8 (.force 2 62 (.fork 0 1 63)))]
    [26, 42] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_1000a06811009_80201884e8000,
     transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_1000a06811009_80000201884e8000,
     True.intro⟩

public theorem win_201480500b_40001712024 : Winning 24 0x201480500b 0x40001712024 :=
  nodePacked 62 4 false
    [(0x3fffb3df8a0e8fd0, .force 46 30 (.fork 63 29 43)),
    (0x8000480060000000, .force 38 50 (.force 39 36 (.force 7 55 (.fork 15 11 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201480500b_4000000001712024 : Winning 24 0x201480500b 0x4000000001712024 :=
  nodePacked 42 4 false
    [(0x3ffe73de6a0e0fd0, .force 15 48 (.force 47 32 (.fork 63 31 43))),
    (0x8001880180008000, .force 38 50 (.force 34 46 (.fork 51 17 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20280c8809_d6410082 : Winning 24 0x20280c8809 0xd6410082 :=
  nodePacked 21 2 false
    [(0xfff7ff5700827774, .fork 51 35 39),
    (0x8008800000000, .fork 5 10 53)]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282c8809_d6510082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282c8809_d7410082,
     True.intro⟩

public theorem win_20280c900c_d6412001 : Winning 24 0x20280c900c 0xd6412001 :=
  nodePacked 21 1 false
    [(0xfff6ff5600824ff2, .fork 51 35 39),
    (0x8008900000000, .force 48 33 (.force 53 5 (.fork 63 46 58)))]
    [20, 24, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282c900c_d6512001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282c900c_d7412001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282c900c_10000d6412001,
     True.intro⟩

end TicTacToe.Qubic
