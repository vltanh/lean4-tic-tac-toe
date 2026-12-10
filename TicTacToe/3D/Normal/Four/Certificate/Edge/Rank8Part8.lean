module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004620302_400020041059 : Winning 25 0x2004620302 0x400020041059 :=
  nodePacked 63 2 false
    [(0x7fdebfdddb99cc84, .fork 5 13 53),
    (0x20, .force 7 52 (.force 33 49 (.fork 41 45 61))),
    (0x21000000002000, .force 33 49 (.fork 41 45 61)),
    (0x200000000, .force 48 15 (.fork 5 13 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620302_8000000020041059 : Winning 25 0x2004620302 0x8000000020041059 :=
  nodePacked 46 2 false
    [(0x7fdeb7dddb19cc84, .fork 5 13 53),
    (0x20, .force 7 52 (.force 33 49 (.fork 41 45 61))),
    (0x21000000002000, .force 33 49 (.fork 41 45 61)),
    (0x200000000, .force 48 15 (.fork 5 13 53)),
    (0x80000000000, .force 23 20 (.fork 5 13 53))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c000a2_100000004810840d,
     True.intro⟩

public theorem win_2004622500_200490b1 : Winning 25 0x2004622500 0x200490b1 :=
  nodePacked 6 1 false
    [(0x73fdbbdfd9994206, .force 25 49 (.fork 42 58 59)),
    (0xc02040002000008, .force 11 9 (.force 38 54 (.fork 14 2 50)))]
    [11, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622540_200498b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622540_4000200490b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622540_80000000200490b1,
     True.intro⟩

public theorem win_2004622500_400020049031 : Winning 25 0x2004622500 0x400020049031 :=
  nodePacked 63 1 false
    [(0x73edbbcfd9894a4e, .force 7 52 (.force 25 49 (.fork 42 58 59))),
    (0xc12041002100000, .force 11 9 (.force 41 56 (.force 61 1 (.fork 60 3 62))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104000c602120_100180d405,
     True.intro⟩

public theorem win_2004622500_8000000020049031 : Winning 25 0x2004622500 0x8000000020049031 :=
  nodePacked 46 1 false
    [(0x73ed3bcf59894a4e, .force 7 52 (.force 25 49 (.fork 42 58 59))),
    (0x812001002100000, .force 42 58 (.force 38 34 (.force 14 50 (.fork 2 6 62)))),
    (0x400840000000000, .force 31 16 (.force 23 20 (.force 27 19 (.fork 25 24 49))))]
    [7, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00212_100000000810504d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00212_100000001810104d,
     True.intro⟩

public theorem win_2004624120_2000400200b011 : Winning 25 0x2004624120 0x2000400200b011 :=
  nodePacked 51 1 false
    [(0xefd7df9f39900ece, .force 18 30 (.fork 16 19 31)),
    (0x1000000080090000, .force 52 7 (.force 30 18 (.force 62 46 (.force 42 2 (.force 10 58 (.force 11 9 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))))),
    (0x40000, .force 20 23 (.force 52 7 (.force 16 31 (.force 24 28 (.force 56 40 (.force 60 48 (.fork 41 3 11))))))),
    (0x200040000000, .force 16 31 (.force 19 18 (.force 3 35 (.force 23 20 (.force 63 43 (.force 55 59 (.fork 7 39 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004639000_12001a0002011 : Winning 25 0x2004639000 0x12001a0002011 :=
  nodePacked 61 1 false
    [(0xdffedfde0b904fee, .fork 18 19 30),
    (0xc0000, .force 1 41 (.force 53 5 (.fork 49 33 57))),
    (0x10000000, .force 30 18 (.force 1 41 (.force 53 5 (.fork 49 33 57))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000404409023_24002000344404,
     True.intro⟩

public theorem win_2004639000_12001e0000011 : Winning 25 0x2004639000 0x12001e0000011 :=
  nodePacked 28 1 false
    [(0xdffedfde09904fee, .fork 19 18 25),
    (0x20000000020c0000, .force 13 14 (.fork 20 23 24))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006398008_1008188800083,
     True.intro⟩

public theorem win_200480500b_1712024 : Winning 25 0x200480500b 0x1712024 :=
  nodePacked 28 4 false
    [(0x3ffe33df0a0e0fd0, .force 63 43 (.force 15 48 (.force 29 46 (.fork 31 30 47)))),
    (0x8001c800e0008000, .force 44 60 (.force 38 50 (.force 35 41 (.fork 51 19 25))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201480500b_40001712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201480500b_4000000001712024,
     True.intro⟩

public theorem win_200480500b_10712024 : Winning 25 0x200480500b 0x10712024 :=
  nodePacked 24 4 false
    [(0xbffefbcfe8060fd0, .fork 48 15 36),
    (0x1001000088000, .force 25 27 (.fork 38 50 51))]
    [25, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200580500b_12712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200580500b_40010712024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200580500b_4000000010712024,
     True.intro⟩

public theorem win_200480500b_40000712024 : Winning 25 0x200480500b 0x40000712024 :=
  nodePacked 62 4 false
    [(0x3fffb3df8a0e8fd0, .force 46 30 (.fork 63 29 43)),
    (0x8000480060000000, .force 38 50 (.force 36 39 (.fork 48 15 24)))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1015000e08002_100400800014008d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1015000e08002_100000840014008d,
     True.intro⟩

public theorem win_200480500b_4000000000712024 : Winning 25 0x200480500b 0x4000000000712024 :=
  nodePacked 42 4 false
    [(0x3bdef3dfea0e0bd0, .force 48 15 (.force 58 10 (.fork 63 43 53))),
    (0x8421080000008400, .force 8 4 (.force 25 59 (.fork 38 50 51)))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1400240c00b_40000e8800002204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1400240c00b_40008e0800002204,
     True.intro⟩

public theorem win_2004c2200a_2000220022200a00 : Winning 25 0x2004c2200a 0x2000220022200a00 :=
  nodePacked 57 0 false
    [(0xddfcdddd9919d0f5, .force 33 49 (.fork 18 30 48)),
    (0x3000240040000, .force 63 43 (.force 7 52 (.force 55 39 (.force 0 2 (.fork 51 34 59)))))]
    [8, 10] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6092848020_4000000045714000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6092848020_400045714000,
     True.intro⟩

public theorem win_2004e02220_2000008010904a : Winning 25 0x2004e02220 0x2000008010904a :=
  nodePacked 42 0 false
    [(0x11987bdd790d4011, .force 2 62 (.force 10 58 (.force 25 49 (.fork 8 11 59)))),
    (0x4, .force 0 63 (.force 47 32 (.force 25 49 (.force 8 59 (.fork 10 11 58))))),
    (0xaa02000202020100, .force 47 32 (.force 7 52 (.force 55 39 (.force 2 62 (.force 18 30 (.force 34 50 (.fork 38 4 46))))))),
    (0x4445000000000c00, .force 7 52 (.force 55 39 (.force 25 49 (.force 59 8 (.fork 63 0 51))))),
    (0x800000000000, .force 63 0 (.force 2 62 (.force 25 49 (.force 8 59 (.fork 10 11 58)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_16047400100_1100000018145001,
     True.intro⟩

public theorem win_2006388008_1008088800083 : Winning 25 0x2006388008 0x1008088800083 :=
  nodePacked 55 2 false
    [(0xff76771671466f64, .force 51 35 (.fork 38 4 12)),
    (0x8884800001010, .force 17 29 (.force 28 22 (.fork 16 18 24)))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000404409043_4002000344424,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000404409043_24002000344404,
     True.intro⟩

public theorem win_2006388008_1008088810003 : Winning 25 0x2006388008 0x1008088810003 :=
  nodePacked 32 2 false
    [(0xf7eef75e61067774, .force 7 11 (.fork 22 28 52)),
    (0x810080010400800, .force 13 49 (.force 12 14 (.fork 51 35 38)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106388008_1008088810083,
     True.intro⟩

public theorem win_2006388008_1008188800003 : Winning 25 0x2006388008 0x1008188800003 :=
  nodePacked 16 2 false
    [(0xff7eff5e60067f74, .fork 28 22 24),
    (0x80000011400000, .force 7 11 (.fork 17 18 29))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006398008_1008188800083,
     True.intro⟩

public theorem win_20064000d1_10044000208128 : Winning 25 0x20064000d1 0x10044000208128 :=
  nodePacked 51 1 false
    [(0xefe79b9b09907e06, .force 18 30 (.force 19 28 (.fork 17 16 34))),
    (0x6000b0090000, .force 34 17 (.force 49 13 (.force 50 48 (.fork 18 2 30)))),
    (0x1000000040060000, .force 24 27 (.force 28 19 (.force 16 20 (.force 48 32 (.fork 49 13 50)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_60024d8001_8040114220408,
     True.intro⟩

public theorem win_20064000d1_10044000288028 : Winning 25 0x20064000d1 0x10044000288028 :=
  nodePacked 51 1 false
    [(0xefe0db9bb9915f02, .force 34 17 (.force 18 30 (.force 50 2 (.fork 49 13 48)))),
    (0x1000200040060004, .force 12 8 (.force 49 13 (.force 48 50 (.fork 24 27 36)))),
    (0x2000, .force 34 17 (.force 24 27 (.force 12 8 (.force 48 36 (.force 50 49 (.fork 18 2 30)))))),
    (0x3000000000000, .force 18 30 (.force 34 17 (.force 2 50 (.force 8 12 (.force 24 27 (.force 40 56 (.force 60 20 (.force 57 54 (.force 9 41 (.fork 10 11 14)))))))))),
    (0x4000000000000, .force 8 12 (.force 24 27 (.force 56 40 (.force 41 11 (.force 57 9 (.force 59 58 (.force 13 49 (.force 45 33 (.force 61 29 (.force 63 55 (.fork 60 54 62)))))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_60024d8001_8040014220488,
     True.intro⟩

public theorem win_20064000d1_10044008208028 : Winning 25 0x20064000d1 0x10044008208028 :=
  nodePacked 51 1 false
    [(0xefe79b9b01907f06, .force 18 30 (.force 19 28 (.fork 17 16 34))),
    (0x6000b0090000, .force 34 17 (.force 49 13 (.force 50 48 (.fork 18 2 30)))),
    (0x1000000040060000, .force 12 8 (.force 49 13 (.force 48 50 (.force 16 32 (.force 24 36 (.fork 28 19 20))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_60024d8001_8048014220408,
     True.intro⟩

public theorem win_20064000d1_10044400208028 : Winning 25 0x20064000d1 0x10044400208028 :=
  nodePacked 46 1 false
    [(0x7fea339909136e02, .force 12 8 (.force 29 63 (.force 30 18 (.fork 28 19 31)))),
    (0x80058002e0840004, .force 12 8 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 24 16 27))))),
    (0x80000000100, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 61 45 (.force 62 14 (.fork 63 12 60))))))),
    (0x1000, .force 13 49 (.force 28 19 (.force 24 27 (.force 20 16 (.force 40 60 (.force 56 8 (.force 41 11 (.force 45 33 (.force 29 61 (.fork 30 18 31)))))))))),
    (0x10080000, .force 12 8 (.force 24 27 (.force 30 18 (.force 48 36 (.force 49 13 (.force 62 14 (.force 63 29 (.force 61 60 (.fork 53 57 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064000d1_10444000208028 : Winning 25 0x20064000d1 0x10444000208028 :=
  nodePacked 34 1 false
    [(0xffe7bb1ba1907f06, .force 17 51 (.force 19 28 (.fork 18 16 30))),
    (0x8018090000, .force 18 30 (.force 50 2 (.force 51 17 (.fork 49 13 48)))),
    (0x40060000, .force 12 8 (.force 24 27 (.force 48 36 (.force 16 32 (.fork 28 19 20))))),
    (0x8000000000000, .force 12 8 (.force 13 49 (.force 18 30 (.force 19 28 (.force 16 17 (.force 48 32 (.fork 24 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440842_100404001008d : Winning 25 0x2006440842 0x100404001008d :=
  nodePacked 32 4 false
    [(0xf3fe7b9eb9baf030, .force 42 47 (.force 8 59 (.fork 10 9 58))),
    (0xc00840000000700, .force 41 56 (.force 49 13 (.fork 33 17 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440844_100404001008b : Winning 25 0x2006440844 0x100404001008b :=
  nodePacked 32 4 false
    [(0xbffe7b9eb9baf730, .fork 42 47 62),
    (0x4000840000000000, .force 34 50 (.force 33 35 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006442041_3044040280008 : Winning 25 0x2006442041 0x3044040280008 :=
  nodePacked 51 1 false
    [(0xff64bb0bb0934b06, .force 27 24 (.force 15 39 (.force 5 10 (.fork 7 4 52)))),
    (0x104000000000a0, .force 34 17 (.force 27 24 (.force 2 50 (.force 15 39 (.fork 14 10 12))))),
    (0x400, .force 27 24 (.force 7 52 (.force 4 5 (.force 15 39 (.fork 12 8 14))))),
    (0x9009001000, .force 34 17 (.force 2 50 (.force 10 14 (.force 5 15 (.fork 7 4 52))))),
    (0x8000, .force 34 17 (.force 24 27 (.force 2 50 (.force 10 14 (.force 7 52 (.force 4 5 (.force 8 12 (.force 11 9 (.fork 56 40 41)))))))))]
    [4, 34, 55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1004001289088_8008003000420841,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1004001289088_8088003000400841,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1004001289088_8008003400400841,
     True.intro⟩

public theorem win_2006448044_1004040010429 : Winning 25 0x2006448044 0x1004040010429 :=
  nodePacked 32 1 false
    [(0xbffe7b9eb9ba7b92, .fork 42 47 62),
    (0x4000840000000000, .force 7 52 (.force 27 24 (.force 39 51 (.force 23 55 (.fork 19 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006449100_1011220240000008 : Winning 25 0x2006449100 0x1011220240000008 :=
  nodePacked 56 0 false
    [(0xeeecddddb9bb0ef7, .fork 13 14 49),
    (0x2000000006000, .fork 24 27 40)]
    [] (by decide +kernel)
    True.intro

public theorem win_200648001a_2081024810200000 : Winning 25 0x200648001a 0x2081024810200000 :=
  nodePacked 44 0 false
    [(0xdf7ccd950990dfe5, .force 18 30 (.force 49 13 (.fork 17 16 33))),
    (0x22002e0072000, .force 0 2 (.force 12 8 (.force 6 9 (.fork 7 5 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200648020a_2024010208050 : Winning 25 0x200648020a 0x2024010208050 :=
  nodePacked 55 0 false
    [(0xff6ded0760077d25, .force 7 52 (.force 23 39 (.fork 27 24 31))),
    (0x10009089900080, .force 5 13 (.force 2 0 (.force 42 62 (.force 10 58 (.fork 8 11 59))))),
    (0x100000000000, .force 35 51 (.force 7 52 (.force 23 39 (.fork 27 24 31))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6034201014_4080440002418100,
     True.intro⟩

public theorem win_200648020a_2024810208040 : Winning 25 0x200648020a 0x2024810208040 :=
  nodePacked 44 0 false
    [(0x5, .force 7 52 (.force 24 27 (.force 18 30 (.force 48 33 (.force 36 12 (.force 32 40 (.force 42 47 (.force 8 59 (.fork 10 11 58))))))))),
    (0x4c00040000000d20, .force 18 30 (.force 16 17 (.force 48 33 (.fork 0 2 32)))),
    (0xb37de997e9977080, .force 2 0 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816401050_10124000288202,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816401050_2010124000288200,
     True.intro⟩

public theorem win_200648020a_82024010208040 : Winning 25 0x200648020a 0x82024010208040 :=
  nodePacked 4 0 false
    [(0xcc08040000000d25, .force 18 30 (.force 48 33 (.force 52 7 (.force 36 20 (.fork 24 12 27))))),
    (0x3375e997e9977080, .force 2 0 (.force 42 62 (.force 8 59 (.fork 10 11 58)))),
    (0x100000000000, .force 35 51 (.force 18 30 (.force 48 33 (.force 16 17 (.fork 0 2 32)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200648021a_82024810208040,
     True.intro⟩

public theorem win_2006601082_111002000000a808 : Winning 25 0x2006601082 0x111002000000a808 :=
  nodePacked 48 0 false
    [(0xeeeeddcfb09f4775, .fork 24 27 36),
    (0x201009000000, .force 30 18 (.force 29 17 (.fork 28 19 31)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002001429009_800d00e044000,
     True.intro⟩

public theorem win_2006601082_1110020020008808 : Winning 25 0x2006601082 0x1110020020008808 :=
  nodePacked 48 0 false
    [(0xeeeeddcf909f6775, .fork 24 27 36),
    (0x201009000000, .force 30 18 (.force 13 49 (.fork 5 9 53)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002001429009_800d00e004004,
     True.intro⟩

public theorem win_2006601280_1110020020008808 : Winning 25 0x2006601280 0x1110020020008808 :=
  nodePacked 48 0 false
    [(0xeeeeddcf909f6577, .fork 24 27 36),
    (0x201009000000, .force 30 18 (.force 13 49 (.fork 5 1 53)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002001489009_800d00e004004,
     True.intro⟩

public theorem win_2006720040_1048000021840001 : Winning 25 0x2006720040 0x1048000021840001 :=
  nodePacked 57 1 false
    [(0xed07ffdfd809ff0e, .force 5 53 (.fork 7 4 52)),
    (0xb00000000000b0, .force 49 13 (.force 41 9 (.fork 1 33 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006720040_1240000021840001 : Winning 25 0x2006720040 0x1240000021840001 :=
  nodePacked 51 1 false
    [(0xcd05ffdfd809ff0e, .force 5 53 (.fork 7 4 52)),
    (0x20b20000000000b0, .force 12 38 (.force 3 9 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006808089_9080088480800 : Winning 25 0x2006808089 0x9080088480800 :=
  nodePacked 59 1 false
    [(0xf3f0f3df71377256, .force 10 5 (.fork 42 8 58)),
    (0x520, .force 1 2 (.force 49 13 (.force 33 17 (.force 41 45 (.force 39 55 (.force 61 21 (.fork 57 9 53))))))),
    (0x404040000000000, .force 49 13 (.force 5 10 (.force 4 6 (.force 55 39 (.fork 21 38 53)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1002504481001_404000007808c,
     True.intro⟩

public theorem win_2006808089_b000088480800 : Winning 25 0x2006808089 0xb000088480800 :=
  nodePacked 50 1 false
    [(0xf770f70f71373776, .force 38 14 (.fork 39 36 55)),
    (0x8000d000004000, .force 10 5 (.force 42 58 (.fork 63 21 43))),
    (0x800000000000000, .force 43 63 (.force 55 39 (.force 38 14 (.force 21 4 (.fork 5 10 53)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1002504401801_404000007808c,
     True.intro⟩

public theorem win_2006a0200a_8002000020121240 : Winning 25 0x2006a0200a 0x8002000020121240 :=
  nodePacked 46 0 false
    [(0x7ffdbfdf4040cdb5, .force 31 16 (.fork 27 19 24)),
    (0x990d0000, .force 41 61 (.force 11 56 (.fork 15 7 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a0200a_8002400000121240 : Winning 25 0x2006a0200a 0x8002400000121240 :=
  nodePacked 29 0 false
    [(0x5ffd9ddfd94dcdb5, .fork 61 41 45),
    (0x2000220000000000, .force 31 16 (.fork 27 19 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a02042_8002000020121208 : Winning 25 0x2006a02042 0x8002000020121208 :=
  nodePacked 46 0 false
    [(0x7ffdbfdf4040cdb5, .force 31 16 (.fork 27 19 24)),
    (0x990d0000, .force 5 53 (.force 4 7 (.force 38 55 (.force 14 50 (.force 10 2 (.force 34 42 (.fork 15 0 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a02042_8002400000121208 : Winning 25 0x2006a02042 0x8002400000121208 :=
  nodePacked 29 0 false
    [(0x5ffd9ddfd94dcdb5, .fork 61 41 45),
    (0x2000220000000000, .force 31 16 (.fork 27 19 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c00c10_10000000001880e1 : Winning 25 0x2006c00c10 0x10000000001880e1 :=
  nodePacked 40 1 false
    [(0xe3ffdadfb927700e, .force 42 58 (.fork 8 9 59)),
    (0x800000000000300, .force 42 58 (.fork 41 43 56)),
    (0x400240000000000, .force 30 18 (.force 24 27 (.fork 8 9 56)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404402_800001802a221,
     True.intro⟩

public theorem win_2006c00c10_10000000400880e1 : Winning 25 0x2006c00c10 0x10000000400880e1 :=
  nodePacked 45 1 false
    [(0xeeffdcddb927730e, .fork 41 33 56),
    (0x100030200000000, .force 20 21 (.force 8 9 (.fork 42 58 59)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202204_1000081045448,
     True.intro⟩

public theorem win_2006c00c40_10000000000881b1 : Winning 25 0x2006c00c40 0x10000000000881b1 :=
  nodePacked 12 1 false
    [(0x6fb7db9fb907620e, .force 20 21 (.fork 38 51 54)),
    (0x8048244000200000, .force 30 18 (.force 41 56 (.fork 9 3 57)))]
    [20, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c01c40_10000000001881b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c01c40_10000000400881b1,
     True.intro⟩

public theorem win_2006c00c40_10000000001880b1 : Winning 25 0x2006c00c40 0x10000000001880b1 :=
  nodePacked 40 1 false
    [(0xe3eddacfb927500e, .force 8 9 (.force 13 49 (.fork 42 58 59))),
    (0xc02240000002200, .force 30 18 (.force 14 2 (.fork 38 50 54)))]
    [8, 30, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404600_800001002a027,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404600_800001802a023,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404600_800021002a023,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404600_a00001002a023,
     True.intro⟩

public theorem win_2006c00c40_10000000400880b1 : Winning 25 0x2006c00c40 0x10000000400880b1 :=
  nodePacked 45 1 false
    [(0xeeffdcddb927620e, .fork 41 33 56),
    (0x100020200001000, .force 8 9 (.fork 42 58 59)),
    (0x10000000000, .force 20 21 (.fork 41 33 56))]
    [8, 20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202600_100008100504e,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202600_100008104504c,
     True.intro⟩

public theorem win_2006c02082_1200000810801c : Winning 25 0x2006c02082 0x1200000810801c :=
  nodePacked 36 0 false
    [(0xff6dff0ff12f5f61, .fork 39 38 55),
    (0x80004000000000, .force 9 5 (.force 41 57 (.force 45 33 (.fork 61 21 29))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2226402090_12200040029102,
     True.intro⟩

public theorem win_2006c02082_1200002810800c : Winning 25 0x2006c02082 0x1200002810800c :=
  nodePacked 38 0 false
    [(0xff6dff0fd12f5f61, .fork 39 36 55),
    (0x10, .force 36 39 (.force 51 12 (.force 9 5 (.force 57 41 (.fork 54 6 60))))),
    (0x80008000000000, .force 51 12 (.force 5 9 (.fork 6 4 54)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006304014_84008041801003,
     True.intro⟩

public theorem win_2006c02082_1200100810800c : Winning 25 0x2006c02082 0x1200100810800c :=
  nodePacked 4 0 false
    [(0xff0dff4ff12f5d01, .force 39 55 (.fork 5 6 9)),
    (0xe0000000000260, .force 28 19 (.force 30 18 (.force 29 31 (.force 61 45 (.fork 21 17 41)))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c02092_1200900810800c,
     True.intro⟩

public theorem win_2006c02082_1200800810800c : Winning 25 0x2006c02082 0x1200800810800c :=
  nodePacked 51 0 false
    [(0xffa5ff0ff12f4d01, .force 5 9 (.force 38 12 (.fork 6 4 54))),
    (0x40004000001260, .force 30 18 (.force 28 19 (.force 29 31 (.force 61 45 (.fork 21 17 41)))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6092402028_2022800000089240,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_6092402028_222800000089240,
     True.intro⟩

public theorem win_2006ca0004_4008000d10000009 : Winning 25 0x2006ca0004 0x4008000d10000009 :=
  nodePacked 33 1 false
    [(0xbff7ffd0c900fff2, .force 16 18 (.fork 21 20 29)),
    (0x250000, .force 48 15 (.fork 27 24 31)),
    (0x100000, .force 16 18 (.fork 21 29 31)),
    (0x20000000, .force 16 18 (.fork 21 20 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006ca0004_4008000e10000009 : Winning 25 0x2006ca0004 0x4008000e10000009 :=
  nodePacked 32 1 false
    [(0xbff7ffd0a930fff2, .fork 18 16 30),
    (0x40050000, .force 48 15 (.fork 27 24 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006e00081_10040010108038 : Winning 25 0x2006e00081 0x10040010108038 :=
  nodePacked 36 1 false
    [(0xff6ffb0fe00f7f46, .force 24 27 (.fork 39 38 55)),
    (0x8000c009000000, .force 16 31 (.force 48 32 (.force 49 13 (.force 51 50 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006e00081_10041010108028 : Winning 25 0x2006e00081 0x10041010108028 :=
  nodePacked 4 1 false
    [(0xff6ffb0fe80e7f46, .fork 55 38 39),
    (0x10000, .force 24 27 (.fork 55 38 39)),
    (0x8000c001000000, .force 16 31 (.force 48 32 (.force 49 13 (.force 51 50 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007440280_10020048011009 : Winning 25 0x2007440280 0x10020048011009 :=
  nodePacked 42 1 false
    [(0xc00000000000c02, .force 2 62 (.force 50 34 (.force 49 13 (.fork 48 15 51)))),
    (0xf3eef1deb0bae070, .force 8 59 (.fork 10 11 58)),
    (0x100000000, .force 48 15 (.force 10 58 (.fork 8 11 59))),
    (0x1080000000000, .force 32 47 (.force 10 58 (.fork 8 11 59)))]
    [2, 8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400e220410_8004002108800b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400e220410_80040021088809,
     True.intro⟩

public theorem win_200820c209_2000007022022 : Winning 25 0x200820c209 0x2000007022022 :=
  nodePacked 33 2 false
    [(0x7ffc7bdcf0d81dd4, .force 42 63 (.force 32 47 (.fork 48 16 18))),
    (0x8001840100050000, .force 7 11 (.force 22 52 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200820c209_2000207002022 : Winning 25 0x200820c209 0x2000207002022 :=
  nodePacked 17 2 false
    [(0xfff5ff59f0dd1dd4, .fork 51 34 39),
    (0x8008400000000, .force 11 7 (.force 8 10 (.fork 12 4 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008438011_b7200020 : Winning 25 0x2008438011 0xb7200020 :=
  nodePacked 30 1 false
    [(0xfff7ff5b009c7fce, .fork 51 34 39),
    (0x8008400000000, .force 48 32 (.force 52 7 (.fork 60 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008438011_e7200020 : Winning 25 0x2008438011 0xe7200020 :=
  nodePacked 28 1 false
    [(0xfff7ff5b009c7fce, .fork 51 34 39),
    (0x8008400000000, .force 7 52 (.force 3 11 (.force 18 19 (.fork 48 32 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200920100d_800d000108012 : Winning 25 0x200920100d 0x800d000108012 :=
  nodePacked 52 5 false
    [(0x4080000000c000e0, .force 25 26 (.force 29 17 (.fork 63 42 46))),
    (0x3f67fb0ff60f6f00, .force 22 7 (.fork 42 62 63)),
    (0x8000040000000000, .force 25 26 (.force 9 6 (.force 41 57 (.fork 22 7 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200920100d_1800d000008012 : Winning 25 0x200920100d 0x1800d000008012 :=
  nodePacked 20 5 false
    [(0xefe7ee0fe6ce6fe0, .force 28 16 (.fork 60 40 44)),
    (0x1000110010010000, .force 23 22 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2009205009_800d000108012 : Winning 25 0x2009205009 0x800d000108012 :=
  nodePacked 52 2 false
    [(0x7fe5bb0dd0cd2fe4, .force 25 26 (.force 29 17 (.fork 63 42 46))),
    (0x8002440220020000, .force 9 6 (.force 25 26 (.force 41 57 (.fork 22 7 60)))),
    (0x6000000, .force 22 7 (.force 6 9 (.force 2 10 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2009205009_1800d000008012 : Winning 25 0x2009205009 0x1800d000008012 :=
  nodePacked 20 2 false
    [(0xffe7ff0f60ce2fe4, .force 16 28 (.fork 26 25 31)),
    (0x96010000, .force 23 22 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
