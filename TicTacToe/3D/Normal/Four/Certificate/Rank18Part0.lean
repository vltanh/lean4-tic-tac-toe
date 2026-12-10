module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank19

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_104283b45e00b_8006e047849a1004 : Winning 15 0x104283b45e00b 0x8006e047849a1004 :=
  nodePacked 44 4 false
    [(0x7ff80b90402009d0, .fork 5 9 10),
    (0x620, .fork 7 11 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_114283b41e00b_8006e047849a1004 : Winning 15 0x114283b41e00b 0x8006e047849a1004 :=
  nodePacked 18 4 false
    [(0x7ff80b90402009d0, .fork 5 9 10),
    (0x620, .fork 7 11 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_114283b45e009_8006e047849a1004 : Winning 15 0x114283b45e009 0x8006e047849a1004 :=
  nodePacked 1 4 false
    [(0x7ff80b90402009d0, .fork 5 9 10),
    (0x620, .fork 7 11 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_3084151a2078d_880084208e4d2862 : Winning 15 0x3084151a2078d 0x880084208e4d2862 :=
  nodePacked 15 4 false
    [(0x76f0719a20105010, .fork 51 34 50),
    (0xc000400000000, .fork 55 4 39),
    (0x20000000000, .force 56 40 (.fork 51 34 50))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3084151a2878d_890084208e4d2862,
     True.intro⟩

public theorem win_30a415122078d_b0084200e4d2862 : Winning 15 0x30a415122078d 0xb0084200e4d2862 :=
  nodePacked 58 4 false
    [(0x70dc719e2010d010, .fork 63 23 53),
    (0x8020000000800000, .force 31 29 (.fork 51 34 50))]
    [31] (by decide +kernel)
    ⟨moveForcesPacked 23 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_22a2404c9a838d_78000ca0b3612822),
     True.intro⟩

public theorem win_30a415122078d_d0084200e4d2862 : Winning 15 0x30a415122078d 0xd0084200e4d2862 :=
  nodePacked 57 4 false
    [(0x1000801010, .force 31 29 (.fork 51 34 50)),
    (0xf0fc718e2010c000, .fork 12 4 36)]
    [31] (by decide +kernel)
    ⟨moveForcesPacked 23 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_22a2404d8a838d_78000ca0b2712822),
     True.intro⟩

public theorem win_372d11428c009_b0048928e2073000 : Winning 15 0x372d11428c009 0xb0048928e2073000 :=
  nodePacked 62 1 false
    [(0x666, .force 34 42 (.fork 11 7 56)),
    (0xff8040609d00990, .force 2 1 (.fork 10 5 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_38a405122078d_b0004210e4d2862 : Winning 15 0x38a405122078d 0xb0004210e4d2862 :=
  nodePacked 58 4 false
    [(0x70747116a010d010, .force 23 63 (.fork 39 35 55)),
    (0x8088008800800000, .force 31 29 (.fork 12 4 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_38a405122078d_d0004210e4d2862 : Winning 15 0x38a405122078d 0xd0004210e4d2862 :=
  nodePacked 57 4 false
    [(0x8088000000801010, .force 31 29 (.fork 35 39 44)),
    (0x7074719ea010c000, .force 23 63 (.fork 4 12 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_3a1440c28078d_b000e2b12402862 : Winning 15 0x3a1440c28078d 0xb000e2b12402862 :=
  nodePacked 58 4 false
    [(0xf0f85090e1939010, .fork 50 14 18),
    (0x4000, .fork 50 18 51),
    (0x40000, .fork 50 14 51),
    (0x4000000000000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_3a1440c28078d_d000e2b12402862 : Winning 15 0x3a1440c28078d 0xd000e2b12402862 :=
  nodePacked 57 4 false
    [(0xf0f85090e1939010, .fork 50 14 18),
    (0x4000, .fork 50 18 51),
    (0x40000, .fork 50 14 51),
    (0x4000000000000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_3a1441c20078d_b000e2b02482862 : Winning 15 0x3a1441c20078d 0xb000e2b02482862 :=
  nodePacked 58 4 false
    [(0xf0f85090e1939010, .fork 50 14 18),
    (0x4000, .fork 50 18 51),
    (0x40000, .fork 50 14 51),
    (0x4000000000000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_3a1441c20078d_d000e2b02482862 : Winning 15 0x3a1441c20078d 0xd000e2b02482862 :=
  nodePacked 57 4 false
    [(0xf0f85090e1939010, .fork 50 14 18),
    (0x4000, .fork 50 18 51),
    (0x40000, .fork 50 14 51),
    (0x4000000000000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_3a1481c20078d_b000e2702482862 : Winning 15 0x3a1481c20078d 0xb000e2702482862 :=
  nodePacked 58 4 false
    [(0xf0f05090e1979010, .fork 50 14 51),
    (0xc000000004000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_3a1481c20078d_d000e2702482862 : Winning 15 0x3a1481c20078d 0xd000e2702482862 :=
  nodePacked 57 4 false
    [(0x80000000001010, .fork 50 14 51),
    (0xf07c5090e197c000, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_7215b8a621008_8088dea421048006 : Winning 15 0x7215b8a621008 0x8088dea421048006 :=
  nodePacked 59 0 false
    [(0x7770000054016ff1, .fork 23 19 20),
    (0x180000, .fork 6 9 54)]
    [23] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1e16322c8b8001_11012184d3741006,
     True.intro⟩

public theorem win_1810500a61ed41_1b41038015101226 : Winning 15 0x1810500a61ed41 0x1b41038015101226 :=
  nodePacked 58 3 false
    [(0xe0a4e00fe08e0018, .fork 37 7 49),
    (0x2082000000080, .force 42 63 (.fork 34 17 46))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1e16322c0b8101_11012184d3741006,
     True.intro⟩

public theorem win_1818500a60ed41_1b41078015001226 : Winning 15 0x1818500a60ed41 0x1b41078015001226 :=
  nodePacked 58 3 false
    [(0xe0a6e02fe00f0088, .fork 20 4 23),
    (0x800010, .fork 17 29 34)]
    [20] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1e16322c8b8001_11012184d3741006,
     True.intro⟩

public theorem win_184313562024c1_1103b42081009b0a : Winning 15 0x184313562024c1 0x1103b42081009b0a :=
  nodePacked 63 2 false
    [(0x4000000000004004, .fork 17 29 34),
    (0x2ee408cc28df0030, .fork 14 2 62)]
    [] (by decide +kernel)
    True.intro

public theorem win_19128486102179_1280007048ead082 : Winning 15 0x19128486102179 0x1280007048ead082 :=
  nodePacked 45 2 false
    [(0xac64080820040604, .force 16 32 (.force 24 28 (.fork 56 11 40))),
    (0x10800, .force 18 33 (.force 49 50 (.force 42 59 (.force 43 40 (.fork 47 35 46))))),
    (0x10311000000, .force 49 50 (.force 11 56 (.force 10 9 (.fork 42 58 59)))),
    (0x840000000000, .force 56 11 (.force 24 40 (.fork 16 28 32))),
    (0x2000000000000, .force 33 18 (.force 16 32 (.force 24 28 (.fork 56 11 40)))),
    (0x100000000000000, .force 42 59 (.force 58 10 (.force 43 40 (.fork 47 35 46)))),
    (0x4000000000000000, .force 46 47 (.force 11 56 (.force 10 9 (.fork 42 58 59))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19328486102179_1280407048ead082,
     True.intro⟩

public theorem win_19128486102179_1280207008ead082 : Winning 15 0x19128486102179 0x1280207008ead082 :=
  nodePacked 30 2 false
    [(0xed64490800040e04, .force 16 32 (.fork 28 24 29)),
    (0x131010000, .force 18 33 (.force 49 50 (.force 11 56 (.force 10 9 (.fork 42 58 59))))),
    (0x840200000000, .force 49 50 (.force 28 29 (.fork 16 24 32))),
    (0x2000000000000, .force 33 18 (.force 16 32 (.fork 28 24 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_19328486102079_1080407048ead082 : Winning 15 0x19328486102079 0x1080407048ead082 :=
  nodePacked 62 2 false
    [(0xd408d0b11000d04, .force 49 50 (.force 57 9 (.fork 61 29 53))),
    (0x200000000000200, .force 16 32 (.force 50 49 (.force 33 18 (.force 24 28 (.force 56 11 (.force 8 40 (.force 58 54 (.fork 42 10 59)))))))),
    (0x10000, .force 18 33 (.force 49 50 (.force 57 9 (.fork 61 29 53)))),
    (0x40000, .force 16 32 (.force 49 50 (.force 57 9 (.fork 61 29 53)))),
    (0x2026000000000000, .force 33 18 (.force 16 32 (.force 24 28 (.force 57 9 (.force 56 11 (.force 8 40 (.fork 59 42 58))))))),
    (0x8000000000000000, .force 29 61 (.force 11 56 (.force 9 57 (.force 10 8 (.force 58 42 (.fork 50 49 54))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_10093814866042b2_482e90015b44d,
     True.intro⟩

public theorem win_1e16322c0a8101_11012184d3541006 : Winning 15 0x1e16322c0a8101 0x11012184d3541006 :=
  nodePacked 16 3 false
    [(0xeee0c80100002ef8, .fork 38 14 35),
    (0x4800804000, .force 21 63 (.fork 5 10 53))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1e16322c0b8101_11012184d3741006,
     True.intro⟩

public theorem win_1e16322c0b8001_11012084d3741006 : Winning 15 0x1e16322c0b8001 0x11012084d3741006 :=
  nodePacked 23 3 false
    [(0xeee0c04800006ff8, .fork 40 32 43),
    (0x80100000000, .fork 10 5 58)]
    [40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1e16322c8b8001_11012184d3741006,
     True.intro⟩

public theorem win_1e16322c0b8001_11012184d3541006 : Winning 15 0x1e16322c0b8001 0x11012184d3541006 :=
  nodePacked 8 3 false
    [(0xeee0c80100002ef8, .fork 38 14 35),
    (0x4800804000, .force 21 63 (.fork 5 10 53))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1e16322c0b8101_11012184d3741006,
     True.intro⟩

public theorem win_1e289c14648101_1101976249021006 : Winning 15 0x1e289c14648101 0x1101976249021006 :=
  nodePacked 32 3 false
    [(0xeee04000a2096ee8, .fork 20 4 23),
    (0x900010, .fork 19 3 25)]
    [] (by decide +kernel)
    True.intro

public theorem win_22024135949183_1005308a6b2234 : Winning 15 0x22024135949183 0x1005308a6b2234 :=
  nodePacked 62 3 false
    [(0xafcde88640004c48, .fork 44 35 60),
    (0x1000100800000000, .fork 11 3 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_22024135949185_401005308a6b2032 : Winning 15 0x22024135949185 0x401005308a6b2032 :=
  nodePacked 9 3 false
    [(0x8, .fork 11 10 56),
    (0xbfcdf88e40004040, .fork 11 3 10),
    (0x400, .fork 11 3 56),
    (0x800, .fork 44 35 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_22024135949381_1005308a6b2036 : Winning 15 0x22024135949381 0x1005308a6b2036 :=
  nodePacked 62 3 false
    [(0x8, .fork 11 10 56),
    (0xbfcdf88e40004040, .fork 11 3 10),
    (0x400, .fork 11 3 56),
    (0x800, .fork 44 35 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_22024135949381_401005308a6b2032 : Winning 15 0x22024135949381 0x401005308a6b2032 :=
  nodePacked 2 3 false
    [(0x8, .fork 11 10 56),
    (0xbfcdf88e40004040, .fork 11 3 10),
    (0x400, .fork 11 3 56),
    (0x800, .fork 44 35 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2202413d149183_10053082eb2234 : Winning 15 0x2202413d149183 0x10053082eb2234 :=
  nodePacked 62 3 false
    [(0x100000000000808, .fork 44 35 60),
    (0xbecdf88e40004440, .fork 11 3 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_2202413d149185_4010053082eb2032 : Winning 15 0x2202413d149185 0x4010053082eb2032 :=
  nodePacked 9 3 false
    [(0x8, .fork 11 10 56),
    (0xbfcdf88e40004040, .fork 11 3 10),
    (0x400, .fork 11 3 56),
    (0x800, .fork 44 35 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2202413d149381_10053082eb2036 : Winning 15 0x2202413d149381 0x10053082eb2036 :=
  nodePacked 62 3 false
    [(0x8, .fork 11 10 56),
    (0xbfcdf88e40004040, .fork 11 3 10),
    (0x400, .fork 11 3 56),
    (0x800, .fork 44 35 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2202413d149381_4010053082eb2032 : Winning 15 0x2202413d149381 0x4010053082eb2032 :=
  nodePacked 2 3 false
    [(0x8, .fork 11 10 56),
    (0xbfcdf88e40004040, .fork 11 3 10),
    (0x400, .fork 11 3 56),
    (0x800, .fork 44 35 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2282404c9a818d_48000ca0b3612822 : Winning 15 0x2282404c9a818d 0x48000ca0b3612822 :=
  nodePacked 9 4 false
    [(0x87dd501f00045450, .fork 60 40 45),
    (0x1000210000000000, .force 61 57 (.fork 12 4 6))]
    [61] (by decide +kernel)
    ⟨moveForcesPacked 45 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a2404c9a838d_78000ca0b3612822),
     True.intro⟩

public theorem win_2282404c9a8389_8000ca0b3612826 : Winning 15 0x2282404c9a8389 0x8000ca0b3612826 :=
  nodePacked 62 4 false
    [(0xa7dd011f00040450, .force 45 60 (.fork 46 14 44)),
    (0x1000700000005000, .force 61 57 (.fork 51 34 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_2282404c9a8389_48000ca0b3612822 : Winning 15 0x2282404c9a8389 0x48000ca0b3612822 :=
  nodePacked 2 4 false
    [(0x87dd501f00045450, .fork 60 40 45),
    (0x1000210000000000, .force 61 57 (.fork 12 4 6))]
    [61] (by decide +kernel)
    ⟨moveForcesPacked 45 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a2404c9a838d_78000ca0b3612822),
     True.intro⟩

public theorem win_2282404d8a818d_48000ca0b2712822 : Winning 15 0x2282404d8a818d 0x48000ca0b2712822 :=
  nodePacked 9 4 false
    [(0x97d5511300045450, .fork 51 34 35),
    (0x8200c00000000, .force 61 57 (.fork 12 4 6))]
    [61] (by decide +kernel)
    ⟨moveForcesPacked 45 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a2404d8a838d_78000ca0b2712822),
     True.intro⟩

public theorem win_2282404d8a8389_8000ca0b2712826 : Winning 15 0x2282404d8a8389 0x8000ca0b2712826 :=
  nodePacked 62 4 false
    [(0xa7d5411700044450, .force 45 60 (.fork 35 44 51)),
    (0x1008300800001000, .force 61 57 (.fork 14 46 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_2282404d8a8389_48000ca0b2712822 : Winning 15 0x2282404d8a8389 0x48000ca0b2712822 :=
  nodePacked 2 4 false
    [(0x97d5511300045450, .fork 51 34 35),
    (0x8200c00000000, .force 61 57 (.fork 12 4 6))]
    [61] (by decide +kernel)
    ⟨moveForcesPacked 45 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a2404d8a838d_78000ca0b2712822),
     True.intro⟩

public theorem win_2514a0c210087b_d0024804e74684 : Winning 15 0x2514a0c210087b 0xd0024804e74684 :=
  nodePacked 19 8 false
    [(0xff00e91739009100, .fork 49 13 51),
    (0xa000000002000, .fork 8 12 59)]
    [] (by decide +kernel)
    True.intro

public theorem win_2514a0c210087b_d0024804ed4684 : Winning 15 0x2514a0c210087b 0xd0024804ed4684 :=
  nodePacked 17 8 false
    [(0xff08e91539009100, .fork 49 13 33),
    (0x2000, .fork 49 33 51),
    (0x200000000, .fork 49 13 51),
    (0x2000000000000, .fork 8 12 59)]
    [] (by decide +kernel)
    True.intro

public theorem win_25341082c0087b_d002eb04214684 : Winning 15 0x25341082c0087b 0xd002eb04214684 :=
  nodePacked 34 8 false
    [(0x7702c1007116b100, .force 43 63 (.fork 27 19 59)),
    (0x8808080008080000, .force 47 46 (.fork 12 8 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_298250143181b8_11d01d2189001841 : Winning 15 0x298250143181b8 0x11d01d2189001841 :=
  nodePacked 59 1 false
    [(0xe606608062c06606, .force 19 35 (.fork 18 17 33)),
    (0xe000e0000, .force 23 22 (.fork 50 14 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a8250348001ed_d00421027b2612 : Winning 15 0x2a8250348001ed 0xd00421027b2612 :=
  nodePacked 18 11 false
    [(0xff01798ac9009800, .fork 50 14 34),
    (0x4000, .fork 50 34 48),
    (0x400000000, .fork 50 14 48),
    (0x4000000000000, .fork 11 15 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a8250348001ed_d00421027e2612 : Winning 15 0x2a8250348001ed 0xd00421027e2612 :=
  nodePacked 16 11 false
    [(0x100000000008800, .fork 50 14 48),
    (0xfe05798ec9005000, .fork 11 15 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_2ac280143001ed_d0047d02482612 : Winning 15 0x2ac280143001ed 0xd0047d02482612 :=
  nodePacked 33 11 false
    [(0x1101010000008800, .force 44 45 (.fork 16 24 31)),
    (0xee043800e9875000, .force 40 60 (.fork 11 15 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_389aa421258210_8081411b089010e9 : Winning 15 0x389aa421258210 0x8081411b089010e9 :=
  nodePacked 60 1 false
    [(0x2, .force 2 50 (.fork 17 19 25)),
    (0x4f46244054406d04, .force 1 61 (.fork 17 19 25)),
    (0x20000000020a0000, .force 31 26 (.fork 30 28 45)),
    (0x80000000, .force 19 17 (.fork 57 25 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_59c68044a02419_84200068b048d0e4 : Winning 15 0x59c68044a02419 0x84200068b048d0e4 :=
  nodePacked 25 1 false
    [(0x6886391709170b02, .fork 60 56 57),
    (0x1300000000000000, .force 44 45 (.force 32 16 (.fork 36 20 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_59c68044a02419_84200068b240d0e4 : Winning 15 0x59c68044a02419 0x84200068b240d0e4 :=
  nodePacked 19 1 false
    [(0x6886391709170b02, .fork 60 56 57),
    (0x1300000000000000, .force 44 45 (.force 16 32 (.fork 17 18 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9015218386500b_104825e14790014 : Winning 15 0x9015218386500b 0x104825e14790014 :=
  nodePacked 11 5 false
    [(0xfe6b600068002520, .force 6 9 (.fork 7 15 39)),
    (0x40, .force 54 53 (.fork 7 15 39)),
    (0x8000008280, .force 43 63 (.fork 59 8 27)),
    (0x80000000000, .force 39 7 (.fork 13 15 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_129816018424709_18000e8c4700b844 : Winning 15 0x129816018424709 0x18000e8c4700b844 :=
  nodePacked 45 1 false
    [(0xe6d20002209800b2, .force 32 16 (.fork 44 36 46)),
    (0x501100010000, .force 33 18 (.force 50 49 (.force 52 7 (.force 55 54 (.fork 21 4 5))))),
    (0x80240000, .force 50 49 (.force 44 46 (.fork 32 16 36))),
    (0x4000000000000, .force 18 33 (.force 32 16 (.fork 44 36 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_129816018424709_18002e8c0700b844 : Winning 15 0x129816018424709 0x18002e8c0700b844 :=
  nodePacked 30 1 false
    [(0x290101080bd00b2, .force 50 49 (.force 58 63 (.fork 62 46 54))),
    (0x100000000, .force 33 18 (.force 50 49 (.force 58 63 (.fork 62 46 54)))),
    (0xc442400200000000, .force 32 16 (.force 21 5 (.force 23 20 (.fork 31 19 29)))),
    (0x4000000000000, .force 18 33 (.force 32 16 (.force 21 5 (.force 23 20 (.fork 31 19 29))))),
    (0x2000000000000000, .force 29 31 (.force 52 7 (.force 55 54 (.fork 21 4 5))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_129816058424709_18002e8c2700b844,
     True.intro⟩

public theorem win_14914a082c810d1_88b08b4819008128 : Winning 15 0x14914a082c810d1 0x88b08b4819008128 :=
  nodePacked 11 1 false
    [(0x7606601064306606, .force 16 32 (.fork 17 18 34)),
    (0x700070000, .force 20 21 (.fork 49 13 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_102806a482851c42_a003884b002081b9 : Winning 15 0x102806a482851c42 0xa003884b002081b9 :=
  nodePacked 55 2 false
    [(0x4000000004004, .fork 57 9 54),
    (0x4f5071107d5a2200, .fork 2 14 50)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
