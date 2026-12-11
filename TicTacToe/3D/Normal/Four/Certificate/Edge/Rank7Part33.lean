module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_14106200080_808e2800000000 : Winning 26 0x14106200080 0x808e2800000000 :=
  nodePacked 39 0 false
    [(0xff775014f0df6f7f, .force 51 12 (.fork 27 15 24)),
    (0x8000000001000, .force 16 31 (.force 0 48 (.force 24 27 (.fork 20 28 60)))),
    (0x9008000, .force 17 29 (.force 51 12 (.force 0 34 (.fork 16 31 48))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1600c280100_8000e0082000a00,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1600c280100_a000e0082000800,
     True.intro⟩

public theorem win_14106200080_808ea000000000 : Winning 26 0x14106200080 0x808ea000000000 :=
  nodePacked 35 0 false
    [(0x8000000420020001, .force 24 27 (.force 36 44 (.fork 12 48 51))),
    (0x7f771010d9ddef7e, .force 17 29 (.force 51 12 (.fork 34 0 33))),
    (0x8600000001000, .force 33 34 (.force 16 31 (.force 17 29 (.force 18 19 (.fork 48 0 3)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14906200080_808ea200000000,
     True.intro⟩

public theorem win_14106200080_80ae2000000000 : Winning 26 0x14106200080 0x80ae2000000000 :=
  nodePacked 33 0 false
    [(0xdf700014d9dd8f7d, .force 17 29 (.force 49 1 (.force 50 14 (.fork 51 12 48)))),
    (0x200e008020027002, .force 35 34 (.force 16 31 (.force 0 48 (.force 20 60 (.fork 24 27 28))))),
    (0x1400000000000, .force 44 36 (.force 29 17 (.force 12 51 (.force 31 16 (.fork 28 30 60)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14306200080_80ae2800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14306200080_80be2000000000,
     True.intro⟩

public theorem win_1410c400020_1001000040018401 : Winning 26 0x1410c400020 0x1001000040018401 :=
  nodePacked 45 1 false
    [(0xeeeecca6b0be72de, .force 24 25 (.force 44 36 (.force 41 35 (.fork 56 8 11)))),
    (0x20803000900, .force 6 54 (.force 36 44 (.force 37 39 (.fork 7 4 52)))),
    (0x101000000000, .force 6 54 (.force 4 7 (.force 21 55 (.force 23 20 (.force 19 31 (.fork 25 24 28))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28546000020_b000008018401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28546000020_d000008018401,
     True.intro⟩

public theorem win_1410c400020_1011000000018401 : Winning 26 0x1410c400020 0x1011000000018401 :=
  nodePacked 56 1 false
    [(0xeeeedebeb0be7ade, .fork 24 8 25),
    (0x2000100, .force 44 36 (.fork 41 11 35)),
    (0x200001000000, .force 30 18 (.force 41 11 (.fork 44 35 36)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_160404a0002_104800080010000d,
     True.intro⟩

public theorem win_1410c400020_1101000000018401 : Winning 26 0x1410c400020 0x1101000000018401 :=
  nodePacked 52 1 false
    [(0xeeaede9eb3be7b0e, .force 7 37 (.fork 6 4 54)),
    (0x40200000000050, .force 30 18 (.force 37 7 (.fork 36 39 44))),
    (0x2000000080, .force 36 44 (.force 4 20 (.force 54 6 (.fork 55 21 53))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_16840420002_104800000018000d,
     True.intro⟩

public theorem win_14206200004_42e2100000000 : Winning 26 0x14206200004 0x42e2100000000 :=
  nodePacked 47 0 false
    [(0x7ff2500c70de6ffb, .force 27 24 (.force 51 12 (.force 15 39 (.fork 31 16 63)))),
    (0x8008000000001000, .force 17 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0x1009089018000, .force 17 29 (.force 1 49 (.force 51 12 (.fork 0 3 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14206200004_4ae2000000000 : Winning 26 0x14206200004 0x4ae2000000000 :=
  nodePacked 32 0 false
    [(0x8000000001, .force 35 34 (.force 27 24 (.force 31 16 (.force 51 12 (.fork 19 3 23))))),
    (0x5ffa001409d05ff2, .force 16 31 (.force 17 29 (.force 48 0 (.fork 18 3 19)))),
    (0xa0014000f00fa008, .force 44 36 (.force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14306200004_4ae2800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14306200004_4be2000000000,
     True.intro⟩

public theorem win_14206200080_802e2100000000 : Winning 26 0x14206200080 0x802e2100000000 :=
  nodePacked 47 0 false
    [(0x7f76500c70de6f7f, .force 27 24 (.force 51 12 (.force 15 39 (.fork 31 16 63)))),
    (0x9000000001000, .force 17 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0x8000009089018000, .force 17 29 (.force 49 1 (.force 50 14 (.fork 51 12 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14206200080_80ae2000000000 : Winning 26 0x14206200080 0x80ae2000000000 :=
  nodePacked 32 0 false
    [(0xdf700014d9dd8f7d, .force 17 29 (.force 49 1 (.force 50 14 (.fork 51 12 48)))),
    (0x200e008020027002, .force 35 34 (.force 16 31 (.force 0 48 (.force 20 60 (.fork 24 27 28))))),
    (0x1400000000000, .force 44 36 (.force 29 17 (.force 12 51 (.force 31 16 (.fork 28 30 60)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14306200080_80ae2800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14306200080_80be2000000000,
     True.intro⟩

public theorem win_14404600800_1048040000120001 : Winning 26 0x14404600800 0x1048040000120001 :=
  nodePacked 57 1 false
    [(0xedb3fabbbb89b7fa, .force 50 14 (.fork 18 2 30)),
    (0x4000040044004, .force 56 41 (.force 24 8 (.force 27 25 (.fork 59 43 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14804608000_1000222040100001 : Winning 26 0x14804608000 0x1000222040100001 :=
  nodePacked 33 1 false
    [(0xaffa1890bb8a3ffa, .force 34 32 (.force 50 14 (.force 2 18 (.fork 42 46 62)))),
    (0x4005c40500054004, .force 4 55 (.force 6 54 (.force 7 5 (.force 3 11 (.force 12 9 (.fork 51 19 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14806200004_8e8100004000 : Winning 26 0x14806200004 0x8e8100004000 :=
  nodePacked 37 0 false
    [(0x7ff7701609d02ff3, .force 16 31 (.force 17 29 (.force 19 18 (.fork 51 3 12)))),
    (0x80000000f00f0008, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51)))),
    (0x8000000009000, .force 27 24 (.force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14806200004_8ea000004000 : Winning 26 0x14806200004 0x8ea000004000 :=
  nodePacked 32 0 false
    [(0xfff60004f0df2ffb, .force 12 51 (.force 36 44 (.fork 24 27 48))),
    (0x8200009001000, .force 33 34 (.force 16 31 (.force 17 29 (.force 1 49 (.fork 0 3 48))))),
    (0x1501000008000, .force 31 16 (.force 27 24 (.force 19 23 (.fork 51 3 12))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14906200004_8ea200004000,
     True.intro⟩

public theorem win_14806200004_48e8100000000 : Winning 26 0x14806200004 0x48e8100000000 :=
  nodePacked 37 0 false
    [(0x8000000001001, .force 16 31 (.force 17 29 (.force 19 18 (.force 28 22 (.fork 24 20 27))))),
    (0x4200a000a, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51)))),
    (0xfff37012d9d5eff0, .force 51 12 (.force 3 19 (.force 0 1 (.fork 17 29 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14806200004_48ea000000000 : Winning 26 0x14806200004 0x48ea000000000 :=
  nodePacked 32 0 false
    [(0x8000000420020001, .force 12 51 (.force 36 44 (.fork 24 27 48))),
    (0x7ff31010d9ddeffa, .force 17 29 (.force 51 12 (.fork 34 0 33))),
    (0x8600000001000, .force 33 34 (.force 16 31 (.force 17 29 (.force 48 0 (.fork 18 3 19)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14906200004_48ea200000000,
     True.intro⟩

public theorem win_15008600020_1008008000128001 : Winning 26 0x15008600020 0x1008008000128001 :=
  nodePacked 34 1 false
    [(0xef07de0bb78d6e8e, .force 54 6 (.force 55 4 (.fork 53 37 52))),
    (0xb0002000001150, .force 42 46 (.force 41 43 (.fork 44 32 35)))]
    [30, 45, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15408600020_1008008040128001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15408600020_1008208000128001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15408600020_1048008000128001,
     True.intro⟩

public theorem win_15008600020_1008008040108001 : Winning 26 0x15008600020 0x1008008040108001 :=
  nodePacked 45 1 false
    [(0x6537de2bb70d7f0e, .force 4 55 (.fork 6 7 54)),
    (0x88800000008000d0, .force 37 53 (.force 41 33 (.fork 44 32 35))),
    (0x200000000000000, .force 54 6 (.force 53 37 (.fork 55 4 52)))]
    [17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_16008c20020_1008208400108001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_16008c20020_1008008440108001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_16008c20020_1048008400108001,
     True.intro⟩

public theorem win_15008600020_1008008400108001 : Winning 26 0x15008600020 0x1008008400108001 :=
  nodePacked 17 1 false
    [(0xef07de0bb78d6e8e, .force 54 6 (.force 55 4 (.fork 53 37 52))),
    (0xb0002000001150, .force 25 29 (.force 26 24 (.force 16 31 (.fork 18 19 30))))]
    [30, 45, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15008620020_1008008440108001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15008620020_1008208400108001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15008620020_1048008400108001,
     True.intro⟩

public theorem win_15008600020_1008208000108001 : Winning 26 0x15008600020 0x1008208000108001 :=
  nodePacked 30 1 false
    [(0xef07de0bb78d6e8e, .force 54 6 (.force 55 4 (.fork 53 37 52))),
    (0xb0002000001150, .force 26 18 (.force 25 24 (.force 31 16 (.fork 28 19 29))))]
    [17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15048600020_1008208000128001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15048600020_1008208400108001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15048600020_1048208000108001,
     True.intro⟩

public theorem win_15008600020_1048008000108001 : Winning 26 0x15008600020 0x1048008000108001 :=
  nodePacked 57 1 false
    [(0x6507de0bb78d7f0e, .force 4 55 (.force 7 6 (.fork 37 52 53))),
    (0x88b00020000000d0, .force 44 32 (.force 41 35 (.force 9 25 (.fork 1 13 61))))]
    [17, 30, 34, 45] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_18443600000_1048000008128001,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_18443600000_1008000008128021,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_18443600000_1208000008128001,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_18443600000_1008000008128401,
     True.intro⟩

public theorem win_16006200004_48e8100000000 : Winning 26 0x16006200004 0x48e8100000000 :=
  nodePacked 35 0 false
    [(0x8000000001001, .force 16 31 (.force 17 29 (.force 19 18 (.force 28 22 (.fork 24 20 27))))),
    (0x4200a000a, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51)))),
    (0xfff37012d9d5eff0, .force 51 12 (.force 3 19 (.force 0 1 (.fork 17 29 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16006400002_e8800003000 : Winning 26 0x16006400002 0xe8800003000 :=
  nodePacked 47 0 false
    [(0x1990000009800991, .force 28 19 (.force 30 18 (.force 31 29 (.fork 15 48 63)))),
    (0xe6667017f03f066c, .force 24 27 (.force 56 8 (.force 52 7 (.fork 48 15 60)))),
    (0x8000000004000, .force 15 48 (.force 19 28 (.force 31 63 (.fork 27 23 24)))),
    (0x1000000008000, .force 14 50 (.force 28 19 (.force 30 18 (.force 31 29 (.force 46 62 (.force 16 21 (.fork 24 20 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16006400002_8e8000003000 : Winning 26 0x16006400002 0x8e8000003000 :=
  nodePacked 35 0 false
    [(0xeee66007e8b74775, .force 15 48 (.force 19 28 (.force 7 52 (.fork 3 11 51)))),
    (0x101010080008, .force 52 7 (.force 24 27 (.force 56 8 (.fork 48 15 60)))),
    (0x1111000001000880, .force 6 54 (.force 14 50 (.force 2 10 (.force 3 0 (.fork 19 28 51))))),
    (0x8000000008000, .force 14 50 (.force 18 30 (.force 19 28 (.force 16 17 (.force 6 54 (.force 27 24 (.fork 31 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16006400002_21e8800000000 : Winning 26 0x16006400002 0x21e8800000000 :=
  nodePacked 47 0 false
    [(0x6ff0600760266ffd, .force 19 28 (.force 15 48 (.force 27 24 (.fork 31 23 63)))),
    (0x8001000101000, .force 6 54 (.force 14 50 (.force 48 15 (.force 27 24 (.force 2 10 (.force 7 52 (.force 18 30 (.fork 3 0 33)))))))),
    (0x9005000099898000, .force 6 54 (.force 7 52 (.force 5 4 (.force 9 13 (.fork 12 3 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600a400002_80e8800002000 : Winning 26 0x1600a400002 0x80e8800002000 :=
  nodePacked 47 0 false
    [(0x7f76701760265f75, .force 19 28 (.force 31 23 (.force 26 24 (.fork 15 48 63)))),
    (0x8001000005018008, .force 19 28 (.force 7 52 (.force 6 54 (.force 4 5 (.force 23 31 (.fork 21 20 55)))))),
    (0x80000090900080, .force 6 54 (.force 26 24 (.force 14 50 (.force 2 10 (.force 3 0 (.force 18 30 (.fork 48 15 33)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24442210080_80008044e0010,
     True.intro⟩

public theorem win_1600a400002_88e8000002000 : Winning 26 0x1600a400002 0x88e8000002000 :=
  nodePacked 35 0 false
    [(0x405070001, .force 6 54 (.force 7 52 (.force 4 5 (.force 19 28 (.force 23 31 (.fork 21 20 55)))))),
    (0xfff770130010dffc, .force 26 24 (.force 18 30 (.force 19 28 (.force 16 17 (.fork 31 21 23))))),
    (0xf0a80000, .force 6 54 (.force 7 52 (.force 5 4 (.force 26 24 (.force 14 50 (.force 10 2 (.fork 15 0 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600a400002_8000e0004002800 : Winning 26 0x1600a400002 0x8000e0004002800 :=
  nodePacked 56 0 false
    [(0xf2f7f00ff1bf43fd, .force 39 36 (.fork 51 12 15)),
    (0x8009000001000, .force 19 28 (.force 23 31 (.force 52 7 (.force 60 48 (.fork 20 0 21))))),
    (0x8000, .force 24 8 (.force 12 51 (.fork 36 39 48)))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_2601c100004_4000082ea0000,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_2601c100004_40000a2e80000,
     True.intro⟩

public theorem win_1600c200004_8000e0002004800 : Winning 26 0x1600c200004 0x8000e0002004800 :=
  nodePacked 8 0 false
    [(0xf5f6f00ff1df34fb, .force 15 48 (.fork 39 36 51)),
    (0x1009000008000, .force 4 55 (.force 16 31 (.force 24 56 (.force 20 28 (.fork 0 12 60))))),
    (0x8000000000000, .force 24 56 (.force 36 39 (.fork 48 12 15)))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1600c200104_8000e0002004a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1600c200104_a000e0002004800,
     True.intro⟩

public theorem win_16082400400_4000e0004080800 : Winning 26 0x16082400400 0x4000e0004080800 :=
  nodePacked 56 0 false
    [(0xf2f6f00770b7e2f7, .force 12 51 (.force 24 8 (.fork 36 39 48))),
    (0x1009801000108, .force 13 49 (.force 6 54 (.force 14 2 (.fork 12 15 51)))),
    (0x8000000001000, .force 52 7 (.force 60 48 (.force 20 0 (.fork 36 4 39))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym44 (by decide +kernel) (by decide +kernel) win_26024880100_100000013720000,
     transportedSparse sym44 (by decide +kernel) (by decide +kernel) win_26024880100_100000012730000,
     True.intro⟩

public theorem win_16082400400_5000e0004080000 : Winning 26 0x16082400400 0x5000e0004080000 :=
  nodePacked 11 0 false
    [(0xf0b7f09779b7e0b7, .force 9 8 (.force 12 51 (.fork 6 3 54))),
    (0x8000800001008, .force 6 54 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0x40000000000340, .force 12 51 (.force 13 49 (.force 15 14 (.fork 7 3 52))))]
    [57, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16082400c00_7000e0004080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16082400c00_d000e0004080000,
     True.intro⟩

public theorem win_16082400800_1000e0004080400 : Winning 26 0x16082400800 0x1000e0004080400 :=
  nodePacked 58 0 false
    [(0xfae6f00f70b76377, .force 39 36 (.force 51 12 (.force 15 27 (.fork 7 3 52)))),
    (0x10009009008088, .force 54 6 (.force 50 62 (.force 49 13 (.fork 51 12 48)))),
    (0x9000000001000, .force 54 6 (.force 52 7 (.force 55 53 (.force 36 39 (.fork 4 20 21)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16082400800_5000e0004080000 : Winning 26 0x16082400800 0x5000e0004080000 :=
  nodePacked 10 0 false
    [(0xf0b7f09779b7e0b7, .force 9 8 (.force 12 51 (.fork 6 3 54))),
    (0x8000800001008, .force 6 54 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0x40000000000340, .force 12 51 (.force 13 49 (.force 15 14 (.fork 7 3 52))))]
    [57, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16082400c00_7000e0004080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16082400c00_d000e0004080000,
     True.intro⟩

public theorem win_20804208201_90000000c0828 : Winning 26 0x20804208201 0x90000000c0828 :=
  nodePacked 33 1 false
    [(0x3240000022020002, .force 16 31 (.force 32 34 (.force 37 45 (.fork 42 47 63)))),
    (0xcdb0fdf5d9d075d4, .force 25 57 (.force 17 29 (.fork 1 49 61)))]
    [16, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04208201_90000000d0828,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04208201_b0000000c0828,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04208201_d0000000c0828,
     True.intro⟩

public theorem win_20804208201_90000000c0c08 : Winning 26 0x20804208201 0x90000000c0c08 :=
  nodePacked 33 1 false
    [(0x3240000022020002, .force 16 31 (.force 32 34 (.force 37 45 (.fork 42 47 63)))),
    (0xcdb0fdf5d9d071f4, .force 25 57 (.force 17 29 (.fork 1 49 61)))]
    [16, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04208201_90000000d0c08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04208201_b0000000c0c08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a04208201_d0000000c0c08,
     True.intro⟩

public theorem win_20804208201_9000200080828 : Winning 26 0x20804208201 0x9000200080828 :=
  nodePacked 18 1 false
    [(0x7770edb5fbd304c6, .force 38 44 (.force 4 55 (.force 12 8 (.fork 14 13 50)))),
    (0x8880104000007110, .force 25 57 (.force 30 22 (.force 31 16 (.fork 29 17 28))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20804248201_b000200080828,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20804248201_d000200080828,
     True.intro⟩

public theorem win_20804208201_9000200080c08 : Winning 26 0x20804208201 0x9000200080c08 :=
  nodePacked 18 1 false
    [(0x7ff079f57bd271f6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 1 61 (.force 13 5 (.force 38 44 (.fork 14 12 50))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20804248201_b000200080c08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20804248201_d000200080c08,
     True.intro⟩

public theorem win_20804208201_b000000080828 : Winning 26 0x20804208201 0xb000000080828 :=
  nodePacked 50 1 false
    [(0xfff0edb5fbd335d6, .fork 38 14 44),
    (0x104000004000, .force 63 42 (.fork 31 16 47))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301802_100001848d,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301802_10000180ad,
     True.intro⟩

public theorem win_20804208201_b000000080c08 : Winning 26 0x20804208201 0xb000000080c08 :=
  nodePacked 50 1 false
    [(0xfff0edb5fbd331f6, .fork 38 14 44),
    (0x104000004000, .force 63 42 (.fork 31 16 47))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301802_101848d,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301802_10180ad,
     True.intro⟩

public theorem win_20804208201_d000000080828 : Winning 26 0x20804208201 0xd000000080828 :=
  nodePacked 49 1 false
    [(0x2220000002000002, .force 63 42 (.fork 31 16 47)),
    (0xddd0fdf5f9d375d4, .force 61 1 (.fork 57 25 53))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301082_1000018c0d,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301082_100001882d,
     True.intro⟩

public theorem win_20804208201_d000000080c08 : Winning 26 0x20804208201 0xd000000080c08 :=
  nodePacked 49 1 false
    [(0x7ff079f57bd271f6, .force 63 42 (.fork 31 16 47)),
    (0x8000840080010000, .force 61 1 (.fork 57 25 53))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301082_1018c0d,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004301082_101882d,
     True.intro⟩

public theorem win_20806201020_8007000080208 : Winning 26 0x20806201020 0x8007000080208 :=
  nodePacked 39 0 false
    [(0xf6f77106f0d7e5d7, .force 11 56 (.force 43 47 (.fork 27 24 59))),
    (0x900880009000800, .force 29 17 (.force 63 46 (.force 61 1 (.force 45 13 (.force 60 62 (.force 28 44 (.fork 31 16 30))))))),
    (0x40100000000, .force 11 56 (.force 27 24 (.fork 43 47 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20806201020_800e000080208 : Winning 26 0x20806201020 0x800e000080208 :=
  nodePacked 36 0 false
    [(0xfff6fd07f0d76dd7, .fork 24 27 48),
    (0x1000000008000, .force 27 24 (.force 11 56 (.force 29 17 (.force 59 43 (.force 63 46 (.fork 42 0 8)))))),
    (0x1000000, .force 11 56 (.force 29 17 (.force 61 1 (.force 13 45 (.force 15 14 (.force 0 10 (.fork 63 42 46)))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21806201020_800e008080208,
     True.intro⟩

public theorem win_20807208000_1008000088480008 : Winning 26 0x20807208000 0x1008000088480008 :=
  nodePacked 23 0 false
    [(0xe0f7f8f7701760b7, .force 57 9 (.force 56 11 (.force 59 58 (.fork 8 40 42)))),
    (0xd00050000001f40, .force 29 17 (.force 61 1 (.force 13 45 (.fork 37 48 49))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20807a08000_1208000088480008,
     True.intro⟩

public theorem win_20807208000_1208000008480008 : Winning 26 0x20807208000 0x1208000008480008 :=
  nodePacked 54 0 false
    [(0xeda2ed8760170f77, .force 48 37 (.force 38 44 (.force 14 50 (.fork 12 13 36)))),
    (0x15107010807080, .force 31 16 (.force 63 47 (.force 56 11 (.force 8 40 (.fork 42 0 59)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1004844600200_80000020d1048,
     True.intro⟩

public theorem win_20c06201000_8021444020000000 : Winning 26 0x20c06201000 0x8021444020000000 :=
  nodePacked 58 0 false
    [(0x70deb9b3d9dfe5ff, .force 57 9 (.fork 56 11 59)),
    (0xb00000000000a00, .force 33 32 (.force 1 61 (.force 49 17 (.fork 37 13 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c06201000_8401444020000000 : Winning 26 0x20c06201000 0x8401444020000000 :=
  nodePacked 53 0 false
    [(0x7bde9990d9dfefdf, .force 37 5 (.fork 33 32 45)),
    (0x202300000020, .force 57 9 (.fork 61 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_21804602000_88e100000002 : Winning 26 0x21804602000 0x88e100000002 :=
  nodePacked 42 0 false
    [(0x666e7106f30fd765, .force 20 23 (.force 52 4 (.force 56 11 (.fork 60 3 48)))),
    (0x9000000000000008, .force 23 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0x991000008900890, .force 3 60 (.force 16 31 (.force 18 30 (.fork 19 17 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21804602000_8ce000000002 : Winning 26 0x21804602000 0x8ce000000002 :=
  nodePacked 32 0 false
    [(0xeffe1100bb9b5ff5, .force 3 60 (.force 18 30 (.fork 33 34 48))),
    (0x1000600000000008, .force 34 33 (.force 16 31 (.force 0 48 (.force 18 30 (.fork 17 19 51))))),
    (0x1000240048000, .force 40 44 (.force 60 3 (.fork 20 0 23)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21904602000_8ce400000002,
     True.intro⟩

public theorem win_21804602000_200088e100000000 : Winning 26 0x21804602000 0x200088e100000000 :=
  nodePacked 42 0 false
    [(0x8000010001000001, .force 10 58 (.force 2 62 (.force 60 3 (.force 23 20 (.force 14 6 (.force 11 56 (.force 30 18 (.fork 15 12 45)))))))),
    (0xff670066206dff6, .force 31 16 (.force 3 60 (.force 23 20 (.fork 19 27 51)))),
    (0x5009000098990008, .force 10 58 (.force 11 56 (.force 9 8 (.force 5 1 (.fork 0 15 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21804602000_20008ce000000000 : Winning 26 0x21804602000 0x20008ce000000000 :=
  nodePacked 32 0 false
    [(0x8000310000000001, .force 23 20 (.force 31 16 (.force 19 27 (.fork 3 51 60)))),
    (0x4fff0002fb0fdff6, .force 40 44 (.force 60 3 (.fork 20 0 23))),
    (0x1000400000900008, .force 34 33 (.force 18 30 (.force 16 31 (.force 0 48 (.fork 17 19 51)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21904602000_20008ce400000000,
     True.intro⟩

public theorem win_22804201200_8004002480028 : Winning 26 0x22804201200 0x8004002480028 :=
  nodePacked 28 0 false
    [(0xeea6ed97e9976517, .force 56 11 (.force 60 44 (.fork 48 15 52))),
    (0x1111100000008880, .force 31 16 (.force 29 30 (.force 61 1 (.fork 45 13 33))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22814201200_8004002480068,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22814201200_48004002480028,
     True.intro⟩

public theorem win_22804201200_8004012080028 : Winning 26 0x22804201200 0x8004012080028 :=
  nodePacked 22 0 false
    [(0x200720022004e007, .force 11 56 (.force 10 8 (.force 42 58 (.force 47 32 (.fork 43 39 40))))),
    (0xdff0dd95c9930dd0, .force 15 48 (.force 13 14 (.force 61 1 (.fork 45 29 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22814200200_8004002480028 : Winning 26 0x22814200200 0x8004002480028 :=
  nodePacked 12 0 false
    [(0xeea6ed97e9976517, .force 56 11 (.force 60 44 (.fork 48 15 52))),
    (0x1111100000008880, .force 31 16 (.force 29 30 (.force 61 1 (.fork 45 13 33))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22814201200_8004002480068,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22814201200_48004002480028,
     True.intro⟩

public theorem win_23804201000_8004003480008 : Winning 26 0x23804201000 0x8004003480008 :=
  nodePacked 28 0 false
    [(0x1000750700020001, .force 1 61 (.force 5 53 (.force 13 9 (.fork 15 14 48)))),
    (0xefb78880e895efb6, .force 33 45 (.force 32 34 (.fork 44 40 60)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23814201000_8004003480048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23814201000_48004003480008,
     True.intro⟩

public theorem win_23804201000_8004013080008 : Winning 26 0x23804201000 0x8004013080008 :=
  nodePacked 22 0 false
    [(0x7fe7f5876007ef67, .force 20 23 (.fork 52 4 7)),
    (0x8010000088800090, .force 33 45 (.force 32 34 (.force 40 44 (.fork 42 43 47)))),
    (0x80000100000, .force 16 31 (.force 33 45 (.force 32 34 (.fork 48 0 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24000621080_1000002000471 : Winning 26 0x24000621080 0x1000002000471 :=
  nodePacked 15 1 false
    [(0xeffefdbefd9c2302, .fork 3 11 60),
    (0x100000000000080c, .force 14 13 (.force 1 61 (.force 33 49 (.fork 37 45 52))))]
    [14, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000629080_1000002004471,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000629080_1000002010471,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000629080_1000102000471,
     True.intro⟩

public theorem win_24000621080_1000002008071 : Winning 26 0x24000621080 0x1000002008071 :=
  nodePacked 10 1 false
    [(0xeffeed96e99c6b06, .force 44 35 (.fork 60 3 28)),
    (0x100814000008, .force 37 52 (.force 1 61 (.fork 33 45 49))),
    (0x1000000000000000, .force 1 61 (.force 33 49 (.fork 37 45 52)))]
    [16, 32, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000621480_1000002018071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000621480_1000102008071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000621480_1002002008071,
     True.intro⟩

public theorem win_24000621080_1000002010071 : Winning 26 0x24000621080 0x1000002010071 :=
  nodePacked 32 1 false
    [(0xeffeedb6ed9c6b06, .force 44 35 (.fork 60 3 28)),
    (0x1000100810000008, .force 1 61 (.force 33 49 (.fork 37 45 52)))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24100621080_1000002010471,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24100621080_1000002018071,
     True.intro⟩

public theorem win_24000621080_1000102000071 : Winning 26 0x24000621080 0x1000102000071 :=
  nodePacked 16 1 false
    [(0xfffefdbe39906b0e, .force 18 19 (.fork 26 30 31)),
    (0xc40c0000, .force 44 35 (.fork 60 3 28))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000631080_1000102000471,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000631080_1000102008071,
     True.intro⟩

public theorem win_24000648001_1002b04010000 : Winning 26 0x24000648001 0x1002b04010000 :=
  nodePacked 34 1 false
    [(0x7ffeb990fb9a7ffe, .fork 42 46 63),
    (0x400000000000, .force 2 50 (.fork 42 62 63)),
    (0x8000000000000000, .force 2 50 (.fork 42 46 62))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24400648001_1042b04010000,
     True.intro⟩

public theorem win_24000648001_1042304010000 : Winning 26 0x24000648001 0x1042304010000 :=
  nodePacked 47 1 false
    [(0x300000040000002e, .force 35 44 (.force 23 20 (.force 39 43 (.fork 55 4 7)))),
    (0xcffe7990fb9a7bd0, .force 10 5 (.force 1 61 (.fork 3 2 60)))]
    [10, 35] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24104c08001_80008c2080200020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24104c08001_80008c2880200000,
     True.intro⟩

public theorem win_24000648400_401042304000000 : Winning 26 0x24000648400 0x401042304000000 :=
  nodePacked 47 0 false
    [(0x300000040000000a, .force 35 44 (.force 55 4 (.force 39 43 (.fork 23 7 20)))),
    (0x20000000000024, .force 63 31 (.force 60 3 (.fork 61 1 62))),
    (0x4bde7990fb9b7bd0, .force 0 5 (.force 1 61 (.fork 3 2 60)))]
    [0, 35, 63] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24004c20101_88080c0022200000,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24004c20101_88000c0022200800,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24004c20101_88000c0022201000,
     True.intro⟩

public theorem win_24000648400_401842204000000 : Winning 26 0x24000648400 0x401842204000000 :=
  nodePacked 32 0 false
    [(0x300000000000002f, .force 20 23 (.force 44 35 (.force 36 40 (.fork 4 52 55)))),
    (0x4bde799cfb9b7bd0, .force 0 5 (.force 1 61 (.fork 3 2 60)))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24100648400_421842204000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24100648400_8401842204000000,
     True.intro⟩

end TicTacToe.Qubic
