module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_316622c04_10000200d826b : Winning 21 0x316622c04 0x10000200d826b :=
  nodePacked 12 4 false
    [(0xbbfefbf0c9904100, .force 35 34 (.fork 42 58 62)),
    (0x4400040c00000000, .force 51 38 (.force 37 49 (.fork 41 45 56)))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316623c04_10000200d827b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316623c04_10000200d82eb,
     True.intro⟩

public theorem win_316622c04_10008200d822b : Winning 21 0x316622c04 0x10008200d822b :=
  nodePacked 51 4 false
    [(0xbbf6fbf4c9901190, .force 6 14 (.fork 42 58 62)),
    (0x4400040000004040, .force 12 38 (.force 37 49 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_386622c04_10000200d826b : Winning 21 0x386622c04 0x10000200d826b :=
  nodePacked 12 4 false
    [(0xbbfefbf059904100, .force 35 34 (.fork 42 58 62)),
    (0x4400040c00000000, .force 51 38 (.force 37 49 (.fork 41 45 56)))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386623c04_10000200d827b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386623c04_10000200d82eb,
     True.intro⟩

public theorem win_386622c04_10008200d822b : Winning 21 0x386622c04 0x10008200d822b :=
  nodePacked 51 4 false
    [(0xbbf6fbf459901190, .force 6 14 (.fork 42 58 62)),
    (0x4400040000004040, .force 12 38 (.force 37 49 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_61430218d_812042082ca0002 : Winning 21 0x61430218d 0x812042082ca0002 :=
  nodePacked 27 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30218d_812042182ca0002,
     True.intro⟩

public theorem win_61430218d_81204208a4a0002 : Winning 21 0x61430218d 0x81204208a4a0002 :=
  nodePacked 23 4 false
    [(0xf7e873d86101d670, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x80000000000, .force 11 15 (.fork 18 48 50)),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0218d_81204218a4a0002,
     True.intro⟩

public theorem win_61430218d_8120421824a0002 : Winning 21 0x61430218d 0x8120421824a0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2405813_21041240052b0100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2405813_21041240052d0100,
     True.intro⟩

public theorem win_614b0090d_8020c008a4a2002 : Winning 21 0x614b0090d 0x8020c008a4a2002 :=
  nodePacked 37 4 false
    [(0xf6fdd1d96100d4d0, .fork 41 45 56),
    (0x20, .force 9 10 (.fork 48 15 18)),
    (0x200, .force 5 53 (.fork 15 7 10)),
    (0x100200000010000, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x20000000000, .force 40 60 (.fork 24 16 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_614b0090d_8020c208a4a0002 : Winning 21 0x614b0090d 0x8020c208a4a0002 :=
  nodePacked 13 4 false
    [(0xf7e870d86101d670, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 32 35 48)),
    (0x10000000000, .force 41 56 (.fork 18 48 50)),
    (0x5020000000000, .force 40 60 (.fork 24 16 56)),
    (0x10000000000000, .force 7 15 (.fork 18 48 50))]
    [7, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0290d_8020c208a4a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0290d_8020c218a4a0002,
     moveForcesPacked 32 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_714b0290d_8028c288a4a0002),
     True.intro⟩

public theorem win_614b0208d_1204208a4a0102 : Winning 21 0x614b0208d 0x1204208a4a0102 :=
  nodePacked 59 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 63 43 (.fork 55 39 51))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208805424818c_480084200a4b2800,
     True.intro⟩

public theorem win_614b0208d_1204218a4a0002 : Winning 21 0x614b0208d 0x1204218a4a0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 43 63 (.fork 39 35 55)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2421813_21001240052d4100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2421813_21041240052d0100,
     True.intro⟩

public theorem win_614b0208d_81204208a4a0002 : Winning 21 0x614b0208d 0x81204208a4a0002 :=
  nodePacked 8 4 false
    [(0xf7e873d86101d670, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x80000000000, .force 11 15 (.fork 18 48 50)),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0218d_81204218a4a0002,
     True.intro⟩

public theorem win_614b0210d_80204208a4a0082 : Winning 21 0x614b0210d 0x80204208a4a0082 :=
  nodePacked 52 4 false
    [(0xf7e873d86101d670, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.fork 4 12 36)),
    (0x800000000000, .force 32 35 (.fork 48 16 18))]
    [32, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20110242a1185_40100421d2502010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20110242a1185_40104420d2502010,
     True.intro⟩

public theorem win_614b0210d_80204218a4a0002 : Winning 21 0x614b0210d 0x80204218a4a0002 :=
  nodePacked 47 4 false
    [(0xf7e873d86101d670, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [7, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2425811_1041240052d0102,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2425811_1041244052d0100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2425811_21041240052d0100,
     True.intro⟩

public theorem win_614b0210d_8020c208a4a0002 : Winning 21 0x614b0210d 0x8020c208a4a0002 :=
  nodePacked 11 4 false
    [(0xf7e870d86101d670, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 32 35 48)),
    (0x10000000000, .force 41 56 (.fork 18 48 50)),
    (0x5020000000000, .force 40 60 (.fork 24 16 56)),
    (0x10000000000000, .force 7 15 (.fork 18 48 50))]
    [7, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0290d_8020c208a4a0082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0290d_8020c218a4a0002,
     moveForcesPacked 32 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_714b0290d_8028c288a4a0002),
     True.intro⟩

public theorem win_614b0210d_81204208a4a0002 : Winning 21 0x614b0210d 0x81204208a4a0002 :=
  nodePacked 7 4 false
    [(0xf7e873d86101d670, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 18 48 50)),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x80000000000, .force 11 15 (.fork 18 48 50)),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614b0218d_81204218a4a0002,
     True.intro⟩

public theorem win_61c30208d_12042082ca0102 : Winning 21 0x61c30208d 0x12042082ca0102 :=
  nodePacked 59 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 32 35 48)),
    (0x5800000000000, .force 32 35 (.fork 11 15 43))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208805422818c_480084200a4d2800,
     True.intro⟩

public theorem win_61c30208d_12042182ca0002 : Winning 21 0x61c30208d 0x12042182ca0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 15 11 (.force 12 14 (.fork 60 40 44))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2441813_21001240052b4100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2441813_21041240052b0100,
     True.intro⟩

public theorem win_61c30208d_812042082ca0002 : Winning 21 0x61c30208d 0x812042082ca0002 :=
  nodePacked 8 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30218d_812042182ca0002,
     True.intro⟩

public theorem win_61c30210d_802042082ca0082 : Winning 21 0x61c30210d 0x802042082ca0082 :=
  nodePacked 52 4 false
    [(0xf7687b586101de70, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 32 35 48)),
    (0x5800000000000, .force 32 35 (.fork 4 12 36))]
    [32, 39, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20110442a1185_40100421b2502010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20110442a1185_40102420b2502010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20110442a1185_60100420b2502010,
     True.intro⟩

public theorem win_61c30210d_802042182ca0002 : Winning 21 0x61c30210d 0x802042182ca0002 :=
  nodePacked 47 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2445811_1041240052b0102,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_118a2445811_21041240052b0100,
     True.intro⟩

public theorem win_61c30210d_812042082ca0002 : Winning 21 0x61c30210d 0x812042082ca0002 :=
  nodePacked 7 4 false
    [(0xf7e87bd86101de70, .fork 18 48 50),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 15 11 14))),
    (0x4800000000000, .force 32 35 (.fork 48 16 18))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61c30218d_812042182ca0002,
     True.intro⟩

public theorem win_70428308d_12842802460102 : Winning 21 0x70428308d 0x12842802460102 :=
  nodePacked 59 4 false
    [(0xf7ed7350f9910670, .fork 15 11 14),
    (0xc800, .fork 16 31 48)]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2024111109185_40100530024d2010,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2024111109185_40100530024b2010,
     True.intro⟩

public theorem win_70428308d_1284a802460002 : Winning 21 0x70428308d 0x1284a802460002 :=
  nodePacked 43 4 false
    [(0xf7ec73007990ce70, .fork 16 31 48),
    (0x801000080010000, .force 8 4 (.fork 15 11 14))]
    [8, 36, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10e0241c01b_84125104260804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10e0241c01b_8412d104260004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10e0241c01b_84127104260004,
     True.intro⟩

public theorem win_70428308d_128c2802460002 : Winning 21 0x70428308d 0x128c2802460002 :=
  nodePacked 39 4 false
    [(0xf7ed7050f9910670, .fork 15 11 14),
    (0x80000000000c800, .force 8 4 (.fork 16 31 48))]
    [8, 40, 41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1e0241c01b_84134104260804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1e0241c01b_841b4104260004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1e0241c01b_84174104260004,
     True.intro⟩

public theorem win_1596640108_d0008411b1001 : Winning 21 0x1596640108 0xd0008411b1001 :=
  nodePacked 49 1 false
    [(0x67707ac22880cef6, .force 42 59 (.fork 37 13 47)),
    (0x800842000002000, .force 40 44 (.force 41 60 (.force 57 9 (.fork 61 1 53)))),
    (0x8080010000000000, .force 60 41 (.force 37 13 (.fork 42 47 59))),
    (0x1000000000000000, .force 40 44 (.force 37 13 (.fork 42 47 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1e0241c00b_4134104260014 : Winning 21 0x1e0241c00b 0x4134104260014 :=
  nodePacked 55 5 false
    [(0xfe73e0a0e99037e0, .fork 19 28 51),
    (0x108000010080000, .force 11 7 (.force 5 10 (.fork 13 9 12)))]
    [11, 42, 43] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c0d0722408_3048200028898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c0d0722408_b008200028898021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100c0d0722408_7008200028898021,
     True.intro⟩

public theorem win_1e0241c00b_4134104260804 : Winning 21 0x1e0241c00b 0x4134104260804 :=
  nodePacked 56 4 false
    [(0xfe73e0a0e99037e0, .fork 19 28 51),
    (0x8000010080000, .force 5 10 (.fork 13 9 12))]
    [4, 42, 43, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111149181_100530024b2014,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111149181_100530026b2010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111149181_100530224b2010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2024111149181_40100530024b2010,
     True.intro⟩

public theorem win_1e0241c00b_4174104260004 : Winning 21 0x1e0241c00b 0x4174104260004 :=
  nodePacked 43 4 false
    [(0xfb736080e9903360, .force 11 7 (.fork 19 28 51)),
    (0x8002010080080, .force 47 39 (.fork 63 23 31)),
    (0x400000000000000, .force 10 5 (.fork 19 28 51))]
    [4, 10, 11, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428300d_28e2802460082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428300d_28e2802460202,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428300d_28e2802460102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428300d_29e2802460002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1870428300d_128e2802460002,
     True.intro⟩

public theorem win_1e0241c00b_41b4104260004 : Winning 21 0x1e0241c00b 0x41b4104260004 :=
  nodePacked 42 4 false
    [(0xfe73e0a0e99037e0, .fork 19 28 51),
    (0x108000010080000, .force 11 7 (.force 8 59 (.fork 12 4 13)))]
    [4, 11, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241012ea00d_2042612d10102,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241012ea00d_2042612d10082,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_241012ea00d_802042612d10002,
     True.intro⟩

public theorem win_1e0241c00b_84134104260004 : Winning 21 0x1e0241c00b 0x84134104260004 :=
  nodePacked 4 5 false
    [(0xfe7be0a0f99806e0, .fork 12 8 13),
    (0x100000000003100, .force 11 7 (.fork 19 28 51))]
    [11, 42, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1e0241c01b_84134104260804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1e0241c01b_84174104260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1e0241c01b_841b4104260004,
     True.intro⟩

public theorem win_20064814d3_12024810200b28 : Winning 21 0x20064814d3 0x12024810200b28 :=
  nodePacked 44 2 false
    [(0x4400040000004004, .force 48 15 (.fork 24 27 36)),
    (0xbbede997e997a000, .force 2 14 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064814d3_12124010200b28 : Winning 21 0x20064814d3 0x12124010200b28 :=
  nodePacked 35 2 false
    [(0xffeced87e0976004, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 2 14 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064818d3_12024810200728 : Winning 21 0x20064818d3 0x12024810200728 :=
  nodePacked 44 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x8000, .force 24 27 (.force 18 30 (.force 16 17 (.fork 48 32 36)))),
    (0x1009000000, .force 48 15 (.force 16 32 (.fork 18 17 30))),
    (0x1000000000000, .force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.force 17 34 (.fork 18 16 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064818d3_12124010200728 : Winning 21 0x20064818d3 0x12124010200728 :=
  nodePacked 35 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 27 24 (.force 43 59 (.force 39 47 (.fork 23 31 55)))),
    (0x1009000000, .force 18 30 (.force 16 17 (.fork 48 15 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082ed0091_1000903c128028 : Winning 21 0x2082ed0091 0x1000903c128028 :=
  nodePacked 51 1 false
    [(0xffe7ff0f41006e46, .fork 12 8 38),
    (0x4000001100, .force 48 32 (.fork 49 13 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_22b3612001_22000449a9022 : Winning 21 0x22b3612001 0x22000449a9022 :=
  nodePacked 60 2 false
    [(0xeeecdfdc08044f5c, .force 48 32 (.fork 52 7 56)),
    (0x110000000000080, .force 48 32 (.fork 3 18 41)),
    (0x1000100000000, .force 42 63 (.force 8 59 (.force 40 56 (.fork 41 3 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2386620c04_10208200d802b : Winning 21 0x2386620c04 0x10208200d802b :=
  nodePacked 51 4 false
    [(0xfbf46994599053d0, .force 13 49 (.fork 42 47 58)),
    (0x2000, .force 9 8 (.fork 42 47 58)),
    (0x2140000000000, .force 38 12 (.fork 14 6 50)),
    (0x800000000000, .force 13 49 (.fork 42 58 62)),
    (0x400000000000000, .force 13 49 (.fork 42 47 62))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640302_80421400b104d,
     True.intro⟩

public theorem win_2386620c04_1010008200d802b : Winning 21 0x2386620c04 0x1010008200d802b :=
  nodePacked 51 4 false
    [(0xeae47bd4599053d0, .force 13 49 (.fork 42 47 58)),
    (0x2040000002000, .force 9 8 (.fork 41 45 57)),
    (0x800000000000, .force 13 49 (.fork 42 58 62)),
    (0x400000000000000, .force 13 49 (.fork 42 47 62)),
    (0x1000000000000000, .force 52 7 (.fork 42 47 58))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640302_8880001400b104d,
     True.intro⟩

public theorem win_2386620c04_1110000200d802b : Winning 21 0x2386620c04 0x1110000200d802b :=
  nodePacked 60 4 false
    [(0xeaee7bd0599051d0, .force 35 34 (.fork 42 47 58)),
    (0x200, .force 13 49 (.fork 42 47 58)),
    (0x40400002000, .force 9 8 (.fork 41 45 57)),
    (0x800000000000, .force 35 34 (.fork 42 58 62)),
    (0x400000000000000, .force 35 34 (.fork 42 47 62))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100c816e02a00_e8000881890c8,
     True.intro⟩

public theorem win_2433644401_84244440040b1000 : Winning 21 0x2433644401 0x84244440040b1000 :=
  nodePacked 48 1 false
    [(0x20000004e, .force 52 7 (.force 60 56 (.fork 20 23 40))),
    (0x3b9abb99c890abb0, .force 2 6 (.fork 3 1 33))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_13c02e010c1_80107e4020100018,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_13c02e010c1_8010de4020100018,
     True.intro⟩

public theorem win_2433644401_84444440040b1000 : Winning 21 0x2433644401 0x84444440040b1000 :=
  nodePacked 62 1 false
    [(0x3b9abb9bc8902bde, .fork 5 15 53),
    (0x8020, .force 20 23 (.force 60 40 (.force 2 6 (.fork 3 1 41)))),
    (0x1000000000000, .force 53 5 (.force 20 23 (.force 60 40 (.force 2 6 (.fork 3 1 41)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_26268298202_2001201017542008,
     True.intro⟩

public theorem win_2433644401_c4044440040b1000 : Winning 21 0x2433644401 0xc4044440040b1000 :=
  nodePacked 54 1 false
    [(0xb0bbb9bc890ab5e, .force 53 5 (.fork 52 7 55)),
    (0x900000000000a0, .force 20 23 (.force 60 40 (.force 2 6 (.fork 3 1 41))))]
    [53, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_26268388202_2001201017452008,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_26268388202_2001200017452009,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_26268388202_2001200117452008,
     True.intro⟩

public theorem win_2608699204_e00000702202b : Winning 21 0x2608699204 0xe00000702202b :=
  nodePacked 48 4 false
    [(0xfff0ff9970040dd0, .fork 23 20 31),
    (0x80900000, .force 32 35 (.fork 42 47 62))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002608699204_e00000702602b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002608699204_e00400702202b,
     True.intro⟩

public theorem win_261430030d_802040082ca2022 : Winning 21 0x261430030d 0x802040082ca2022 :=
  nodePacked 27 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.fork 12 4 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_261430030d_80204008a4a2022 : Winning 21 0x261430030d 0x80204008a4a2022 :=
  nodePacked 23 4 false
    [(0xf7f8f3d96101d4d0, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 48 15 18)),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x5080000000000, .force 11 10 (.fork 41 45 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_2614b0010d_80204008a4a2022 : Winning 21 0x2614b0010d 0x80204008a4a2022 :=
  nodePacked 9 4 false
    [(0xf7f8f3d96101d4d0, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 48 15 18)),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x5080000000000, .force 11 10 (.fork 41 45 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_2614b0010d_8020c008a4a2002 : Winning 21 0x2614b0010d 0x8020c008a4a2002 :=
  nodePacked 11 4 false
    [(0xf6fdd1d96100d4d0, .fork 41 45 56),
    (0x20, .force 9 10 (.fork 48 15 18)),
    (0x200, .force 5 53 (.fork 15 7 10)),
    (0x100200000010000, .fork 18 48 50),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x20000000000, .force 40 60 (.fork 24 16 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_2614b0020d_204008a4a2122 : Winning 21 0x2614b0020d 0x204008a4a2122 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 6 (.fork 60 40 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2614b0020d_80204008a4a2022 : Winning 21 0x2614b0020d 0x80204008a4a2022 :=
  nodePacked 8 4 false
    [(0xf7f8f3d96101d4d0, .fork 18 48 50),
    (0x800, .force 43 63 (.fork 48 15 18)),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x5080000000000, .force 11 10 (.fork 41 45 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_261c30010d_802040082ca2022 : Winning 21 0x261c30010d 0x802040082ca2022 :=
  nodePacked 9 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.fork 12 4 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_261c30020d_2040082ca2122 : Winning 21 0x261c30020d 0x2040082ca2122 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 11 43 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_261c30020d_802040082ca2022 : Winning 21 0x261c30020d 0x802040082ca2022 :=
  nodePacked 8 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.fork 12 4 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_280640261b_21240102050e4 : Winning 21 0x280640261b 0x21240102050e4 :=
  nodePacked 60 8 false
    [(0xc00040000000900, .force 48 15 (.fork 18 30 33)),
    (0xe3fde997e99f8000, .force 8 11 (.fork 42 58 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_280640621b_21240102014e4 : Winning 21 0x280640621b 0x21240102014e4 :=
  nodePacked 60 8 false
    [(0xeffced95a99b0900, .force 48 15 (.fork 18 30 33)),
    (0x1000040048000, .force 40 20 (.force 24 27 (.force 8 56 (.force 42 59 (.force 32 47 (.force 34 33 (.fork 51 17 19))))))),
    (0x200000000, .force 30 18 (.fork 15 45 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_28064810d3_12124010200728 : Winning 21 0x28064810d3 0x12124010200728 :=
  nodePacked 11 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 27 24 (.force 43 59 (.force 39 47 (.fork 23 31 55)))),
    (0x1009000000, .force 18 30 (.force 16 17 (.fork 48 15 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28064810d3_12124010200b28 : Winning 21 0x28064810d3 0x12124010200b28 :=
  nodePacked 10 2 false
    [(0xffeced87e0976004, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 2 14 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_281640221b_12124000281464 : Winning 21 0x281640221b 0x12124000281464 :=
  nodePacked 14 7 false
    [(0xffeced95a9930980, .force 18 30 (.fork 48 15 33)),
    (0x8000, .force 18 30 (.force 24 27 (.force 16 20 (.fork 48 32 33)))),
    (0x240040000, .force 48 15 (.force 16 32 (.fork 24 20 27))),
    (0x1000000000000, .force 30 18 (.force 29 31 (.force 45 61 (.force 60 15 (.force 20 40 (.fork 24 16 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281640221b_12124000285064 : Winning 21 0x281640221b 0x12124000285064 :=
  nodePacked 10 7 false
    [(0xf3ede997e9978080, .force 8 11 (.fork 42 58 59)),
    (0xc00040000000900, .force 48 15 (.fork 18 30 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_28a1c49401_804000e2b0128 : Winning 21 0x28a1c49401 0x804000e2b0128 :=
  nodePacked 59 1 false
    [(0x77f73bd750106ad6, .fork 63 46 47),
    (0x8000c00000000000, .force 30 28 (.force 45 60 (.fork 13 14 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28a8c49401_80400072b0128 : Winning 21 0x28a8c49401 0x80400072b0128 :=
  nodePacked 59 1 false
    [(0x76f73ad740006ad6, .fork 63 46 47),
    (0x8000c00000100000, .force 28 30 (.force 14 13 (.force 6 2 (.force 38 54 (.fork 44 41 60)))))]
    [28, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2040801c79021_80020be282408,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2040801c79021_82020ae282408,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2040801c79021_20080020ae282408,
     True.intro⟩

public theorem win_28a8c49401_80400172b0028 : Winning 21 0x28a8c49401 0x80400172b0028 :=
  nodePacked 20 1 false
    [(0x77f73bd740006ad6, .fork 63 46 47),
    (0x8800c00000000000, .force 8 4 (.force 13 14 (.force 45 61 (.fork 60 30 40))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a8d49401_80400172b0128,
     True.intro⟩

public theorem win_340620824d_4001444001405482 : Winning 21 0x340620824d 0x4001444001405482 :=
  nodePacked 30 4 false
    [(0x2dfe9989989f2930, .force 41 57 (.fork 45 33 60)),
    (0x9200220200000000, .force 29 17 (.force 49 13 (.fork 31 16 28)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_344620824d_4001444021405482,
     True.intro⟩

public theorem win_340620824d_4001444021401482 : Winning 21 0x340620824d 0x4001444021401482 :=
  nodePacked 63 4 false
    [(0x3ffe3b8b189e2930, .fork 31 16 47),
    (0x800080010000, .force 53 5 (.force 49 13 (.fork 57 41 61)))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1046028208a49_8100421007001582,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1046028208a49_8100431007001482,
     True.intro⟩

end TicTacToe.Qubic
