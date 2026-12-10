module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200809_200020000000082 : Winning 29 0x200809 0x200020000000082 :=
  nodePacked 9 2 false
    [(0xfdfffdffffdfe024, .force 8 10 (.fork 12 4 6)),
    (0x1050, .force 42 63 (.force 10 8 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))),
    (0x500, .force 63 42 (.force 43 23 (.force 59 27 (.force 12 6 (.force 29 46 (.force 17 25 (.fork 51 34 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_400020000000082 : Winning 29 0x200809 0x400020000000082 :=
  nodePacked 12 2 false
    [(0xfbfffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))),
    (0x660, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_800020000000082 : Winning 29 0x200809 0x800020000000082 :=
  nodePacked 51 2 false
    [(0x7575b9b9fddde464, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x440000001310, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22))))))),
    (0x2000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 48 32 37)))))))),
    (0x8282000200000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10)))))]
    [17, 34, 38] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_140000010044,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_140000010204,
     moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401109_140002010014),
     True.intro⟩

public theorem win_200809_800020000008002 : Winning 29 0x200809 0x800020000008002 :=
  nodePacked 51 2 false
    [(0xf7f7a9b3dddd60a4, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 9 6 10))))),
    (0x440000001310, .force 17 34 (.force 25 29 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27))))))),
    (0x100820000440, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x2000000, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 42 63 (.force 22 62 (.force 20 23 (.force 38 46 (.force 54 6 (.fork 60 40 57)))))))))))]
    [17, 34, 38] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_1140000000044,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_1140000000204,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401009_1140002000004,
     True.intro⟩

