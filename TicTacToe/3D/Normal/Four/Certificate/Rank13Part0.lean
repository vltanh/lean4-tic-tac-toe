module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank14

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_316623c04_10000200d827b : Winning 20 0x316623c04 0x10000200d827b :=
  nodePacked 7 8 false
    [(0xbbfefbf0c9904100, .force 35 34 (.fork 42 58 62)),
    (0x4400040c00000000, .force 51 38 (.fork 37 49 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_316623c04_10000200d82eb : Winning 20 0x316623c04 0x10000200d82eb :=
  nodePacked 4 8 false
    [(0xbbfefbf0c9904100, .force 35 34 (.fork 42 58 62)),
    (0x4400040c00000000, .force 51 38 (.force 37 49 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_386623c04_10000200d827b : Winning 20 0x386623c04 0x10000200d827b :=
  nodePacked 7 8 false
    [(0xffecffd059904100, .force 35 34 (.fork 37 49 52)),
    (0x12002c00000000, .force 51 38 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_386623c04_10000200d82eb : Winning 20 0x386623c04 0x10000200d82eb :=
  nodePacked 4 8 false
    [(0xbbfefbf059904100, .force 35 34 (.fork 42 58 62)),
    (0x4400040c00000000, .force 51 38 (.force 37 49 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_614b0218d_81204218a4a0002 : Winning 20 0x614b0218d 0x81204218a4a0002 :=
  nodePacked 47 4 false
    [(0xf7e873d86101d670, .fork 18 48 50),
    (0x5000000000800, .force 43 63 (.fork 39 35 55)),
    (0x40000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x80000000000, .force 11 15 (.fork 18 48 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_614b0290d_8020c208a4a0082 : Winning 20 0x614b0290d 0x8020c208a4a0082 :=
  nodePacked 52 4 false
    [(0xf7e870d86101d670, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 32 35 48)),
    (0x10000000000, .force 41 56 (.fork 18 48 50)),
    (0x5020000000000, .force 40 60 (.fork 24 16 56))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20110242a5185_40104421d2502010,
     moveForcesPacked 32 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20111242a5185_4010d420d2502010),
     True.intro⟩

public theorem win_614b0290d_8020c218a4a0002 : Winning 20 0x614b0290d 0x8020c218a4a0002 :=
  nodePacked 47 4 false
    [(0xf7e870d86101d670, .fork 18 48 50),
    (0x40000, .force 16 24 (.force 12 4 (.fork 15 7 14))),
    (0x10000000000, .force 41 56 (.fork 18 48 50)),
    (0x5020000000000, .force 40 60 (.fork 24 16 56)),
    (0x10000000000000, .force 7 15 (.fork 18 48 50))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2425815_1041244052d0102,
     True.intro⟩

public theorem win_61c30218d_812042182ca0002 : Winning 20 0x61c30218d 0x812042182ca0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1e0241c01b_84134104260804 : Winning 20 0x1e0241c01b 0x84134104260804 :=
  nodePacked 56 5 false
    [(0xfe7be0a0f99806e0, .fork 12 8 13),
    (0x3100, .fork 19 28 51)]
    [42, 43] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111149185_40100530026b2010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111149185_40100530224b2010,
     True.intro⟩

public theorem win_1e0241c01b_84174104260004 : Winning 20 0x1e0241c01b 0x84174104260004 :=
  nodePacked 43 5 false
    [(0x20002000003120, .force 47 39 (.fork 63 23 31)),
    (0xfe5b6080f99802c0, .force 10 5 (.fork 12 8 13)),
    (0x100000000000000, .force 11 7 (.fork 12 8 13))]
    [10, 11, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428308d_128e2802460202,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428308d_128e2802460102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428308d_129e2802460002,
     True.intro⟩

public theorem win_1e0241c01b_841b4104260004 : Winning 20 0x1e0241c01b 0x841b4104260004 :=
  nodePacked 42 5 false
    [(0xf67be0a0f99826e0, .fork 8 12 59),
    (0x900000000001100, .force 11 7 (.fork 19 28 51))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241012ea10d_802042612d10082,
     True.intro⟩

public theorem win_2486744484_14044051818061 : Winning 20 0x2486744484 0x14044051818061 :=
  nodePacked 33 1 false
    [(0x2000020022002, .force 41 45 (.force 60 3 (.force 9 57 (.fork 11 8 56)))),
    (0xefe9c99008081b18, .force 32 35 (.force 17 29 (.fork 49 1 13))),
    (0x120900000000, .force 48 3 (.force 17 29 (.fork 49 1 13))),
    (0x1000000000000000, .force 45 41 (.force 17 29 (.fork 49 1 13)))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2686744484_14244051818061,
     True.intro⟩

public theorem win_28a8d49401_80400172b0128 : Winning 20 0x28a8d49401 0x80400172b0128 :=
  nodePacked 59 1 false
    [(0x76f73ad740006ad6, .fork 63 46 47),
    (0x8100c00000000000, .force 40 60 (.force 11 43 (.force 14 13 (.force 6 2 (.force 52 7 (.force 36 4 (.fork 38 39 54)))))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2040841c79021_82020be282408,
     True.intro⟩

public theorem win_340620c24d_4001444061401482 : Winning 20 0x340620c24d 0x4001444061401482 :=
  nodePacked 63 4 false
    [(0x3ffe3b8b189e2930, .fork 31 16 47),
    (0x800000010000, .force 53 5 (.force 49 13 (.fork 57 41 61)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1046028208b49_8100431107001482,
     True.intro⟩

public theorem win_344620824d_4001444021405482 : Winning 20 0x344620824d 0x4001444021405482 :=
  nodePacked 63 4 false
    [(0x3ffe3b8b189e2930, .fork 31 16 47),
    (0x800080010000, .force 41 57 (.fork 45 33 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_6601699402_700001e04404d : Winning 20 0x6601699402 0x700001e04404d :=
  nodePacked 51 4 false
    [(0xdff0dd99e0922bb0, .fork 41 45 61),
    (0x2000220000000000, .force 32 35 (.fork 42 46 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_10e0241c01b_84125104260804 : Winning 20 0x10e0241c01b 0x84125104260804 :=
  nodePacked 56 5 false
    [(0xfe73ec00e99037e0, .fork 19 28 51),
    (0x8000010080000, .fork 8 12 24)]
    [37, 39] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111129185_40100530064d2010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111129185_40100530424d2010,
     True.intro⟩

public theorem win_10e0241c01b_84127104260004 : Winning 20 0x10e0241c01b 0x84127104260004 :=
  nodePacked 39 5 false
    [(0x4000400000004c0, .force 47 43 (.fork 12 8 13)),
    (0xfa7b6800f9983300, .force 5 10 (.fork 7 6 11)),
    (0x100000000000000, .force 11 7 (.fork 19 28 51))]
    [5, 11, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18e0241c01b_84127104260024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18e0241c01b_84127104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18e0241c01b_84927104260004,
     True.intro⟩

public theorem win_10e0241c01b_8412d104260004 : Winning 20 0x10e0241c01b 0x8412d104260004 :=
  nodePacked 37 5 false
    [(0xfe6bec00f9983760, .fork 7 11 52),
    (0x10000000000000, .fork 13 12 49)]
    [7, 11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12e0241c01b_8412d104260084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12e0241c01b_8412d104260804,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12e0241c81b_18412d104260084),
     True.intro⟩

public theorem win_118a2405813_21041240052b0100 : Winning 20 0x118a2405813 0x21041240052b0100 :=
  nodePacked 18 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 15 13 (.fork 63 46 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2405813_21041240052d0100 : Winning 20 0x118a2405813 0x21041240052d0100 :=
  nodePacked 17 2 false
    [(0x1010000000000004, .force 34 51 (.fork 33 32 49)),
    (0xceebeca35880a6e8, .fork 20 52 60),
    (0x100000, .force 28 30 (.force 15 13 (.fork 3 2 7))),
    (0x400000000, .force 2 3 (.fork 20 52 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2421813_21001240052d4100 : Winning 20 0x118a2421813 0x21001240052d4100 :=
  nodePacked 50 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 34 51 (.fork 33 32 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2421813_21041240052d0100 : Winning 20 0x118a2421813 0x21041240052d0100 :=
  nodePacked 14 2 false
    [(0x1010000000000004, .force 34 51 (.fork 33 32 49)),
    (0xceebeca35880a6e8, .fork 20 52 60),
    (0x100000, .force 28 30 (.force 15 13 (.fork 3 2 7))),
    (0x400000000, .force 2 3 (.fork 20 52 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2425811_1041240052d0102 : Winning 20 0x118a2425811 0x1041240052d0102 :=
  nodePacked 61 2 false
    [(0x4, .force 34 51 (.fork 20 52 60)),
    (0xceebeca35880a6e8, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.fork 13 15 45))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_222431880818c_4800dc2042482800,
     True.intro⟩

public theorem win_118a2425811_1041244052d0100 : Winning 20 0x118a2425811 0x1041244052d0100 :=
  nodePacked 2 1 false
    [(0xceeba8a35880a6e8, .fork 20 52 60),
    (0x100000, .force 28 30 (.force 15 13 (.fork 3 1 7))),
    (0x1010040000000000, .force 46 63 (.fork 30 28 62)),
    (0x400000000000, .force 42 62 (.fork 20 52 60)),
    (0x2000000000000000, .force 1 3 (.fork 20 52 60))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2425815_1041244052d0102,
     True.intro⟩

public theorem win_118a2425811_21041240052d0100 : Winning 20 0x118a2425811 0x21041240052d0100 :=
  nodePacked 1 2 false
    [(0x1010000000000004, .force 34 51 (.fork 33 32 49)),
    (0xceebeca35880a6e8, .fork 20 52 60),
    (0x100000, .force 28 30 (.force 15 13 (.fork 3 2 7))),
    (0x400000000, .force 2 3 (.fork 20 52 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2441813_21001240052b4100 : Winning 20 0x118a2441813 0x21001240052b4100 :=
  nodePacked 50 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.fork 2 3 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2441813_21041240052b0100 : Winning 20 0x118a2441813 0x21041240052b0100 :=
  nodePacked 14 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 15 13 (.fork 63 46 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2445811_1041240052b0102 : Winning 20 0x118a2445811 0x1041240052b0102 :=
  nodePacked 61 2 false
    [(0xcee9eca55880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.fork 13 15 45))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_242431880818c_4800bc2022482800,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_242431880818c_6800bc2002482800,
     True.intro⟩

public theorem win_118a2445811_21041240052b0100 : Winning 20 0x118a2445811 0x21041240052b0100 :=
  nodePacked 1 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 15 13 (.fork 63 46 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12e0241c00b_412d104260014 : Winning 20 0x12e0241c00b 0x412d104260014 :=
  nodePacked 55 5 false
    [(0xee7bec00e88037e0, .force 20 60 (.fork 28 19 24)),
    (0x1100000011080000, .force 11 7 (.fork 13 12 49)),
    (0x100000, .force 52 7 (.fork 19 28 51))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2431114201189_10b42203502014,
     True.intro⟩

public theorem win_12e0241c00b_412d104260804 : Winning 20 0x12e0241c00b 0x412d104260804 :=
  nodePacked 56 4 false
    [(0xfe79ec00f99807e0, .fork 13 12 49),
    (0x2000000003000, .fork 19 28 51)]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024115129181_100530424d2014,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024115129181_40100530424d2010,
     True.intro⟩

public theorem win_12e0241c00b_8412d104260004 : Winning 20 0x12e0241c00b 0x8412d104260004 :=
  nodePacked 4 5 false
    [(0xfe6bec00f9983760, .fork 7 11 52),
    (0x10000000000000, .fork 13 12 49)]
    [7, 11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12e0241c01b_8412d104260084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12e0241c01b_8412d104260804,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12e0241c81b_18412d104260084),
     True.intro⟩

public theorem win_13c02e010c1_80107e4020100018 : Winning 20 0x13c02e010c1 0x80107e4020100018 :=
  nodePacked 47 1 false
    [(0x5fee0080dc0ecf26, .force 32 33 (.fork 48 16 24)),
    (0x2001000301010000, .force 13 49 (.force 15 14 (.fork 5 10 53)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26268299202_2001201017542018,
     True.intro⟩

public theorem win_13c02e010c1_8010de4020100018 : Winning 20 0x13c02e010c1 0x8010de4020100018 :=
  nodePacked 45 1 false
    [(0x7fee00805c0e6f26, .force 32 33 (.fork 48 16 24)),
    (0x1000301010000, .force 13 49 (.force 15 14 (.fork 5 10 53)))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26268389202_2001201017452009,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26268389202_2001201117452008,
     True.intro⟩

public theorem win_15196640108_11404411b1041 : Winning 20 0x15196640108 0x11404411b1041 :=
  nodePacked 51 1 false
    [(0xece6c8aa288060b6, .force 41 60 (.force 9 57 (.fork 11 10 56))),
    (0x1310220000008e00, .force 39 37 (.force 55 4 (.force 63 59 (.fork 23 7 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15196640108_91400411b1041 : Winning 20 0x15196640108 0x91400411b1041 :=
  nodePacked 34 1 false
    [(0xfff2eaaa2880aeb2, .fork 50 2 14),
    (0x4004, .force 33 35 (.force 37 39 (.fork 41 45 60)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15596640108_d1400411b1041,
     True.intro⟩

public theorem win_15596640100_91408411b1001 : Winning 20 0x15596640100 0x91408411b1001 :=
  nodePacked 3 1 false
    [(0xfff2eaa22880aef2, .fork 50 2 14),
    (0x4004, .force 41 60 (.force 9 57 (.force 54 6 (.fork 11 10 56))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15596640108_d1408411b1001,
     True.intro⟩

public theorem win_15596640100_d1400411b1001 : Winning 20 0x15596640100 0xd1400411b1001 :=
  nodePacked 49 1 false
    [(0xfff0ea002880cefe, .force 35 33 (.fork 37 13 39)),
    (0x2000, .force 54 6 (.force 55 4 (.force 53 52 (.fork 37 5 39)))),
    (0x8200000000, .force 54 6 (.force 55 4 (.force 53 52 (.fork 37 5 13))))]
    [35, 37] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_2005786780100_9102811871011,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_2005786780100_9042811871011,
     True.intro⟩

public theorem win_15596640100_8091008411b1001 : Winning 20 0x15596640100 0x8091008411b1001 :=
  nodePacked 3 1 false
    [(0x7772eea22880aef2, .fork 50 2 14),
    (0x8000000000004004, .force 55 4 (.force 37 39 (.fork 42 46 47)))]
    [50, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15596640108_80d1008411b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15596640108_8891008411b1001,
     True.intro⟩

public theorem win_15596640100_80d1000411b1001 : Winning 20 0x15596640100 0x80d1000411b1001 :=
  nodePacked 49 1 false
    [(0xf770ee022880cee6, .force 55 4 (.fork 37 13 39)),
    (0xa000002018, .force 35 33 (.force 42 46 (.force 41 43 (.force 10 58 (.fork 9 11 57)))))]
    [35, 55] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_2005786780100_9100811873011,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_2005786780100_9000811877011,
     True.intro⟩

public theorem win_15596640100_8891000411b1001 : Winning 20 0x15596640100 0x8891000411b1001 :=
  nodePacked 63 1 false
    [(0x7772eea22880aef2, .fork 50 2 14),
    (0x400c, .force 35 33 (.force 39 37 (.fork 47 15 43)))]
    [35, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_11e61ea004000_800ee18810089000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_11e61ea004000_880ee18810009000,
     True.intro⟩

public theorem win_1870428300d_28e2802460082 : Winning 20 0x1870428300d 0x28e2802460082 :=
  nodePacked 52 4 false
    [(0xe5ed6040e981cc70, .force 44 36 (.fork 60 20 28)),
    (0x1800001010100000, .force 8 4 (.fork 16 31 48)),
    (0x200000000000000, .force 9 6 (.fork 16 31 48))]
    [8, 9, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2211514201189_10d46003502014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2211514201189_10d46003502050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2211514201189_10d46803502010,
     True.intro⟩

public theorem win_1870428300d_28e2802460102 : Winning 20 0x1870428300d 0x28e2802460102 :=
  nodePacked 59 4 false
    [(0xe5ed6040e981cc70, .force 44 36 (.fork 60 20 28)),
    (0x1200001010100000, .force 9 6 (.fork 16 31 48))]
    [7, 9, 44, 52] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2024131149181_100530026b2014,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2024131149181_100530026b2030,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2024131149181_100530826b2010,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2024131149181_40100530026b2010,
     True.intro⟩

public theorem win_1870428300d_28e2802460202 : Winning 20 0x1870428300d 0x28e2802460202 :=
  nodePacked 57 4 false
    [(0x1004080010010, .force 44 36 (.fork 60 20 28)),
    (0xfdec60107990cc60, .force 8 4 (.fork 16 31 48))]
    [7, 8, 44, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_321400820078d_8000e2202482862,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_321400820078d_8000e2302402862,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_321400820078d_9000e2202402862,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_321400820078d_8000e2212402862,
     True.intro⟩

public theorem win_1870428300d_29e2802460002 : Winning 20 0x1870428300d 0x29e2802460002 :=
  nodePacked 38 4 false
    [(0x201000080010010, .force 9 6 (.fork 14 15 50)),
    (0xfdec00107990cc60, .force 8 4 (.fork 16 31 48))]
    [7, 8, 9, 45, 46, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c70428300d_29e2802460082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c70428300d_29e2802460102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c70428300d_29e2802460202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c70428300d_2be2802460002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c70428300d_2de2802460002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c70428300d_129e2802460002,
     True.intro⟩

public theorem win_1870428300d_128e2802460002 : Winning 20 0x1870428300d 0x128e2802460002 :=
  nodePacked 7 4 false
    [(0xf7ad6010f9910430, .force 9 6 (.fork 15 11 14)),
    (0x4000400000c840, .force 44 36 (.fork 60 20 28)),
    (0x800000000000000, .force 8 4 (.fork 15 11 14))]
    [8, 9, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1870428308d_128e2802460102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1870428308d_128e2802460202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1870428308d_129e2802460002,
     True.intro⟩

public theorem win_18e0241c00b_4127104260014 : Winning 20 0x18e0241c00b 0x4127104260014 :=
  nodePacked 55 5 false
    [(0xfa6b6800f9083340, .force 5 10 (.fork 7 11 23)),
    (0x410000000800480, .force 20 60 (.fork 28 19 24)),
    (0x40000000000, .force 47 43 (.fork 19 28 51)),
    (0x100000000000000, .force 11 7 (.fork 51 19 27))]
    [5, 11, 20, 47] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62003502210,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62003502014,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62023502010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2411314201189_10b62803502010,
     True.intro⟩

public theorem win_18e0241c00b_4127104260024 : Winning 20 0x18e0241c00b 0x4127104260024 :=
  nodePacked 53 4 false
    [(0x80400100800c0, .force 47 43 (.force 63 31 (.force 60 20 (.force 30 45 (.fork 62 46 61))))),
    (0xff536800e9903700, .force 11 7 (.fork 19 28 51))]
    [4, 11, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_308404120078d_80004200e4c2862,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_308404120078d_80004210e442862,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_308404120078d_90004200e442862,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_308404120078d_80004201e442862,
     True.intro⟩

public theorem win_18e0241c00b_4127104260804 : Winning 20 0x18e0241c00b 0x4127104260804 :=
  nodePacked 56 4 false
    [(0xf6536400f19037c0, .force 47 43 (.fork 51 19 27)),
    (0x828080008080000, .force 5 10 (.fork 13 9 12))]
    [4, 5, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024151129181_100530064d2014,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024151129181_100530064d2410,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024151129181_100530864d2010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024151129181_40100530064d2010,
     True.intro⟩

public theorem win_18e0241c00b_4927104260004 : Winning 20 0x18e0241c00b 0x4927104260004 :=
  nodePacked 42 4 false
    [(0xff530800f1903740, .force 11 7 (.fork 51 19 27)),
    (0x28000008080080, .force 5 10 (.fork 13 9 12))]
    [4, 5, 11, 45, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241083ea00d_2042697410102,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241083ea00d_2042697410402,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241083ea00d_2042697410082,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241083ea00d_20426d7410002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241083ea00d_20426b7410002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241083ea00d_802042697410002,
     True.intro⟩

public theorem win_18e0241c00b_84127104260004 : Winning 20 0x18e0241c00b 0x84127104260004 :=
  nodePacked 4 5 false
    [(0x4000400000004c0, .force 47 43 (.fork 12 8 13)),
    (0xfa7b6800f9983300, .force 5 10 (.fork 7 6 11)),
    (0x100000000000000, .force 11 7 (.fork 19 28 51))]
    [5, 11, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18e0241c01b_84127104260024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18e0241c01b_84127104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18e0241c01b_84927104260004,
     True.intro⟩

public theorem win_1c744604408_1004ae2880048004 : Winning 20 0x1c744604408 0x1004ae2880048004 :=
  nodePacked 63 0 false
    [(0x6f6b40003b0b3b63, .force 44 36 (.force 23 20 (.fork 55 4 7))),
    (0x90101000900090, .force 46 62 (.force 12 29 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_241012ea00d_2042612d10082 : Winning 20 0x241012ea00d 0x2042612d10082 :=
  nodePacked 52 4 false
    [(0xf765e910ec005e70, .fork 35 44 51),
    (0x8100800000000, .force 12 14 (.fork 4 8 55)),
    (0x8000000000, .force 55 4 (.fork 35 44 51))]
    [8, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2024111349181_100530224b2014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2024111349181_20100530224b2010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2024111349181_40100530224b2010,
     True.intro⟩

public theorem win_241012ea00d_2042612d10102 : Winning 20 0x241012ea00d 0x2042612d10102 :=
  nodePacked 59 4 false
    [(0xf7e5e990ec005e70, .fork 35 44 51),
    (0x18100800000000, .force 7 11 (.force 10 5 (.fork 14 6 12)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2215114201189_10d42403502014,
     True.intro⟩

public theorem win_241012ea00d_802042612d10002 : Winning 20 0x241012ea00d 0x802042612d10002 :=
  nodePacked 8 4 false
    [(0x90000000001010, .force 7 11 (.fork 35 44 51)),
    (0xf76df998ec004e60, .fork 4 12 55)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241012ea10d_802042612d10082,
     True.intro⟩

public theorem win_25348388202_2001000017451019 : Winning 20 0x25348388202 0x2001000017451019 :=
  nodePacked 8 2 false
    [(0xdffeeca4a0826ce4, .fork 44 35 40),
    (0x110800000000, .force 60 45 (.fork 39 37 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_26268298202_2001201017542008 : Winning 20 0x26268298202 0x2001201017542008 :=
  nodePacked 12 0 false
    [(0x5fee1d8d00024de5, .force 31 23 (.fork 63 46 47)),
    (0x8010c00080800000, .force 4 55 (.force 0 8 (.fork 5 10 53)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26268299202_2001201017542018,
     True.intro⟩

public theorem win_26268388202_2001200017452009 : Winning 20 0x26268388202 0x2001200017452009 :=
  nodePacked 32 2 false
    [(0xdffecd8080824df4, .fork 35 34 44),
    (0x100c00001000, .force 36 39 (.fork 4 52 55))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26368388202_2001201017452009,
     True.intro⟩

public theorem win_26268388202_2001200117452008 : Winning 20 0x26268388202 0x2001200117452008 :=
  nodePacked 0 2 false
    [(0xdfdedd8c808249d4, .fork 5 10 53),
    (0x20000000001420, .force 36 39 (.fork 4 52 55))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26268388203_2001201117452008,
     True.intro⟩

public theorem win_26268388202_2001201017452008 : Winning 20 0x26268388202 0x2001201017452008 :=
  nodePacked 12 0 false
    [(0x5ffe1d8c00024df4, .force 31 23 (.fork 63 46 47)),
    (0x8000c00080800000, .force 4 55 (.force 0 8 (.fork 5 10 53)))]
    [0, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26268389202_2001201017452009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26268389202_2001201117452008,
     True.intro⟩

public theorem win_2e0283c1009_b0810d7410000 : Winning 20 0x2e0283c1009 0xb0810d7410000 :=
  nodePacked 50 1 false
    [(0xff70f50f0082eee6, .fork 4 8 55),
    (0x80000000000110, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_2e0283c1009_d0810d7410000 : Winning 20 0x2e0283c1009 0xd0810d7410000 :=
  nodePacked 49 1 false
    [(0x7ff0b10f0082eff6, .fork 63 42 46),
    (0x8000440000000000, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_2e0c3828090_b00010147d0800 : Winning 20 0x2e0c3828090 0xb00010147d0800 :=
  nodePacked 54 0 false
    [(0xef0fdd0d2800776f, .fork 45 33 60),
    (0x1000200200000000, .fork 51 12 27)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
