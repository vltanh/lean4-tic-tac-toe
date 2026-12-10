module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_28064010d3_10124000202728 : Winning 22 0x28064010d3 0x10124000202728 :=
  nodePacked 11 2 false
    [(0xffeeed87f09f4004, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 18 30 (.force 19 28 (.force 17 16 (.force 33 49 (.fork 34 32 51))))),
    (0x1009000000, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28064010d3_10124000202b28 : Winning 22 0x28064010d3 0x10124000202b28 :=
  nodePacked 10 2 false
    [(0xffeeed87f09f4004, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 2 14 (.fork 42 58 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_280640221b_21240002014e4 : Winning 22 0x280640221b 0x21240002014e4 :=
  nodePacked 14 8 false
    [(0xeff5ed97e9978900, .fork 19 28 51),
    (0x8000000080000, .force 18 30 (.fork 48 15 33)),
    (0x1000000000000000, .force 28 19 (.force 18 30 (.fork 48 15 33)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280640621b_21240102014e4,
     True.intro⟩

public theorem win_280640221b_21240002050e4 : Winning 22 0x280640221b 0x21240002050e4 :=
  nodePacked 10 8 false
    [(0x1c00040000000900, .force 28 19 (.force 48 15 (.fork 18 30 33))),
    (0xe3fde997e99f8000, .force 8 11 (.fork 42 58 59))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280640261b_21240102050e4,
     True.intro⟩

public theorem win_280640221b_21240102010e4 : Winning 22 0x280640221b 0x21240102010e4 :=
  nodePacked 60 8 false
    [(0xeffced95a99b0900, .force 48 15 (.fork 18 30 33)),
    (0x1000240048000, .force 40 20 (.force 24 27 (.force 8 56 (.force 10 11 (.fork 42 58 59)))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1046082008d0a_8000201042122e1,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1046082008d0a_8000201042122b1,
     True.intro⟩

public theorem win_281c661002_80444c108000d : Winning 22 0x281c661002 0x80444c108000d :=
  nodePacked 46 4 false
    [(0x7ff7bb930091eff0, .fork 29 25 63),
    (0x8000000022000000, .force 41 61 (.fork 33 45 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_281c661002_84044c108000d : Winning 22 0x281c661002 0x84044c108000d :=
  nodePacked 42 4 false
    [(0x9ff599912291aff0, .force 41 61 (.fork 33 45 49)),
    (0x2002220200000000, .force 5 53 (.force 13 9 (.fork 15 14 48)))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668004_120223801200b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24183668004_200120223801000b,
     True.intro⟩

public theorem win_281c661004_80444c108000b : Winning 22 0x281c661004 0x80444c108000b :=
  nodePacked 46 4 false
    [(0x7ff7bb930091eff0, .fork 29 25 63),
    (0x8000000022000000, .force 52 7 (.force 60 44 (.fork 48 15 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_288e720800_8008031898088 : Winning 22 0x288e720800 0x8008031898088 :=
  nodePacked 55 0 false
    [(0x8070005000000431, .force 43 59 (.force 49 13 (.force 1 33 (.fork 41 56 61)))),
    (0x7f07f70740047346, .force 53 5 (.force 4 38 (.fork 52 36 54)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_20041467a0004_d0006b0850001,
     True.intro⟩

public theorem win_28a0c49401_80400062b0128 : Winning 22 0x28a0c49401 0x80400062b0128 :=
  nodePacked 59 1 false
    [(0x77f73bd750106ad6, .fork 63 46 47),
    (0x8000c00000000000, .force 13 14 (.force 30 28 (.fork 45 60 61)))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2040801c59021_80020ae282408,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2040801c59021_800208e2a2408,
     True.intro⟩

public theorem win_28a0c49401_80400072b0028 : Winning 22 0x28a0c49401 0x80400072b0028 :=
  nodePacked 27 1 false
    [(0x77f73bd700106ad6, .force 28 30 (.fork 63 46 47)),
    (0x8800c00040000000, .force 8 4 (.force 7 52 (.force 9 11 (.force 14 13 (.force 6 2 (.force 38 54 (.fork 39 36 55)))))))]
    [8, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a8c49401_80400072b0128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a8c49401_80400172b0028,
     True.intro⟩

public theorem win_28a0c49401_804000e2b0028 : Winning 22 0x28a0c49401 0x804000e2b0028 :=
  nodePacked 24 1 false
    [(0x77f73bd750106ad6, .fork 63 46 47),
    (0x8800c00000000000, .force 8 4 (.force 7 52 (.force 36 48 (.fork 39 38 55))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28a1c49401_804000e2b0128,
     True.intro⟩

public theorem win_2a80c29401_b0400042d0028 : Winning 22 0x2a80c29401 0xb0400042d0028 :=
  nodePacked 50 1 false
    [(0x624073557b106b56, .force 7 52 (.force 47 63 (.fork 39 43 55))),
    (0x9db0888000000080, .force 14 13 (.force 6 2 (.force 41 45 (.fork 38 44 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3406208249_1444001401486 : Winning 22 0x3406208249 0x1444001401486 :=
  nodePacked 62 4 false
    [(0x3ff6bb8bd89d6930, .fork 17 29 51),
    (0x8000000020000, .force 53 5 (.force 49 13 (.fork 57 41 61))),
    (0x8000000000000000, .force 29 17 (.force 53 5 (.force 49 13 (.fork 57 41 61))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2064020509428_1000012402226281,
     True.intro⟩

public theorem win_3406208249_1444021401482 : Winning 22 0x3406208249 0x1444021401482 :=
  nodePacked 63 2 false
    [(0x3ffe3b8b589e6930, .fork 31 16 47),
    (0x800080010000, .force 53 5 (.force 49 13 (.fork 57 41 61)))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1046028208249_8000421007001c82,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1046028208249_8100421007001482,
     True.intro⟩

public theorem win_3406208249_4001444001401482 : Winning 22 0x3406208249 0x4001444001401482 :=
  nodePacked 2 4 false
    [(0x3ff6bb8b989d2930, .fork 17 29 51),
    (0x8000000020000, .force 49 13 (.force 53 5 (.fork 57 41 61))),
    (0x8000000000000000, .force 29 17 (.force 49 13 (.force 53 5 (.fork 57 41 61))))]
    [14, 29, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_340620824d_4001444001405482,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_340620824d_4001444021401482,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_340620824d_4001444041401482,
     True.intro⟩

public theorem win_3426008249_8001444001401484 : Winning 22 0x3426008249 0x8001444001401484 :=
  nodePacked 62 1 false
    [(0x3bd6bb8bd89d6932, .fork 17 21 51),
    (0x8000000220000, .force 41 57 (.force 45 33 (.fork 13 49 61)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2060420509428_1048012002222281,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2060420509428_1208012002222281,
     True.intro⟩

public theorem win_3426008249_8021444001401480 : Winning 22 0x3426008249 0x8021444001401480 :=
  nodePacked 58 1 false
    [(0x8000000220002, .force 41 57 (.force 45 33 (.fork 13 49 61))),
    (0x7bd6bb8bd89d6930, .force 2 1 (.fork 17 21 51))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_9052444820028_10022000027c8401,
     True.intro⟩

public theorem win_3426008249_8401444001401480 : Winning 22 0x3426008249 0x8401444001401480 :=
  nodePacked 53 1 false
    [(0x3bd6bb8bd89d6932, .fork 17 21 51),
    (0x4008000000220000, .force 2 1 (.force 49 13 (.fork 57 41 61)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9014222c40201_80024e2500001048,
     True.intro⟩

public theorem win_3516240018_90108010b1101 : Winning 22 0x3516240018 0x90108010b1101 :=
  nodePacked 56 1 false
    [(0xeef2fe02e8c0aee2, .force 50 2 (.fork 38 14 39)),
    (0x1000004000000004, .force 20 52 (.fork 22 23 30)),
    (0x4000, .force 50 2 (.fork 38 39 55)),
    (0x8000000000, .force 50 2 (.fork 38 14 55)),
    (0x4000000000000, .force 49 13 (.fork 38 39 55))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1015002604382_111000000010147d,
     True.intro⟩

public theorem win_3816e40040_b0000c1181208 : Winning 22 0x3816e40040 0xb0000c1181208 :=
  nodePacked 50 0 false
    [(0xfff0ff072803adb7, .fork 38 14 39),
    (0x4000, .fork 38 39 54),
    (0x4000000000, .force 7 52 (.fork 5 4 53)),
    (0x8000000000, .fork 38 14 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_3816e40200_b0000c1181048 : Winning 22 0x3816e40200 0xb0000c1181048 :=
  nodePacked 50 0 false
    [(0xfff0ff072803adb7, .fork 38 14 39),
    (0xc000004000, .force 41 57 (.force 33 45 (.fork 34 2 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_381e640040_b0040c1081208 : Winning 22 0x381e640040 0xb0040c1081208 :=
  nodePacked 50 0 false
    [(0xffe0ff8720036527, .force 52 7 (.fork 20 4 23)),
    (0x10000000908890, .force 2 34 (.force 42 62 (.fork 10 14 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_381e640200_b0040c1081048 : Winning 22 0x381e640200 0xb0040c1081048 :=
  nodePacked 50 0 false
    [(0x7fe0f7872003ed27, .force 20 23 (.fork 52 4 7)),
    (0x8010080000900090, .force 34 2 (.force 33 32 (.fork 41 45 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_50082912a1_10002017502050 : Winning 22 0x50082912a1 0x10002017502050 :=
  nodePacked 49 1 false
    [(0xffe07b8aa080cd0e, .force 48 32 (.force 51 50 (.fork 17 18 34))),
    (0xd000500020000, .force 15 10 (.force 31 23 (.fork 63 42 47))),
    (0x40000000, .force 18 17 (.force 48 32 (.force 51 50 (.fork 15 10 39)))),
    (0x840000000000, .force 23 31 (.force 39 55 (.fork 15 10 51)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10082052a2091_12007012550040,
     True.intro⟩

public theorem win_50082912a1_10002017540050 : Winning 22 0x50082912a1 0x10002017540050 :=
  nodePacked 30 1 false
    [(0x1000000000002, .force 15 10 (.force 31 23 (.fork 63 42 47))),
    (0xffeeff8fa082090c, .force 13 1 (.fork 15 10 14)),
    (0xc400, .force 48 32 (.force 42 63 (.force 34 46 (.force 51 17 (.force 3 35 (.fork 1 2 13))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50482912a1_10002017542050,
     True.intro⟩

public theorem win_5048291221_10002017540050 : Winning 22 0x5048291221 0x10002017540050 :=
  nodePacked 7 1 false
    [(0x1000000000002, .force 15 10 (.force 31 23 (.fork 63 42 47))),
    (0xffeeff8fa082090c, .force 13 1 (.fork 15 10 14)),
    (0xc400, .force 48 32 (.force 42 63 (.force 34 46 (.force 51 17 (.force 3 35 (.fork 1 2 13))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50482912a1_10002017542050,
     True.intro⟩

public theorem win_5094168009_800100002be81000 : Winning 22 0x5094168009 0x800100002be81000 :=
  nodePacked 46 1 false
    [(0x7bd6bbab40016ff6, .fork 34 42 51),
    (0x8040400000000, .force 4 52 (.force 5 10 (.fork 7 6 11)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5041a859008_10480000e4720001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5041a859008_12080000e4720001,
     True.intro⟩

public theorem win_52068800a9_b0002020760010 : Winning 22 0x52068800a9 0xb0002020760010 :=
  nodePacked 54 1 false
    [(0xff0fff8d5001ff46, .fork 27 24 31),
    (0x89000000, .fork 51 12 35)]
    [] (by decide +kernel)
    True.intro

public theorem win_52068800a9_d0002020760010 : Winning 22 0x52068800a9 0xd0002020760010 :=
  nodePacked 53 1 false
    [(0xff07ff85d901ef46, .fork 51 12 35),
    (0x8000800001000, .fork 15 10 11)]
    [] (by decide +kernel)
    True.intro

public theorem win_52248800a9_1000200276a010 : Winning 22 0x52248800a9 0x1000200276a010 :=
  nodePacked 49 1 false
    [(0x2200130108001202, .force 14 50 (.force 55 39 (.force 51 35 (.fork 63 43 59)))),
    (0xdde5ec00d1010d44, .force 35 51 (.force 44 41 (.fork 32 34 40))),
    (0x8008c00000000, .force 2 1 (.force 63 43 (.force 14 50 (.force 6 10 (.fork 12 9 46)))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008886250a2_800b00009844d,
     True.intro⟩

public theorem win_52248800a9_12002002768010 : Winning 22 0x52248800a9 0x12002002768010 :=
  nodePacked 13 1 false
    [(0x206, .force 51 35 (.force 55 39 (.fork 63 43 59))),
    (0xffedff8dd9015d40, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_52248800a9_90002002762010 : Winning 22 0x52248800a9 0x90002002762010 :=
  nodePacked 49 1 false
    [(0xff0dff8dd9015346, .fork 15 10 11),
    (0x8c00, .force 51 35 (.fork 50 14 48))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008886250a2_8008000098e4d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008886250a2_800800009874d,
     True.intro⟩

public theorem win_52248800a9_92002002760010 : Winning 22 0x52248800a9 0x92002002760010 :=
  nodePacked 13 1 false
    [(0xff0dff8dd9015346, .fork 15 10 11),
    (0x8c00, .fork 1 2 9)]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_52248820a9_b2002002760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_52248820a9_d2002002760010,
     True.intro⟩

public theorem win_52248800a9_b0002002760010 : Winning 22 0x52248800a9 0xb0002002760010 :=
  nodePacked 54 1 false
    [(0xff0dff8dd9015346, .fork 15 10 11),
    (0x8c00, .force 35 51 (.force 32 34 (.fork 44 40 41)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008806251a2_8008000098e4d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008806251a2_8000008098e4d,
     True.intro⟩

public theorem win_52248800a9_d0002002760010 : Winning 22 0x52248800a9 0xd0002002760010 :=
  nodePacked 53 1 false
    [(0xff0dff8dd9015346, .fork 15 10 11),
    (0x8c00, .force 63 43 (.force 12 46 (.fork 48 24 58)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008806258a2_800800009874d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008806258a2_800000809874d,
     True.intro⟩

public theorem win_6001699402_100001e04404d : Winning 22 0x6001699402 0x100001e04404d :=
  nodePacked 33 4 false
    [(0xdffadd99e0922bb0, .fork 41 45 61),
    (0x2000220000000000, .force 4 55 (.force 36 39 (.fork 20 23 52)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6201699402_100041e04404d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6201699402_500001e04404d,
     True.intro⟩

public theorem win_60016d9004_100021e02004b : Winning 22 0x60016d9004 0x100021e02004b :=
  nodePacked 49 4 false
    [(0xbff8bb99e0906fb0, .force 34 50 (.fork 42 46 62)),
    (0x4004440000000000, .force 4 55 (.force 36 39 (.fork 20 23 52)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060016d9004_100061e02004b,
     True.intro⟩

public theorem win_600230458a_1000800800b271 : Winning 22 0x600230458a 0x1000800800b271 :=
  nodePacked 51 2 false
    [(0xffe7ff17e5070804, .force 22 23 (.fork 19 28 35)),
    (0x810c80000, .force 26 50 (.fork 42 58 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_600230458a_1800800000b271 : Winning 22 0x600230458a 0x1800800000b271 :=
  nodePacked 27 2 false
    [(0xffe3ff1bf0cd0804, .fork 26 24 50),
    (0x4000405000000, .force 17 29 (.force 22 23 (.fork 41 60 61)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005c02a15_8100100004d4e8,
     True.intro⟩

public theorem win_6005c02a14_8100100000d4e8 : Winning 22 0x6005c02a14 0x8100100000d4e8 :=
  nodePacked 0 1 false
    [(0xff7cff8df03b0102, .fork 25 27 49),
    (0x200020a000000, .force 18 30 (.force 21 20 (.fork 42 62 63)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6005c02a15_8100100004d4e8,
     True.intro⟩

public theorem win_6005c02a14_8100100004d4c8 : Winning 22 0x6005c02a14 0x8100100004d4c8 :=
  nodePacked 33 0 false
    [(0x100220000000001, .force 5 1 (.fork 25 27 49)),
    (0xfe7edd8dfa3b0102, .fork 41 45 56)]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6205c02a14_8100100004d4e8,
     True.intro⟩

public theorem win_6018128219_8482e800e0 : Winning 22 0x6018128219 0x8482e800e0 :=
  nodePacked 55 1 false
    [(0xff7eff1a60047d06, .force 16 24 (.fork 48 26 32)),
    (0x101010000, .force 26 48 (.force 60 40 (.fork 12 8 44))),
    (0x1000004000000, .force 16 24 (.force 60 40 (.fork 12 8 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6090128219_840ae800e0 : Winning 22 0x6090128219 0x840ae800e0 :=
  nodePacked 55 1 false
    [(0xef7fde1b04047d06, .force 24 16 (.force 60 40 (.fork 30 29 45))),
    (0x1000210061010000, .force 26 48 (.force 12 8 (.fork 14 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6101702580_111001000819031 : Winning 22 0x6101702580 0x111001000819031 :=
  nodePacked 60 1 false
    [(0xe6e07b8efc0e4a4e, .force 25 49 (.fork 42 47 59)),
    (0x80e840002000000, .force 41 3 (.force 33 45 (.fork 35 34 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_610742000b_1071608201004 : Winning 22 0x610742000b 0x1071608201004 :=
  nodePacked 43 4 false
    [(0xfffef088a090eff0, .force 18 30 (.fork 19 16 28)),
    (0x500d0000, .force 50 14 (.force 6 54 (.force 13 49 (.force 5 9 (.fork 7 4 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610742000b_10e1608201004 : Winning 22 0x610742000b 0x10e1608201004 :=
  nodePacked 40 4 false
    [(0xf7fef088a090e7f0, .force 18 30 (.fork 19 16 28)),
    (0x500d0000, .force 50 14 (.force 6 54 (.force 13 49 (.force 5 9 (.fork 7 4 52)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1610742000b_10e1608201804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1610742000b_8010e1608201004,
     True.intro⟩

public theorem win_6201699002_100001e04404d : Winning 22 0x6201699002 0x100001e04404d :=
  nodePacked 10 4 false
    [(0xdffadd99e0922bb0, .fork 41 45 61),
    (0x2000220000000000, .force 4 55 (.force 36 39 (.fork 20 23 52)))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6201699402_100041e04404d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6201699402_500001e04404d,
     True.intro⟩

public theorem win_6201699002_100041e04004d : Winning 22 0x6201699002 0x100041e04004d :=
  nodePacked 50 4 false
    [(0xdff2dd99e0900fb0, .force 14 13 (.fork 41 45 61)),
    (0x2008220000002000, .force 17 49 (.force 20 23 (.force 4 55 (.fork 52 7 36))))]
    [14, 17] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2006018169009_d008282e80080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2006018169009_d000282e90080,
     True.intro⟩

public theorem win_6201699002_500001e04004d : Winning 22 0x6201699002 0x500001e04004d :=
  nodePacked 34 4 false
    [(0xdff8dd99e0902bb0, .force 49 17 (.fork 41 45 61)),
    (0x2000220000020400, .force 14 13 (.force 32 35 (.fork 42 46 47)))]
    [14, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6601699002_500001e04404d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6601699002_700001e04004d,
     True.intro⟩

public theorem win_6205c02a10_8100100004d4c8 : Winning 22 0x6205c02a10 0x8100100004d4c8 :=
  nodePacked 2 0 false
    [(0x100220000000001, .force 5 1 (.fork 25 27 49)),
    (0xfe7edd8dfa3b0102, .fork 41 45 56)]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6205c02a14_8100100004d4e8,
     True.intro⟩

public theorem win_6601689004_a00000602206b : Winning 22 0x6601689004 0xa00000602206b :=
  nodePacked 9 4 false
    [(0x10, .force 7 52 (.fork 42 46 62)),
    (0x4000440000040080, .force 4 55 (.fork 36 39 48)),
    (0xbff1bb99f8914d00, .force 50 18 (.fork 42 46 62)),
    (0x4000000000000, .force 48 36 (.fork 42 46 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_70a1081441_1008006270038 : Winning 22 0x70a1081441 0x1008006270038 :=
  nodePacked 33 1 false
    [(0x3ffabf0908d0ab82, .force 30 28 (.force 14 2 (.fork 46 62 63))),
    (0xc004400400004004, .force 41 45 (.force 44 35 (.fork 28 30 60))),
    (0x50000000, .force 22 54 (.force 2 14 (.force 42 62 (.fork 46 34 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802405813_2104124005210100 : Winning 22 0x11802405813 0x2104124005210100 :=
  nodePacked 31 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 3 2 (.fork 15 7 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802405813_2104124085200100 : Winning 22 0x11802405813 0x2104124085200100 :=
  nodePacked 16 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 15 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2100124005284100 : Winning 22 0x11802411813 0x2100124005284100 :=
  nodePacked 50 2 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.force 6 9 (.fork 7 5 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2100124005304100 : Winning 22 0x11802411813 0x2100124005304100 :=
  nodePacked 50 2 false
    [(0x82ec, .force 48 32 (.force 49 51 (.force 19 28 (.fork 17 18 33)))),
    (0xdefbeca7f88e2400, .force 3 2 (.force 6 9 (.fork 7 5 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2100124015204100 : Winning 22 0x11802411813 0x2100124015204100 :=
  nodePacked 50 2 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.force 6 9 (.fork 7 5 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2100124085204100 : Winning 22 0x11802411813 0x2100124085204100 :=
  nodePacked 50 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 19 28 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2104124005280100 : Winning 22 0x11802411813 0x2104124005280100 :=
  nodePacked 14 2 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.fork 3 2 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2104124005300100 : Winning 22 0x11802411813 0x2104124005300100 :=
  nodePacked 14 2 false
    [(0x800001008000c, .force 13 15 (.force 5 9 (.force 7 6 (.fork 37 49 52)))),
    (0xdef3eca7e886a6e0, .force 19 28 (.fork 3 2 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2104124015200100 : Winning 22 0x11802411813 0x2104124015200100 :=
  nodePacked 14 2 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.fork 3 2 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802411813_2104124085200100 : Winning 22 0x11802411813 0x2104124085200100 :=
  nodePacked 14 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 15 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_104124005280102 : Winning 22 0x11802415811 0x104124005280102 :=
  nodePacked 61 2 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 7 3 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
