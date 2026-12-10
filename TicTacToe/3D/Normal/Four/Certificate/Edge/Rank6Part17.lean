module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_202009081_8222000000a00 : Winning 27 0x202009081 0x8222000000a00 :=
  nodePacked 26 1 false
    [(0x420040000202422, .force 8 4 (.force 24 27 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 48 32 36)))))),
    (0xf3d7d9ddf9df404c, .force 8 4 (.force 10 5 (.fork 42 58 59))),
    (0x110, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 48 32 (.fork 24 27 36)))))),
    (0x800000000000000, .force 4 8 (.force 10 5 (.force 27 24 (.force 42 58 (.force 21 63 (.force 55 38 (.force 31 16 (.fork 23 19 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009081_100222000000a00 : Winning 27 0x202009081 0x100222000000a00 :=
  nodePacked 26 1 false
    [(0xfef7dd1df0ff646e, .force 8 4 (.force 27 24 (.fork 51 38 39))),
    (0x800c009000110, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 17 29 (.force 48 32 (.fork 18 3 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009081_1000222000000208 : Winning 27 0x202009081 0x1000222000000208 :=
  nodePacked 22 1 false
    [(0xefffddddfdbf6006, .force 4 8 (.fork 5 6 10)),
    (0xd70, .force 51 38 (.force 17 34 (.force 39 27 (.force 23 55 (.fork 21 20 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009108_222000400081 : Winning 27 0x202009108 0x222000400081 :=
  nodePacked 52 1 false
    [(0xeeeedccdb8ab6e76, .force 48 18 (.force 56 60 (.fork 24 36 40))),
    (0x1101001045140000, .force 51 38 (.force 39 27 (.force 35 19 (.force 59 42 (.force 63 55 (.fork 47 31 43)))))),
    (0x10000000000, .force 9 6 (.force 11 10 (.force 59 42 (.force 43 27 (.force 63 23 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009108_222004000810 : Winning 27 0x202009108 0x222004000810 :=
  nodePacked 56 0 false
    [(0xfefed0cdf8fb66e7, .force 24 40 (.fork 48 18 36)),
    (0x1001000040000, .force 40 24 (.force 42 59 (.force 14 13 (.force 38 51 (.force 6 9 (.force 2 10 (.fork 22 54 62))))))),
    (0x10001000000, .force 51 38 (.force 48 18 (.force 60 52 (.force 57 54 (.fork 59 42 58))))),
    (0xc0000000000, .force 48 18 (.fork 24 36 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009108_222020002001 : Winning 27 0x202009108 0x222020002001 :=
  nodePacked 61 1 false
    [(0xdfffddddddff4036, .force 9 6 (.fork 11 7 10)),
    (0xec0, .force 48 18 (.force 24 36 (.force 27 26 (.force 56 40 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009108_10222000000081 : Winning 27 0x202009108 0x10222000000081 :=
  nodePacked 22 1 false
    [(0xffe7dd95edb76e76, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 14 13 (.force 42 59 (.force 2 62 (.fork 6 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009108_100222000000810 : Winning 27 0x202009108 0x100222000000810 :=
  nodePacked 26 0 false
    [(0xfef3dd9df9ff06e7, .force 38 51 (.fork 14 13 50)),
    (0xc004000006000, .force 48 18 (.fork 24 27 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009108_2000222000002001 : Winning 27 0x202009108 0x2000222000002001 :=
  nodePacked 29 1 false
    [(0xec2, .force 21 17 (.force 42 59 (.force 46 63 (.fork 38 34 51)))),
    (0xdfffdddddddf4034, .force 9 6 (.fork 11 7 10))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009108_2000222000202001,
     True.intro⟩

public theorem win_202009408_226000000201 : Winning 27 0x202009408 0x226000000201 :=
  nodePacked 35 1 false
    [(0x2045000520456066, .force 7 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0xdfbadd00ddba0990, .force 14 13 (.force 2 6 (.force 18 48 (.fork 34 32 50))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504009201_44e000000408,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504009201_447000000408,
     True.intro⟩

public theorem win_202201808_222000000222 : Winning 27 0x202201808 0x222000000222 :=
  nodePacked 13 0 false
    [(0xffffddddfddf0555, .fork 15 7 14),
    (0xc080, .force 17 29 (.force 51 38 (.force 35 19 (.fork 34 0 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202201808_222000002202 : Winning 27 0x202201808 0x222000002202 :=
  nodePacked 5 0 false
    [(0x5777dd9ddddf4505, .force 38 51 (.force 4 55 (.fork 7 6 15))),
    (0x2888004000000050, .force 29 17 (.force 15 7 (.force 0 10 (.fork 63 42 46)))),
    (0x8000000000008080, .force 51 38 (.force 35 19 (.force 34 32 (.fork 17 0 29))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202201828_222020002202,
     True.intro⟩

public theorem win_202201808_222000002220 : Winning 27 0x202201808 0x222000002220 :=
  nodePacked 1 0 false
    [(0x8000440000020005, .force 15 7 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x7fff99ddddddc5d0, .force 29 17 (.force 0 2 (.fork 63 42 46)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220180a_222020002220,
     True.intro⟩

public theorem win_202201808_2000222020000002 : Winning 27 0x202201808 0x2000222020000002 :=
  nodePacked 13 0 false
    [(0xdfffdddddddf0775, .fork 15 7 14),
    (0xc080, .force 9 6 (.force 38 51 (.force 4 55 (.fork 8 0 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208011_222020002100 : Winning 27 0x202208011 0x222020002100 :=
  nodePacked 61 1 false
    [(0x5f779999dddd4eee, .force 38 55 (.force 51 12 (.force 34 17 (.fork 42 46 63)))),
    (0x8000400000021000, .force 5 10 (.force 7 6 (.force 55 38 (.force 39 23 (.force 27 51 (.force 26 24 (.force 16 31 (.force 48 32 (.fork 3 11 18))))))))),
    (0x88004400000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 24 27 (.force 16 31 (.force 28 20 (.force 48 32 (.force 19 22 (.fork 18 3 17))))))))),
    (0x40000000000, .force 5 10 (.force 7 6 (.force 38 55 (.force 51 12 (.force 17 34 (.force 1 49 (.fork 3 2 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208011_222020003000 : Winning 27 0x202208011 0x222020003000 :=
  nodePacked 61 1 false
    [(0x5737891555170902, .force 5 10 (.force 7 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))),
    (0x40000000c846ec, .force 55 38 (.force 63 42 (.force 51 59 (.force 34 17 (.force 39 27 (.force 35 32 (.fork 47 31 43))))))),
    (0x808500888000000, .force 63 42 (.force 5 10 (.force 60 62 (.force 6 7 (.force 38 55 (.force 22 54 (.fork 20 23 40))))))),
    (0x4000000000, .force 5 10 (.force 7 6 (.force 3 11 (.force 48 18 (.force 32 16 (.force 63 42 (.force 43 23 (.force 47 31 (.fork 35 34 39))))))))),
    (0x80048000000000, .force 5 10 (.force 7 6 (.force 3 11 (.force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000c04209_2000020b022,
     True.intro⟩

public theorem win_202208081_222000000222 : Winning 27 0x202208081 0x222000000222 :=
  nodePacked 13 2 false
    [(0x77ffd9ddfddf0c4c, .force 12 14 (.force 8 4 (.fork 42 59 63))),
    (0x8800040000005110, .force 17 29 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 11 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208081_222000002022 : Winning 27 0x202208081 0x222000002022 :=
  nodePacked 9 2 false
    [(0x47ffd9dddd9f5054, .force 11 3 (.force 8 10 (.fork 42 59 63))),
    (0x2000000000400808, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x9800040000000500, .force 3 11 (.force 12 6 (.force 51 38 (.fork 17 29 34))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208281_222020002022,
     True.intro⟩

public theorem win_202208081_222000002220 : Winning 27 0x202208081 0x222000002220 :=
  nodePacked 1 2 false
    [(0xdffddddddddd5d5c, .fork 17 29 49),
    (0x2000000020000, .fork 3 2 11),
    (0x2000000000000000, .force 29 17 (.fork 3 2 11))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208083_222020002220,
     True.intro⟩

public theorem win_202208081_222020002020 : Winning 27 0x202208081 0x222020002020 :=
  nodePacked 61 1 false
    [(0x2000000020004, .force 3 11 (.force 48 18 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 16 34))))))),
    (0x8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 39 27 (.force 23 55 (.force 22 20 (.force 19 28 (.force 16 18 (.force 31 26 (.force 48 32 (.fork 49 1 50))))))))))))),
    (0xdef4ddd0d9d85550, .force 3 11 (.force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))),
    (0x800, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 1 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8000c00010000, .force 3 11 (.force 1 2 (.force 49 17 (.force 53 57 (.force 63 42 (.fork 48 18 58)))))),
    (0x101000104040000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 1 49 (.fork 3 2 11)))))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c09402_40ed,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c09402_40dd,
     True.intro⟩

public theorem win_202208081_2222020002000 : Winning 27 0x202208081 0x2222020002000 :=
  nodePacked 61 1 false
    [(0xdf75dd9ddddf0a0a, .force 5 10 (.force 4 6 (.force 38 55 (.fork 12 8 51)))),
    (0x88004000005574, .force 3 11 (.force 63 42 (.force 43 23 (.force 47 31 (.force 48 18 (.force 32 16 (.fork 35 34 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208081_2000222020000020 : Winning 27 0x202208081 0x2000222020000020 :=
  nodePacked 13 1 false
    [(0x57ffd9dddddf0e4e, .force 12 14 (.force 8 4 (.fork 42 59 63))),
    (0x8800040000005110, .force 3 11 (.force 1 2 (.force 17 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20240000b_2022000080084 : Winning 27 0x20240000b 0x2022000080084 :=
  nodePacked 21 4 false
    [(0x7ffdf1ddfd07ff70, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 17 29 (.force 34 51 (.force 48 18 (.fork 32 16 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202402088_2000222020000002 : Winning 27 0x202402088 0x2000222020000002 :=
  nodePacked 21 0 false
    [(0xdffedddd09905f75, .force 18 48 (.force 19 28 (.force 16 17 (.fork 26 30 31)))),
    (0x10000d40f8000, .force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.fork 12 9 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202402088_2000222020200000 : Winning 27 0x202402088 0x2000222020200000 :=
  nodePacked 1 0 false
    [(0x8e05, .force 17 49 (.force 19 28 (.fork 18 16 48))),
    (0xdfffdddddd9f5150, .force 5 9 (.force 0 2 (.fork 15 10 11)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20240208a_2000222020200020,
     True.intro⟩

public theorem win_202600060_1000001041208 : Winning 27 0x202600060 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xff9eff0dfc9bed97, .force 38 54 (.fork 37 39 53)),
    (0x6000e000000000, .force 4 7 (.fork 20 23 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600060_1001000041208 : Winning 27 0x202600060 0x1001000041208 :=
  nodePacked 24 0 false
    [(0xff3effadfc9bed07, .force 38 54 (.fork 4 7 55)),
    (0xc0004000000090, .force 20 23 (.fork 28 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600220_1000001041048 : Winning 27 0x202600220 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfddeddcdfc9bed97, .force 41 57 (.fork 37 45 53)),
    (0x220222000000000, .force 1 13 (.fork 17 29 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600220_1001000041048 : Winning 27 0x202600220 0x1001000041048 :=
  nodePacked 24 0 false
    [(0xfddeddcdfc9bed97, .force 41 57 (.fork 37 45 53)),
    (0x220222000000000, .force 20 23 (.fork 28 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_202600820_1002000048088 : Winning 27 0x202600820 0x1002000048088 :=
  nodePacked 26 0 false
    [(0xfffeffdd60027757, .force 19 28 (.force 23 20 (.fork 27 24 31))),
    (0x99990000, .force 17 29 (.force 41 56 (.fork 1 49 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202608020_222004000808 : Winning 27 0x202608020 0x222004000808 :=
  nodePacked 56 0 false
    [(0x8000040000000401, .force 23 20 (.force 19 28 (.force 27 31 (.force 51 39 (.force 38 12 (.force 6 54 (.fork 4 7 55))))))),
    (0x62ffd0ddf80f70d6, .force 20 23 (.force 0 10 (.force 40 60 (.force 8 24 (.fork 42 59 63))))),
    (0x1c00090001900300, .force 29 17 (.force 28 19 (.force 31 30 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202608020_100222004000008 : Winning 27 0x202608020 0x100222004000008 :=
  nodePacked 11 0 false
    [(0x401, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.force 38 12 (.force 6 54 (.fork 4 7 55))))))),
    (0x2002000020022302, .force 0 10 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 63 42 47))))),
    (0xdefdddddd99d50d4, .force 17 29 (.force 1 49 (.force 10 0 (.fork 9 8 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202618000_1002014040008 : Winning 27 0x202618000 0x1002014040008 :=
  nodePacked 51 0 false
    [(0xff76ff1de10a6f67, .force 23 20 (.force 39 27 (.force 55 7 (.fork 38 4 12)))),
    (0x8000c008901090, .force 17 29 (.force 1 49 (.force 41 61 (.force 0 34 (.force 5 10 (.fork 9 13 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202e00008_222020102000 : Winning 27 0x202e00008 0x222020102000 :=
  nodePacked 61 0 false
    [(0xd0000d0000000005, .force 19 28 (.force 31 27 (.force 18 48 (.fork 26 16 30)))),
    (0xfffd0dddd0fdff2, .force 63 43 (.force 42 0 (.fork 62 2 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202e00080_1002000148008 : Winning 27 0x202e00080 0x1002000148008 :=
  nodePacked 26 0 false
    [(0xfffeffdd60027f77, .force 19 28 (.fork 27 24 31)),
    (0x90090000, .force 17 29 (.force 55 39 (.force 38 4 (.force 51 12 (.force 63 59 (.fork 0 34 42)))))),
    (0x1000000, .force 17 29 (.force 1 49 (.force 41 61 (.force 55 39 (.force 38 4 (.force 35 44 (.force 34 32 (.force 42 46 (.fork 0 51 63)))))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206e00080_1002008148008,
     True.intro⟩

public theorem win_203600020_1001000041048 : Winning 27 0x203600020 0x1001000041048 :=
  nodePacked 9 0 false
    [(0xfddeddcdfc9bed97, .force 41 57 (.fork 37 45 53)),
    (0x220222000000000, .force 20 23 (.fork 28 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_203600020_1001000041208 : Winning 27 0x203600020 0x1001000041208 :=
  nodePacked 6 0 false
    [(0xff3effadfc9bed07, .force 38 54 (.fork 4 7 55)),
    (0xc0004000000090, .force 20 23 (.fork 28 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001029_1222040008000 : Winning 27 0x204001029 0x1222040008000 :=
  nodePacked 60 1 false
    [(0x2246, .force 8 4 (.force 40 20 (.force 24 56 (.force 28 44 (.force 25 27 (.force 19 22 (.fork 51 35 38))))))),
    (0xeffeddddbbff4d90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001029_1001222000008000 : Winning 27 0x204001029 0x1001222000008000 :=
  nodePacked 30 1 false
    [(0xeeeeddddbbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 22)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001029_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001029_1101222000008000,
     True.intro⟩

public theorem win_204001809_62100008400 : Winning 27 0x204001809 0x62100008400 :=
  nodePacked 47 1 false
    [(0x4004000400404046, .force 8 4 (.force 48 18 (.force 24 36 (.force 27 25 (.force 43 59 (.force 23 63 (.force 19 31 (.fork 35 39 51)))))))),
    (0xbff070d0f9b003b0, .force 1 2 (.force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0xa0008020b2000, .force 2 1 (.force 8 4 (.force 18 48 (.force 22 30 (.force 50 34 (.force 38 14 (.fork 6 9 54))))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 43 39 (.force 27 59 (.fork 25 24 38)))))))]
    [18, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041089_204618020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041089_4718020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2080041089_4e18020,
     True.intro⟩

public theorem win_204001809_72000008400 : Winning 27 0x204001809 0x72000008400 :=
  nodePacked 43 1 false
    [(0xf7fe70ccf0fb62f6, .force 27 59 (.force 48 18 (.fork 24 25 36))),
    (0x80000100b000100, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x1000000040000, .force 27 59 (.force 25 24 (.force 51 38 (.force 34 17 (.fork 35 19 32)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2000681044_800400002001b,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2000681044_800440000001b,
     True.intro⟩

public theorem win_204001809_e2000008400 : Winning 27 0x204001809 0xe2000008400 :=
  nodePacked 40 1 false
    [(0xfffe60ccfafa63f6, .force 48 18 (.force 36 24 (.fork 32 16 44))),
    (0x1101000050000, .force 1 2 (.force 6 9 (.force 17 49 (.force 8 4 (.force 24 56 (.force 25 27 (.fork 51 34 38))))))),
    (0x1000000, .force 48 18 (.force 32 16 (.force 44 36 (.fork 60 20 28))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404005009_446100008400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404005009_c46000008400,
     True.intro⟩

public theorem win_204001809_862000008400 : Winning 27 0x204001809 0x862000008400 :=
  nodePacked 32 1 false
    [(0x7ffe70dc7bfa63f6, .fork 48 16 18),
    (0x1000000050000, .force 34 35 (.force 17 51 (.fork 1 2 49)))]
    [31, 40, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304001809_862080008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304001809_872000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304001809_8e2000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304001809_8000862000008400,
     True.intro⟩

public theorem win_204001809_1222040008000 : Winning 27 0x204001809 0x1222040008000 :=
  nodePacked 60 1 false
    [(0xeffeddddbbff60a6, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 28 44 (.force 20 40 (.force 24 16 (.force 25 27 (.force 51 38 (.force 35 19 (.fork 34 17 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204001809_1001222000008000 : Winning 27 0x204001809 0x1001222000008000 :=
  nodePacked 30 1 false
    [(0xeeeeddddbbff60a6, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 2 1 (.force 18 22 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001809_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001809_1101222000008000,
     True.intro⟩

public theorem win_20400800d_1044000400402 : Winning 27 0x20400800d 0x1044000400402 :=
  nodePacked 63 4 false
    [(0x7f36330073057b30, .force 43 23 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 51 17 19))))),
    (0x80, .force 31 47 (.force 16 21 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35)))))),
    (0x80003100020000, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x800880080000, .force 43 23 (.force 11 7 (.force 41 56 (.force 27 59 (.force 25 24 (.force 37 45 (.force 13 49 (.force 12 14 (.fork 9 6 57))))))))),
    (0x300000, .force 31 47 (.force 7 11 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))]
    [6, 23, 27, 34, 39, 43, 46, 51, 54] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_b000000004023000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_9080000004023000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_9000000004023080,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_9000000014023000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_9010000004023000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_9000000004023010,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_9000100004023000,
     moveForcesPacked 47 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_7022218000_9000008004423000),
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6022218000_d000000004023000,
     True.intro⟩

public theorem win_204009011_222000400108 : Winning 27 0x204009011 0x222000400108 :=
  nodePacked 60 1 false
    [(0xefee0084eaae6e66, .force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))),
    (0x1d91911110000, .force 10 5 (.force 14 13 (.force 38 50 (.force 21 55 (.fork 42 58 63))))),
    (0x4000000000, .force 13 14 (.force 20 40 (.force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.fork 28 24 44))))))),
    (0x40000000000, .force 44 28 (.force 40 20 (.force 32 36 (.force 16 48 (.force 21 31 (.force 38 55 (.fork 14 13 50)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002002e04000_800c00010b000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002002e04000_800400810b000,
     True.intro⟩

public theorem win_204009011_1000222000000108 : Winning 27 0x204009011 0x1000222000000108 :=
  nodePacked 22 1 false
    [(0xedb3dd9dfbbf0006, .force 5 10 (.force 6 7 (.force 38 54 (.fork 14 13 50)))),
    (0x248000000000ee0, .force 14 13 (.force 38 50 (.force 21 55 (.force 31 16 (.fork 63 42 47))))),
    (0x4004000006000, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 48 32 (.force 36 24 (.fork 20 23 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20400d001_104000004200c : Winning 27 0x20400d001 0x104000004200c :=
  nodePacked 51 1 false
    [(0xbff2fbb9f9bb0ff2, .fork 38 25 50),
    (0x2000000, .force 34 17 (.force 10 5 (.force 8 4 (.force 35 32 (.force 38 50 (.force 41 44 (.fork 11 9 56))))))),
    (0x4000000000, .force 10 5 (.force 8 4 (.force 27 39 (.force 24 25 (.force 56 40 (.fork 11 9 41)))))),
    (0x4000000000000, .force 34 17 (.force 10 5 (.force 8 4 (.force 35 32 (.force 38 25 (.force 41 44 (.fork 11 9 56)))))))]
    [22, 34, 62] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_7004281000_1000008012500001,
     moveForcesPacked 50 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_7005281000_1008012510001),
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_7004281000_18012500001,
     True.intro⟩

public theorem win_204025001_90000000d0008 : Winning 27 0x204025001 0x90000000d0008 :=
  nodePacked 35 1 false
    [(0x2, .force 15 13 (.force 8 4 (.force 10 5 (.force 9 11 (.force 42 58 (.force 25 59 (.fork 21 29 63))))))),
    (0xb2200200a004, .force 4 8 (.force 34 32 (.force 49 1 (.force 38 50 (.force 42 46 (.fork 21 55 63)))))),
    (0xfff00d91f9f00ff0, .force 38 50 (.force 49 1 (.force 41 44 (.force 37 45 (.fork 13 15 25))))),
    (0x4404400000000, .force 49 1 (.force 8 4 (.force 13 15 (.force 25 37 (.force 21 29 (.fork 42 59 63)))))),
    (0x2000000000000, .force 50 38 (.force 8 4 (.force 15 13 (.force 10 5 (.force 42 58 (.force 25 59 (.fork 21 29 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204028801_90000000d0008 : Winning 27 0x204028801 0x90000000d0008 :=
  nodePacked 35 1 false
    [(0x7bd07bd07bd073d2, .force 10 5 (.force 32 34 (.force 42 58 (.force 47 37 (.fork 63 21 31))))),
    (0x8420840580200424, .force 49 1 (.force 41 56 (.force 37 45 (.force 13 25 (.force 14 12 (.fork 38 44 50)))))),
    (0x4002000000000, .force 49 1 (.force 41 56 (.force 38 44 (.force 34 32 (.force 42 46 (.fork 10 5 58))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502041108_d0000000b0001,
     True.intro⟩

public theorem win_204088c00_8000d00000009 : Winning 27 0x204088c00 0x8000d00000009 :=
  nodePacked 17 1 false
    [(0xfef0ddd0fbf473f4, .force 1 49 (.force 41 56 (.fork 37 45 48))),
    (0x4000000010000, .force 48 37 (.force 1 49 (.force 41 56 (.force 21 61 (.force 25 29 (.fork 9 8 57)))))),
    (0x103222000000000, .force 16 18 (.force 8 9 (.force 21 31 (.force 25 29 (.fork 42 58 59)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2040a8c00_8000d0000000b,
     True.intro⟩

public theorem win_20420000b_1022000020804 : Winning 27 0x20420000b 0x1022000020804 :=
  nodePacked 12 4 false
    [(0x7bfcf9ddf9dd0190, .force 9 6 (.force 5 13 (.force 10 15 (.fork 42 58 63)))),
    (0xe660, .force 8 4 (.force 31 16 (.force 42 63 (.force 25 59 (.force 27 24 (.force 19 23 (.fork 51 35 38))))))),
    (0x8402040002000000, .force 4 8 (.force 9 6 (.force 13 5 (.force 14 15 (.fork 38 50 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20420000b_1022000028004 : Winning 27 0x20420000b 0x1022000028004 :=
  nodePacked 12 4 false
    [(0x110, .force 31 16 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.force 23 43 (.force 40 20 (.force 19 27 (.force 25 22 (.force 62 61 (.fork 51 35 38))))))))))),
    (0xee0, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 35 32 (.fork 51 19 25)))))),
    (0x7bfef9ddfbdd6000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 63)))),
    (0x8400040000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 31 16 (.force 38 55 (.force 22 54 (.force 23 20 (.force 19 27 (.fork 25 28 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20420000b_1022002008004 : Winning 27 0x20420000b 0x1022002008004 :=
  nodePacked 9 4 false
    [(0x8400040000005dd0, .force 13 5 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 16 18 31))))),
    (0x20, .force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 17 49 51)))))),
    (0x2000, .force 49 17 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63))))),
    (0x7bfcf9ddf9df0000, .force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63)))),
    (0x2000000000000, .force 13 5 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 35 32 (.fork 51 17 19))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20420000b_3022000008004 : Winning 27 0x20420000b 0x3022000008004 :=
  nodePacked 25 4 false
    [(0xfff0ed9189907ff0, .force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 22 28 30))))),
    (0x104c704f0000, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 10 11 58)))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620000b_7022000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620000b_b022000008004,
     True.intro⟩

public theorem win_20420000b_9022000008004 : Winning 27 0x20420000b 0x9022000008004 :=
  nodePacked 25 4 false
    [(0xfff0fd5dd1dd7ff0, .fork 17 29 49),
    (0x8020020000, .force 27 24 (.force 31 16 (.force 63 42 (.fork 23 19 43)))),
    (0x4000000000000, .force 49 17 (.force 27 24 (.force 31 16 (.force 63 42 (.fork 23 19 43)))))]
    [27, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620000b_9022008008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620000b_b022000008004,
     True.intro⟩

public theorem win_204200029_1022000008102 : Winning 27 0x204200029 0x1022000008102 :=
  nodePacked 51 2 false
    [(0xfff6fdd0fbd57ed4, .force 35 19 (.fork 34 17 32)),
    (0x500020000, .force 19 35 (.force 31 16 (.force 23 27 (.fork 63 42 43)))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200029_1022000008104 : Winning 27 0x204200029 0x1022000008104 :=
  nodePacked 51 1 false
    [(0xfff6fdd0fbd57ed2, .force 35 19 (.fork 34 17 32)),
    (0x500020000, .force 19 35 (.force 31 16 (.force 23 27 (.fork 63 42 43)))),
    (0x800080000, .force 17 34 (.force 1 49 (.force 25 29 (.force 9 13 (.fork 12 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204208801_801040000040108 : Winning 27 0x204208801 0x801040000040108 :=
  nodePacked 25 1 false
    [(0x72ded9ddf9db72d6, .force 5 10 (.force 37 53 (.fork 41 45 56))),
    (0x8520222000000420, .force 17 29 (.force 51 34 (.fork 27 24 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204209020_1020040440008 : Winning 27 0x204209020 0x1020040440008 :=
  nodePacked 60 0 false
    [(0x114891110401, .force 13 14 (.force 1 9 (.force 37 53 (.fork 49 17 25)))),
    (0xeffeecb52a8a6bd6, .force 28 44 (.force 16 31 (.force 0 10 (.fork 20 24 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204209020_1001000040440008 : Winning 27 0x204209020 0x1001000040440008 :=
  nodePacked 41 0 false
    [(0xeeceddddbb9b6fd7, .fork 37 45 53),
    (0x30202000000000, .force 56 11 (.force 1 61 (.fork 13 9 14)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5004208028_d00000b001000,
     True.intro⟩

public theorem win_20420c004_4000226000000400 : Winning 27 0x20420c004 0x4000226000000400 :=
  nodePacked 35 0 false
    [(0xb00000000000b, .force 34 32 (.force 18 50 (.force 22 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25))))))),
    (0xbbb05900fbd13bf0, .force 34 32 (.force 18 50 (.force 3 48 (.force 0 1 (.fork 51 17 19))))),
    (0x400020000, .force 31 16 (.force 47 63 (.force 39 43 (.force 51 27 (.force 3 19 (.force 18 48 (.force 22 30 (.force 23 20 (.fork 7 11 55))))))))),
    (0x8000000c0000, .force 12 13 (.force 16 31 (.force 32 34 (.force 0 48 (.force 8 4 (.force 1 3 (.force 42 63 (.force 25 59 (.fork 17 29 49))))))))),
    (0x444000100000000, .force 31 16 (.force 47 63 (.force 39 43 (.force 27 51 (.force 25 24 (.force 29 17 (.force 28 30 (.fork 19 22 23)))))))),
    (0x40000000000, .force 31 16 (.force 34 32 (.force 47 63 (.force 18 50 (.force 3 48 (.force 0 1 (.fork 51 17 19)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502403002_200044e000000200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502403002_2000447000000200,
     True.intro⟩

public theorem win_20420c004_4004222000000400 : Winning 27 0x20420c004 0x4004222000000400 :=
  nodePacked 63 0 false
    [(0x3bbb5ddd7bde3bfb, .fork 31 16 47),
    (0x80010000, .force 12 13 (.force 29 46 (.force 25 17 (.force 27 24 (.fork 51 38 39))))),
    (0x800000000000, .force 16 31 (.force 0 42 (.force 32 48 (.force 34 35 (.force 1 3 (.fork 17 49 51))))))]
    [54, 58] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_2412019000_444081880000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_2412019000_444089080000,
     True.intro⟩

end TicTacToe.Qubic
