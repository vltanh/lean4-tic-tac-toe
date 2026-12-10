module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2802648004_8000424080089 : Winning 25 0x2802648004 0x8000424080089 :=
  nodePacked 17 1 false
    [(0x2322000000002822, .force 42 62 (.force 47 32 (.force 43 39 (.force 41 40 (.force 45 33 (.fork 44 38 46)))))),
    (0xdcd5ddd1d9915750, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x220200000000, .force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.force 39 36 (.force 42 62 (.fork 47 32 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648004_8020004080889 : Winning 25 0x2802648004 0x8020004080889 :=
  nodePacked 56 1 false
    [(0xbef379d0f9917772, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x4000700000000, .force 17 29 (.force 49 13 (.force 23 20 (.force 53 5 (.force 42 62 (.force 59 8 (.fork 57 58 61))))))),
    (0x4000840000000000, .force 17 29 (.force 34 50 (.force 33 32 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648004_108020004080089 : Winning 25 0x2802648004 0x108020004080089 :=
  nodePacked 11 1 false
    [(0xbef07990f9933772, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x7004600004000, .force 17 29 (.force 42 62 (.force 59 8 (.force 43 27 (.fork 47 32 39))))),
    (0x4000840100000000, .force 5 53 (.force 13 49 (.force 14 12 (.force 10 6 (.fork 9 1 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648004_248000004080089 : Winning 25 0x2802648004 0x248000004080089 :=
  nodePacked 60 1 false
    [(0xa9b07b90f9933f72, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x4405844500004000, .force 17 29 (.force 49 13 (.force 45 30 (.fork 33 1 41)))),
    (0x2000200000000, .force 45 30 (.force 62 42 (.force 61 63 (.fork 29 13 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648004_1208000004080089 : Winning 25 0x2802648004 0x1208000004080089 :=
  nodePacked 54 1 false
    [(0xadb07a90f9833f72, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x3814300004000, .force 20 23 (.force 62 42 (.fork 50 34 58))),
    (0x4004040400000000, .force 17 29 (.force 53 5 (.force 55 52 (.fork 38 4 6))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26000a31004_802108000200001b,
     True.intro⟩

public theorem win_2802668000_a000024080089 : Winning 25 0x2802668000 0xa000024080089 :=
  nodePacked 41 1 false
    [(0x4, .force 1 61 (.force 23 20 (.force 45 33 (.force 44 38 (.force 47 46 (.force 43 39 (.fork 42 32 40))))))),
    (0xdff00100d9915f70, .force 33 45 (.force 38 44 (.force 39 36 (.force 32 34 (.fork 47 42 43))))),
    (0x2000001400002000, .force 45 33 (.force 44 38 (.force 47 46 (.force 42 32 (.fork 43 39 40))))),
    (0xc8100000000, .force 45 33 (.force 5 53 (.force 30 60 (.force 44 38 (.force 46 47 (.force 14 62 (.force 13 12 (.fork 1 9 61)))))))),
    (0x4000000000, .force 23 20 (.force 33 45 (.force 9 57 (.force 32 34 (.force 42 47 (.force 2 62 (.force 8 59 (.force 10 11 (.force 14 6 (.force 13 12 (.fork 1 5 61))))))))))),
    (0x600000000000, .force 38 44 (.force 9 57 (.force 54 6 (.force 39 36 (.force 47 43 (.force 63 31 (.force 53 5 (.force 4 55 (.force 58 48 (.force 50 62 (.force 32 42 (.fork 34 2 33))))))))))))]
    [1, 33, 44, 47, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5006708100_1000002010815011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5006708100_1000002001815011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5006708100_1800002000815011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5006708100_1000002000815811,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5006708100_1001002000815011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5006708100_1000002100815011,
     True.intro⟩

public theorem win_2802701004_1011124010800000 : Winning 25 0x2802701004 0x1011124010800000 :=
  nodePacked 56 0 false
    [(0x4000440020020001, .force 13 49 (.force 14 15 (.force 6 10 (.force 5 53 (.fork 9 1 3))))),
    (0x2eeea997cd0deffa, .force 29 17 (.force 42 62 (.fork 63 0 46))),
    (0x8000000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.fork 42 47 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e48000_800800000418008a : Winning 25 0x2802e48000 0x800800000418008a :=
  nodePacked 2 0 false
    [(0x7737bd0f9037f71, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x4004840700000000, .force 5 53 (.force 10 0 (.force 17 29 (.force 14 6 (.fork 13 12 49))))),
    (0x3000000000000000, .force 34 50 (.force 32 33 (.fork 42 47 62)))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48004_808800000418008a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48004_880800000418008a,
     True.intro⟩

public theorem win_2802e48000_8008000004182088 : Winning 25 0x2802e48000 0x8008000004182088 :=
  nodePacked 42 0 false
    [(0x37737bd0f9035f73, .force 32 47 (.force 34 33 (.fork 2 50 62))),
    (0x4004000400000004, .force 47 32 (.force 43 39 (.force 41 40 (.force 45 33 (.fork 44 38 46))))),
    (0x80800300000000, .force 59 8 (.force 5 53 (.force 2 62 (.force 34 50 (.force 10 0 (.force 6 14 (.fork 38 46 54)))))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24104721000_1101000002814011,
     True.intro⟩

public theorem win_2802e48000_80080000041a0088 : Winning 25 0x2802e48000 0x80080000041a0088 :=
  nodePacked 34 0 false
    [(0x37717bd0f9017f71, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x4000840300000002, .force 5 53 (.force 10 0 (.force 2 50 (.force 14 6 (.fork 13 12 49))))),
    (0x4000000000004, .force 53 5 (.force 33 32 (.force 41 45 (.force 49 13 (.fork 61 1 57))))),
    (0x2000000000000, .force 5 53 (.force 33 32 (.force 41 45 (.force 38 44 (.force 6 54 (.force 10 0 (.fork 2 14 50)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_80880000041a0088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_88080000041a0088,
     True.intro⟩

public theorem win_2802e48000_8008000024180088 : Winning 25 0x2802e48000 0x8008000024180088 :=
  nodePacked 38 0 false
    [(0x55558d97d9034d15, .force 49 13 (.force 41 44 (.force 57 9 (.fork 53 5 61)))),
    (0x222220000002262, .force 39 36 (.force 47 43 (.force 42 32 (.force 2 62 (.fork 34 46 50))))),
    (0x2800100000000000, .force 55 4 (.force 6 54 (.force 5 53 (.force 10 0 (.force 2 14 (.force 34 50 (.fork 42 46 62)))))))]
    [12, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104721000_1001000042818011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104721000_1001200042810011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104721000_1011000042810011,
     True.intro⟩

public theorem win_2802e48000_80080000e0180008 : Winning 25 0x2802e48000 0x80080000e0180008 :=
  nodePacked 28 0 false
    [(0x7747bf070d036f07, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x2000d000000070, .force 13 49 (.force 12 14 (.force 52 7 (.force 60 44 (.fork 48 26 56))))),
    (0x10000000000080, .force 48 26 (.force 13 49 (.force 12 14 (.force 36 24 (.force 38 39 (.fork 44 41 60))))))]
    [12, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_80080000e0181008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_80084000e0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_80880000e0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_88080000e0180008,
     True.intro⟩

public theorem win_2802e48000_800a000004180088 : Winning 25 0x2802e48000 0x800a000004180088 :=
  nodePacked 34 0 false
    [(0x37707bd0f9017f71, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x40000020002, .force 33 32 (.force 5 53 (.force 41 45 (.force 38 44 (.force 6 54 (.force 10 0 (.fork 2 14 50))))))),
    (0x4000000000000004, .force 32 33 (.force 42 47 (.force 38 46 (.force 36 39 (.fork 44 40 41))))),
    (0x800000000000, .force 5 53 (.force 0 10 (.force 32 33 (.force 2 50 (.force 48 16 (.force 42 62 (.force 38 46 (.force 36 39 (.fork 44 40 41))))))))),
    (0x1000000000000, .force 50 2 (.force 32 33 (.force 53 5 (.force 42 47 (.force 38 46 (.force 36 39 (.fork 44 40 41)))))))]
    [32, 33, 50, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_800a000104180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_800a000204180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_800e000004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_808a000004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02e48000_880a000004180088,
     True.intro⟩

public theorem win_2802e48000_8088000004180088 : Winning 25 0x2802e48000 0x8088000004180088 :=
  nodePacked 59 0 false
    [(0x37737bd0f9037e73, .force 42 8 (.force 32 47 (.force 34 33 (.fork 2 50 62)))),
    (0x4004840500000104, .force 17 29 (.force 49 13 (.force 53 5 (.force 1 33 (.fork 61 41 57))))),
    (0x200000000, .force 8 42 (.force 13 49 (.force 12 14 (.force 0 4 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e48000_80880000c0180008 : Winning 25 0x2802e48000 0x80880000c0180008 :=
  nodePacked 59 0 false
    [(0x37737bd00d037ef3, .force 42 8 (.force 32 47 (.force 34 33 (.fork 2 50 62)))),
    (0x4004840500000104, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x210000000, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004608142_4000800080109d,
     True.intro⟩

public theorem win_2802e48000_8808000004180088 : Winning 25 0x2802e48000 0x8808000004180088 :=
  nodePacked 55 0 false
    [(0x7707ff87f9037f07, .force 53 5 (.force 54 52 (.fork 38 4 6))),
    (0x50005000000050, .force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x20000000000020, .force 17 29 (.force 38 4 (.force 6 54 (.force 49 13 (.force 41 44 (.fork 33 1 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e48000_88080000c0180008 : Winning 25 0x2802e48000 0x88080000c0180008 :=
  nodePacked 55 0 false
    [(0x7767ff570d037f77, .fork 7 39 52),
    (0x8010000080, .force 29 17 (.force 53 5 (.force 54 52 (.fork 38 4 6)))),
    (0x10000000000000, .force 39 7 (.fork 38 4 36))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004608144_4000800080109b,
     True.intro⟩

public theorem win_2802e48000_a008000004180088 : Winning 25 0x2802e48000 0xa008000004180088 :=
  nodePacked 60 0 false
    [(0x4675ddd599015775, .force 49 13 (.force 45 30 (.force 33 41 (.fork 17 1 29)))),
    (0x100020200000802, .force 29 17 (.force 30 45 (.force 28 31 (.force 12 44 (.fork 13 14 49))))),
    (0x2000000022000, .force 45 30 (.force 41 33 (.force 44 38 (.force 47 46 (.force 42 32 (.fork 43 39 40)))))),
    (0x200060000000, .force 53 5 (.force 13 49 (.force 12 14 (.force 44 28 (.force 38 41 (.force 36 39 (.force 32 40 (.force 42 47 (.fork 34 33 46)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100280a621000_a00002408001b,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100280a621000_a00002408001d,
     True.intro⟩

public theorem win_280440900c_1124000200842 : Winning 25 0x280440900c 0x1124000200842 :=
  nodePacked 61 0 false
    [(0xdf70ed97e99707a1, .force 19 51 (.force 13 14 (.fork 25 28 49))),
    (0xe000012086000, .force 30 18 (.force 60 45 (.fork 62 42 63)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1040812205001_8104124005000010,
     transportedSparse sym173 (by decide +kernel) (by decide +kernel) win_1040812205001_8004124005000810,
     True.intro⟩

public theorem win_280440900c_1124000200850 : Winning 25 0x280440900c 0x1124000200850 :=
  nodePacked 55 0 false
    [(0xce66ed07f3076721, .force 7 52 (.force 39 23 (.fork 51 19 27))),
    (0x3118009008980000, .force 1 0 (.force 30 18 (.force 14 13 (.fork 62 42 46))))]
    [1, 7] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1006020308201_8020400004801058,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1006020308201_8020400004001078,
     True.intro⟩

public theorem win_280440900c_81124000200840 : Winning 25 0x280440900c 0x81124000200840 :=
  nodePacked 4 0 false
    [(0x101, .force 14 13 (.force 30 18 (.fork 62 42 46))),
    (0xdf7eed97fb9f66a0, .fork 0 1 8),
    (0x2000000000000000, .force 1 0 (.force 14 13 (.force 30 18 (.fork 62 42 46))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440901c_81124000200842,
     True.intro⟩

public theorem win_280440900c_2001124000000842 : Winning 25 0x280440900c 0x2001124000000842 :=
  nodePacked 21 0 false
    [(0xc0000c0000900001, .force 13 14 (.force 19 51 (.fork 25 28 49))),
    (0x1ffee197fb0f67b0, .force 23 20 (.force 42 62 (.fork 63 0 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2804601900_808044402080008 : Winning 25 0x2804601900 0x808044402080008 :=
  nodePacked 46 0 false
    [(0x73d6bb93d99566d6, .force 63 29 (.force 53 5 (.fork 48 15 58))),
    (0x421000020028020, .force 0 4 (.force 56 41 (.force 40 24 (.fork 20 23 60))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26080420901_8800840022209000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26080420901_8808840022208000,
     True.intro⟩

public theorem win_2804601900_808444002080008 : Winning 25 0x2804601900 0x808444002080008 :=
  nodePacked 34 0 false
    [(0x76779990f997e6f7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 0 4 (.force 5 53 (.fork 10 9 15)))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c04601900_888444002080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c04601900_8808444002080008,
     True.intro⟩

public theorem win_2804601900_888044002080008 : Winning 25 0x2804601900 0x888044002080008 :=
  nodePacked 63 0 false
    [(0x7356bb97d99766d7, .force 46 29 (.force 53 5 (.fork 48 15 58))),
    (0x421000020008020, .force 52 7 (.force 4 0 (.fork 20 23 36)))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1040804603002_e007002080008,
     True.intro⟩

public theorem win_2804601900_8808044002080008 : Winning 25 0x2804601900 0x8808044002080008 :=
  nodePacked 55 0 false
    [(0x7767bb13f907e677, .force 23 20 (.fork 7 39 52)),
    (0x10008000100080, .force 0 4 (.force 5 53 (.fork 15 10 48)))]
    [23, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004982600800_8000842004808088,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004982600800_8000842004008488,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004982600800_8400842004008088,
     True.intro⟩

public theorem win_2804641040_d004042080008 : Winning 25 0x2804641040 0xd004042080008 :=
  nodePacked 49 0 false
    [(0x7bc0ff97b993ef07, .force 5 53 (.fork 7 4 52)),
    (0x8010000000000090, .force 31 16 (.force 53 5 (.force 61 57 (.force 41 1 (.force 33 45 (.force 32 34 (.force 42 47 (.force 2 62 (.fork 10 14 58))))))))),
    (0x20, .force 23 20 (.force 31 16 (.force 7 52 (.force 39 55 (.force 47 43 (.force 63 15 (.fork 42 0 32))))))),
    (0x420000000000000, .force 7 52 (.force 4 5 (.force 0 8 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 16 24 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2804648040_d004040080088 : Winning 25 0x2804648040 0xd004040080088 :=
  nodePacked 49 0 false
    [(0x8000840180011401, .force 25 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x7fd07b9639926b16, .force 31 16 (.force 63 47 (.force 5 53 (.fork 0 10 42)))),
    (0x20, .force 23 20 (.force 31 16 (.force 47 63 (.force 25 13 (.force 17 29 (.force 32 42 (.fork 33 1 34))))))),
    (0x20000000000000, .force 31 16 (.force 63 47 (.force 0 42 (.force 10 5 (.force 14 2 (.fork 13 12 25))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6104c48002_104004021008d,
     True.intro⟩

public theorem win_2806009108_1124000204202 : Winning 25 0x2806009108 0x1124000204202 :=
  nodePacked 61 0 false
    [(0xdf74ed15f0d50ce5, .force 13 49 (.force 51 19 (.fork 27 24 39))),
    (0xa0082090a0000, .force 42 59 (.force 10 58 (.fork 0 4 5))),
    (0x80000000000000, .force 4 0 (.force 27 24 (.fork 51 19 39)))]
    [4, 13] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_1016000229040_1048008404100011,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_1016000229040_1008009404100011,
     True.intro⟩

public theorem win_2806009108_1124000204210 : Winning 25 0x2806009108 0x1124000204210 :=
  nodePacked 55 0 false
    [(0xdf76ed17f0d72ce5, .force 27 24 (.fork 51 19 39)),
    (0x8008009080000, .force 49 13 (.force 42 59 (.force 32 47 (.force 33 34 (.force 1 17 (.force 0 2 (.fork 10 5 58)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1040424c08001_840048200000104c,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1040424c08001_840048200000120c,
     True.intro⟩

public theorem win_2806009108_81124000004210 : Winning 25 0x2806009108 0x81124000004210 :=
  nodePacked 21 0 false
    [(0xff76ed17f0d72ce7, .force 27 24 (.fork 51 19 39)),
    (0x8008009080000, .force 29 17 (.force 42 59 (.fork 63 0 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806009108_2001124000204200 : Winning 25 0x2806009108 0x2001124000204200 :=
  nodePacked 1 0 false
    [(0x5, .force 27 24 (.fork 51 19 39)),
    (0xdf7eed97f9df2ce0, .fork 0 2 4),
    (0x80000000000000, .force 4 0 (.force 27 24 (.fork 51 19 39)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280600910a_2001124000204210,
     True.intro⟩

public theorem win_2806480012_2080124010201000 : Winning 25 0x2806480012 0x2080124010201000 :=
  nodePacked 60 0 false
    [(0xcf7ecd97a9936fed, .force 30 18 (.fork 15 45 48)),
    (0x1200040048000, .force 7 52 (.force 13 49 (.fork 5 6 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806480012_3080124010200000 : Winning 25 0x2806480012 0x3080124010200000 :=
  nodePacked 12 0 false
    [(0xf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 0 8 (.fork 3 2 51))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806481012_7080124010200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806481012_b080124010200000,
     True.intro⟩

public theorem win_2806481002_3000124010200010 : Winning 25 0x2806481002 0x3000124010200010 :=
  nodePacked 55 0 false
    [(0xf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 49 13 (.force 17 33 (.fork 18 16 30)))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1006082400882_7110020004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1006082400882_b110020004210000,
     True.intro⟩

public theorem win_2806481002_3080124010200000 : Winning 25 0x2806481002 0x3080124010200000 :=
  nodePacked 4 0 false
    [(0xf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 0 8 (.fork 3 2 51))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806481012_7080124010200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806481012_b080124010200000,
     True.intro⟩

public theorem win_2806481002_7000124010200000 : Winning 25 0x2806481002 0x7000124010200000 :=
  nodePacked 63 0 false
    [(0xf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 13 49 (.force 9 5 (.fork 3 6 51)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1040802681800_1110124014004000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1040802681800_1114124014000000,
     True.intro⟩

public theorem win_2806481002_b000124010200000 : Winning 25 0x2806481002 0xb000124010200000 :=
  nodePacked 62 0 false
    [(0xf7ee987e0976fe9, .force 42 2 (.force 24 27 (.fork 48 15 36))),
    (0x1001009008004, .force 49 13 (.force 17 33 (.fork 18 16 30)))]
    [4, 42, 55] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042810600880_1114124004001000,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042810600880_1110124006001000,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042810600880_1110124004005000,
     True.intro⟩

public theorem win_2806481010_1080124010200002 : Winning 25 0x2806481010 0x1080124010200002 :=
  nodePacked 61 0 false
    [(0xcf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 3 51 (.force 6 9 (.fork 7 5 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806481010_3080124010200000 : Winning 25 0x2806481010 0x3080124010200000 :=
  nodePacked 1 0 false
    [(0xf7eed87e0976fed, .force 24 27 (.fork 48 15 36)),
    (0x1001009008000, .force 0 8 (.fork 3 2 51))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806481012_7080124010200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806481012_b080124010200000,
     True.intro⟩

public theorem win_2806600840_8044400081208 : Winning 25 0x2806600840 0x8044400081208 :=
  nodePacked 46 0 false
    [(0x300000000000b1, .force 17 29 (.force 41 56 (.force 1 61 (.fork 33 45 49)))),
    (0xffc7bb93f995e506, .force 7 52 (.fork 5 4 53))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26008620104_8001407001011,
     True.intro⟩

public theorem win_2806600840_8444000081208 : Winning 25 0x2806600840 0x8444000081208 :=
  nodePacked 34 0 false
    [(0x7ef79990d997e5b7, .force 33 32 (.fork 41 45 56)),
    (0x8100220300000000, .force 29 17 (.force 5 53 (.fork 7 4 52)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06600840_8444020081208,
     True.intro⟩

public theorem win_2806600a00_8044400081048 : Winning 25 0x2806600a00 0x8044400081048 :=
  nodePacked 46 0 false
    [(0x300020000000001, .force 17 29 (.force 5 53 (.fork 13 1 49))),
    (0xfcf7b993f995e5b6, .fork 41 56 57)]
    [17] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_16042604800_10002e0000808088,
     True.intro⟩

public theorem win_2806600a00_8444000081048 : Winning 25 0x2806600a00 0x8444000081048 :=
  nodePacked 34 0 false
    [(0x7cf7b993d997e5b7, .fork 41 56 57),
    (0x8300020000000000, .force 29 17 (.force 5 53 (.fork 13 1 49)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06600a00_8444020081048,
     True.intro⟩

public theorem win_2807280001_1124018011000 : Winning 25 0x2807280001 0x1124018011000 :=
  nodePacked 60 1 false
    [(0xeff6ed91c0d0edb6, .force 51 3 (.fork 17 29 34)),
    (0x8000620060248, .force 40 20 (.force 8 56 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2807280001_1001124018010000 : Winning 25 0x2807280001 0x1001124018010000 :=
  nodePacked 12 1 false
    [(0x66eee997e096eee6, .force 8 4 (.fork 42 59 63)),
    (0x8800040000400110, .force 3 51 (.force 1 2 (.force 17 29 (.fork 49 13 33))))]
    [3, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807281001_1001124018010008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807281001_1011124018010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807281001_1101124018010000,
     True.intro⟩

public theorem win_2807281000_1000124018010008 : Winning 25 0x2807281000 0x1000124018010008 :=
  nodePacked 22 0 false
    [(0xeffeed87e0966ff7, .fork 48 15 36),
    (0x8000, .force 20 23 (.force 36 48 (.fork 52 4 7))),
    (0x1001000000000, .force 13 49 (.force 14 15 (.force 29 17 (.force 46 63 (.fork 30 18 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a240401_80400040b0028 : Winning 25 0x280a240401 0x80400040b0028 :=
  nodePacked 38 1 false
    [(0xed37e997f1d06046, .force 41 44 (.force 9 57 (.force 8 11 (.fork 4 12 55)))),
    (0x80000000000010, .force 41 44 (.force 39 36 (.force 9 57 (.force 11 8 (.fork 43 47 59))))),
    (0x1240120000008080, .force 39 36 (.force 4 55 (.force 8 12 (.force 43 47 (.fork 11 9 59))))),
    (0x1b00, .force 4 55 (.force 36 39 (.force 20 52 (.force 40 60 (.fork 44 32 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280a600840_124010009088 : Winning 25 0x280a600840 0x124010009088 :=
  nodePacked 60 0 false
    [(0xefffed9760060737, .force 23 20 (.force 31 19 (.fork 26 16 24))),
    (0x85994000, .force 13 49 (.force 5 53 (.force 9 1 (.force 8 10 (.fork 59 42 43)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_100a002604a00_e004004088088,
     True.intro⟩

public theorem win_280a600840_1000124010008088 : Winning 25 0x280a600840 0x1000124010008088 :=
  nodePacked 12 0 false
    [(0x1, .force 26 24 (.force 59 43 (.force 42 8 (.force 2 62 (.fork 10 14 58))))),
    (0xefffcc9720066736, .force 23 20 (.force 31 19 (.fork 26 16 24))),
    (0x10085990000, .force 29 17 (.force 63 46 (.force 59 43 (.fork 42 0 8))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a601840_1000124050008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a601840_1000324010008088,
     True.intro⟩

public theorem win_280a608001_8040004082488 : Winning 25 0x280a608001 0x8040004082488 :=
  nodePacked 58 1 false
    [(0x3000200000002, .force 5 53 (.force 29 17 (.force 20 23 (.force 60 40 (.force 30 45 (.force 31 28 (.force 63 47 (.force 46 12 (.fork 62 14 61))))))))),
    (0x53549190d1144904, .force 17 29 (.force 53 5 (.force 48 63 (.force 32 16 (.force 33 34 (.force 1 49 (.fork 41 45 61))))))),
    (0x20000000000270, .force 20 23 (.force 60 40 (.force 45 30 (.force 41 33 (.force 29 17 (.force 44 38 (.force 46 47 (.fork 12 28 63)))))))),
    (0x28800a4500001000, .force 53 5 (.force 63 48 (.force 31 47 (.force 29 17 (.force 30 28 (.force 60 45 (.fork 20 23 40))))))),
    (0x600020830000, .force 53 5 (.force 63 48 (.force 47 31 (.force 39 43 (.force 38 36 (.force 54 6 (.force 4 55 (.force 41 44 (.force 9 57 (.force 61 1 (.fork 62 50 60)))))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_1026008201204_10000700801b,
     True.intro⟩

public theorem win_280a610001_90000440e0008 : Winning 25 0x280a610001 0x90000440e0008 :=
  nodePacked 33 1 false
    [(0x7ff07bd0b190fff2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 41 45 (.force 53 5 (.fork 57 9 61))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0a610001_b0000440e0008,
     True.intro⟩

public theorem win_2812200248_1048124000401000 : Winning 25 0x2812200248 0x1048124000401000 :=
  nodePacked 57 0 false
    [(0xcd95ed97ed9fcd97, .force 53 5 (.fork 49 13 61)),
    (0x20000000002020, .force 29 17 (.force 31 30 (.force 26 16 (.force 15 48 (.force 63 47 (.force 23 43 (.fork 27 19 24))))))),
    (0x2002000000000000, .force 5 53 (.force 1 13 (.force 7 4 (.force 0 2 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2822281001_1000124090020008 : Winning 25 0x2822281001 0x1000124090020008 :=
  nodePacked 22 1 false
    [(0x6fffa9974d95eff6, .fork 63 42 46),
    (0x8000440000000000, .force 5 53 (.force 15 10 (.fork 13 14 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842601800_1100124014004000 : Winning 25 0x2842601800 0x1100124014004000 :=
  nodePacked 50 0 false
    [(0xec20ed07a80f876f, .force 20 23 (.force 49 13 (.force 52 7 (.force 48 51 (.fork 36 4 24))))),
    (0x2c0009001900090, .force 29 17 (.force 63 46 (.force 53 5 (.force 49 13 (.fork 48 51 58))))),
    (0xb000000002000, .force 52 7 (.force 23 20 (.force 29 17 (.force 63 46 (.force 43 3 (.force 47 39 (.fork 42 0 32)))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1046080500802_7110020004210000,
     True.intro⟩

public theorem win_2842601800_1104124014000000 : Winning 25 0x2842601800 0x1104124014000000 :=
  nodePacked 14 0 false
    [(0xeee8ed97a99f07ff, .fork 13 15 49),
    (0x300000000a000, .force 52 7 (.force 29 17 (.fork 46 62 63)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2842605800_1114124014000000,
     True.intro⟩

public theorem win_2842601800_1110124014000000 : Winning 25 0x2842601800 0x1110124014000000 :=
  nodePacked 48 0 false
    [(0x6acaad97899da7df, .force 29 17 (.force 53 5 (.fork 63 46 58))),
    (0x20020020, .force 13 49 (.force 14 15 (.force 20 23 (.force 62 46 (.force 42 2 (.force 0 63 (.fork 8 4 59))))))),
    (0x8420400000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 3 18 (.fork 51 19 50)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002842601800_1110124014004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002842601800_1114124014000000,
     True.intro⟩

public theorem win_2842604200_12401008b000 : Winning 25 0x2842604200 0x12401008b000 :=
  nodePacked 60 0 false
    [(0x2000000000000001, .force 26 18 (.force 62 46 (.force 42 2 (.force 10 58 (.fork 8 11 59))))),
    (0xfff09978d970dfa, .force 62 46 (.force 42 2 (.fork 63 0 61))),
    (0xc000e40020000004, .force 26 18 (.force 52 7 (.force 20 23 (.force 56 48 (.force 40 0 (.fork 24 8 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842604200_100012400008b000 : Winning 25 0x2842604200 0x100012400008b000 :=
  nodePacked 28 0 false
    [(0xefffed970d950dff, .fork 29 17 31),
    (0xa0020000, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842605000_1002124014000800 : Winning 25 0x2842605000 0x1002124014000800 :=
  nodePacked 56 0 false
    [(0x2efdad95899da7fd, .force 29 17 (.fork 46 62 63)),
    (0xc000400220020002, .force 15 13 (.force 7 52 (.force 5 53 (.force 4 6 (.fork 0 8 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842605000_1004124014000800 : Winning 25 0x2842605000 0x1004124014000800 :=
  nodePacked 56 0 false
    [(0xeef9ed97a99f07ff, .fork 13 15 49),
    (0x200000000a000, .force 29 17 (.fork 46 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2842605000_1102124014000000 : Winning 25 0x2842605000 0x1102124014000000 :=
  nodePacked 11 0 false
    [(0x2eecad95899da7fd, .force 29 17 (.fork 46 62 63)),
    (0xc001400220020002, .force 52 7 (.force 5 53 (.force 15 13 (.force 0 10 (.force 4 8 (.fork 20 23 36))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2842605800_1112124014000000,
     True.intro⟩

public theorem win_2842605000_1104124014000000 : Winning 25 0x2842605000 0x1104124014000000 :=
  nodePacked 11 0 false
    [(0xeee8ed97a99f07ff, .fork 13 15 49),
    (0x300000000a000, .force 52 7 (.force 29 17 (.fork 46 62 63)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2842605800_1114124014000000,
     True.intro⟩

public theorem win_284a210001_80200044e0008 : Winning 25 0x284a210001 0x80200044e0008 :=
  nodePacked 60 1 false
    [(0xeed6ddd5b19073d6, .force 5 53 (.fork 15 10 45)),
    (0x20200200008420, .force 48 32 (.force 56 52 (.force 40 20 (.force 42 63 (.fork 8 24 59)))))]
    [11, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040824c11000_880040022e0008,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040824c11000_80040022e0009,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040824c11000_80040022e0018,
     True.intro⟩

end TicTacToe.Qubic
