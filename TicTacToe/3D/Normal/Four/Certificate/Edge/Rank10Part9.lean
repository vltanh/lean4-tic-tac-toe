module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2a426400410_820000802b121 : Winning 23 0x2a426400410 0x820000802b121 :=
  nodePacked 14 1 false
    [(0xedb3dd0b91bd08ce, .force 9 57 (.fork 38 36 50)),
    (0x40000000, .force 60 3 (.fork 38 36 50)),
    (0x1244005000000000, .force 30 18 (.fork 28 19 31))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a426404410_820000802b321,
     True.intro⟩

public theorem win_2a426404010_820000802b121 : Winning 23 0x2a426404010 0x820000802b121 :=
  nodePacked 10 1 false
    [(0xedb3dd0b91bd08ce, .force 9 57 (.fork 38 36 50)),
    (0x40000000, .force 60 3 (.fork 38 36 50)),
    (0x1244005000000000, .force 30 18 (.fork 28 19 31))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a426404410_820000802b321,
     True.intro⟩

public theorem win_2a426404010_820000802b501 : Winning 23 0x2a426404010 0x820000802b501 :=
  nodePacked 5 1 false
    [(0xedb3dd0b91bd08ce, .force 9 57 (.fork 38 36 50)),
    (0x200, .force 11 56 (.fork 7 6 52)),
    (0x40000000, .force 60 3 (.fork 7 6 52)),
    (0x1244005000000000, .force 30 18 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a524240800_21080000080b8021 : Winning 23 0x2a524240800 0x21080000080b8021 :=
  nodePacked 10 1 false
    [(0xdaf77952535073d6, .fork 42 47 58),
    (0x400840000000008, .force 35 33 (.fork 38 36 44))]
    [23, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c00_21080000088b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c00_21080000880b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240c00_21080008080b8021,
     True.intro⟩

public theorem win_2a524240800_21080000088b8001 : Winning 23 0x2a524240800 0x21080000088b8001 :=
  nodePacked 31 1 false
    [(0xdef7dd50535073d6, .fork 33 35 45),
    (0x8, .force 35 33 (.fork 47 42 43)),
    (0x200200000400, .force 5 53 (.fork 30 22 28))]
    [5, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a5a4240800_21080000088b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a5a4240800_21080008088b8001,
     True.intro⟩

public theorem win_2a524240800_21080000880b8001 : Winning 23 0x2a524240800 0x21080000880b8001 :=
  nodePacked 23 1 false
    [(0xdef77952130073d6, .force 47 42 (.fork 22 20 30)),
    (0x8, .force 35 33 (.fork 47 42 43)),
    (0x40040500400, .force 5 53 (.fork 33 35 45))]
    [5, 35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40800_21080000880b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40800_21080008880b8001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524a40800_21088000880b8001,
     True.intro⟩

public theorem win_2a524240800_21080008080b8001 : Winning 23 0x2a524240800 0x21080008080b8001 :=
  nodePacked 3 1 false
    [(0xcef7fd52131073d6, .fork 22 30 60),
    (0x1000000040400400, .force 5 53 (.fork 33 45 48))]
    [5, 23, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240808_21080008080b8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240808_21080008088b8001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a524240808_21080008880b8001,
     True.intro⟩

public theorem win_2a524280800_2108000008078021 : Winning 23 0x2a524280800 0x2108000008078021 :=
  nodePacked 10 1 false
    [(0xdaf7795ad3d073de, .fork 42 47 58),
    (0x400840000000000, .fork 33 35 45)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a814a01040_104800408a480008 : Winning 23 0x2a814a01040 0x104800408a480008 :=
  nodePacked 57 0 false
    [(0xcd95fd176117ef95, .force 53 5 (.fork 61 1 49)),
    (0x2022000000000022, .force 47 43 (.force 33 45 (.fork 32 34 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d004e02002_208100200010d808 : Winning 23 0x2d004e02002 0x208100200010d808 :=
  nodePacked 7 0 false
    [(0x8f3e9d0fbb0b0005, .force 18 30 (.force 5 9 (.fork 6 4 54))),
    (0x5040600040000150, .force 9 5 (.force 31 16 (.force 19 27 (.fork 25 28 57)))),
    (0x620, .force 6 54 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d004e02082_208100200014d808,
     True.intro⟩

public theorem win_2d004e02002_208100200014d008 : Winning 23 0x2d004e02002 0x208100200014d008 :=
  nodePacked 33 0 false
    [(0x220000220204a1, .force 11 56 (.force 35 44 (.force 43 47 (.force 27 59 (.fork 31 16 19))))),
    (0xdd5cfd0dd9090154, .force 9 5 (.force 25 57 (.fork 17 29 49))),
    (0x200000000000200, .force 6 54 (.force 35 44 (.force 43 47 (.force 34 32 (.fork 42 40 46)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d204e02002_208100200014d808,
     True.intro⟩

public theorem win_30c06a48000_10080000015b0009 : Winning 23 0x30c06a48000 0x10080000015b0009 :=
  nodePacked 28 1 false
    [(0x2, .force 2 50 (.force 38 44 (.fork 42 43 46))),
    (0x2000000000004, .force 1 61 (.force 32 33 (.fork 44 36 38))),
    (0xedb5eca0e8007ff0, .force 32 33 (.fork 44 36 38)),
    (0x104100000000, .force 48 37 (.force 11 56 (.force 42 43 (.force 8 59 (.fork 9 10 57))))),
    (0x40001200000000, .force 57 9 (.force 38 44 (.fork 50 2 14)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c16a48000_12080000015b0009,
     True.intro⟩

public theorem win_30c06a48000_12080000005b0009 : Winning 23 0x30c06a48000 0x12080000005b0009 :=
  nodePacked 54 1 false
    [(0x2, .force 2 50 (.force 56 11 (.fork 24 8 27))),
    (0x4, .force 1 61 (.force 56 11 (.fork 24 8 27))),
    (0xecb6fcf2f00076f0, .force 24 27 (.fork 56 8 11)),
    (0x101000008000900, .force 32 33 (.fork 44 36 38)),
    (0x100000000, .force 48 37 (.force 56 11 (.fork 24 8 27)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_106a422880040_8008e84800001208,
     True.intro⟩

public theorem win_3a040620440_1048200408108021 : Winning 23 0x3a040620440 0x1048200408108021 :=
  nodePacked 57 1 false
    [(0xedb7dc5b958d799e, .fork 25 9 29),
    (0x22000200, .force 42 43 (.fork 26 18 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_50406e08002_10080200081a000d : Winning 23 0x50406e08002 0x10080200081a000d :=
  nodePacked 35 4 false
    [(0xedb678d0b1017ff0, .force 18 30 (.force 32 33 (.fork 37 47 48))),
    (0x800340040000, .force 16 31 (.force 38 46 (.force 55 4 (.force 7 39 (.fork 37 48 52))))),
    (0x1002000000000, .force 38 46 (.force 55 4 (.force 39 7 (.force 47 43 (.fork 31 16 63)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c06e08002_10480200081a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c06e08002_12080200081a000d,
     True.intro⟩

public theorem win_50406e08002_104802000812000d : Winning 23 0x50406e08002 0x104802000812000d :=
  nodePacked 57 4 false
    [(0xe0b7f8f3f1053ab0, .force 58 10 (.fork 59 8 56)),
    (0x500000000004540, .force 31 16 (.force 47 63 (.fork 37 32 48))),
    (0x800000800000000, .force 19 28 (.force 37 48 (.force 49 13 (.fork 53 5 61))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1044426c00210_800048000024114d,
     True.intro⟩

public theorem win_50406e08002_120802000812000d : Winning 23 0x50406e08002 0x120802000812000d :=
  nodePacked 54 4 false
    [(0xedb7b8b3f1057fb0, .fork 38 6 46),
    (0x404800000040, .force 19 28 (.force 37 48 (.force 5 53 (.fork 13 9 49))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_10a6020700204_800044100080105b,
     True.intro⟩

public theorem win_50806e08002_10080200081a000d : Winning 23 0x50806e08002 0x10080200081a000d :=
  nodePacked 34 4 false
    [(0xedb678d0b1017ff0, .force 18 30 (.force 32 33 (.fork 37 47 48))),
    (0x800340040000, .force 16 31 (.force 38 46 (.force 55 4 (.force 7 39 (.fork 37 48 52))))),
    (0x1002000000000, .force 38 46 (.force 55 4 (.force 39 7 (.force 47 43 (.fork 31 16 63)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c06e08002_10480200081a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c06e08002_12080200081a000d,
     True.intro⟩

public theorem win_50806e08002_104802000818000d : Winning 23 0x50806e08002 0x104802000818000d :=
  nodePacked 57 4 false
    [(0xe0b7f8f3f1053ab0, .force 58 10 (.fork 59 8 56)),
    (0xd00000400004540, .force 17 29 (.force 49 33 (.fork 37 13 48)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1044426c00012_800048000024114d,
     True.intro⟩

public theorem win_50806e08002_120802000818000d : Winning 23 0x50806e08002 0x120802000818000d :=
  nodePacked 54 4 false
    [(0xedb4f8d5d1015ff0, .force 17 29 (.force 49 33 (.fork 37 13 48))),
    (0x3002220042000, .force 58 10 (.force 50 62 (.fork 38 6 14)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_10a6020700104_800044100080105b,
     True.intro⟩

public theorem win_5081e401001_8000081bd0008 : Winning 23 0x5081e401001 0x8000081bd0008 :=
  nodePacked 17 1 false
    [(0x2800020000000902, .force 2 62 (.force 10 58 (.force 14 6 (.fork 15 5 13)))),
    (0xd7f6f0f56000e6f4, .force 43 41 (.fork 59 8 11))]
    [33, 43, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5081e421001_8000281bd0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5081e421001_8080081bd0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5081e421001_9000081bd0008,
     True.intro⟩

public theorem win_5081e401001_8080081b90008 : Winning 23 0x5081e401001 0x8080081b90008 :=
  nodePacked 63 1 false
    [(0x77f7f2f76000eee6, .fork 8 4 59),
    (0x800000000020110, .force 18 30 (.force 62 2 (.fork 60 44 61)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_1023808411009_1000110117180100,
     True.intro⟩

public theorem win_50c06e08000_10080200081a000d : Winning 23 0x50c06e08000 0x10080200081a000d :=
  nodePacked 1 4 false
    [(0xedb678d0b1017ff0, .force 18 30 (.force 32 33 (.fork 37 47 48))),
    (0x800340040000, .force 16 31 (.force 38 46 (.force 55 4 (.force 7 39 (.fork 37 48 52))))),
    (0x1002000000000, .force 38 46 (.force 55 4 (.force 39 7 (.force 47 43 (.fork 31 16 63)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c06e08002_10480200081a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c06e08002_12080200081a000d,
     True.intro⟩

public theorem win_50c06e08000_10480200081a0009 : Winning 23 0x50c06e08000 0x10480200081a0009 :=
  nodePacked 57 1 false
    [(0x2, .force 2 62 (.fork 18 30 50)),
    (0xadb3f8f3b1017ff0, .force 18 30 (.fork 2 50 62)),
    (0x4004000040040000, .force 16 31 (.force 58 10 (.fork 59 8 56)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1044426c00202_800048000024114d,
     True.intro⟩

public theorem win_50c06e08000_12080200081a0009 : Winning 23 0x50c06e08000 0x12080200081a0009 :=
  nodePacked 54 1 false
    [(0x2, .force 2 62 (.fork 18 30 50)),
    (0xadb3f8f3b1017ff0, .force 18 30 (.fork 2 50 62)),
    (0x4004000040040000, .force 16 31 (.fork 38 6 46))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_1066420a80040_8088480a02001208,
     True.intro⟩

public theorem win_52a06c08000_8401888080040108 : Winning 23 0x52a06c08000 0x8401888080040108 :=
  nodePacked 53 0 false
    [(0x7bde7255790b7ed7, .fork 21 5 20),
    (0x300020, .force 41 45 (.force 44 38 (.fork 32 34 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_56003c21000_1048100410110081 : Winning 23 0x56003c21000 0x1048100410110081 :=
  nodePacked 57 1 false
    [(0xedb7009aec2ced7e, .force 32 47 (.fork 41 9 43)),
    (0xea0100000200, .force 48 36 (.fork 26 15 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_56016800102_1802120000701001 : Winning 23 0x56016800102 0x1802120000701001 :=
  nodePacked 3 2 false
    [(0xe6fde89fe00feef4, .fork 24 27 56),
    (0x100000009000000, .force 43 63 (.force 47 32 (.fork 39 35 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_56021a40040_8021481200001208 : Winning 23 0x56021a40040 0x8021481200001208 :=
  nodePacked 58 0 false
    [(0x7b9eb28dde0bedb7, .fork 22 20 54),
    (0x40000000500000, .force 26 10 (.fork 25 17 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_56021a40200_8021481200001048 : Winning 23 0x56021a40200 0x8021481200001048 :=
  nodePacked 58 0 false
    [(0x72dcb28ddc59ecb5, .force 25 17 (.fork 8 56 59)),
    (0x902000002020102, .force 22 20 (.fork 26 10 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_5624c020020_1048208400108401 : Winning 23 0x5624c020020 0x1048208400108401 :=
  nodePacked 57 1 false
    [(0x202200000020000e, .force 41 43 (.fork 25 9 24)),
    (0xcd95da19b3cd7bd0, .force 49 1 (.fork 53 21 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_5624c020020_1208208400108401 : Winning 23 0x5624c020020 0x1208208400108401 :=
  nodePacked 54 1 false
    [(0xedb7da19b3a97b9e, .fork 22 6 18),
    (0x440040, .force 25 24 (.fork 21 29 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_61806602800_210800e000081208 : Winning 23 0x61806602800 0x210800e000081208 :=
  nodePacked 6 0 false
    [(0xd6f7f007f097c4b7, .force 27 24 (.fork 43 40 59)),
    (0x800090001000100, .force 2 62 (.fork 10 14 58))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61806602840_210800e008081208,
     True.intro⟩

public theorem win_61806602800_210800e008081008 : Winning 23 0x61806602800 0x210800e008081008 :=
  nodePacked 15 0 false
    [(0x8000800000070041, .force 9 57 (.fork 8 10 59)),
    (0x5ef77907719045b6, .force 31 16 (.fork 63 0 47)),
    (0x80000000, .force 23 20 (.force 8 59 (.fork 9 10 57)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6180660a800_210800e008081208,
     True.intro⟩

public theorem win_62800e18001_808800000418008e : Winning 23 0x62800e18001 0x808800000418008e :=
  nodePacked 59 4 false
    [(0x7757f9d7fb067b50, .fork 5 10 53),
    (0x20000000000420, .fork 32 47 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_62800e18001_880800000418008e : Winning 23 0x62800e18001 0x880800000418008e :=
  nodePacked 55 4 false
    [(0x777679d6fb067f70, .fork 32 47 48),
    (0x1800100000000, .fork 38 4 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_6282a018008_8000b88084201000 : Winning 23 0x6282a018008 0x8000b88084201000 :=
  nodePacked 46 0 false
    [(0x6fef0157419e6777, .force 7 11 (.fork 22 52 60)),
    (0x10000010000880, .force 60 22 (.force 51 19 (.fork 57 9 54))),
    (0x400000, .force 11 7 (.force 9 57 (.fork 8 10 59)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_63883020009_1001110704211000,
     True.intro⟩

public theorem win_62c83040002_80001042b000d : Winning 23 0x62c83040002 0x80001042b000d :=
  nodePacked 48 4 false
    [(0xfff6a99278d0fff0, .fork 38 44 46),
    (0x504000000000, .force 13 49 (.fork 9 5 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_10002064a9001_822201824000a : Winning 23 0x10002064a9001 0x822201824000a :=
  nodePacked 61 2 false
    [(0x4644004400006644, .force 32 16 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x8992dd99e1910990, .force 14 13 (.force 38 50 (.force 6 54 (.fork 10 2 5)))),
    (0x1020000000000000, .force 5 10 (.force 14 13 (.force 4 8 (.force 6 7 (.fork 38 50 54)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_10680822c0009_880880020c418004,
     True.intro⟩

public theorem win_10002064a9001_8222018240028 : Winning 23 0x10002064a9001 0x8222018240028 :=
  nodePacked 53 1 false
    [(0x7354d1dde1116ac4, .force 1 49 (.force 58 63 (.force 42 10 (.fork 8 4 59)))),
    (0x110, .force 14 13 (.force 58 63 (.force 10 42 (.force 6 2 (.fork 38 50 54))))),
    (0x8c820c0000800400, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200210460920a_d020002032841,
     True.intro⟩

public theorem win_100020e204860_200000102b20e : Winning 23 0x100020e204860 0x200000102b20e :=
  nodePacked 0 4 false
    [(0xfffcfffc70dc0590, .fork 16 31 32),
    (0x180010000, .force 4 7 (.fork 38 50 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000302204039_200200007b202 : Winning 23 0x1000302204039 0x200200007b202 :=
  nodePacked 19 2 false
    [(0xfff4ffd0fdd00dc4, .fork 35 34 51),
    (0x8000c00000000, .force 22 28 (.force 60 41 (.fork 20 23 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000302204219_200200007b022 : Winning 23 0x1000302204219 0x200200007b022 :=
  nodePacked 19 2 false
    [(0xfff4ffd0fdd00dc4, .fork 35 34 51),
    (0x8000c00000000, .force 41 57 (.fork 22 28 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000302284019_200200007b022 : Winning 23 0x1000302284019 0x200200007b022 :=
  nodePacked 9 2 false
    [(0xfff4ffd0fdd00dc4, .fork 35 34 51),
    (0x8000c00000000, .force 41 57 (.fork 22 28 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000302284019_200200007b202 : Winning 23 0x1000302284019 0x200200007b202 :=
  nodePacked 5 2 false
    [(0xfff4ffd0fdd00dc4, .fork 35 34 51),
    (0x8000c00000000, .force 22 28 (.force 60 41 (.fork 20 23 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402409c11_80044c0008001e0 : Winning 23 0x1000402409c11 0x80044c0008001e0 :=
  nodePacked 55 1 false
    [(0xf778bb1bf93f020e, .force 37 26 (.fork 13 14 49)),
    (0x6002004006000, .force 36 24 (.force 19 28 (.force 17 51 (.fork 16 18 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402409c11_88044c0000001e0 : Winning 23 0x1000402409c11 0x88044c0000001e0 :=
  nodePacked 23 1 false
    [(0x7770bb1bf93f020e, .force 37 26 (.fork 13 14 49)),
    (0x6002004006000, .force 36 24 (.fork 20 21 52)),
    (0x8000000000000000, .force 51 17 (.force 37 26 (.fork 13 14 49)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402c09c11_88844c0000001e0,
     True.intro⟩

public theorem win_1000408407809_4024007048204 : Winning 23 0x1000408407809 0x4024007048204 :=
  nodePacked 57 1 false
    [(0xfdf2cd90608005f2, .force 32 16 (.force 35 33 (.fork 51 17 19))),
    (0x202390390000, .force 59 43 (.force 58 56 (.force 63 53 (.fork 51 17 55)))),
    (0x8000000020000, .force 43 59 (.force 63 23 (.force 29 46 (.force 53 58 (.fork 61 45 49)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym125 (by decide +kernel) (by decide +kernel) win_1062822024030_800870020b101,
     transportedSparse sym125 (by decide +kernel) (by decide +kernel) win_1062822024030_800070820b101,
     True.intro⟩

public theorem win_1000408407809_4024807048004 : Winning 23 0x1000408407809 0x4024807048004 :=
  nodePacked 44 1 false
    [(0xfffaedb3f0bb00a2, .force 9 6 (.fork 8 4 10)),
    (0x550, .force 32 16 (.force 40 36 (.fork 60 20 28)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010842005889_100124005448140,
     True.intro⟩

public theorem win_1000408407809_4124007048004 : Winning 23 0x1000408407809 0x4124007048004 :=
  nodePacked 35 1 false
    [(0xfdf2edb3f0b105f2, .fork 51 17 19),
    (0x2080000000a0000, .force 9 6 (.fork 8 4 10))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c08407809_4124007048204,
     True.intro⟩

public theorem win_1000418601409_100400000704c044 : Winning 23 0x1000418601409 0x100400000704c044 :=
  nodePacked 38 1 false
    [(0x6ffa9bbba09b2bb2, .fork 42 46 63),
    (0x8000440000000000, .fork 4 8 55)]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004418601409_100400004704c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004418601409_100420000704c044,
     True.intro⟩

public theorem win_1000418601409_1004000047048044 : Winning 23 0x1000418601409 0x1004000047048044 :=
  nodePacked 45 1 false
    [(0x6ffad3bba00b2bb2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 32 16 (.force 35 33 (.fork 51 17 19)))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1018042281409_10800000d448b00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1018042281409_10802000d448300,
     True.intro⟩

public theorem win_1000418601409_1004004007048044 : Winning 23 0x1000418601409 0x1004004007048044 :=
  nodePacked 14 1 false
    [(0x6ffad3bba00b2bb2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 32 16 (.force 35 33 (.fork 51 17 19)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000418605409_1004004047048044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000418605409_1004204007048044,
     True.intro⟩

public theorem win_1000418601409_1004200007048044 : Winning 23 0x1000418601409 0x1004200007048044 :=
  nodePacked 30 1 false
    [(0x6ffa9bbb009b2bb2, .force 29 31 (.fork 63 42 46)),
    (0x80004400a0000000, .force 32 16 (.force 35 33 (.fork 51 17 19)))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000458601409_100420000704c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000458601409_1004204007048044,
     True.intro⟩

public theorem win_1000441281109_8008001004470012 : Winning 23 0x1000441281109 0x8008001004470012 :=
  nodePacked 60 2 false
    [(0x6664fee9ba80eee4, .fork 56 40 52),
    (0x10000100000, .force 52 56 (.force 15 45 (.force 10 5 (.fork 9 6 11)))),
    (0x110000000000000, .force 20 40 (.force 15 45 (.force 10 5 (.fork 11 7 9))))]
    [33, 49, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_104040e684002_440400601104000d,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_104040e684002_44400601104000d,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_104040e684002_40400701104000d,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_104040e684002_40400e01104000d,
     True.intro⟩

public theorem win_1000442780012_4100010851105 : Winning 23 0x1000442780012 0x4100010851105 :=
  nodePacked 60 3 false
    [(0x2000020000000008, .fork 52 36 56),
    (0xcffaedfbad02eee0, .fork 41 3 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1000442780012_1004000010851105 : Winning 23 0x1000442780012 0x1004000010851105 :=
  nodePacked 44 3 false
    [(0xf7aedb3ad02eee8, .force 41 61 (.fork 38 35 55)),
    (0x2080024800000000, .force 17 29 (.force 52 36 (.force 49 33 (.fork 37 7 13)))),
    (0xc000000000000000, .force 38 55 (.fork 41 35 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000442780102_4100010851015 : Winning 23 0x1000442780102 0x4100010851015 :=
  nodePacked 60 3 false
    [(0x2000020000000008, .force 52 56 (.force 15 45 (.fork 37 7 26))),
    (0xcffaedfbad02eee0, .fork 41 3 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1000442780102_1004000010851015 : Winning 23 0x1000442780102 0x1004000010851015 :=
  nodePacked 44 3 false
    [(0x47faa9b38d02eee8, .force 42 59 (.force 38 46 (.fork 41 35 61))),
    (0x2000020020000000, .force 42 59 (.force 46 38 (.force 47 45 (.force 37 32 (.force 5 53 (.fork 13 9 49)))))),
    (0x8800444800000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000451221009_80880010064d0000 : Winning 23 0x1000451221009 0x80880010064d0000 :=
  nodePacked 59 1 false
    [(0x6666eeeba880eee6, .force 8 4 (.force 60 44 (.fork 40 20 56))),
    (0x1010110000100110, .force 9 6 (.force 1 2 (.force 29 31 (.force 61 41 (.fork 13 5 45))))),
    (0x100000000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000451221009_88080010064d0000 : Winning 23 0x1000451221009 0x88080010064d0000 :=
  nodePacked 55 1 false
    [(0x7776fbaba890eee6, .fork 4 8 38),
    (0x10, .force 1 2 (.force 33 49 (.force 35 32 (.force 44 60 (.fork 41 38 61))))),
    (0x44000000000, .force 8 4 (.force 60 44 (.fork 56 40 52)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002a82610401_4290400040e2008,
     True.intro⟩

public theorem win_1000603025028_c001008048445 : Winning 23 0x1000603025028 0xc001008048445 :=
  nodePacked 39 1 false
    [(0x22002000002002, .force 29 21 (.force 63 46 (.force 35 32 (.fork 43 23 47)))),
    (0xffd0ff49d4d90b90, .force 21 29 (.force 37 53 (.fork 49 1 13))),
    (0x20200000, .force 1 49 (.force 9 13 (.force 41 57 (.force 35 32 (.force 44 38 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100080062c205_c0444040d0008 : Winning 23 0x100080062c205 0xc0444040d0008 :=
  nodePacked 46 1 false
    [(0xfff2bbb3f9902992, .fork 10 5 6),
    (0x20, .force 12 13 (.force 8 4 (.fork 10 6 11))),
    (0x40, .force 12 13 (.force 8 4 (.fork 10 5 11))),
    (0x1000, .force 25 29 (.fork 10 5 6)),
    (0x2000000, .force 12 13 (.force 8 4 (.fork 10 5 6)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1054010808291_1010103100701020,
     True.intro⟩

public theorem win_100080268400d_c024414040802 : Winning 23 0x100080268400d 0xc024414040802 :=
  nodePacked 56 4 false
    [(0x3ef2f9b3e993b7f0, .fork 42 62 63),
    (0xc000000000000000, .force 20 23 (.fork 60 40 52))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_206001400188b_10000200268a224,
     True.intro⟩

end TicTacToe.Qubic
