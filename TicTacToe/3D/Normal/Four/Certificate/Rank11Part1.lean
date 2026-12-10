module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1544219044_4010c46080404200 : Winning 22 0x1544219044 0x4010c46080404200 :=
  nodePacked 7 0 false
    [(0xafef08882b9e2d3b, .force 60 45 (.fork 44 28 40)),
    (0x1000200210000000, .force 44 40 (.fork 48 0 24)),
    (0x130000000000, .force 45 60 (.force 3 11 (.fork 48 0 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1586640108_90008411b1001 : Winning 22 0x1586640108 0x90008411b1001 :=
  nodePacked 28 1 false
    [(0x3770e8a22880eef2, .force 40 44 (.force 42 59 (.fork 2 50 62))),
    (0xc080004000000004, .force 40 44 (.force 41 60 (.fork 42 43 59))),
    (0x10000000000, .force 60 41 (.force 42 59 (.fork 2 50 62))),
    (0x802160000000000, .force 50 2 (.force 38 14 (.force 55 4 (.force 37 39 (.force 53 5 (.fork 52 7 54))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1596640108_d0008411b1001,
     True.intro⟩

public theorem win_1586640108_d0008410b1001 : Winning 22 0x1586640108 0xd0008410b1001 :=
  nodePacked 49 1 false
    [(0xffe0ffc23800ce66, .force 20 23 (.force 52 4 (.fork 37 7 13))),
    (0x10002000802090, .force 42 59 (.force 40 44 (.fork 41 43 60)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001586640108_d0008411b1001,
     True.intro⟩

public theorem win_1596640100_90008411b1001 : Winning 22 0x1596640100 0x90008411b1001 :=
  nodePacked 3 1 false
    [(0x3770e8a22880eef2, .force 40 44 (.force 42 59 (.fork 2 50 62))),
    (0xc080004000000004, .force 40 44 (.force 41 60 (.fork 42 43 59))),
    (0x10000000000, .force 60 41 (.force 42 59 (.fork 2 50 62))),
    (0x802160000000000, .force 50 2 (.force 38 14 (.force 55 4 (.force 37 39 (.force 53 5 (.fork 52 7 54))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1596640108_d0008411b1001,
     True.intro⟩

public theorem win_1596640100_90100411b1001 : Winning 22 0x1596640100 0x90100411b1001 :=
  nodePacked 60 1 false
    [(0x800000006, .force 3 41 (.force 42 59 (.force 37 47 (.fork 38 39 46)))),
    (0x2770fae02880eef8, .force 35 33 (.force 42 59 (.fork 2 50 62))),
    (0x4002000200000000, .force 50 2 (.force 42 59 (.fork 38 14 46))),
    (0x8880040000000000, .force 35 33 (.force 41 3 (.force 9 57 (.fork 11 10 56))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1080c1e610002_88080002818e0009,
     True.intro⟩

public theorem win_1596640100_d0000411b1001 : Winning 22 0x1596640100 0xd0000411b1001 :=
  nodePacked 49 1 false
    [(0x67707ac22880cef6, .force 42 59 (.fork 37 13 47)),
    (0x8880840000000008, .force 35 33 (.force 37 13 (.force 38 39 (.fork 44 40 41)))),
    (0x1000002000002000, .force 40 44 (.force 42 59 (.force 41 43 (.force 57 9 (.fork 61 1 53)))))]
    [35, 40] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_2001586780100_9100011871011,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_2001586780100_9000211871011,
     True.intro⟩

public theorem win_20024818d3_12024010200728 : Winning 22 0x20024818d3 0x12024010200728 :=
  nodePacked 26 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x8000, .force 18 30 (.force 16 17 (.force 24 27 (.fork 48 32 36)))),
    (0x1009000000, .force 48 15 (.force 16 32 (.fork 18 17 30))),
    (0x1000000000000, .force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.force 17 34 (.fork 18 16 30))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064818d3_12024810200728,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064818d3_12124010200728,
     True.intro⟩

public theorem win_20064014d3_10024800202b28 : Winning 22 0x20064014d3 0x10024800202b28 :=
  nodePacked 44 2 false
    [(0x4408040000004004, .force 19 28 (.force 48 15 (.fork 24 27 36))),
    (0xbbe7e997f9978000, .force 2 14 (.fork 42 58 62))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_280640261b_21240102050e4,
     True.intro⟩

public theorem win_20064014d3_10124000202b28 : Winning 22 0x20064014d3 0x10124000202b28 :=
  nodePacked 35 2 false
    [(0xffeeed87f09f4004, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 2 14 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064018d3_10024800202728 : Winning 22 0x20064018d3 0x10024800202728 :=
  nodePacked 44 2 false
    [(0xefe7ed97e997c004, .fork 28 19 60),
    (0x1000000010000000, .force 24 27 (.fork 48 15 36)),
    (0x8000000000000, .force 19 28 (.force 24 27 (.fork 48 15 36)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_280640621b_21240102014e4,
     True.intro⟩

public theorem win_20064018d3_10124000202728 : Winning 22 0x20064018d3 0x10124000202728 :=
  nodePacked 35 2 false
    [(0xffeeed87f09f4004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 33 49 (.fork 34 32 51))))),
    (0x1009000000, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064810d3_12024010200728 : Winning 22 0x20064810d3 0x12024010200728 :=
  nodePacked 11 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x8000, .force 18 30 (.force 16 17 (.force 24 27 (.fork 48 32 36)))),
    (0x1009000000, .force 48 15 (.force 16 32 (.fork 18 17 30))),
    (0x1000000000000, .force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.force 17 34 (.fork 18 16 30))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064818d3_12024810200728,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064818d3_12124010200728,
     True.intro⟩

public theorem win_20064810d3_12024010200b28 : Winning 22 0x20064810d3 0x12024010200b28 :=
  nodePacked 10 2 false
    [(0xffeced87e0976004, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 2 14 (.fork 42 58 62))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064814d3_12024810200b28,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064814d3_12124010200b28,
     True.intro⟩

public theorem win_20064810d3_12024810200328 : Winning 22 0x20064810d3 0x12024810200328 :=
  nodePacked 44 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x9008000, .force 18 30 (.force 16 17 (.force 32 48 (.force 42 47 (.force 2 62 (.fork 10 14 58)))))),
    (0x1001000000000, .force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.force 17 34 (.fork 18 16 30))))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281640221b_12124000281464,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281640221b_12124000285064,
     True.intro⟩

public theorem win_20064810d3_12124010200328 : Winning 22 0x20064810d3 0x12124010200328 :=
  nodePacked 35 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 27 24 (.force 23 31 (.force 39 55 (.force 47 43 (.force 42 32 (.force 2 62 (.fork 10 14 58))))))),
    (0x1009000000, .force 18 30 (.force 16 17 (.fork 48 15 32)))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064810d3_12124010200728,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064810d3_12124010200b28,
     True.intro⟩

public theorem win_202a150419_40d4e80060 : Winning 22 0x202a150419 0x40d4e80060 :=
  nodePacked 54 1 false
    [(0xffbaff9c0102bb86, .fork 48 32 33),
    (0x1000300000000, .force 8 12 (.force 11 9 (.fork 59 42 43)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10008806251a2_8000008098e4d,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10008806251a2_8008000098e4d,
     True.intro⟩

public theorem win_202a150419_400000d4e80060 : Winning 22 0x202a150419 0x400000d4e80060 :=
  nodePacked 38 1 false
    [(0xffafff0f0102fb86, .fork 36 39 52),
    (0x10009000000000, .fork 12 8 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_2049431403_200b6a80220 : Winning 22 0x2049431403 0x200b6a80220 :=
  nodePacked 57 2 false
    [(0xfcfefdce0014e1dc, .fork 48 32 36),
    (0x1001100000000, .force 51 34 (.force 60 54 (.fork 15 39 45)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_10008806258a2_800000809874d,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_10008806258a2_800800009874d,
     True.intro⟩

public theorem win_2049431403_2000000b6a80220 : Winning 22 0x2049431403 0x2000000b6a80220 :=
  nodePacked 41 2 false
    [(0x100000000000000c, .fork 48 32 36),
    (0xedfffddf0014e9d0, .fork 3 2 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2082ed0081_1000003c128038 : Winning 22 0x2082ed0081 0x1000003c128038 :=
  nodePacked 36 1 false
    [(0xff6fff0f41007f46, .fork 39 38 55),
    (0x80004000000000, .force 42 63 (.fork 32 47 48))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b3612001_22000449a9022,
     True.intro⟩

public theorem win_2082ed0081_1000103c128028 : Winning 22 0x2082ed0081 0x1000103c128028 :=
  nodePacked 4 1 false
    [(0xff67ff0f41007f46, .fork 55 38 39),
    (0x80004000000000, .force 42 63 (.fork 8 12 59)),
    (0x8000000000000, .force 39 55 (.force 32 48 (.fork 42 47 63)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082ed0091_1000903c128028,
     True.intro⟩

public theorem win_2082ed0081_1000803c128028 : Winning 22 0x2082ed0081 0x1000803c128028 :=
  nodePacked 51 1 false
    [(0xffe0ff4e41005f46, .force 48 32 (.fork 49 13 50)),
    (0x7000100002000, .force 42 63 (.force 8 59 (.fork 12 4 38)))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_10004042e104d_c004300414232,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_10004042e104d_c004300416212,
     True.intro⟩

public theorem win_2204609341_801070002042418 : Winning 22 0x2204609341 0x801070002042418 :=
  nodePacked 43 1 false
    [(0xf70ef09df99b4806, .force 53 5 (.force 52 7 (.fork 54 38 55))),
    (0xa00000000000a0, .force 38 54 (.force 39 36 (.force 47 35 (.fork 31 16 63)))),
    (0x4000000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 47 63 (.force 35 39 (.force 34 32 (.force 51 17 (.force 53 5 (.force 52 7 (.force 54 55 (.force 60 57 (.force 30 45 (.fork 28 29 44))))))))))))),
    (0x10000000000000, .force 31 16 (.force 38 54 (.force 47 63 (.fork 39 35 36)))),
    (0x40000000000000, .force 23 20 (.force 31 16 (.force 47 63 (.force 39 35 (.fork 27 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2204609341_8010e0002042418 : Winning 22 0x2204609341 0x8010e0002042418 :=
  nodePacked 40 1 false
    [(0x67fef0ddf10b40a6, .fork 20 23 60),
    (0x1000000000100000, .force 52 7 (.force 53 5 (.fork 54 38 55))),
    (0x8000000000000000, .force 23 20 (.force 52 7 (.force 53 5 (.fork 54 38 55))))]
    [11, 23, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_340620824d_4001444001405482,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_340620824d_4001444021401482,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_340620824d_4001444041401482,
     True.intro⟩

public theorem win_2386620804_10200200d802b : Winning 22 0x2386620804 0x10200200d802b :=
  nodePacked 10 4 false
    [(0xfbfe79d0599051d0, .force 35 34 (.fork 42 47 58)),
    (0x400000200, .force 13 49 (.fork 42 47 58)),
    (0x40000002000, .force 9 8 (.force 7 52 (.force 14 6 (.force 23 20 (.force 24 27 (.force 38 50 (.fork 39 36 55))))))),
    (0x800000000000, .force 35 34 (.fork 42 58 62)),
    (0x400000000000000, .force 35 34 (.fork 42 47 62))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620c04_10208200d802b,
     True.intro⟩

public theorem win_2386620804_10208200d800b : Winning 22 0x2386620804 0x10208200d800b :=
  nodePacked 51 4 false
    [(0xbff66994599073d0, .fork 42 47 62),
    (0x400, .force 5 53 (.fork 42 47 62)),
    (0x4000940000000000, .force 38 12 (.force 14 50 (.fork 6 10 54)))]
    [5, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640102_80401400b104d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640102_80421400b100d,
     True.intro⟩

public theorem win_2386620804_1010000200d802b : Winning 22 0x2386620804 0x1010000200d802b :=
  nodePacked 10 4 false
    [(0xeaee7bd0599051d0, .force 35 34 (.fork 42 47 58)),
    (0x200, .force 13 49 (.fork 42 47 58)),
    (0x40400002000, .force 9 8 (.fork 41 45 57)),
    (0x800000000000, .force 35 34 (.fork 42 58 62)),
    (0x400000000000000, .force 35 34 (.fork 42 47 62)),
    (0x1000000000000000, .force 52 7 (.fork 42 47 58))]
    [35, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620c04_1010008200d802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620c04_1110000200d802b,
     True.intro⟩

public theorem win_2386620804_1010008200d800b : Winning 22 0x2386620804 0x1010008200d800b :=
  nodePacked 51 4 false
    [(0xaee67bd4599073d0, .fork 42 47 62),
    (0x400, .force 5 53 (.fork 42 47 62)),
    (0x5000840000000000, .force 52 7 (.force 20 23 (.force 4 36 (.fork 38 12 55))))]
    [5, 52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640102_8080001400b104d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640102_8880001400b100d,
     True.intro⟩

public theorem win_2386620804_1110000200d800b : Winning 22 0x2386620804 0x1110000200d800b :=
  nodePacked 60 4 false
    [(0xaee67bd4599073d0, .fork 42 47 62),
    (0x4000000000000400, .force 5 53 (.force 27 24 (.force 59 43 (.fork 42 8 47)))),
    (0x8040000000000, .force 35 34 (.force 41 45 (.force 38 44 (.force 6 54 (.fork 14 10 50))))),
    (0x800000000000, .force 5 53 (.force 27 24 (.force 59 43 (.fork 42 8 62))))]
    [5, 35] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100c816e02800_e0000881890c8,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100c816e02800_e800088189088,
     True.intro⟩

public theorem win_2386620c00_10200200d802b : Winning 22 0x2386620c00 0x10200200d802b :=
  nodePacked 2 4 false
    [(0xfbfe79d0599051d0, .force 35 34 (.fork 42 47 58)),
    (0x400000200, .force 13 49 (.fork 42 47 58)),
    (0x40000002000, .force 9 8 (.force 7 52 (.force 14 6 (.force 23 20 (.force 24 27 (.force 38 50 (.fork 39 36 55))))))),
    (0x800000000000, .force 35 34 (.fork 42 58 62)),
    (0x400000000000000, .force 35 34 (.fork 42 47 62))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620c04_10208200d802b,
     True.intro⟩

public theorem win_2386620c00_10208200d8029 : Winning 22 0x2386620c00 0x10208200d8029 :=
  nodePacked 51 1 false
    [(0xfbf46994599073d4, .force 1 49 (.fork 42 47 58)),
    (0x402940000000000, .force 38 12 (.force 6 54 (.fork 14 2 50)))]
    [1, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640300_80401400b104d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640300_80421400b1049,
     True.intro⟩

public theorem win_2386620c00_1010000200d802b : Winning 22 0x2386620c00 0x1010000200d802b :=
  nodePacked 2 4 false
    [(0xeaee7bd0599051d0, .force 35 34 (.fork 42 47 58)),
    (0x200, .force 13 49 (.fork 42 47 58)),
    (0x40400002000, .force 9 8 (.fork 41 45 57)),
    (0x800000000000, .force 35 34 (.fork 42 58 62)),
    (0x400000000000000, .force 35 34 (.fork 42 47 62)),
    (0x1000000000000000, .force 52 7 (.fork 42 47 58))]
    [35, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620c04_1010008200d802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620c04_1110000200d802b,
     True.intro⟩

public theorem win_2386620c00_1010008200d8029 : Winning 22 0x2386620c00 0x1010008200d8029 :=
  nodePacked 51 1 false
    [(0xcee4ddd4599073d4, .force 1 49 (.fork 41 45 61)),
    (0x3002220000000000, .force 52 7 (.fork 42 47 58))]
    [1, 52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640300_8080001400b104d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1004c16640300_8880001400b1049,
     True.intro⟩

public theorem win_2386620c00_1110000200d8029 : Winning 22 0x2386620c00 0x1110000200d8029 :=
  nodePacked 60 1 false
    [(0x4, .force 1 49 (.fork 42 47 58)),
    (0xeee4ffd4599053d0, .fork 49 1 13),
    (0xa000000002000, .force 35 34 (.fork 42 47 58))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100c816e02200_e0000881890c8,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100c816e02200_e800088189048,
     True.intro⟩

public theorem win_2408699204_800020702202b : Winning 22 0x2408699204 0x800020702202b :=
  nodePacked 49 4 false
    [(0xfff4ffd970004dd0, .fork 23 20 31),
    (0x1000000900000, .force 18 50 (.force 42 62 (.force 47 32 (.force 63 31 (.fork 46 29 38))))),
    (0x80000000, .force 7 52 (.force 42 62 (.force 38 46 (.force 39 36 (.fork 23 20 55)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408699204_800020706202b,
     True.intro⟩

public theorem win_2408699204_a00000702202b : Winning 22 0x2408699204 0xa00000702202b :=
  nodePacked 33 4 false
    [(0xfff0ffd970044dd0, .fork 23 20 31),
    (0x1000080900000, .force 50 18 (.force 32 35 (.fork 42 47 62)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2608699204_e00000702202b,
     True.intro⟩

public theorem win_2433640401_84044440040b1000 : Winning 22 0x2433640401 0x84044440040b1000 :=
  nodePacked 14 1 false
    [(0x3b9abb9bc8902bde, .fork 5 15 53),
    (0x8020, .force 2 6 (.force 3 1 (.force 41 60 (.fork 33 45 48)))),
    (0x1000000000000, .force 53 5 (.force 20 23 (.force 60 40 (.force 2 6 (.fork 3 1 41)))))]
    [53, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2433644401_84244440040b1000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2433644401_84444440040b1000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2433644401_c4044440040b1000,
     True.intro⟩

public theorem win_2433640401_84204440040b1000 : Winning 22 0x2433640401 0x84204440040b1000 :=
  nodePacked 48 1 false
    [(0x7bd0bb9bc890cbfa, .force 50 2 (.fork 49 13 51)),
    (0xa000000002004, .force 7 52 (.force 15 5 (.fork 3 11 33)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_12622602209_80024e4800821002,
     True.intro⟩

public theorem win_2433644001_80044440040b1400 : Winning 22 0x2433644001 0x80044440040b1400 :=
  nodePacked 58 1 false
    [(0x202ab00000002222, .force 52 7 (.force 20 23 (.force 60 40 (.force 48 56 (.fork 3 33 41))))),
    (0x5bd00999c89089dc, .force 13 49 (.force 61 45 (.force 5 53 (.fork 1 9 41)))),
    (0x1020200000000, .force 53 5 (.force 20 23 (.force 40 60 (.force 49 13 (.force 56 8 (.fork 57 59 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2433644001_84044440040b1000 : Winning 22 0x2433644001 0x84044440040b1000 :=
  nodePacked 10 1 false
    [(0x3b9abb9bc8902bde, .fork 5 15 53),
    (0x8020, .force 2 6 (.force 3 1 (.force 41 60 (.fork 33 45 48)))),
    (0x1000000000000, .force 53 5 (.force 20 23 (.force 60 40 (.force 2 6 (.fork 3 1 41)))))]
    [53, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2433644401_84244440040b1000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2433644401_84444440040b1000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2433644401_c4044440040b1000,
     True.intro⟩

public theorem win_2442114059_84004004e61080 : Winning 22 0x2442114059 0x84004004e61080 :=
  nodePacked 39 1 false
    [(0x406, .force 48 32 (.force 52 36 (.fork 60 40 56))),
    (0xff7bff1bb908ab20, .fork 2 1 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_2446200075_4064444000404180 : Winning 22 0x2446200075 0x4064444000404180 :=
  nodePacked 58 1 false
    [(0xbb03bb9b999dbe0a, .fork 17 29 51),
    (0x8000020020000, .fork 15 10 48)]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2e0c3828080_800010147d0810,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2e0c3828080_900010147d0800,
     True.intro⟩

public theorem win_2446200075_4424444000404180 : Winning 22 0x2446200075 0x4424444000404180 :=
  nodePacked 54 1 false
    [(0x3b92bb9b999dbe0a, .fork 17 29 51),
    (0x8008000020020000, .force 48 15 (.fork 16 31 32))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2e0c2928080_800010156d1800,
     True.intro⟩

public theorem win_2604e09005_8021444080140408 : Winning 22 0x2604e09005 0x8021444080140408 :=
  nodePacked 58 1 false
    [(0x7b46bb1973006b72, .force 51 17 (.force 39 27 (.fork 7 52 55))),
    (0x98008008090080, .force 41 45 (.force 13 14 (.force 1 61 (.fork 49 17 25)))),
    (0x20000, .force 13 14 (.force 25 49 (.force 41 45 (.force 56 11 (.fork 57 9 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2608699004_a00000702202b : Winning 22 0x2608699004 0xa00000702202b :=
  nodePacked 9 4 false
    [(0xfff0ffd970044dd0, .fork 23 20 31),
    (0x1000080900000, .force 50 18 (.force 32 35 (.fork 42 47 62)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2608699204_e00000702202b,
     True.intro⟩

public theorem win_2608699004_e00000702002b : Winning 22 0x2608699004 0xe00000702002b :=
  nodePacked 48 4 false
    [(0xfff0ff9970040dd0, .fork 23 20 31),
    (0x80900000, .force 32 35 (.fork 42 47 62))]
    [9, 13, 14, 38] (by decide +kernel)
    ⟨moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100260869b004_e00000702422b),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002608699004_e00000702202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002608699004_e00000702402b,
     moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100260869d004_e00400702202b),
     True.intro⟩

public theorem win_261424010d_8070400024b0002 : Winning 22 0x261424010d 0x8070400024b0002 :=
  nodePacked 51 4 false
    [(0x1000324900000010, .force 5 53 (.force 10 15 (.force 6 14 (.fork 9 11 12)))),
    (0xe7f0c990e990eee0, .force 35 32 (.force 12 4 (.force 41 45 (.fork 44 38 60)))),
    (0x1000, .force 5 53 (.force 10 15 (.force 11 9 (.fork 41 45 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_261424010d_80d0400024b0002 : Winning 22 0x261424010d 0x80d0400024b0002 :=
  nodePacked 49 4 false
    [(0x10, .force 41 45 (.force 5 53 (.force 15 10 (.fork 11 7 56)))),
    (0x6770c990e990eee0, .force 41 45 (.force 12 4 (.force 35 32 (.fork 44 38 60)))),
    (0x1000324900000000, .force 12 4 (.force 5 53 (.force 10 15 (.fork 9 6 11))))]
    [12, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1015113200085_5010142000511018,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1015113200085_7010142000511010,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1015113200085_d010142000511010,
     True.intro⟩

public theorem win_261430010d_8020400824a2022 : Winning 22 0x261430010d 0x8020400824a2022 :=
  nodePacked 9 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.fork 12 4 6))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430030d_802040082ca2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430030d_80204008a4a2022,
     True.intro⟩

public theorem win_261430010d_802040082ca2002 : Winning 22 0x261430010d 0x802040082ca2002 :=
  nodePacked 27 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30010d_802040082ca2022,
     True.intro⟩

public theorem win_261430010d_80204008a4a2002 : Winning 22 0x261430010d 0x80204008a4a2002 :=
  nodePacked 23 4 false
    [(0xf7f8f3d96101d4d0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x4000000000800, .force 43 63 (.fork 48 15 18)),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [5, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0010d_80204008a4a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0010d_8020c008a4a2002,
     True.intro⟩

public theorem win_261430020d_20400824a2122 : Winning 22 0x261430020d 0x20400824a2122 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 12 6 (.fork 60 40 44)))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20602182084c8_2800282002482b00,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20602182084c8_2800082022482b00,
     True.intro⟩

public theorem win_261430020d_2040082ca2022 : Winning 22 0x261430020d 0x2040082ca2022 :=
  nodePacked 27 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.fork 12 6 44)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30020d_2040082ca2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30020d_802040082ca2022,
     True.intro⟩

public theorem win_261430020d_204008a4a2022 : Winning 22 0x261430020d 0x204008a4a2022 :=
  nodePacked 23 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.fork 12 6 44)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0020d_204008a4a2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0020d_80204008a4a2022,
     True.intro⟩

public theorem win_261430020d_8020400824a2022 : Winning 22 0x261430020d 0x8020400824a2022 :=
  nodePacked 8 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.fork 12 4 6))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430030d_802040082ca2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261430030d_80204008a4a2022,
     True.intro⟩

public theorem win_2614b0000d_204008a4a2022 : Winning 22 0x2614b0000d 0x204008a4a2022 :=
  nodePacked 9 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.fork 12 6 44)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0020d_204008a4a2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0020d_80204008a4a2022,
     True.intro⟩

public theorem win_2614b0000d_204008a4a2102 : Winning 22 0x2614b0000d 0x204008a4a2102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x1000000000200, .force 5 53 (.force 41 45 (.force 11 56 (.fork 15 7 10)))),
    (0x40000, .force 16 24 (.fork 48 15 32)),
    (0x4000000000000, .force 16 24 (.fork 48 15 18))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20c8054248088_80000200a4b2d00,
     True.intro⟩

public theorem win_2614b0000d_80204008a4a2002 : Winning 22 0x2614b0000d 0x80204008a4a2002 :=
  nodePacked 8 4 false
    [(0xf7f8f3d96101d4d0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x4000000000800, .force 43 63 (.fork 48 15 18)),
    (0x1000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [5, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0010d_80204008a4a2022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2614b0010d_8020c008a4a2002,
     True.intro⟩

public theorem win_261c30000d_2040082ca2022 : Winning 22 0x261c30000d 0x2040082ca2022 :=
  nodePacked 9 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x5000000040000, .force 16 24 (.force 60 40 (.fork 12 6 44)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30020d_2040082ca2122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30020d_802040082ca2022,
     True.intro⟩

public theorem win_261c30000d_2040082ca2102 : Winning 22 0x261c30000d 0x2040082ca2102 :=
  nodePacked 59 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 11 43 (.fork 41 45 56)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20602302084c8_2800282002482b00,
     True.intro⟩

public theorem win_261c30000d_802040082ca2002 : Winning 22 0x261c30000d 0x802040082ca2002 :=
  nodePacked 8 4 false
    [(0xf7f8fbd96101dcd0, .fork 18 48 50),
    (0x200, .force 5 53 (.fork 18 48 50)),
    (0x5000000040000, .force 16 24 (.force 12 4 (.fork 60 40 44)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261c30010d_802040082ca2022,
     True.intro⟩

public theorem win_28024018d3_10124000202728 : Winning 22 0x28024018d3 0x10124000202728 :=
  nodePacked 48 2 false
    [(0xffeeed87f09f4004, .force 26 15 (.fork 24 27 36)),
    (0xc008000, .force 16 32 (.force 28 19 (.fork 24 20 36))),
    (0x1001000000, .force 19 28 (.force 26 15 (.force 18 30 (.fork 16 17 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280240431b_1240102014e4 : Winning 22 0x280240431b 0x1240102014e4 :=
  nodePacked 60 11 false
    [(0xeff5ed91ed958800, .force 49 13 (.force 17 33 (.fork 51 19 34))),
    (0xa0006000a2000, .force 40 20 (.force 24 56 (.force 26 27 (.force 15 48 (.fork 30 18 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28024810d3_12124010200328 : Winning 22 0x28024810d3 0x12124010200328 :=
  nodePacked 26 2 false
    [(0xffeced87e0976004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 27 24 (.force 23 31 (.force 39 55 (.force 47 43 (.force 42 32 (.force 2 62 (.fork 10 14 58))))))),
    (0x1009000000, .force 18 30 (.force 16 17 (.fork 48 15 32)))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064810d3_12124010200728,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28064810d3_12124010200b28,
     True.intro⟩

end TicTacToe.Qubic