public theorem win_200809_1000020000000082 : Winning 29 0x200809 0x1000020000000082 :=
  nodePacked 12 2 false
    [(0xeffffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_2000020000000082 : Winning 29 0x200809 0x2000020000000082 :=
  nodePacked 12 2 false
    [(0xdffffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_2000020000000084 : Winning 29 0x200809 0x2000020000000084 :=
  nodePacked 12 1 false
    [(0xdffffdffffdfe002, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_2000020000008004 : Winning 29 0x200809 0x2000020000008004 :=
  nodePacked 12 1 false
    [(0xdffffdffffdf60a2, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_4000020000000082 : Winning 29 0x200809 0x4000020000000082 :=
  nodePacked 12 2 false
    [(0xbffffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_4000020000008002 : Winning 29 0x200809 0x4000020000008002 :=
  nodePacked 12 2 false
    [(0xbffffdffffdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8000020000000082 : Winning 29 0x200809 0x8000020000000082 :=
  nodePacked 12 2 false
    [(0x7ffffdffffdfe004, .force 8 4 (.fork 9 6 10)),
    (0x460, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))))]
    [4, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000000092,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000000182,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000000282,
     True.intro⟩

public theorem win_200809_8000020000008002 : Winning 29 0x200809 0x8000020000008002 :=
  nodePacked 12 2 false
    [(0x7fff7dff7fdf60a4, .force 8 4 (.fork 9 6 10)),
    (0x400, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))]
    [4, 6, 8, 9, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000008102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020000008202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000020080008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_8000820000008002,
     True.intro⟩

public theorem win_200809_8000020000080002 : Winning 29 0x200809 0x8000020000080002 :=
  nodePacked 12 2 false
    [(0x7ffffdffffd7e0a4, .force 8 4 (.fork 9 6 10)),
    (0x310, .force 15 7 (.force 5 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x440, .force 4 8 (.force 15 7 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8000020020000002 : Winning 29 0x200809 0x8000020020000002 :=
  nodePacked 12 2 false
    [(0x7ffffdffdfdfe0a4, .force 8 4 (.fork 9 6 10)),
    (0x350, .force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 36 24 (.force 38 39 (.force 25 51 (.fork 13 14 49))))))))),
    (0x400, .force 4 8 (.force 7 15 (.fork 6 5 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8000020100000002 : Winning 29 0x200809 0x8000020100000002 :=
  nodePacked 12 2 false
    [(0x7ffffdfeffdfe0a4, .force 8 4 (.fork 9 6 10)),
    (0x350, .force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.force 36 24 (.force 38 39 (.force 25 51 (.fork 13 14 49))))))))),
    (0x400, .force 4 8 (.force 7 15 (.fork 6 5 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8000020400000002 : Winning 29 0x200809 0x8000020400000002 :=
  nodePacked 12 2 false
    [(0x7ffffdfbffdfe0a4, .force 8 4 (.fork 9 6 10)),
    (0x350, .force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 18 33 (.force 38 39 (.force 25 51 (.fork 13 14 49))))))))),
    (0x400, .force 4 8 (.force 7 15 (.fork 6 5 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809_8100002000000020 : Winning 29 0x200809 0x8100002000000020 :=
  nodePacked 22 1 false
    [(0x6efffcdfff0ff7d6, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 1 2 (.fork 41 60 61)),
    (0x1000020000000000, .force 2 1 (.force 7 15 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 10 14 (.fork 9 8 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200811_8188 : Winning 29 0x200811 0x8188 :=
  nodePacked 37 1 false
    [(0x677701003f5f7666, .force 38 55 (.force 39 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 44 45 (.fork 35 41 43))))))),
    (0x8ba8bc0800000, .force 55 38 (.force 53 5 (.force 52 54 (.force 20 36 (.force 63 42 (.force 48 58 (.fork 60 40 56))))))),
    (0x800400400000000, .force 55 38 (.force 53 5 (.force 52 54 (.force 20 36 (.force 60 40 (.force 56 48 (.force 41 26 (.force 61 1 (.fork 63 42 62))))))))),
    (0x1080005000000000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.force 26 31 (.force 41 56 (.force 45 33 (.force 61 1 (.force 13 29 (.fork 49 25 57)))))))))),
    (0x40000000000, .force 55 38 (.force 53 5 (.force 52 54 (.force 20 36 (.force 60 40 (.force 56 48 (.force 41 26 (.force 61 1 (.force 57 49 (.force 63 62 (.fork 59 51 58))))))))))),
    (0x8000000000000000, .force 55 38 (.force 53 5 (.force 52 54 (.force 20 36 (.force 60 40 (.force 56 48 (.force 41 26 (.force 61 1 (.force 49 57 (.force 13 25 (.fork 45 29 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200811_9088 : Winning 29 0x200811 0x9088 :=
  nodePacked 20 1 false
    [(0x61001a0104400006, .force 52 36 (.force 55 38 (.force 54 53 (.force 63 42 (.force 51 59 (.fork 60 40 57)))))),
    (0xeeee0eefa8f0520, .force 52 36 (.force 60 40 (.force 63 42 (.force 61 62 (.force 41 1 (.fork 56 26 48)))))),
    (0x1000000, .force 36 52 (.force 40 60 (.force 44 32 (.force 38 55 (.force 41 35 (.fork 42 43 63)))))),
    (0x11001000000000, .force 22 23 (.force 60 40 (.force 63 42 (.force 61 62 (.force 41 1 (.force 26 56 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0x10000000000, .force 52 36 (.force 55 38 (.force 54 53 (.force 63 42 (.force 51 59 (.force 60 57 (.force 61 62 (.force 41 1 (.fork 56 26 48))))))))),
    (0x40000000000, .force 52 36 (.force 60 40 (.force 55 38 (.force 54 53 (.force 51 57 (.force 63 59 (.force 61 62 (.force 41 1 (.fork 56 26 48))))))))),
    (0x1000000000000000, .force 22 23 (.force 52 36 (.force 55 38 (.force 53 54 (.force 37 5 (.force 63 42 (.force 48 58 (.force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.fork 51 34 59)))))))))))),
    (0x8000000000000000, .force 38 55 (.force 36 52 (.force 40 60 (.force 44 32 (.force 41 35 (.force 56 26 (.force 8 24 (.force 9 10 (.force 25 57 (.fork 42 43 59))))))))))]
    [6, 9, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_224003_b208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_224003_b048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_224003_b088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_224003_b808,
     True.intro⟩

public theorem win_200811_2008088 : Winning 29 0x200811 0x2008088 :=
  nodePacked 41 1 false
    [(0x7af731bf595f0026, .force 8 12 (.force 26 56 (.force 42 63 (.fork 10 9 58)))),
    (0x8c840a0807240, .force 61 1 (.force 56 26 (.force 63 42 (.force 60 62 (.force 20 40 (.fork 52 36 48)))))),
    (0x100000004000100, .force 42 63 (.force 1 61 (.force 43 40 (.force 38 55 (.force 35 44 (.force 34 46 (.force 32 33 (.fork 47 37 39)))))))),
    (0x8400000000000400, .force 56 26 (.force 12 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 52 36 48))))))),
    (0x40000000000, .force 61 1 (.force 26 56 (.force 16 31 (.force 32 48 (.force 38 55 (.force 44 35 (.force 40 36 (.force 60 20 (.fork 12 8 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200811_40000008088 : Winning 29 0x200811 0x40000008088 :=
  nodePacked 41 1 false
    [(0xa222400220026222, .force 38 55 (.force 44 35 (.force 56 26 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 52 36 48))))))),
    (0x59ddb9ddd9dd0044, .force 1 61 (.force 8 12 (.force 9 10 (.force 25 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))))),
    (0x100, .force 61 1 (.force 26 56 (.force 16 31 (.force 48 32 (.force 38 55 (.force 50 14 (.force 51 49 (.force 17 34 (.fork 25 12 29))))))))),
    (0x400000004000400, .force 61 1 (.force 12 8 (.force 38 55 (.force 25 51 (.force 57 9 (.force 29 17 (.force 13 45 (.fork 49 37 53)))))))),
    (0x1000, .force 1 61 (.force 26 56 (.force 16 31 (.force 32 48 (.force 38 55 (.force 35 44 (.force 33 34 (.force 49 17 (.force 37 45 (.force 13 25 (.fork 5 9 53))))))))))),
    (0x2002000000, .force 61 1 (.force 26 56 (.force 16 31 (.force 32 48 (.force 38 55 (.force 44 35 (.force 40 36 (.force 60 20 (.fork 12 8 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200811_400000008088 : Winning 29 0x200811 0x400000008088 :=
  nodePacked 41 1 false
    [(0x75ffb9ffdddf0066, .force 8 12 (.force 9 10 (.force 25 57 (.fork 42 59 63)))),
    (0xa00000022003700, .force 63 42 (.force 61 1 (.force 60 62 (.force 20 40 (.force 52 36 (.fork 56 26 48)))))),
    (0x8000040000004000, .force 56 26 (.force 12 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 52 36 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100c_c00011 : Winning 29 0x20100c 0xc00011 :=
  nodePacked 48 1 false
    [(0x2, .force 6 9 (.force 18 33 (.force 50 34 (.force 14 10 (.force 38 26 (.fork 51 25 49)))))),
    (0xffb0bbb0dd10efa0, .force 18 33 (.force 50 34 (.force 51 49 (.force 25 38 (.force 17 29 (.fork 19 16 35)))))),
    (0x40, .force 36 24 (.force 18 33 (.force 50 34 (.force 51 49 (.force 38 25 (.force 26 14 (.fork 37 15 39))))))),
    (0x42440022090000, .force 6 9 (.force 18 33 (.force 50 34 (.force 14 10 (.force 15 13 (.fork 26 37 38)))))),
    (0xf00060000, .force 24 36 (.force 6 9 (.force 14 10 (.force 15 13 (.force 26 37 (.force 25 27 (.fork 38 50 51))))))),
    (0x4000000000, .force 6 9 (.force 18 33 (.force 50 34 (.force 14 10 (.force 15 13 (.force 26 37 (.force 16 31 (.force 19 17 (.fork 51 35 49))))))))),
    (0xc000000000000, .force 6 9 (.force 18 33 (.force 14 10 (.force 15 13 (.force 24 36 (.force 26 37 (.force 25 27 (.force 17 29 (.fork 16 19 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100c_c00012 : Winning 29 0x20100c 0xc00012 :=
  nodePacked 25 0 false
    [(0x420020001, .force 6 9 (.force 14 10 (.force 38 51 (.force 26 50 (.force 24 27 (.force 48 36 (.fork 15 13 37))))))),
    (0x7775bbb9dd1deee0, .force 29 17 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55))))),
    (0x8882440200000100, .force 17 29 (.force 51 38 (.force 34 0 (.force 18 50 (.fork 19 16 35))))),
    (0x8004000000000, .force 6 9 (.force 14 10 (.force 29 17 (.force 46 63 (.force 30 62 (.force 28 31 (.force 60 44 (.fork 15 13 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20100c_d00001 : Winning 29 0x20100c 0xd00001 :=
  nodePacked 15 1 false
    [(0xeffffeffff0f09b2, .force 6 9 (.fork 14 10 13)),
    (0x400, .force 9 6 (.force 13 14 (.force 1 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))))),
    (0x6000, .force 6 9 (.force 7 11 (.force 5 4 (.force 37 53 (.force 48 26 (.force 18 33 (.force 36 24 (.force 38 39 (.force 50 34 (.fork 51 25 49))))))))))]
    [6, 9, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_10000d00001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_1000000000d00001,
     True.intro⟩

public theorem win_20100c_d00002 : Winning 29 0x20100c 0xd00002 :=
  nodePacked 15 0 false
    [(0xffffffffff0f0991, .force 6 9 (.fork 14 10 13)),
    (0x6000, .force 7 11 (.force 6 9 (.force 5 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 10 42))))))))]
    [5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00402,
     True.intro⟩

public theorem win_20100c_6000000011 : Winning 29 0x20100c 0x6000000011 :=
  nodePacked 22 1 false
    [(0xfeff00fff0fefe2, .force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60)))),
    (0x8000080000900000, .force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 60 41 44)))))))),
    (0x3010030000000000, .force 6 9 (.force 14 10 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 23 20 43)))))),
    (0x4000040000000000, .force 6 9 (.force 14 10 (.force 15 13 (.force 11 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60100c_7000000011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60100c_e000000011,
     True.intro⟩

public theorem win_20100c_6000000012 : Winning 29 0x20100c 0x6000000012 :=
  nodePacked 22 0 false
    [(0x80000900001, .force 6 9 (.force 14 10 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61)))))),
    (0x3ffff30fff0fefe0, .force 42 62 (.force 63 0 (.fork 23 20 43))),
    (0xc000040000000000, .force 9 6 (.force 20 23 (.force 41 60 (.force 25 57 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60100c_7000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60100c_e000000012,
     True.intro⟩

public theorem win_20100c_7000000010 : Winning 29 0x20100c 0x7000000010 :=
  nodePacked 39 0 false
    [(0x60000000001, .force 6 9 (.force 14 10 (.force 15 13 (.force 27 51 (.force 11 7 (.force 43 59 (.force 63 23 (.fork 47 31 35)))))))),
    (0xfeff80fff0fefe0, .force 0 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x7000010000400000, .force 0 1 (.force 63 42 (.force 43 23 (.force 47 35 (.force 15 31 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000000000800000, .force 6 9 (.force 14 10 (.force 15 13 (.force 11 7 (.force 1 0 (.force 27 51 (.force 41 61 (.force 22 60 (.force 62 42 (.force 26 56 (.fork 30 18 46)))))))))))]
    [1, 20, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008011_222000002100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008011_222020002000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008011_2000222000002000,
     True.intro⟩

public theorem win_20100c_e000000010 : Winning 29 0x20100c 0xe000000010 :=
  nodePacked 36 0 false
    [(0xf7ff80fff0fef60, .force 0 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf080050000d00080, .force 0 1 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))),
    (0x20000000000, .force 0 1 (.force 6 9 (.force 10 14 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 42 58 63)))))))]
    [0, 1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200201108_222000000003,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200201108_222000000012,
     True.intro⟩

public theorem win_201028_8000000000008041 : Winning 29 0x201028 0x8000000000008041 :=
  nodePacked 25 1 false
    [(0x2623202000002202, .force 51 38 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.force 17 29 (.fork 16 18 26))))))),
    (0x59dc5ddf5ddd4d94, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20020020000, .force 37 53 (.force 49 13 (.force 51 38 (.force 48 50 (.force 24 36 (.force 18 33 (.force 26 27 (.force 22 30 (.fork 19 28 35)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601028_8000000080008201,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601028_8000800000008201,
     True.intro⟩

public theorem win_201028_8000000000808040 : Winning 29 0x201028 0x8000000000808040 :=
  nodePacked 25 0 false
    [(0x59dc5ddf5d5d4d95, .force 29 17 (.force 37 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x2, .force 17 29 (.force 37 53 (.force 49 13 (.force 51 38 (.force 19 35 (.force 18 16 (.fork 48 33 50))))))),
    (0x2200220000002200, .force 51 38 (.force 35 19 (.force 17 29 (.force 34 0 (.force 33 32 (.force 48 18 (.fork 49 1 50))))))),
    (0x423002020020000, .force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 13 61))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601028_80000000a0008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601028_8000800020008200,
     True.intro⟩

public theorem win_201028_8000000000808200 : Winning 29 0x201028 0x8000000000808200 :=
  nodePacked 25 0 false
    [(0x5bd05f9d5d594dd5, .force 17 29 (.force 37 53 (.force 49 13 (.force 33 1 (.force 48 18 (.fork 51 38 50)))))),
    (0x2427202200002002, .force 17 29 (.force 51 38 (.force 19 35 (.force 28 22 (.force 16 18 (.force 24 20 (.fork 26 27 31))))))),
    (0x20060000, .force 38 51 (.force 55 4 (.force 53 37 (.force 54 52 (.force 22 6 (.force 28 19 (.fork 60 41 44))))))),
    (0x8004000000000, .force 17 29 (.force 37 53 (.force 49 13 (.force 1 33 (.force 0 2 (.force 4 8 (.force 7 6 (.force 22 52 (.fork 41 60 61)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601028_80000000a0008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601028_8000800020008040,
     True.intro⟩

public theorem win_201028_8000000080008001 : Winning 29 0x201028 0x8000000080008001 :=
  nodePacked 47 1 false
    [(0x720676073c472c06, .force 6 9 (.force 4 7 (.force 38 55 (.force 37 53 (.force 39 36 (.force 35 43 (.fork 51 19 25))))))),
    (0x9d809d843984190, .force 9 6 (.force 1 13 (.force 41 61 (.force 37 53 (.force 45 33 (.force 44 46 (.fork 60 28 22))))))),
    (0x421002000000000, .force 9 6 (.force 1 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001408_1000000018041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001408_1000000018041,
     True.intro⟩

public theorem win_201028_8000000080808000 : Winning 29 0x201028 0x8000000080808000 :=
  nodePacked 47 0 false
    [(0x7000060100412007, .force 6 9 (.force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 35 43 (.fork 51 19 25))))))),
    (0xbde79de77164d90, .force 9 6 (.force 1 13 (.force 2 0 (.force 37 53 (.force 42 32 (.force 22 62 (.fork 41 60 61))))))),
    (0x421002000000000, .force 9 6 (.force 1 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))]
    [6, 9, 19, 27] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001408_1000000050041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001408_1000000050201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001408_10000000d0001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001408_1000000070001,
     True.intro⟩

public theorem win_201028_8000004000008001 : Winning 29 0x201028 0x8000004000008001 :=
  nodePacked 22 1 false
    [(0x7fcf7f9f7f9f6d06, .force 6 9 (.force 7 4 (.fork 37 52 53))),
    (0x30002000000090, .force 9 6 (.force 1 13 (.fork 41 60 61))),
    (0x240, .force 20 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_8000004080008001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_8000804000008001,
     True.intro⟩

public theorem win_201028_8000040000000041 : Winning 29 0x201028 0x8000040000000041 :=
  nodePacked 25 1 false
    [(0x2b0020020202, .force 37 53 (.force 13 49 (.force 15 14 (.force 48 26 (.force 36 24 (.fork 38 39 51)))))),
    (0x59dcd0dfddddcd94, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x2623002000002000, .force 17 29 (.force 51 38 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201028_8000800000008001 : Winning 29 0x201028 0x8000800000008001 :=
  nodePacked 31 1 false
    [(0xca744270c870c94, .force 9 6 (.force 1 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x6110091061106102, .force 6 9 (.force 4 7 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 60 54))))))),
    (0x1200220812000000, .force 6 9 (.force 4 7 (.force 26 16 (.force 38 55 (.force 14 50 (.force 2 10 (.force 22 54 (.force 30 18 (.fork 62 42 46))))))))),
    (0x4810c000480000, .force 9 6 (.force 1 13 (.force 26 16 (.force 41 61 (.force 11 56 (.force 8 10 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2088201_8000800001028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2088201_8000800001028,
     True.intro⟩

public theorem win_201028_8000800000808000 : Winning 29 0x201028 0x8000800000808000 :=
  nodePacked 31 0 false
    [(0x6100000024016d07, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))),
    (0x1000220000000010, .force 9 6 (.force 13 1 (.force 16 26 (.force 37 53 (.force 25 49 (.force 17 29 (.force 19 18 (.fork 51 35 38)))))))),
    (0xeff5dff5b5e0080, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 26 16 (.force 41 61 (.fork 11 10 56)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2088201_8000800020028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2088201_8000800020408,
     True.intro⟩

public theorem win_201408_8000040000000003 : Winning 29 0x201408 0x8000040000000003 :=
  nodePacked 15 2 false
    [(0x7ffffbffffdf6034, .force 9 6 (.fork 11 7 8)),
    (0x980, .force 6 9 (.fork 14 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000043,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8000040000000051,
     True.intro⟩

public theorem win_201408_8000040000000021 : Winning 29 0x201408 0x8000040000000021 :=
  nodePacked 15 1 false
    [(0xcef88ef8ccf6006, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000061,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8000040000000061,
     True.intro⟩

public theorem win_201408_8000040000000041 : Winning 29 0x201408 0x8000040000000041 :=
  nodePacked 15 1 false
    [(0x75d8d99db99b0004, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 25 49 57))))))))),
    (0x4220240440000, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 25 49 (.force 17 29 (.force 38 51 (.force 48 26 (.fork 36 24 39)))))))))),
    (0x4000000, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 25 49 (.force 38 51 (.force 36 39 (.force 48 24 (.force 33 18 (.fork 41 45 57))))))))))),
    (0x2000000000000, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 36 24 (.force 38 39 (.fork 25 51 57))))))))))),
    (0x200000000000000, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 36 24 (.force 38 39 (.fork 25 49 51)))))))))))]
    [1, 4, 5, 7, 8, 9, 11, 13, 14, 25, 37, 38, 48, 53, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000043,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000061,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_80000400000000c1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000141,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000241,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000040000000841,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8000040000000281,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8000040000000a01,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209c08_80000400020000c1),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000042000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000044000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8001040000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8020040000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8800040000000041,
     True.intro⟩

public theorem win_201408_8000040000000081 : Winning 29 0x201408 0x8000040000000081 :=
  nodePacked 41 1 false
    [(0x7b7e8b7fd87e836, .force 6 9 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))),
    (0x240, .force 1 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 36 24 (.fork 37 39 45)))))))))),
    (0x848114800580100, .force 1 61 (.force 9 6 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37)))))),
    (0x2000000, .force 6 9 (.force 14 2 (.force 15 13 (.force 22 60 (.force 38 54 (.force 4 55 (.force 26 50 (.force 18 30 (.fork 48 33 37))))))))),
    (0x7000000000000000, .force 9 6 (.force 11 8 (.force 25 57 (.force 17 29 (.force 26 56 (.force 16 31 (.force 19 18 (.fork 51 35 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201408_8000040000000801 : Winning 29 0x201408 0x8000040000000801 :=
  nodePacked 25 1 false
    [(0x7202202200002262, .force 17 29 (.force 51 38 (.force 19 35 (.force 16 18 (.force 31 26 (.force 22 28 (.fork 23 20 27))))))),
    (0xdfdd9ddddddc194, .force 9 6 (.force 17 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37)))))),
    (0x20020020000, .force 6 9 (.force 14 2 (.force 13 15 (.force 37 49 (.force 5 53 (.force 4 7 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201408_8000040000008001 : Winning 29 0x201408 0x8000040000008001 :=
  nodePacked 26 1 false
    [(0x5a309a3098308a2, .force 6 9 (.force 14 2 (.force 38 50 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))))),
    (0x2014601460146010, .force 9 6 (.force 11 8 (.force 41 56 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 57 51))))))),
    (0x1200020802080100, .force 6 9 (.force 14 2 (.force 38 50 (.force 4 55 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x48104010400004, .force 9 6 (.force 11 8 (.force 41 56 (.force 1 61 (.force 13 5 (.force 25 57 (.force 17 29 (.fork 49 33 37)))))))),
    (0x4000800000000000, .force 31 16 (.force 9 6 (.force 11 8 (.force 41 56 (.force 25 57 (.force 29 17 (.force 28 30 (.fork 60 22 44)))))))),
    (0x800000000000000, .force 31 16 (.force 6 9 (.force 14 2 (.force 38 50 (.force 22 54 (.force 23 20 (.force 19 27 (.fork 51 25 35))))))))]
    [6, 9, 31] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408041_8004000001028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408041_8004000001028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408041_8004000081008,
     True.intro⟩

public theorem win_201408_8000042000000001 : Winning 29 0x201408 0x8000042000000001 :=
  nodePacked 15 1 false
    [(0xcef08ce8ccf09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7))]
    [6, 9, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000042000000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8000042000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000042100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8000842000000001,
     True.intro⟩

public theorem win_201408_8001040000000001 : Winning 29 0x201408 0x8001040000000001 :=
  nodePacked 15 1 false
    [(0x8ce88ee8cce09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7))]
    [6, 9, 16, 32, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8001040000000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8001040000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8001040000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8001040100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8021040000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8401040000000001,
     True.intro⟩

public theorem win_201408_8020040000000001 : Winning 29 0x201408 0x8020040000000001 :=
  nodePacked 15 1 false
    [(0x8ce88ef8ccf09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7))]
    [6, 9, 48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8020040000000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8020040000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8021040000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8420040000000001,
     True.intro⟩

public theorem win_201808_22000000024 : Winning 29 0x201808 0x22000000024 :=
  nodePacked 63 0 false
    [(0x40008501004007d1, .force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))),
    (0x3fff50dcff9fe002, .force 0 42 (.force 8 4 (.fork 9 6 10))),
    (0x80000000000, .force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.fork 0 8 42)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002428000_8808000081000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002428000_8088000081000000,
     True.intro⟩

public theorem win_201808_22000000030 : Winning 29 0x201808 0x22000000030 :=
  nodePacked 63 0 false
    [(0x7da7908ddd0dc585, .force 6 9 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.fork 38 51 54)))))),
    (0x250090000d02242, .force 7 15 (.force 29 46 (.force 25 17 (.force 51 38 (.force 59 55 (.fork 42 0 8)))))),
    (0x8045000020000, .force 29 46 (.force 15 7 (.force 6 9 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x400022000000, .force 43 23 (.force 59 27 (.force 0 42 (.force 2 1 (.force 51 55 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002428000_88080000c0000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002428000_80880000c0000000,
     True.intro⟩

public theorem win_201808_22000000060 : Winning 29 0x201808 0x22000000060 :=
  nodePacked 0 1 false
    [(0x7d759999fdddc486, .force 4 8 (.force 38 55 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x110, .force 7 15 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 59 27 (.fork 51 38 55))))))),
    (0x202400402022200, .force 63 42 (.force 43 23 (.force 59 27 (.force 4 8 (.fork 55 38 51))))),
    (0x88004000000000, .force 63 42 (.force 15 7 (.force 4 8 (.force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))))),
    (0x40000000000, .force 4 8 (.force 15 7 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_22200000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_222000000060,
     True.intro⟩

public theorem win_201808_220000000a0 : Winning 29 0x201808 0x220000000a0 :=
  nodePacked 0 1 false
    [(0x77671098dd9de646, .force 4 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x880000000000110, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8004502020000, .force 2 1 (.force 4 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44))))))))),
    (0x8000c90020000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))),
    (0x40000000000, .force 1 2 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))))]
    [22, 33, 45, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_220004000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_222000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_2220000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_100220000000a0,
     True.intro⟩

public theorem win_201808_22000000120 : Winning 29 0x201808 0x22000000120 :=
  nodePacked 63 0 false
    [(0x7777959d5555e6d7, .force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))),
    (0x4000a00a0000, .force 23 43 (.force 7 15 (.force 55 39 (.force 38 4 (.fork 51 25 59))))),
    (0x88808400a800000, .force 42 0 (.force 15 7 (.force 13 14 (.force 31 47 (.force 29 46 (.force 45 61 (.fork 30 28 60)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002428000_8808000080040000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002428000_8088000080040000,
     True.intro⟩

public theorem win_201808_22000000220 : Winning 29 0x201808 0x22000000220 :=
  nodePacked 25 0 false
    [(0x40000000101, .force 29 17 (.force 63 46 (.force 43 23 (.force 59 27 (.fork 51 38 55))))),
    (0x77ff91dd5555c4d4, .force 29 17 (.force 63 46 (.force 43 23 (.force 59 27 (.fork 42 0 8))))),
    (0x200a0000, .force 15 7 (.force 38 51 (.force 4 55 (.force 0 8 (.force 1 2 (.force 14 13 (.force 26 50 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8800480088800000, .force 51 38 (.force 35 19 (.force 17 29 (.force 34 0 (.force 33 32 (.force 48 18 (.fork 49 1 50)))))))]
    [1, 13, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_605008_6000000070,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_605008_60000000e0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_605008_7000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_605008_e000000060,
     True.intro⟩

public theorem win_201808_22000000420 : Winning 29 0x201808 0x22000000420 :=
  nodePacked 0 1 false
    [(0x77f7c901dddde206, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8800000190, .force 1 2 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 59 27 (.fork 51 38 55))))))),
    (0x8000020020040, .force 4 8 (.force 7 15 (.force 55 38 (.force 63 42 (.fork 23 39 43))))),
    (0x2000000, .force 1 2 (.force 15 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x105400000000, .force 63 42 (.force 15 7 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x40000000000, .force 1 2 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))))),
    (0x8800000000000000, .force 1 2 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_22200000420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_222000000420,
     True.intro⟩

public theorem win_201808_22000004020 : Winning 29 0x201808 0x22000004020 :=
  nodePacked 0 1 false
    [(0xffffddddffdfa006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_22200004020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_222000004020,
     True.intro⟩

public theorem win_201808_22000008020 : Winning 29 0x201808 0x22000008020 :=
  nodePacked 0 1 false
    [(0xfffeddddfbdf6006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55))))))]
    [26, 33, 45, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_22004008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_22200008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_222000008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201809_1022000008020,
     True.intro⟩

public theorem win_201808_22200000020 : Winning 29 0x201808 0x22200000020 :=
  nodePacked 45 0 false
    [(0x4fef1ddd0f9f0707, .force 15 7 (.force 13 14 (.force 29 61 (.force 30 60 (.force 63 46 (.fork 31 28 47)))))),
    (0x80000010, .force 15 7 (.force 6 9 (.force 13 14 (.force 29 61 (.force 46 63 (.force 60 30 (.fork 44 28 47))))))),
    (0x3010400050402000, .force 9 6 (.force 8 10 (.force 7 15 (.force 0 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))),
    (0x4000, .force 15 7 (.force 6 9 (.force 60 30 (.force 44 28 (.force 46 47 (.force 29 63 (.force 13 61 (.force 25 17 (.force 38 51 (.force 22 54 (.force 20 23 (.force 0 40 (.fork 4 8 55))))))))))))),
    (0x20000000, .force 15 7 (.force 14 13 (.force 30 60 (.force 46 62 (.force 47 44 (.force 63 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))))),
    (0x8000800000000000, .force 15 7 (.force 13 14 (.force 6 9 (.force 29 61 (.force 25 17 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 30 31 60)))))))))]
    [6, 7, 15] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008081_222000000600,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008081_222000000a00,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008081_222000000208,
     True.intro⟩

public theorem win_201808_222000000020 : Winning 29 0x201808 0x222000000020 :=
  nodePacked 33 0 false
    [(0xa88a0000a6022002, .force 9 6 (.force 8 10 (.force 0 4 (.force 7 15 (.force 48 18 (.force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60))))))))),
    (0x477459dd19dd0000, .force 7 15 (.force 9 6 (.force 8 10 (.force 0 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 1 2 49)))))))),
    (0x1001000040000000, .force 9 6 (.force 8 10 (.force 4 0 (.force 15 7 (.force 38 55 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))),
    (0x840000000000, .force 9 6 (.force 8 10 (.force 0 4 (.force 7 15 (.force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))))))]
    [0, 2, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209808_2220000000a1),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_2220000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000000420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000004020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201808_222000008020,
     True.intro⟩

public theorem win_208003_d08 : Winning 29 0x208003 0xd08 :=
  nodePacked 9 2 false
    [(0xddfdfddddddd50d4, .force 41 61 (.force 13 5 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2020, .force 41 61 (.force 25 57 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.force 51 39 (.fork 17 29 34)))))))),
    (0x2202020222020000, .force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x2000000000, .force 61 41 (.force 13 5 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_3048 : Winning 29 0x208003 0x3048 :=
  nodePacked 9 2 false
    [(0x8420840000004004, .force 10 5 (.force 11 8 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7bde7bdf7bde0990, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x1002084010420, .force 41 61 (.force 25 57 (.force 42 63 (.force 43 40 (.force 59 8 (.force 27 11 (.force 51 39 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_3208 : Winning 29 0x208003 0x3208 :=
  nodePacked 6 2 false
    [(0x7fde7bde7bde4094, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x20000000000d20, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x1802180010000, .force 5 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 61 41 (.force 63 42 (.force 60 62 (.fork 20 23 40)))))))),
    (0x8000040004000000, .force 5 10 (.force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 41 61 (.force 51 27 (.force 17 34 (.fork 33 45 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_80000a08 : Winning 29 0x208003 0x80000a08 :=
  nodePacked 12 2 false
    [(0x77f7f3bb555d64e4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x80808000a820110, .force 10 5 (.force 13 14 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x8000044420000000, .force 8 4 (.force 5 10 (.force 13 14 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2002102000 : Winning 29 0x208003 0x2002102000 :=
  nodePacked 49 2 false
    [(0x311000006044088c, .force 17 33 (.force 10 5 (.force 51 34 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 50))))))),
    (0xceecdddd99895770, .force 3 2 (.force 11 7 (.force 33 17 (.force 18 48 (.force 41 61 (.force 26 56 (.fork 22 30 60))))))),
    (0x1200204020000, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x20000000000, .force 5 10 (.force 3 2 (.force 33 17 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
