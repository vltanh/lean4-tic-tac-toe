module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200c600018_8000020082848000 : Winning 26 0x200c600018 0x8000020082848000 :=
  nodePacked 47 0 false
    [(0x7d6f7d0f710b7d67, .force 52 7 (.force 36 20 (.fork 38 39 55))),
    (0x9000d000100080, .force 42 32 (.force 2 62 (.force 0 1 (.force 12 8 (.force 10 58 (.fork 6 9 14))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20802642001_80400041a0408,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20802642001_4080400041a0008,
     True.intro⟩

public theorem win_200c600018_8200020002848000 : Winning 26 0x200c600018 0x8200020002848000 :=
  nodePacked 9 0 false
    [(0x7d6ffd0f60007d67, .force 31 16 (.force 52 7 (.force 36 20 (.fork 38 39 55)))),
    (0x9000d0111b0080, .force 5 53 (.force 1 13 (.force 0 2 (.fork 12 6 8))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600218_8200020082848000,
     True.intro⟩

public theorem win_200c600060_20004010008089 : Winning 26 0x200c600060 0x20004010008089 :=
  nodePacked 11 1 false
    [(0xffdeff9e62067710, .force 31 16 (.fork 23 19 20)),
    (0x1000181990000, .force 41 56 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600860_2000401000808b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600860_2000401000808d,
     True.intro⟩

public theorem win_200c600060_20004010008881 : Winning 26 0x200c600060 0x20004010008881 :=
  nodePacked 3 1 false
    [(0xffdeff9e62067716, .force 31 16 (.fork 23 19 20)),
    (0x1000180990000, .force 9 12 (.force 13 1 (.fork 25 24 49))),
    (0x1000000, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600060_20004011008081 : Winning 26 0x200c600060 0x20004011008081 :=
  nodePacked 41 1 false
    [(0x2082008020006202, .force 11 56 (.force 3 60 (.force 43 59 (.fork 23 20 63)))),
    (0xcd5ddd1fc20f0514, .force 20 23 (.force 1 61 (.force 9 13 (.fork 3 12 60)))),
    (0x1000000000000008, .force 11 56 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x200000800800, .force 3 60 (.force 30 18 (.force 1 61 (.fork 9 12 13)))),
    (0x200000000001000, .force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))),
    (0x100000, .force 16 31 (.force 1 61 (.force 9 13 (.fork 3 12 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c601080_11100c002800000 : Winning 26 0x200c601080 0x11100c002800000 :=
  nodePacked 60 0 false
    [(0x1009f0050001, .force 5 53 (.force 6 4 (.fork 3 9 41))),
    (0xeeeeed16011aef7e, .force 31 16 (.force 28 44 (.fork 30 18 29))),
    (0x20000000000, .force 31 16 (.force 30 18 (.fork 28 29 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c601080_101100c002800000 : Winning 26 0x200c601080 0x101100c002800000 :=
  nodePacked 56 0 false
    [(0x680efd0ff10f6507, .force 5 53 (.force 6 4 (.force 3 9 (.fork 11 15 41)))),
    (0x200021000100a08, .force 5 53 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))),
    (0x84e0000000008070, .force 30 18 (.force 41 11 (.force 61 1 (.force 31 16 (.force 29 28 (.fork 45 13 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c604001_200400201b000 : Winning 26 0x200c604001 0x200400201b000 :=
  nodePacked 51 1 false
    [(0x3ff5bb9f91900ffa, .force 30 18 (.force 62 46 (.fork 42 2 63))),
    (0xc0004400600e0004, .force 20 23 (.force 53 5 (.force 52 7 (.force 60 40 (.fork 54 55 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c604008_200400208b000 : Winning 26 0x200c604008 0x200400208b000 :=
  nodePacked 51 0 false
    [(0xeff4dd8db0930ff7, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x1001221241040000, .force 23 20 (.force 63 43 (.force 55 59 (.fork 7 39 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c630000_400e0880001 : Winning 26 0x200c630000 0x400e0880001 :=
  nodePacked 28 1 false
    [(0xfffffbdf0004fffe, .fork 24 20 25),
    (0x3100000, .force 5 53 (.force 7 52 (.force 4 6 (.force 15 48 (.force 39 51 (.fork 38 36 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200ce08000_8001800080140008 : Winning 26 0x200ce08000 0x8001800080140008 :=
  nodePacked 33 0 false
    [(0x6a467f4d730b7f67, .force 7 52 (.fork 39 51 55)),
    (0x1198008000000090, .force 25 24 (.force 49 13 (.fork 17 1 29))),
    (0x400001000000000, .force 53 5 (.force 39 51 (.fork 7 52 55)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220ce08000_8021800080140008,
     True.intro⟩

public theorem win_200e200220_2002008100a001 : Winning 26 0x200e200220 0x2002008100a001 :=
  nodePacked 12 1 false
    [(0x10000000004000de, .force 29 17 (.force 51 38 (.force 63 46 (.force 59 55 (.force 11 43 (.fork 8 10 42)))))),
    (0x6f577d9370954500, .force 6 3 (.force 38 51 (.fork 4 7 55))),
    (0xc000a0800, .force 6 3 (.force 7 4 (.force 22 52 (.fork 38 51 54)))),
    (0x4000000000, .force 3 6 (.force 29 17 (.force 63 46 (.force 43 23 (.force 59 11 (.force 51 55 (.force 35 19 (.force 42 8 (.fork 47 32 39))))))))),
    (0x80000000000000, .force 3 6 (.force 29 17 (.force 63 46 (.force 43 23 (.force 59 11 (.force 51 38 (.force 35 19 (.force 42 8 (.fork 47 32 39)))))))))]
    [47, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200e201220_2082008100a001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200e201220_2802008100a001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200e201220_802002008100a001,
     True.intro⟩

public theorem win_200e600400_800d001009000 : Winning 26 0x200e600400 0x800d001009000 :=
  nodePacked 48 0 false
    [(0x7bd6fb0ff09f0bdf, .force 53 5 (.fork 58 42 63)),
    (0x8420040000004020, .force 13 49 (.force 23 20 (.fork 19 28 31)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_7204608000_d00800b001000,
     True.intro⟩

public theorem win_2010848009_10000026a0020 : Winning 26 0x2010848009 0x10000026a0020 :=
  nodePacked 29 1 false
    [(0x7ffe77df0d117fd6, .force 31 30 (.fork 63 43 47)),
    (0x8000080040000000, .force 2 1 (.force 7 11 (.force 39 55 (.force 38 36 (.force 50 34 (.force 14 26 (.force 6 10 (.fork 12 9 13)))))))),
    (0x800080000000, .force 63 43 (.force 12 46 (.force 60 44 (.force 45 30 (.fork 61 13 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010848009_1000022680020 : Winning 26 0x2010848009 0x1000022680020 :=
  nodePacked 17 1 false
    [(0xff76ff5bc5117756, .force 7 11 (.force 51 34 (.fork 39 27 55))),
    (0x80008408000880, .force 1 2 (.force 63 43 (.force 47 31 (.force 33 49 (.force 45 41 (.force 44 46 (.fork 60 12 30))))))),
    (0x8000000000000, .force 2 1 (.force 7 11 (.force 39 55 (.force 38 36 (.force 50 34 (.force 14 26 (.force 6 10 (.fork 12 9 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2016a00200_200000088081011 : Winning 26 0x2016a00200 0x200000088081011 :=
  nodePacked 8 1 false
    [(0x2022000000002022, .force 10 11 (.fork 42 58 59)),
    (0xddddffdf6157cccc, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2016a00200_200000088081101 : Winning 26 0x2016a00200 0x200000088081101 :=
  nodePacked 4 1 false
    [(0x2022000000002022, .force 20 22 (.force 36 52 (.fork 38 39 55))),
    (0xddddffdf6157cccc, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2016a40000_b0000000010b0000 : Winning 26 0x2016a40000 0xb0000000010b0000 :=
  nodePacked 62 0 false
    [(0xfffffdfa800ffff, .fork 22 20 30),
    (0x100000, .force 49 13 (.force 22 30 (.force 2 42 (.force 50 34 (.fork 48 15 51))))),
    (0x400000, .force 53 5 (.force 49 13 (.force 48 15 (.force 50 51 (.force 54 58 (.force 55 52 (.fork 38 4 14))))))),
    (0x40000000, .force 49 13 (.force 22 20 (.force 2 42 (.force 50 34 (.fork 48 15 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2016a40000_d0000000010b0000 : Winning 26 0x2016a40000 0xd0000000010b0000 :=
  nodePacked 61 0 false
    [(0xfffffdfa800ffff, .fork 22 20 30),
    (0x40500000, .force 53 5 (.fork 49 13 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2018008809_64c0082 : Winning 26 0x2018008809 0x64c0082 :=
  nodePacked 30 2 false
    [(0x77ff77df01107774, .force 31 29 (.force 63 47 (.fork 43 23 59))),
    (0x80008800a0a00000, .force 10 5 (.force 9 8 (.force 60 45 (.fork 12 6 44)))),
    (0x800000000000000, .force 5 10 (.force 21 53 (.force 31 29 (.fork 63 42 47))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_17412010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_17502010,
     True.intro⟩

public theorem win_2018008809_46480082 : Winning 26 0x2018008809 0x46480082 :=
  nodePacked 18 2 false
    [(0x73dff3dfa1137254, .force 5 10 (.force 21 53 (.force 43 59 (.fork 63 23 42)))),
    (0x8c20080000000520, .force 51 39 (.force 34 17 (.force 50 2 (.fork 48 33 49)))),
    (0x40000a00000, .force 33 48 (.force 39 51 (.force 38 36 (.force 41 45 (.force 35 44 (.fork 43 47 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2018008809_40006480082 : Winning 26 0x2018008809 0x40006480082 :=
  nodePacked 30 2 false
    [(0x1000700000001370, .force 59 43 (.force 31 29 (.force 63 47 (.fork 51 39 55)))),
    (0xa3ff0bdfa1b76000, .force 60 45 (.force 12 44 (.force 8 4 (.fork 9 6 10)))),
    (0x400800000000000, .force 10 5 (.force 9 8 (.force 59 43 (.force 60 45 (.fork 12 6 44)))))]
    [2, 10, 59, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_40016402110,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_40016402410,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_4000040016402010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_800040016402010,
     True.intro⟩

public theorem win_201800900c_64c2001 : Winning 26 0x201800900c 0x64c2001 :=
  nodePacked 30 1 false
    [(0xefffcfdfa1b04ff2, .fork 60 44 45),
    (0x1000300000000000, .force 11 7 (.force 29 31 (.force 63 46 (.fork 43 23 59))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2048089108_17410081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2048089108_17500081,
     True.intro⟩

public theorem win_201800900c_46482001 : Winning 26 0x201800900c 0x46482001 :=
  nodePacked 18 1 false
    [(0xfff6ff0da0b34ff2, .force 48 33 (.force 36 24 (.fork 39 38 51))),
    (0x1005201000000, .force 11 7 (.force 39 51 (.force 43 59 (.force 47 35 (.fork 63 23 31))))),
    (0x8008000000000, .force 33 48 (.force 41 45 (.force 44 60 (.force 35 38 (.fork 34 32 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2018a48000_880e4400000 : Winning 26 0x2018a48000 0x880e4400000 :=
  nodePacked 12 0 false
    [(0x8c89040000000511, .force 5 53 (.force 13 14 (.force 49 25 (.force 1 9 (.force 41 61 (.fork 33 17 45)))))),
    (0x73547357011b0ace, .force 5 53 (.force 0 10 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 13 14 49)))))),
    (0x20000000000020, .force 13 14 (.force 25 49 (.force 38 51 (.force 4 55 (.force 0 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))))),
    (0x2000002006000, .force 60 44 (.force 5 53 (.force 0 10 (.force 20 40 (.force 16 24 (.force 32 48 (.fork 42 47 63)))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2018a49000_888e4400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2018a49000_8880e4400000,
     True.intro⟩

public theorem win_201a240001_80000011b0008 : Winning 26 0x201a240001 0x80000011b0008 :=
  nodePacked 35 1 false
    [(0x77777356e440f6f6, .force 42 63 (.force 47 32 (.force 43 39 (.fork 59 8 11)))),
    (0x88808c8100800900, .force 5 53 (.force 13 49 (.force 15 10 (.force 12 14 (.force 44 60 (.force 41 38 (.fork 1 9 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a240001_80000011b0020 : Winning 26 0x201a240001 0x80000011b0020 :=
  nodePacked 3 1 false
    [(0x2000220000000006, .force 42 63 (.force 59 8 (.force 11 43 (.force 15 7 (.fork 48 26 33))))),
    (0xdff6dddde4c0ffd0, .force 1 2 (.force 41 61 (.fork 33 45 48))),
    (0x1000200000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 12 44 (.fork 9 6 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a240001_80008011b0000 : Winning 26 0x201a240001 0x80008011b0000 :=
  nodePacked 3 1 false
    [(0x2001220200000006, .force 5 53 (.force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42))))),
    (0xdff6ddd5e4c0fff0, .force 1 2 (.force 41 61 (.fork 33 45 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a610000_1000000084881020 : Winning 26 0x201a610000 0x1000000084881020 :=
  nodePacked 0 1 false
    [(0x6eee7bce6016efde, .force 32 48 (.fork 42 47 63)),
    (0x8110841001000000, .force 48 32 (.force 49 13 (.force 51 50 (.fork 17 29 34)))),
    (0x1000100000000, .force 13 49 (.force 17 29 (.force 51 34 (.force 39 15 (.force 20 24 (.force 36 38 (.fork 52 4 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201e201000_1124081080000 : Winning 26 0x201e201000 0x1124081080000 :=
  nodePacked 35 0 false
    [(0x40000000001, .force 5 53 (.force 13 49 (.force 9 1 (.force 3 6 (.force 15 14 (.force 11 7 (.force 43 59 (.fork 39 47 51)))))))),
    (0xffd0a91340d50bde, .force 13 49 (.force 15 14 (.force 17 29 (.force 51 39 (.force 0 34 (.fork 5 10 53)))))),
    (0x2600000000e020, .force 29 17 (.force 63 46 (.force 42 0 (.force 59 8 (.force 43 11 (.fork 47 32 39)))))),
    (0x8000000000400, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 42 47 (.force 8 59 (.fork 0 4 63))))))),
    (0x408420020000, .force 5 53 (.force 13 49 (.force 15 14 (.force 0 10 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020848009_10000026a0020 : Winning 26 0x2020848009 0x10000026a0020 :=
  nodePacked 28 1 false
    [(0x7ffe77df0d117fd6, .force 31 30 (.fork 63 43 47)),
    (0x8000080040000000, .force 2 1 (.force 7 11 (.force 39 55 (.force 38 36 (.force 50 34 (.force 14 26 (.force 6 10 (.fork 12 9 13)))))))),
    (0x800080000000, .force 63 43 (.force 12 46 (.force 60 44 (.force 45 30 (.fork 61 13 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020848009_1000012620020 : Winning 26 0x2020848009 0x1000012620020 :=
  nodePacked 19 1 false
    [(0x7ffe77df45117fd6, .force 63 43 (.fork 31 27 47)),
    (0x88000000, .force 51 35 (.force 7 11 (.force 55 39 (.fork 63 43 59)))),
    (0x8000880000000000, .force 51 35 (.fork 27 31 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020e08001_80000000421000a8 : Winning 26 0x2020e08001 0x80000000421000a8 :=
  nodePacked 38 1 false
    [(0x884040000007312, .force 6 54 (.force 26 48 (.force 31 16 (.force 27 19 (.fork 39 36 51))))),
    (0x7772fb9f990f0c44, .force 4 55 (.force 12 8 (.force 14 13 (.fork 26 48 50)))),
    (0x1000004000000, .force 36 39 (.force 6 54 (.force 4 55 (.force 12 8 (.force 14 13 (.force 2 10 (.force 42 62 (.force 34 46 (.force 32 47 (.force 44 40 (.fork 35 33 41))))))))))),
    (0x8000000000000, .force 36 39 (.force 48 26 (.force 32 16 (.force 44 40 (.force 47 42 (.force 45 46 (.fork 41 33 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020e08001_8000000042100488 : Winning 26 0x2020e08001 0x8000000042100488 :=
  nodePacked 12 1 false
    [(0x7776fb0f980f6066, .force 4 8 (.force 38 55 (.force 36 39 (.fork 48 24 26)))),
    (0x88904d005000910, .force 13 14 (.force 61 45 (.force 1 41 (.fork 5 9 53)))),
    (0x200, .force 14 13 (.force 26 48 (.force 38 50 (.fork 4 8 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020e08001_8020000042100088 : Winning 26 0x2020e08001 0x8020000042100088 :=
  nodePacked 41 1 false
    [(0x2400000000002002, .force 48 26 (.force 32 16 (.force 42 47 (.force 40 43 (.force 33 45 (.force 35 34 (.fork 44 36 38))))))),
    (0x5bdedddd9d0f5f74, .force 61 1 (.fork 45 13 33)),
    (0x200200000000, .force 1 61 (.force 5 10 (.force 13 9 (.force 12 14 (.force 48 26 (.force 32 16 (.force 42 47 (.force 40 43 (.fork 36 24 44)))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6022a08001_8021000008423000,
     True.intro⟩

public theorem win_2028408011_7230020 : Winning 26 0x2028408011 0x7230020 :=
  nodePacked 31 1 false
    [(0x7fff3fdf00906ece, .force 28 30 (.force 63 47 (.fork 12 8 46))),
    (0x8000c00040041100, .force 19 23 (.force 7 52 (.force 51 39 (.fork 3 11 35))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8408011_72b0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8408011_17230020,
     True.intro⟩

public theorem win_2028408011_87220020 : Winning 26 0x2028408011 0x87220020 :=
  nodePacked 16 1 false
    [(0xffe7ff0f508c7f4e, .force 52 7 (.force 36 20 (.fork 39 38 51))),
    (0x1800d000100080, .force 12 8 (.force 14 13 (.force 32 48 (.force 42 47 (.force 62 2 (.fork 46 30 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028600009_8048000828080 : Winning 26 0x2028600009 0x8048000828080 :=
  nodePacked 55 1 false
    [(0x3000020000000006, .force 53 5 (.force 54 52 (.fork 38 4 6))),
    (0xcf77f95fd71d7f70, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028610008_80000000808e8000 : Winning 26 0x2028610008 0x80000000808e8000 :=
  nodePacked 47 0 false
    [(0x4ffd5ddd17105ff5, .force 41 60 (.force 61 1 (.fork 45 13 33))),
    (0x3002220240002002, .force 5 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 32 42 (.force 48 0 (.force 36 24 (.fork 38 39 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028610008_80008000808e0000 : Winning 26 0x2028610008 0x80008000808e0000 :=
  nodePacked 15 0 false
    [(0x7fef7fdf57107777, .fork 7 11 52),
    (0x10000000000880, .force 5 53 (.force 48 26 (.fork 0 10 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028640008_80000000808b8000 : Winning 26 0x2028640008 0x80000000808b8000 :=
  nodePacked 47 0 false
    [(0x6e6e7d5d57107f77, .force 52 7 (.force 60 41 (.fork 48 33 56))),
    (0x191008200000080, .force 53 5 (.force 41 60 (.force 61 1 (.force 49 57 (.fork 13 25 45))))),
    (0x1000020000000000, .force 53 5 (.force 30 26 (.force 42 32 (.force 62 2 (.force 46 14 (.force 45 44 (.force 13 61 (.force 25 49 (.force 38 34 (.force 6 54 (.fork 12 9 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028640008_80008000808b0000 : Winning 26 0x2028640008 0x80008000808b0000 :=
  nodePacked 15 0 false
    [(0x7ffe7fdf13107ff7, .fork 26 30 48),
    (0x1000044000000, .fork 7 11 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_202a600001_800800012b000 : Winning 26 0x202a600001 0x800800012b000 :=
  nodePacked 14 1 false
    [(0xfff6ff4f00800ffe, .force 26 24 (.force 30 18 (.fork 28 19 31))),
    (0x95090000, .force 7 52 (.force 42 63 (.force 47 32 (.force 2 62 (.force 6 10 (.fork 5 4 53)))))),
    (0x1001040040000, .force 19 28 (.force 31 23 (.fork 26 16 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202a600001_800800012e000 : Winning 26 0x202a600001 0x800800012e000 :=
  nodePacked 12 1 false
    [(0x7ff7bb5fd58d0ffe, .fork 63 42 46),
    (0x8000440000000000, .force 4 8 (.force 5 53 (.fork 7 6 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2038009001_100087202000 : Winning 26 0x2038009001 0x100087202000 :=
  nodePacked 16 1 false
    [(0x7bd62b1a40dc4ffe, .force 32 48 (.force 51 39 (.force 34 17 (.force 46 63 (.fork 42 38 47))))),
    (0x800c400020000, .force 4 8 (.force 5 10 (.force 7 6 (.force 22 52 (.force 32 48 (.force 42 47 (.force 2 62 (.fork 3 1 11)))))))),
    (0x8421c40100000000, .force 8 4 (.force 10 5 (.force 9 11 (.force 51 39 (.force 17 34 (.force 19 18 (.fork 3 6 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048008809_64c0082 : Winning 26 0x2048008809 0x64c0082 :=
  nodePacked 28 2 false
    [(0x77ff77df01107774, .force 31 29 (.force 63 47 (.fork 43 23 59))),
    (0x80008800a0a00000, .force 10 5 (.force 9 8 (.force 60 45 (.fork 12 6 44)))),
    (0x800000000000000, .force 5 10 (.force 21 53 (.force 31 29 (.fork 63 42 47))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_17412010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_204808d001_17502010,
     True.intro⟩

public theorem win_2048008809_16440082 : Winning 26 0x2048008809 0x16440082 :=
  nodePacked 19 2 false
    [(0xfff7ff57a1b37774, .fork 51 35 39),
    (0x8008800000000, .force 23 31 (.fork 43 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_204800900c_64c2001 : Winning 26 0x204800900c 0x64c2001 :=
  nodePacked 28 1 false
    [(0xefffcfdfa1b04ff2, .fork 60 44 45),
    (0x1000300000000000, .force 11 7 (.force 29 31 (.force 63 46 (.fork 43 23 59))))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2048089108_17410081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2048089108_17500081,
     True.intro⟩

public theorem win_204800900c_16442001 : Winning 26 0x204800900c 0x16442001 :=
  nodePacked 19 1 false
    [(0xfff7ff57a1b34ff2, .fork 51 35 39),
    (0x8008800000000, .force 11 7 (.force 23 31 (.fork 43 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048089800_17410080 : Winning 26 0x2048089800 0x17410080 :=
  nodePacked 20 0 false
    [(0x777777572026677f, .force 31 23 (.force 39 51 (.force 47 63 (.fork 43 35 59)))),
    (0x8888888800800000, .force 60 45 (.force 0 40 (.force 8 4 (.fork 10 5 9))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048189800_97410080,
     True.intro⟩

public theorem win_2048089800_17500080 : Winning 26 0x2048089800 0x17500080 :=
  nodePacked 16 0 false
    [(0x77f7f75720266777, .force 23 31 (.force 51 39 (.force 3 35 (.fork 43 59 63)))),
    (0x808088800000008, .force 14 13 (.force 46 62 (.force 63 29 (.fork 31 23 47)))),
    (0x8000000080000000, .force 17 18 (.force 51 39 (.force 0 34 (.force 8 4 (.fork 10 5 9)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048099800_17d00080,
     True.intro⟩

public theorem win_2048280003_17450000 : Winning 26 0x2048280003 0x17450000 :=
  nodePacked 20 2 false
    [(0xeedfdedfa0827adc, .force 5 53 (.force 60 40 (.fork 15 10 45))),
    (0x1120210000008520, .force 3 2 (.force 23 31 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048280003_17540000 : Winning 26 0x2048280003 0x17540000 :=
  nodePacked 16 2 false
    [(0x7ffe7bdea082fffc, .force 42 63 (.fork 32 47 48)),
    (0x8001840100000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 51 34 (.fork 3 2 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048280011_17450000 : Winning 26 0x2048280011 0x17450000 :=
  nodePacked 20 1 false
    [(0xff6fff0fa082ffee, .force 36 52 (.fork 38 39 55)),
    (0x9000d000000000, .force 5 53 (.force 15 10 (.fork 60 40 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048280011_17540000 : Winning 26 0x2048280011 0x17540000 :=
  nodePacked 16 1 false
    [(0x7ffe7bdea082ffee, .force 42 63 (.fork 32 47 48)),
    (0x8001840100000000, .force 5 53 (.force 7 6 (.force 23 31 (.fork 55 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2048600048_1008208000808080 : Winning 26 0x2048600048 0x1008208000808080 :=
  nodePacked 55 0 false
    [(0xef07df1fb71f6d17, .force 54 38 (.force 12 9 (.fork 53 5 52))),
    (0x30004000001220, .force 26 18 (.force 31 16 (.force 25 24 (.fork 28 19 29))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5400601480_8008000028071,
     True.intro⟩

public theorem win_2048600048_1048208000008080 : Winning 26 0x2048600048 0x1048208000008080 :=
  nodePacked 57 0 false
    [(0x100841d0001, .force 5 53 (.force 9 12 (.force 25 41 (.fork 13 1 49)))),
    (0xedb7de5f33027f36, .force 23 20 (.force 31 19 (.fork 26 16 18)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5408601400_8008000028071,
     True.intro⟩

public theorem win_204a610000_808c1011 : Winning 26 0x204a610000 0x808c1011 :=
  nodePacked 8 1 false
    [(0x2222200020022262, .force 7 52 (.force 26 24 (.force 59 42 (.force 11 43 (.fork 15 3 48))))),
    (0xdddddddf1510cc84, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20000000008, .force 13 49 (.force 29 17 (.force 26 24 (.force 45 61 (.fork 15 48 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204a610000_808c1101 : Winning 26 0x204a610000 0x808c1101 :=
  nodePacked 4 1 false
    [(0xffcfffdf3512ee0e, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 38 55 (.force 39 36 (.force 15 51 (.fork 26 24 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2058808008_26680080 : Winning 26 0x2058808008 0x26680080 :=
  nodePacked 17 0 false
    [(0x4000040400000005, .force 45 60 (.force 33 41 (.force 48 18 (.force 51 39 (.fork 49 1 50))))),
    (0x6020000040002, .force 39 51 (.force 38 36 (.force 43 63 (.force 45 60 (.force 47 35 (.force 42 32 (.fork 46 34 44))))))),
    (0xaff1d95901107f70, .force 51 39 (.force 0 34 (.force 1 2 (.force 33 49 (.fork 45 41 60))))),
    (0x8008200000000, .force 60 45 (.force 12 44 (.force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.force 11 8 (.fork 43 59 63)))))))),
    (0x1000200000000000, .force 51 39 (.force 0 34 (.force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.force 11 8 (.fork 43 59 63))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2058828008_26690080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2058828008_a6680080,
     True.intro⟩

public theorem win_2058808008_86680080 : Winning 26 0x2058808008 0x86680080 :=
  nodePacked 16 0 false
    [(0xfff07df01140f77, .force 60 45 (.force 12 44 (.force 14 13 (.force 63 43 (.fork 46 29 62))))),
    (0x5000, .force 39 51 (.force 38 36 (.force 43 63 (.force 35 47 (.force 41 44 (.fork 45 33 60)))))),
    (0xe000c80000002000, .force 24 20 (.force 39 51 (.force 60 45 (.force 36 38 (.fork 12 44 48))))),
    (0x1000300000000000, .force 24 20 (.force 63 43 (.force 39 51 (.force 36 38 (.force 12 48 (.force 14 13 (.fork 46 29 62)))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2058818008_866a0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2058818008_a6680080,
     True.intro⟩

public theorem win_2080041089_4718020 : Winning 26 0x2080041089 0x4718020 :=
  nodePacked 23 1 false
    [(0xff7eff0d6a0a6f46, .force 39 55 (.force 48 33 (.fork 36 24 38))),
    (0x8100d200000010, .force 19 27 (.force 51 35 (.force 34 17 (.fork 2 1 50))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080841089_5718020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080841089_14718020,
     True.intro⟩

public theorem win_2080041089_4e18020 : Winning 26 0x2080041089 0x4e18020 :=
  nodePacked 20 1 false
    [(0xffeeffcd7a0a6e46, .force 4 8 (.force 36 52 (.fork 48 24 33))),
    (0x10001001000110, .force 2 1 (.force 33 48 (.force 34 50 (.force 35 32 (.fork 51 17 19))))),
    (0x1000200000000, .force 2 1 (.force 4 8 (.force 9 6 (.force 34 50 (.force 36 52 (.force 38 39 (.fork 51 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080041089_204618020 : Winning 26 0x2080041089 0x204618020 :=
  nodePacked 23 1 false
    [(0xe000c21020006, .force 27 19 (.force 9 6 (.force 43 63 (.force 8 4 (.fork 11 10 59))))),
    (0xfff1ffd150106f50, .force 19 27 (.force 51 35 (.force 34 17 (.fork 2 1 50)))),
    (0xa080000, .force 2 1 (.force 63 43 (.force 34 50 (.force 55 39 (.fork 51 17 59)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
