module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1404409801_10004461000000c0 : Winning 25 0x1404409801 0x10004461000000c0 :=
  nodePacked 47 1 false
    [(0xe6e63b0af0bd662e, .force 4 8 (.force 24 48 (.force 51 17 (.fork 27 25 39)))),
    (0x91900800b020110, .force 5 10 (.force 18 30 (.force 2 50 (.force 1 3 (.fork 13 9 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404409801_1000c460000000c0 : Winning 25 0x1404409801 0x1000c460000000c0 :=
  nodePacked 32 1 false
    [(0xeffe0b8afabe231a, .force 5 10 (.fork 48 16 24)),
    (0x4424, .force 4 8 (.fork 48 16 24)),
    (0x1200001010000, .force 44 40 (.force 5 10 (.force 18 30 (.force 2 50 (.force 1 3 (.fork 13 9 14))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504409801_1000d460000000c0,
     True.intro⟩

public theorem win_1406200029_804e100080100 : Winning 25 0x1406200029 0x804e100080100 :=
  nodePacked 47 1 false
    [(0x7ff77b0a79d670d6, .force 15 10 (.fork 31 16 63)),
    (0xa00, .force 31 16 (.fork 15 10 63)),
    (0x8000000080018400, .force 27 24 (.force 1 2 (.force 9 13 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1406200029_884e000080100 : Winning 25 0x1406200029 0x884e000080100 :=
  nodePacked 32 1 false
    [(0xfff6590071d67ed6, .force 35 33 (.fork 16 31 48)),
    (0x1000080018000, .force 27 24 (.force 1 2 (.force 17 29 (.fork 33 35 49)))),
    (0x220208000000, .force 15 10 (.fork 16 31 48))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1506200029_884e800080100,
     True.intro⟩

public theorem win_140640000d_9044001041002 : Winning 25 0x140640000d 0x9044001041002 :=
  nodePacked 52 4 false
    [(0x80010000300010, .force 41 60 (.force 7 37 (.fork 11 15 56))),
    (0xef60f8abf88befe0, .force 20 4 (.fork 60 40 41)),
    (0x1000020000000000, .force 4 20 (.force 7 37 (.force 5 6 (.fork 15 10 11))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_25022080c8_8004000421921,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_25022080c8_8004000421831,
     True.intro⟩

public theorem win_140640000d_d044001001002 : Winning 25 0x140640000d 0xd044001001002 :=
  nodePacked 49 4 false
    [(0x80000000104270, .force 60 41 (.force 30 18 (.force 15 45 (.force 7 11 (.fork 37 13 52))))),
    (0x10000208080, .force 41 60 (.force 57 9 (.force 28 19 (.force 30 18 (.force 61 53 (.force 29 31 (.fork 13 37 45))))))),
    (0xef60f88bf88f0d00, .force 37 13 (.force 52 7 (.force 20 4 (.fork 60 40 41)))),
    (0x2000, .force 60 41 (.force 30 18 (.force 15 45 (.force 5 10 (.force 7 11 (.force 4 6 (.fork 52 20 37))))))),
    (0x1000020000000000, .force 28 19 (.force 30 18 (.force 29 31 (.force 37 13 (.force 52 7 (.force 20 4 (.fork 21 17 23))))))),
    (0x10000000000000, .force 37 13 (.force 60 41 (.force 30 18 (.force 15 45 (.force 5 10 (.force 21 53 (.fork 20 23 40)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_24022081c8_8044000421811,
     True.intro⟩

public theorem win_1500409048_d46000000280 : Winning 25 0x1500409048 0xd46000000280 :=
  nodePacked 45 0 false
    [(0xefff0982bfbf6d37, .fork 60 30 41),
    (0x1000020040000000, .force 35 33 (.force 48 24 (.force 51 19 (.fork 0 16 17)))),
    (0x800000000, .force 41 60 (.force 14 13 (.force 10 2 (.force 48 24 (.fork 0 5 16)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1502001019_d46000000102 : Winning 25 0x1502001019 0xd46000000102 :=
  nodePacked 45 2 false
    [(0xfffe0982fcfeeee4, .fork 48 16 24),
    (0x1020001010000, .force 35 33 (.fork 51 17 19))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20280c8809_d6410082,
     True.intro⟩

public theorem win_1502009005_d46000002008 : Winning 25 0x1502009005 0xd46000002008 :=
  nodePacked 45 1 false
    [(0xfffe0b80fcfe4ff2, .force 35 33 (.fork 48 16 24)),
    (0x1000201010000, .force 4 8 (.force 60 30 (.fork 20 40 52)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20280c900c_d6412001,
     True.intro⟩

public theorem win_1502205001_d46000002010 : Winning 25 0x1502205001 0xd46000002010 :=
  nodePacked 45 1 false
    [(0xfff70982dddd8fee, .fork 17 29 51),
    (0x8020020020000, .force 35 33 (.fork 48 16 24))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_6051809800_8e494080,
     True.intro⟩

public theorem win_1504005009_c46080008400 : Winning 25 0x1504005009 0xc46080008400 :=
  nodePacked 63 1 false
    [(0x7ffe0b8a7afe2bf6, .fork 48 16 24),
    (0x1200001010000, .force 44 40 (.force 51 17 (.fork 35 19 33)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym150 (by decide +kernel) (by decide +kernel) win_24000658024_120220002008b,
     True.intro⟩

public theorem win_1504005009_d46000008400 : Winning 25 0x1504005009 0xd46000008400 :=
  nodePacked 45 1 false
    [(0x7ffe09827afe2bf6, .fork 48 16 24),
    (0x1020001010000, .force 35 33 (.fork 51 17 19))]
    [31, 35, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2008151089_800084e88020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2008151089_94e88020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2008151089_8000000084e88020,
     True.intro⟩

public theorem win_1504005009_8000c46000008400 : Winning 25 0x1504005009 0x8000c46000008400 :=
  nodePacked 31 1 false
    [(0x7ffe0b8a7bde2bf6, .fork 16 21 48),
    (0x1200000210000, .force 44 40 (.force 51 17 (.fork 35 19 33)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1584005009_8000d46000008400,
     True.intro⟩

public theorem win_1504009005_84e800004008 : Winning 25 0x1504009005 0x84e800004008 :=
  nodePacked 43 1 false
    [(0xfff66102fafc2ff2, .force 51 17 (.fork 48 16 24)),
    (0x1020001030000, .force 44 40 (.force 18 50 (.force 30 22 (.fork 60 28 45))))]
    [44, 51] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2001839003_9e282008,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2001839003_800008e282008,
     True.intro⟩

public theorem win_1506200021_84e800020100 : Winning 25 0x1506200021 0x84e800020100 :=
  nodePacked 43 1 false
    [(0xfffe610279dcfede, .fork 16 31 48),
    (0x1000080010000, .force 27 24 (.force 11 59 (.force 41 56 (.force 40 44 (.force 1 61 (.fork 9 13 57)))))),
    (0x20000000000, .force 44 40 (.fork 16 31 48))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_16008440a08_900020807000140,
     True.intro⟩

public theorem win_1506200021_884e800000100 : Winning 25 0x1506200021 0x884e800000100 :=
  nodePacked 43 1 false
    [(0xfef6620270d67ed6, .force 44 40 (.fork 16 31 48)),
    (0x1000080018000, .force 27 24 (.force 11 59 (.force 41 56 (.force 40 44 (.force 1 61 (.fork 9 13 57)))))),
    (0x100010009000000, .force 15 10 (.fork 16 31 48))]
    [3, 19, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_16008440a08_100020807001101,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_16008440a08_100020807001110,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_16008440a08_900020807001100,
     True.intro⟩

public theorem win_1582009001_d46000012000 : Winning 25 0x1582009001 0xd46000012000 :=
  nodePacked 45 1 false
    [(0xfff6090270f04ffe, .force 24 48 (.force 51 17 (.fork 27 26 39))),
    (0x902800d0e0000, .force 35 33 (.force 4 8 (.force 60 30 (.fork 20 40 52))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2851809008_10008e490080,
     True.intro⟩

public theorem win_1800519008_1011110100080001 : Winning 25 0x1800519008 0x1011110100080001 :=
  nodePacked 56 1 false
    [(0xeeeee0e67b066776, .force 11 7 (.force 26 41 (.fork 21 23 31))),
    (0x20084a00880, .force 6 9 (.force 38 54 (.force 39 37 (.fork 51 25 27)))),
    (0xc0000000000, .force 11 7 (.force 21 23 (.fork 26 31 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180060900c_8ce000000022 : Winning 25 0x180060900c 0x8ce000000022 :=
  nodePacked 32 0 false
    [(0xeffe3100fe9b4dd1, .force 41 60 (.force 48 24 (.fork 33 18 34))),
    (0x200, .force 13 14 (.force 48 24 (.fork 33 18 34))),
    (0x1000201042000, .force 9 6 (.force 19 51 (.force 25 28 (.fork 41 57 60)))),
    (0x1000020000000000, .force 40 44 (.force 48 24 (.fork 33 18 34))),
    (0x400000000000, .force 34 33 (.force 19 51 (.force 28 25 (.fork 44 40 60))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_190060900c_8ce400000022,
     True.intro⟩

public theorem win_1802001069_8006000402282 : Winning 25 0x1802001069 0x8006000402282 :=
  nodePacked 52 2 false
    [(0xffe7ff87fdafcc04, .fork 4 8 20),
    (0x100110, .force 48 24 (.force 33 18 (.fork 32 16 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802201089_e000482050 : Winning 25 0x1802201089 0xe000482050 :=
  nodePacked 54 1 false
    [(0xffbeff00b890cf26, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x1000745070000, .force 1 2 (.force 15 11 (.force 41 61 (.force 57 9 (.force 60 51 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802201089_1000e000480140 : Winning 25 0x1802201089 0x1000e000480140 :=
  nodePacked 54 1 false
    [(0xfeaefe00b890ee36, .force 48 24 (.force 33 18 (.fork 32 16 34))),
    (0x101010745070000, .force 1 2 (.force 15 11 (.force 41 61 (.force 9 57 (.fork 5 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802208019_802e200000300 : Winning 25 0x1802208019 0x802e200000300 :=
  nodePacked 45 1 false
    [(0x2422, .force 11 7 (.force 60 30 (.fork 20 40 52))),
    (0xefe7dc05bdcf58c4, .force 10 5 (.force 60 30 (.fork 20 40 52))),
    (0x1010010040100000, .force 29 17 (.force 13 61 (.force 12 14 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802208019_822e000000300 : Winning 25 0x1802208019 0x822e000000300 :=
  nodePacked 33 1 false
    [(0x2000020020426, .force 11 7 (.force 48 18 (.fork 32 16 34))),
    (0xfff5dd05dddd78c0, .force 10 5 (.force 1 2 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802e08008_802e208100000 : Winning 25 0x1802e08008 0x802e208100000 :=
  nodePacked 45 0 false
    [(0x20020001, .force 63 43 (.force 31 47 (.force 26 16 (.fork 30 18 60)))),
    (0xedb7dc0505057ff6, .force 30 60 (.force 28 19 (.fork 29 17 31))),
    (0x12400100d0080000, .force 29 17 (.force 13 61 (.force 12 14 (.fork 63 43 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1802e08008_822e008100000 : Winning 25 0x1802e08008 0x822e008100000 :=
  nodePacked 33 0 false
    [(0xfff0dd05c4007ff7, .force 18 48 (.force 19 28 (.fork 17 16 29))),
    (0x5000000050000, .force 63 43 (.force 31 47 (.force 28 19 (.fork 29 17 30)))),
    (0x20000310a0000, .force 48 18 (.force 63 43 (.force 32 34 (.fork 0 16 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1804209018_8000126200000801 : Winning 25 0x1804209018 0x8000126200000801 :=
  nodePacked 45 1 false
    [(0x7ff6cd05f0d767e6, .force 51 19 (.force 27 39 (.fork 24 25 48))),
    (0x900800b080000, .force 20 52 (.force 22 23 (.fork 30 18 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1804209018_8000326000000801 : Winning 25 0x1804209018 0x8000326000000801 :=
  nodePacked 33 1 false
    [(0x7ffe0d85fadb67e6, .fork 48 18 24),
    (0x1000000040000, .force 51 19 (.force 20 52 (.force 16 31 (.force 27 39 (.fork 24 25 28))))),
    (0x1000000, .force 20 52 (.force 22 23 (.fork 18 30 48)))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a04209018_8000726000000801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a04209018_8000b26000000801,
     True.intro⟩

public theorem win_1806401201_1126200014000 : Winning 25 0x1806401201 0x1126200014000 :=
  nodePacked 45 1 false
    [(0xfff6cd85e9b6a9b2, .force 3 6 (.fork 19 28 51)),
    (0x404, .force 19 28 (.fork 3 6 51)),
    (0x8000010080048, .force 18 30 (.force 8 4 (.force 10 11 (.fork 42 58 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1806401201_1326000014000 : Winning 25 0x1806401201 0x1326000014000 :=
  nodePacked 33 1 false
    [(0xfff60d85e8a6adb6, .force 19 28 (.fork 3 6 51)),
    (0x8000011180048, .force 8 4 (.force 10 11 (.fork 42 58 59)))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a06401201_1726000014000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a06401201_1b26000014000,
     True.intro⟩

public theorem win_180ae00008_802e004108000 : Winning 25 0x180ae00008 0x802e004108000 :=
  nodePacked 48 0 false
    [(0xfef2dd05610737f7, .fork 19 28 31),
    (0x200090080000, .force 33 18 (.force 63 43 (.force 32 34 (.fork 0 16 42))))]
    [11, 14, 33, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5008708101_1042107801000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5008708101_3042007801000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5008708101_1042007801400,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5008708101_1042007803000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5008708101_1842007801000,
     True.intro⟩

public theorem win_180ae00008_802e011100000 : Winning 25 0x180ae00008 0x802e011100000 :=
  nodePacked 16 0 false
    [(0xfff7dd056006fff7, .fork 31 19 26),
    (0x80000, .force 26 31 (.force 63 43 (.force 42 0 (.force 58 10 (.force 48 53 (.fork 18 30 33)))))),
    (0x4000000, .force 17 29 (.fork 19 18 31))]
    [31, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180ae10008_802e091100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180ae10008_802e211100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180ae10008_822e011100000,
     True.intro⟩

public theorem win_180ae00008_802e200108000 : Winning 25 0x180ae00008 0x802e200108000 :=
  nodePacked 45 0 false
    [(0xfff7dd0560067ff7, .force 26 24 (.fork 31 16 19)),
    (0x91090000, .force 29 17 (.force 63 43 (.force 61 13 (.force 62 60 (.fork 42 0 2)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26620180008_8240002e20001,
     True.intro⟩

public theorem win_180ae00008_802e210100000 : Winning 25 0x180ae00008 0x802e210100000 :=
  nodePacked 45 0 false
    [(0xfff7dd056006fff7, .force 31 19 (.fork 26 16 24)),
    (0x80090000, .force 24 26 (.force 29 17 (.force 63 43 (.fork 12 46 48)))),
    (0x4000000, .force 29 17 (.force 63 43 (.force 46 12 (.force 31 19 (.fork 47 15 44)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26620180008_8700002e20000,
     True.intro⟩

public theorem win_180ae00008_822e000108000 : Winning 25 0x180ae00008 0x822e000108000 :=
  nodePacked 33 0 false
    [(0xeff7dd0520067ff7, .force 26 24 (.fork 19 28 31)),
    (0x95090000, .force 48 18 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 63 42 43)))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a0ae00008_822e040108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a0ae00008_100822e000108000,
     True.intro⟩

public theorem win_180ae00008_822e010100000 : Winning 25 0x180ae00008 0x822e010100000 :=
  nodePacked 33 0 false
    [(0xfff7dd056006fff7, .force 31 19 (.fork 26 16 24)),
    (0x80090000, .force 24 26 (.fork 48 12 18)),
    (0x4000000, .force 29 17 (.force 48 18 (.force 63 43 (.fork 12 24 46))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a0ae00008_822e011100000,
     True.intro⟩

public theorem win_180c201009_b00e000008010 : Winning 25 0x180c201009 0xb00e000008010 :=
  nodePacked 50 1 false
    [(0x7ff0f30771504fe6, .force 31 16 (.force 23 19 (.fork 63 42 43))),
    (0x80000c00808f2000, .force 25 24 (.force 1 2 (.force 41 61 (.fork 9 6 57))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100c001204809_800200e01b000,
     True.intro⟩

public theorem win_180c201009_b00e000008020 : Winning 25 0x180c201009 0xb00e000008020 :=
  nodePacked 50 1 false
    [(0x7ff0f30771504fd6, .force 31 16 (.force 23 19 (.fork 63 42 43))),
    (0x80000c00808f2000, .force 25 24 (.force 1 2 (.force 41 61 (.fork 9 6 57))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100c001204809_800200e02b000,
     True.intro⟩

public theorem win_180c201009_d00e000008010 : Winning 25 0x180c201009 0xd00e000008010 :=
  nodePacked 49 1 false
    [(0x223020006, .force 31 16 (.force 63 42 (.fork 23 19 43))),
    (0xfff0ff05d0dd6fe0, .force 25 24 (.force 17 29 (.fork 1 2 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180c201009_d00e000008020 : Winning 25 0x180c201009 0xd00e000008020 :=
  nodePacked 49 1 false
    [(0x223020006, .force 31 16 (.force 63 42 (.fork 23 19 43))),
    (0xfff0ff05d0dd6fd0, .force 25 24 (.force 17 29 (.fork 1 2 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180c401009_b00e000008040 : Winning 25 0x180c401009 0xb00e000008040 :=
  nodePacked 50 1 false
    [(0x640062006, .force 25 24 (.force 28 19 (.fork 60 41 44))),
    (0xfff0ff01b1b94fb0, .force 2 1 (.fork 18 30 34))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_3812208048_1048124000403000,
     True.intro⟩

public theorem win_180c401009_d00e000008040 : Winning 25 0x180c401009 0xd00e000008040 :=
  nodePacked 49 1 false
    [(0xeff0cc04e3af6fb6, .force 60 41 (.force 40 20 (.fork 44 28 32))),
    (0x1000330310100000, .force 2 1 (.force 42 62 (.force 25 24 (.fork 8 4 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c08009_8ce400000040 : Winning 25 0x1900c08009 0x8ce400000040 :=
  nodePacked 46 1 false
    [(0xefff2202ff0f7fb6, .force 40 44 (.fork 20 21 60)),
    (0x10000300000, .force 41 60 (.force 48 16 (.force 18 33 (.force 26 30 (.fork 11 7 56))))),
    (0x1000100000000000, .force 20 21 (.force 4 52 (.force 12 8 (.fork 48 16 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c08009_8ce400000080 : Winning 25 0x1900c08009 0x8ce400000080 :=
  nodePacked 46 1 false
    [(0xefff2202ff0f7f76, .force 40 44 (.fork 20 21 60)),
    (0x1000000000300000, .force 5 10 (.force 48 16 (.force 1 2 (.force 13 9 (.fork 12 14 24))))),
    (0x110000000000, .force 41 60 (.force 21 20 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a00409018_726000000081 : Winning 25 0x1a00409018 0x726000000081 :=
  nodePacked 47 1 false
    [(0xfffe0d80febb6f66, .force 34 32 (.fork 48 18 24)),
    (0x1000101040000, .force 51 19 (.fork 39 27 43))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2098029003_7b12008,
     True.intro⟩

public theorem win_1a00409018_b26000000081 : Winning 25 0x1a00409018 0xb26000000081 :=
  nodePacked 46 1 false
    [(0xfffe0984febb6f66, .fork 48 18 24),
    (0x1040001040000, .force 32 34 (.force 20 52 (.force 23 21 (.fork 63 29 43))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2088129003_17292008,
     True.intro⟩

public theorem win_1a02e00008_802e000188000 : Winning 25 0x1a02e00008 0x802e000188000 :=
  nodePacked 27 0 false
    [(0xfff6fd05a0027ff7, .force 26 24 (.fork 18 30 48)),
    (0x51050000, .force 17 29 (.force 1 49 (.force 0 2 (.fork 63 42 43)))),
    (0x4000000, .force 48 18 (.force 12 24 (.force 63 43 (.fork 29 17 46)))),
    (0x1000000000000, .force 26 24 (.force 16 31 (.force 34 32 (.force 63 43 (.force 42 0 (.force 2 62 (.fork 18 30 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a02e00008_802e008180000 : Winning 25 0x1a02e00008 0x802e008180000 :=
  nodePacked 15 0 false
    [(0x6000020020007, .force 63 43 (.force 31 47 (.force 26 16 (.fork 18 30 48)))),
    (0x7ff0f105d5057ff0, .force 17 29 (.force 1 49 (.force 0 2 (.fork 63 42 43)))),
    (0x80000c0000000000, .force 17 29 (.force 1 49 (.force 0 2 (.force 48 18 (.fork 32 16 34))))),
    (0x1000000000000, .force 29 17 (.force 63 43 (.force 31 47 (.force 30 28 (.fork 26 16 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a02e00008_822e000108000 : Winning 25 0x1a02e00008 0x822e000108000 :=
  nodePacked 27 0 false
    [(0xeff7dd0520067ff7, .force 26 24 (.fork 19 28 31)),
    (0x95090000, .force 48 18 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 63 42 43)))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a0ae00008_822e040108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a0ae00008_100822e000108000,
     True.intro⟩

public theorem win_1a02e00008_822e008100000 : Winning 25 0x1a02e00008 0x822e008100000 :=
  nodePacked 15 0 false
    [(0xfff0dd05c4007ff7, .force 18 48 (.force 19 28 (.fork 17 16 29))),
    (0x5000000050000, .force 63 43 (.force 31 47 (.force 28 19 (.fork 29 17 30)))),
    (0x20000310a0000, .force 48 18 (.force 63 43 (.force 32 34 (.fork 0 16 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a06001300_726001004000 : Winning 25 0x1a06001300 0x726001004000 :=
  nodePacked 47 0 false
    [(0xb3ff0985b8ffa0ff, .force 42 59 (.fork 10 11 58)),
    (0xc00040000000c00, .force 34 32 (.force 0 4 (.force 51 17 (.fork 3 6 19))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_60180380a0_4080e6204000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_60180380a0_40000080e6204000,
     True.intro⟩

public theorem win_1a06001300_b26001004000 : Winning 25 0x1a06001300 0xb26001004000 :=
  nodePacked 46 0 false
    [(0xf3ff0985f8ffa0ff, .force 42 59 (.fork 10 11 58)),
    (0xc00040000000c00, .force 32 34 (.force 0 4 (.force 48 16 (.fork 3 6 18))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1a06401200_1726000004000 : Winning 25 0x1a06401200 0x1726000004000 :=
  nodePacked 47 0 false
    [(0xbff60981a9b7adb7, .force 19 28 (.fork 3 6 51)),
    (0x4008000000000048, .force 30 18 (.force 24 27 (.force 28 19 (.force 16 20 (.fork 31 21 29))))),
    (0x40010080000, .force 34 32 (.force 3 6 (.force 43 39 (.force 63 23 (.force 15 31 (.force 27 24 (.fork 11 7 59)))))))]
    [30, 34] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_260810c1040_1200076402000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_260810c1040_1000076422000,
     True.intro⟩

public theorem win_1a06401200_1b26000004000 : Winning 25 0x1a06401200 0x1b26000004000 :=
  nodePacked 46 0 false
    [(0xfff60d80e9b7adb7, .force 32 34 (.force 19 28 (.fork 3 6 51))),
    (0x8000400080048, .force 30 18 (.force 29 63 (.force 31 28 (.fork 21 16 17)))),
    (0x10000000, .force 3 6 (.force 27 24 (.force 63 29 (.force 23 43 (.fork 19 31 51)))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_26011840208_100008e490080,
     True.intro⟩

public theorem win_2000121819_226801a0 : Winning 25 0x2000121819 0x226801a0 :=
  nodePacked 28 1 false
    [(0xe7ffeadfcd85e646, .fork 60 40 44),
    (0x1000110000000000, .force 36 52 (.fork 24 16 48))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20001a500b_40012e02024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20001a500b_4000000012e02024,
     True.intro⟩

public theorem win_2000121819_326001a0 : Winning 25 0x2000121819 0x326001a0 :=
  nodePacked 19 1 false
    [(0xf7f7fbd30d85e646, .fork 51 34 35),
    (0x8000c00000000, .force 18 16 (.force 33 48 (.fork 1 2 49)))]
    [30, 31, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_726001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_b26001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_400326001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_8000000326001a0,
     True.intro⟩

public theorem win_2000121819_400226001a0 : Winning 25 0x2000121819 0x400226001a0 :=
  nodePacked 59 1 false
    [(0xa6eeeacecc84e642, .force 40 60 (.force 36 52 (.force 32 44 (.fork 48 16 24)))),
    (0x5111111101010000, .force 2 1 (.force 51 34 (.force 63 55 (.fork 43 23 27))))]
    [2, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_15000e88004_104800800010008b,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_15000e88004_100800840010008b,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_15000e88004_100800800012008b,
     True.intro⟩

public theorem win_2000121819_8000000226001a0 : Winning 25 0x2000121819 0x8000000226001a0 :=
  nodePacked 42 1 false
    [(0xf7ee7bcecc84e646, .force 32 47 (.force 36 52 (.fork 48 16 24))),
    (0x11801101010000, .force 1 2 (.force 33 49 (.force 40 60 (.fork 41 43 45))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10404201189_80464800000c10,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10404201189_80564000000c10,
     True.intro⟩

public theorem win_2000181819_126201a0 : Winning 25 0x2000181819 0x126201a0 :=
  nodePacked 29 1 false
    [(0x7777b357c505e646, .force 51 35 (.force 63 46 (.force 43 23 (.fork 59 27 55)))),
    (0x8088488808800000, .force 36 52 (.force 40 60 (.force 32 44 (.fork 48 16 24))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201082500b_40002782024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201082500b_4000000002782024,
     True.intro⟩

public theorem win_2000181819_326001a0 : Winning 25 0x2000181819 0x326001a0 :=
  nodePacked 17 1 false
    [(0xf7f7fbd30d85e646, .fork 51 34 35),
    (0x8000c00000000, .force 18 16 (.force 33 48 (.fork 1 2 49)))]
    [30, 31, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_726001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_b26001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_400326001a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001a1819_8000000326001a0,
     True.intro⟩

public theorem win_2000181819_400126001a0 : Winning 25 0x2000181819 0x400126001a0 :=
  nodePacked 59 1 false
    [(0xa6eeeacecc84e642, .force 40 60 (.force 36 52 (.force 32 44 (.fork 48 16 24)))),
    (0x5111111101010000, .force 2 1 (.force 51 35 (.force 63 55 (.fork 43 23 27))))]
    [2, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_15400e88000_1048008000120089,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_15400e88000_100800800012008d,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_15400e88000_100800800012008b,
     True.intro⟩

public theorem win_2000181819_8000000126001a0 : Winning 25 0x2000181819 0x8000000126001a0 :=
  nodePacked 42 1 false
    [(0xe7ef6acecd85e646, .force 32 47 (.force 40 60 (.fork 36 44 52))),
    (0x1010911100000000, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10804201189_80164400000c10,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10804201189_80564000000c10,
     True.intro⟩

public theorem win_2000201079_1020004000408380 : Winning 25 0x2000201079 0x1020004000408380 :=
  nodePacked 33 1 false
    [(0x6000020000000006, .force 48 18 (.force 32 16 (.fork 42 47 63))),
    (0x8fdfd99dbf9f6000, .force 1 2 (.fork 41 45 61)),
    (0x40040000000, .force 45 41 (.force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))))]
    [10, 11, 45] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000a0b228_1020020002004443,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000a0b228_1020020002004047,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000a0b228_1020020002104043,
     True.intro⟩

public theorem win_200022b808_2022020200004082 : Winning 25 0x200022b808 0x2022020200004082 :=
  nodePacked 57 0 false
    [(0xddd4fd0dd8dd0775, .force 25 29 (.force 48 26 (.force 38 51 (.fork 36 24 39)))),
    (0x900d005000000, .force 29 25 (.force 63 46 (.force 47 31 (.fork 42 0 32)))),
    (0x22000000, .force 9 6 (.force 10 8 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 5 42))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
