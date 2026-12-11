module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000c04108_b411 : Winning 27 0x2000c04108 0xb411 :=
  nodePacked 5 1 false
    [(0xffdfffdfff0f0ac6, .fork 21 20 53),
    (0x20000000300000, .force 52 7 (.force 60 41 (.force 48 56 (.force 18 33 (.force 26 30 (.force 38 50 (.force 54 6 (.force 51 57 (.force 19 35 (.force 25 28 (.fork 27 24 31)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c04201_10b022 : Winning 27 0x2000c04201 0x10b022 :=
  nodePacked 38 2 false
    [(0xff6fff0fff2f0d4c, .force 7 52 (.fork 39 36 55)),
    (0x90009000000090, .force 6 54 (.force 2 10 (.force 26 50 (.force 62 42 (.fork 30 18 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c08202_105d : Winning 27 0x2000c08202 0x105d :=
  nodePacked 8 5 false
    [(0x20, .force 7 52 (.force 39 55 (.force 27 51 (.force 19 31 (.force 25 28 (.fork 26 24 48)))))),
    (0xffdfffdfff0f0880, .force 5 13 (.fork 21 20 53)),
    (0x20000000002000, .force 21 20 (.force 26 48 (.force 41 61 (.fork 11 10 56)))),
    (0x304000, .force 10 11 (.force 26 48 (.force 42 58 (.force 25 59 (.fork 13 5 49)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c08302_145d,
     True.intro⟩

public theorem win_2000c08202_114d : Winning 27 0x2000c08202 0x114d :=
  nodePacked 4 5 false
    [(0xffefffcfff0f2820, .force 52 7 (.fork 20 21 36)),
    (0x10001000300080, .force 13 5 (.force 25 49 (.force 19 28 (.force 27 31 (.fork 26 24 48)))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c08212_154d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c08212_514d,
     True.intro⟩

public theorem win_2000c08202_144d : Winning 27 0x2000c08202 0x144d :=
  nodePacked 14 4 false
    [(0x20000000302020, .force 7 52 (.force 26 48 (.force 38 50 (.fork 39 36 55)))),
    (0xffdfffdfff0f0880, .force 5 13 (.fork 21 20 53))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c0c202_145d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c0c202_154d,
     True.intro⟩

public theorem win_2000c08202_504d : Winning 27 0x2000c08202 0x504d :=
  nodePacked 10 4 false
    [(0x300010, .force 8 11 (.force 26 48 (.force 42 58 (.force 25 59 (.fork 13 5 49))))),
    (0x20000000002020, .force 26 48 (.force 21 20 (.force 41 61 (.fork 11 8 56)))),
    (0xffdfffdfff0f0880, .force 5 13 (.fork 21 20 53))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c08602_514d,
     True.intro⟩

public theorem win_2000c08204_105b : Winning 27 0x2000c08204 0x105b :=
  nodePacked 8 5 false
    [(0x4000040000000820, .force 7 52 (.force 39 55 (.force 27 51 (.force 19 31 (.force 25 28 (.fork 26 24 48)))))),
    (0x401000004000400, .force 42 62 (.force 25 59 (.force 19 28 (.force 31 27 (.fork 47 32 63))))),
    (0xbbfefbdffb3f6000, .force 10 11 (.force 42 62 (.fork 26 48 58)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c08304_10db,
     True.intro⟩

public theorem win_2000c08204_114b : Winning 27 0x2000c08204 0x114b :=
  nodePacked 4 5 false
    [(0xffefffcfff0f6c20, .force 52 7 (.fork 20 21 36)),
    (0x10001000000080, .force 21 20 (.force 42 62 (.force 47 32 (.force 31 63 (.fork 26 16 48))))),
    (0x300000, .force 42 62 (.force 7 52 (.force 47 32 (.force 31 63 (.force 27 19 (.fork 39 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c08402_424d : Winning 27 0x2000c08402 0x424d :=
  nodePacked 12 4 false
    [(0xff07ff0ff53f2930, .force 7 52 (.force 39 55 (.force 51 27 (.fork 38 25 36)))),
    (0xf800d00a000080, .force 21 20 (.force 26 48 (.force 16 31 (.force 18 30 (.force 41 61 (.force 33 45 (.fork 17 19 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c08402_504d : Winning 27 0x2000c08402 0x504d :=
  nodePacked 9 4 false
    [(0x300010, .force 8 11 (.force 26 48 (.force 42 58 (.force 25 59 (.fork 13 5 49))))),
    (0x20000000002020, .force 26 48 (.force 21 20 (.force 41 61 (.fork 11 8 56)))),
    (0xffdfffdfff0f0880, .force 5 13 (.fork 21 20 53))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c08602_514d,
     True.intro⟩

public theorem win_2001408011_e210020 : Winning 27 0x2001408011 0xe210020 :=
  nodePacked 31 1 false
    [(0xffeeffcf508c6e4e, .force 52 7 (.force 36 20 (.fork 12 8 48))),
    (0x10000000000080, .force 8 12 (.force 40 56 (.force 60 20 (.force 45 30 (.fork 41 3 33))))),
    (0x1001000101100, .force 47 63 (.force 7 52 (.force 42 32 (.force 2 62 (.fork 3 1 11)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081408011_e230020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081408011_2e210020,
     True.intro⟩

public theorem win_2001408011_e220020 : Winning 27 0x2001408011 0xe220020 :=
  nodePacked 29 1 false
    [(0xffeeffcf508c6e4e, .force 52 7 (.force 36 20 (.fork 12 8 48))),
    (0x11001000100080, .force 12 8 (.force 13 14 (.force 45 61 (.force 41 33 (.fork 60 3 30))))),
    (0x1100, .force 52 7 (.force 20 36 (.force 60 40 (.force 30 45 (.fork 28 16 31)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002848003_44710020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002848003_c4700020,
     True.intro⟩

public theorem win_2001408011_2e200020 : Winning 27 0x2001408011 0x2e200020 :=
  nodePacked 17 1 false
    [(0xffeeffcf508c6e4e, .force 52 7 (.force 36 20 (.fork 12 8 48))),
    (0x10000000000080, .force 8 12 (.force 40 56 (.force 60 20 (.force 45 30 (.fork 41 3 33))))),
    (0x1001000101100, .force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428011_2e210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428011_ae200020,
     True.intro⟩

public theorem win_2001408011_8e200020 : Winning 27 0x2001408011 0x8e200020 :=
  nodePacked 16 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 3 11 (.force 20 28 (.fork 60 40 41))))]
    [17, 19, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_8e220020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_8e280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_8ea00020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418011_ae200020,
     True.intro⟩

public theorem win_200148a000_8e800080 : Winning 27 0x200148a000 0x8e800080 :=
  nodePacked 21 0 false
    [(0xcd5ddd5d30175d55, .force 5 53 (.force 1 9 (.force 41 61 (.force 45 33 (.fork 60 3 30))))),
    (0x320222024000020a, .force 12 14 (.force 5 53 (.force 48 36 (.force 0 10 (.force 32 16 (.fork 42 47 63)))))),
    (0x20000000000020, .force 12 14 (.force 36 48 (.force 38 39 (.force 55 4 (.force 6 54 (.force 3 9 (.force 35 51 (.fork 41 44 60))))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200168a000_808e800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200168a000_8000008e800080,
     True.intro⟩

public theorem win_200148a000_8e810000 : Winning 27 0x200148a000 0x8e810000 :=
  nodePacked 21 0 false
    [(0xcddddddd30165dd5, .force 5 53 (.force 1 9 (.force 41 61 (.force 45 33 (.fork 60 3 30))))),
    (0x322222024000022a, .force 52 7 (.force 12 14 (.force 36 48 (.force 4 20 (.fork 38 39 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200148a000_8ea00000 : Winning 27 0x200148a000 0x8ea00000 :=
  nodePacked 16 0 false
    [(0xffeaff8f00040f6f, .force 12 14 (.force 20 28 (.force 36 48 (.fork 52 4 7)))),
    (0x4005050105010, .force 7 52 (.force 3 11 (.force 41 60 (.force 33 45 (.fork 18 17 48))))),
    (0x11000020000080, .force 17 18 (.force 12 14 (.force 28 20 (.force 60 44 (.force 45 30 (.fork 41 3 33))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200149a000_8ea20000,
     True.intro⟩

public theorem win_2001809001_1000000702020 : Winning 27 0x2001809001 0x1000000702020 :=
  nodePacked 3 1 false
    [(0xff26ff0ff40f4506, .force 9 6 (.force 7 11 (.force 39 55 (.force 38 36 (.fork 51 25 27))))),
    (0xad0, .force 1 2 (.force 63 43 (.force 31 47 (.force 27 19 (.force 25 26 (.fork 51 38 39)))))),
    (0xd0005002000000, .force 11 7 (.force 43 63 (.force 27 59 (.force 51 39 (.fork 19 31 35))))),
    (0x8008008000000, .force 8 4 (.force 40 56 (.force 63 43 (.force 46 29 (.force 47 31 (.force 32 42 (.fork 44 36 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001809001_1000000704020 : Winning 27 0x2001809001 0x1000000704020 :=
  nodePacked 51 1 false
    [(0xfff6ff0ff40f2fde, .force 39 27 (.fork 38 25 36)),
    (0x5002000000, .force 27 39 (.force 19 31 (.force 3 35 (.force 43 63 (.fork 11 7 59))))),
    (0x8008000000, .force 25 38 (.force 49 13 (.force 17 34 (.force 1 33 (.force 3 2 (.force 11 7 (.force 35 19 (.force 63 43 (.force 47 31 (.force 42 32 (.fork 59 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001809001_1000002700020 : Winning 27 0x2001809001 0x1000002700020 :=
  nodePacked 29 1 false
    [(0x7420320040006002, .force 4 8 (.force 63 46 (.force 3 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xbde0ddf8c070fdc, .force 13 14 (.force 45 61 (.force 46 63 (.force 44 47 (.fork 60 28 30))))),
    (0x8000c00000000000, .force 8 4 (.force 56 40 (.force 13 14 (.force 45 61 (.force 41 33 (.force 11 26 (.force 9 10 (.fork 3 6 7))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2020848009_1000012620020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2020848009_10000026a0020,
     True.intro⟩

public theorem win_2001809001_3000000700020 : Winning 27 0x2001809001 0x3000000700020 :=
  nodePacked 51 1 false
    [(0xfff4ff1ff00f6fde, .force 27 39 (.fork 25 26 38)),
    (0x4006000000, .force 39 27 (.force 55 7 (.force 63 59 (.force 43 3 (.fork 47 31 35))))),
    (0x8008000000, .force 17 34 (.force 14 13 (.force 38 25 (.force 26 50 (.force 8 4 (.force 56 40 (.force 11 41 (.force 9 10 (.fork 3 6 7)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001809001_5000000700020 : Winning 27 0x2001809001 0x5000000700020 :=
  nodePacked 51 1 false
    [(0xfff0ff9ff80f0fde, .force 13 14 (.fork 25 38 49)),
    (0x2004006006000, .force 39 27 (.force 55 7 (.force 63 59 (.force 43 3 (.fork 47 31 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001809001_9000000700020 : Winning 27 0x2001809001 0x9000000700020 :=
  nodePacked 60 1 false
    [(0x4000040000000206, .force 44 28 (.force 13 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0xff08bdf0e0f0dd8, .force 14 13 (.force 28 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))),
    (0xa0005000b0006000, .force 45 30 (.force 41 33 (.force 8 4 (.force 56 40 (.force 26 11 (.force 25 27 (.force 59 42 (.fork 57 9 58)))))))),
    (0x200040000000, .force 13 14 (.force 8 4 (.force 40 56 (.force 44 28 (.force 36 32 (.force 38 39 (.force 41 35 (.force 43 42 (.force 3 63 (.force 9 6 (.force 7 11 (.fork 25 49 57))))))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802618000_8040004080488,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802618000_408040004080088,
     True.intro⟩

public theorem win_2002088009_800c000401040 : Winning 27 0x2002088009 0x800c000401040 :=
  nodePacked 54 1 false
    [(0xffb2ff1cf9b02fb6, .force 48 26 (.force 18 33 (.fork 16 17 32))),
    (0x5000000004000, .force 5 10 (.force 2 1 (.force 21 53 (.force 17 29 (.force 16 18 (.force 63 42 (.fork 31 26 47))))))),
    (0x304070000, .force 5 10 (.force 13 49 (.fork 1 2 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002088009_4800c000401000 : Winning 27 0x2002088009 0x4800c000401000 :=
  nodePacked 6 1 false
    [(0xedb7ff1ffdb76306, .force 5 10 (.fork 7 4 11)),
    (0xcb0, .force 48 26 (.force 18 33 (.fork 16 17 32)))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002088049_24800c000401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002088049_104800c000401000,
     True.intro⟩

public theorem win_200240008a_2212020000200000 : Winning 27 0x200240008a 0x2212020000200000 :=
  nodePacked 53 0 false
    [(0xccc4ed17e0977775, .force 19 28 (.force 51 35 (.force 15 11 (.force 26 48 (.fork 27 24 39))))),
    (0x100000004008800, .force 0 2 (.force 19 28 (.force 51 35 (.force 34 17 (.force 38 12 (.force 39 36 (.force 55 23 (.force 42 46 (.fork 59 8 63))))))))),
    (0x100910c819080000, .force 0 2 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002401028_800800000800a040 : Winning 27 0x2002401028 0x800800000800a040 :=
  nodePacked 39 0 false
    [(0x67776d5f65b74f97, .force 60 41 (.fork 28 19 44)),
    (0x1000120010080000, .force 21 53 (.force 23 20 (.fork 7 52 55)))]
    [31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1001000011005020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1001100001005020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1011000001005020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1101000001005020,
     True.intro⟩

public theorem win_2002401028_800800000800a200 : Winning 27 0x2002401028 0x800800000800a200 :=
  nodePacked 39 0 false
    [(0x67776d5f65b74dd7, .force 60 41 (.fork 28 19 44)),
    (0x1000120010080000, .force 7 52 (.force 6 4 (.fork 38 36 54)))]
    [31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1001000011005400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1001100001005400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1011000001005400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5004208041_1101000001005400,
     True.intro⟩

public theorem win_2002401028_800800008000a040 : Winning 27 0x2002401028 0x800800008000a040 :=
  nodePacked 47 0 false
    [(0x67776d5f65b74f97, .force 60 41 (.fork 28 19 44)),
    (0x120010080000, .force 42 32 (.force 2 62 (.force 0 1 (.fork 8 4 59)))),
    (0x1000000000000000, .force 21 53 (.force 29 17 (.force 20 23 (.force 42 32 (.force 52 7 (.force 4 36 (.fork 8 0 59)))))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_90000000c0828,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_9000200080828,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_b000000080828,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_d000000080828,
     True.intro⟩

public theorem win_2002401028_800800008000a200 : Winning 27 0x2002401028 0x800800008000a200 :=
  nodePacked 47 0 false
    [(0x67776d5f65b74dd7, .force 60 41 (.fork 28 19 44)),
    (0x1000120010080000, .force 7 52 (.force 4 6 (.force 42 32 (.fork 8 0 59))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_90000000c0c08,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_9000200080c08,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_b000000080c08,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804208201_d000000080c08,
     True.intro⟩

public theorem win_2002401028_800800800000a040 : Winning 27 0x2002401028 0x800800800000a040 :=
  nodePacked 27 0 false
    [(0x67776d5f65b74f97, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 24 26 (.force 36 48 (.force 52 7 (.force 20 4 (.fork 21 23 53)))))]
    [31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_800800808000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_800880800000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_808800800000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_880800800000a040,
     True.intro⟩

public theorem win_2002401028_800800800000a200 : Winning 27 0x2002401028 0x800800800000a200 :=
  nodePacked 27 0 false
    [(0x67776d5f65b74dd7, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 24 26 (.force 36 48 (.force 52 7 (.force 20 4 (.fork 21 23 53)))))]
    [31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_800800808000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_800880800000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_808800800000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a401028_880800800000a200,
     True.intro⟩

public theorem win_2002401028_800880000000a040 : Winning 27 0x2002401028 0x800880000000a040 :=
  nodePacked 31 0 false
    [(0x67776d5f65b74f97, .force 28 19 (.fork 60 41 44)),
    (0x80000, .force 21 53 (.force 29 17 (.force 60 41 (.fork 28 30 44)))),
    (0x1000120010000000, .force 21 53 (.force 23 20 (.force 27 19 (.fork 26 16 24))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_800880000800a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_800880800000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_808880000000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_880880000000a040,
     True.intro⟩

public theorem win_2002401028_800880000000a200 : Winning 27 0x2002401028 0x800880000000a200 :=
  nodePacked 31 0 false
    [(0x67776d5f65b74dd7, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 7 52 (.force 4 6 (.force 21 53 (.force 55 38 (.fork 23 20 39)))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_800880000800a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_800880800000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_808880000000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082401028_880880000000a200,
     True.intro⟩

public theorem win_2002401028_808800000000a040 : Winning 27 0x2002401028 0x808800000000a040 :=
  nodePacked 59 0 false
    [(0x67776d5f65b74f97, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 21 53 (.force 20 23 (.force 8 42 (.force 4 0 (.fork 52 7 36)))))]
    [27, 31, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_1000018489,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_100001808d,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_10000180a9,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_100001808b,
     True.intro⟩

public theorem win_2002401028_808800000000a200 : Winning 27 0x2002401028 0x808800000000a200 :=
  nodePacked 59 0 false
    [(0x67776d5f65b74dd7, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 7 52 (.force 4 6 (.fork 8 0 42)))]
    [27, 31, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_1018489,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_101808d,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_10180a9,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1004004301800_101808b,
     True.intro⟩

public theorem win_2002401028_880800000000a040 : Winning 27 0x2002401028 0x880800000000a040 :=
  nodePacked 55 0 false
    [(0x77077f5f759f4f17, .force 52 7 (.fork 53 21 54)),
    (0x70000000200080, .force 28 19 (.fork 60 41 44))]
    [27, 31, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_444005084000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_444005080400,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_4444005080000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_400444005080000,
     True.intro⟩

public theorem win_2002401028_880800000000a200 : Winning 27 0x2002401028 0x880800000000a200 :=
  nodePacked 55 0 false
    [(0x77077f5f759f4d57, .force 52 7 (.fork 53 21 54)),
    (0x70000000200080, .force 28 19 (.fork 60 41 44))]
    [27, 31, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_444015004000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_444015000400,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_4444015000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000402411008_400444015000000,
     True.intro⟩

public theorem win_2002408021_80000b00408 : Winning 27 0x2002408021 0x80000b00408 :=
  nodePacked 63 1 false
    [(0x7bfe70de71067bd6, .force 47 31 (.force 32 42 (.fork 48 16 26))),
    (0x40187018c090000, .force 13 49 (.force 12 14 (.force 7 52 (.fork 4 6 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408021_8000000000b00408 : Winning 27 0x2002408021 0x8000000000b00408 :=
  nodePacked 43 1 false
    [(0x7fedf7dffd0f0a02, .force 13 49 (.force 7 52 (.force 4 6 (.fork 12 8 14)))),
    (0x100000000051d4, .force 13 49 (.force 9 1 (.force 41 57 (.force 33 45 (.force 42 40 (.force 32 47 (.fork 48 16 26))))))),
    (0x2000000002000, .force 7 52 (.force 4 6 (.force 12 8 (.force 38 51 (.force 36 39 (.fork 48 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408041_8004000081408 : Winning 27 0x2002408041 0x8004000081408 :=
  nodePacked 35 1 false
    [(0x7000020022202, .force 7 52 (.force 5 4 (.force 21 53 (.force 63 42 (.force 47 31 (.force 39 43 (.fork 23 20 55))))))),
    (0xdf00dd87dd854004, .force 7 52 (.force 5 4 (.force 13 49 (.force 1 9 (.force 21 53 (.force 61 41 (.fork 29 17 45))))))),
    (0x20f0221000100990, .force 49 13 (.force 48 26 (.force 32 16 (.force 33 34 (.force 42 47 (.force 17 1 (.fork 21 29 63))))))),
    (0x200020, .force 13 49 (.force 48 26 (.force 52 7 (.force 60 56 (.force 40 20 (.force 45 30 (.force 41 33 (.force 42 43 (.fork 32 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408048_208020000002220 : Winning 27 0x2002408048 0x208020000002220 :=
  nodePacked 1 0 false
    [(0xeda7fddffdbf5515, .fork 7 11 52),
    (0x1010000000000880, .force 54 38 (.force 2 0 (.force 10 14 (.force 42 62 (.fork 26 48 58)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200240804a_248020000002220,
     True.intro⟩

public theorem win_2002408048_248020000000220 : Winning 27 0x2002408048 0x248020000000220 :=
  nodePacked 60 0 false
    [(0xeda7fddffdbf5515, .fork 7 11 52),
    (0x10000000000882, .force 13 49 (.force 30 45 (.fork 26 18 48)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1004002405008_e002000042004,
     True.intro⟩

public theorem win_2002408060_1000020010001208 : Winning 27 0x2002408060 0x1000020010001208 :=
  nodePacked 44 0 false
    [(0xef0fed9fed9f6d17, .force 54 38 (.force 52 7 (.fork 53 21 55))),
    (0xf0004000200080, .force 10 0 (.force 2 14 (.force 42 62 (.fork 26 48 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410088_100000b4200000 : Winning 27 0x2002410088 0x100000b4200000 :=
  nodePacked 30 0 false
    [(0xeeefdddf099e7777, .force 15 11 (.fork 60 41 45)),
    (0x200000008800, .force 13 49 (.force 41 60 (.force 9 57 (.force 5 1 (.fork 6 4 12))))),
    (0x1000000000000000, .force 13 49 (.force 15 11 (.force 12 14 (.force 38 51 (.fork 6 9 54)))))]
    [41, 56] (by decide +kernel)
    ⟨moveForcesPacked 49 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000203005028_8001000048445),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a413000_6000084a80000,
     True.intro⟩

public theorem win_2002418080_100000b4200000 : Winning 27 0x2002418080 0x100000b4200000 :=
  nodePacked 30 0 false
    [(0xeeefdddf099e7777, .force 3 11 (.fork 60 41 45)),
    (0x1100220000000808, .force 13 49 (.force 12 14 (.force 38 51 (.force 36 39 (.force 48 24 (.force 0 32 (.force 5 10 (.fork 6 4 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002418080_100000d4200000 : Winning 27 0x2002418080 0x100000d4200000 :=
  nodePacked 29 0 false
    [(0xcccddddd099e5777, .force 13 49 (.force 3 11 (.force 45 61 (.fork 41 33 60)))),
    (0x1320020000000808, .force 13 49 (.force 12 14 (.force 46 63 (.force 38 51 (.force 42 34 (.force 47 32 (.fork 45 44 61))))))),
    (0x2002200200002000, .force 3 11 (.force 41 60 (.force 9 57 (.force 12 6 (.force 51 38 (.force 39 27 (.force 63 46 (.fork 23 43 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600003_70000028020 : Winning 27 0x2002600003 0x70000028020 :=
  nodePacked 43 2 false
    [(0x8000000000000004, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 38 51 55))))),
    (0x8, .force 7 52 (.force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.force 39 55 (.force 35 47 (.force 49 13 (.force 48 32 (.force 51 50 (.fork 38 12 36))))))))))),
    (0x7ffff0dffd0d7fd0, .force 3 2 (.fork 23 20 63)),
    (0x900000, .force 7 52 (.force 19 28 (.force 49 13 (.force 3 2 (.force 51 35 (.force 48 50 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600003_e0000028020 : Winning 27 0x2002600003 0xe0000028020 :=
  nodePacked 40 2 false
    [(0xeffff0dffd0d7fdc, .fork 20 23 60),
    (0x1000000000900000, .force 52 7 (.force 3 2 (.force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 16 32 (.force 26 31 (.fork 18 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_800400080b000 : Winning 27 0x2002600018 0x800400080b000 :=
  nodePacked 14 0 false
    [(0xffc7ff1ff51f0f07, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 17 29 (.force 19 28 (.force 18 16 (.force 33 48 (.fork 41 45 60)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002601802_1000020060008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002601802_1000220020008088,
     True.intro⟩

public theorem win_2002600018_8004008809000 : Winning 27 0x2002600018 0x8004008809000 :=
  nodePacked 39 0 false
    [(0xffc7ff1f75170f07, .force 5 53 (.fork 7 6 52)),
    (0x300000000040e0, .force 13 49 (.force 29 17 (.force 61 45 (.fork 41 1 60)))),
    (0x80000000, .force 19 28 (.force 5 53 (.fork 7 6 52)))]
    [13, 19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a610008_b008004808000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a610008_9008004808080,
     True.intro⟩

public theorem win_2002600018_800c000809000 : Winning 27 0x2002600018 0x800c000809000 :=
  nodePacked 27 0 false
    [(0xffc7ff1ff51f0f07, .force 7 52 (.fork 5 6 53)),
    (0x30000000004060, .force 13 49 (.force 29 17 (.force 61 45 (.fork 41 1 60))))]
    [7, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600018_800c000809080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600018_800c00080b000,
     True.intro⟩

public theorem win_2002600018_1000004040008880 : Winning 27 0x2002600018 0x1000004040008880 :=
  nodePacked 45 0 false
    [(0xcffddf9f9d9d5767, .force 13 49 (.fork 29 17 61)),
    (0x2002000020022000, .force 23 20 (.force 33 41 (.force 48 18 (.force 53 5 (.fork 63 43 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600018_1000204000008880 : Winning 27 0x2002600018 0x1000204000008880 :=
  nodePacked 30 0 false
    [(0xefffdf9f0d957767, .force 28 19 (.fork 29 17 31)),
    (0xb00a0000, .force 18 26 (.force 23 20 (.force 48 33 (.force 53 5 (.fork 63 43 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600021_20024800028000 : Winning 27 0x2002600021 0x20024800028000 :=
  nodePacked 44 1 false
    [(0xefcfcc80bd0d7f4e, .force 20 23 (.force 40 60 (.force 36 32 (.fork 52 4 7)))),
    (0x1010211740900090, .force 13 49 (.force 1 9 (.force 42 63 (.fork 2 3 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600021_20024800108000 : Winning 27 0x2002600021 0x20024800108000 :=
  nodePacked 44 1 false
    [(0xef0fed97ed876e0e, .force 7 52 (.force 4 6 (.force 12 8 (.fork 28 19 60)))),
    (0x10d00000100811d0, .force 13 49 (.force 1 9 (.force 42 63 (.fork 2 3 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600022_20000100012009 : Winning 27 0x2002600022 0x20000100012009 :=
  nodePacked 48 2 false
    [(0xdddcdddcdd9cdfd4, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x2202220220020000, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600022_20000800082009 : Winning 27 0x2002600022 0x20000800082009 :=
  nodePacked 51 2 false
    [(0xddd5ddd5dd95dfd4, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x2202220220020000, .force 7 52 (.force 4 6 (.fork 38 12 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600022_21000000012009 : Winning 27 0x2002600022 0x21000000012009 :=
  nodePacked 32 2 false
    [(0x59d0dddcdd98dfd4, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x220e220020020000, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))]
    [18, 33, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_2000020001059,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_2000020001219,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_2400020001019,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620102_8002000020001019,
     True.intro⟩

public theorem win_2002600022_28000000082009 : Winning 27 0x2002600022 0x28000000082009 :=
  nodePacked 35 2 false
    [(0xddd0ddd5dd95dfd4, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x2207220220000000, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002620802_20000200080a9,
     True.intro⟩

public theorem win_2002600024_4020000040004440 : Winning 27 0x2002600024 0x4020000040004440 :=
  nodePacked 46 0 false
    [(0x3202020000002b0b, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x8dddbddfbd9f9090, .force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600024_4020400000004440 : Winning 27 0x2002600024 0x4020400000004440 :=
  nodePacked 30 0 false
    [(0xbfdfbfdf0d95bb9b, .force 28 19 (.fork 29 17 31)),
    (0xb00a0000, .force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_2002000000b080 : Winning 27 0x2002600028 0x2002000000b080 :=
  nodePacked 14 0 false
    [(0xff5efd4f00040f57, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x8100900d910000, .force 17 29 (.force 19 28 (.force 51 35 (.force 0 34 (.force 2 1 (.fork 42 62 63)))))),
    (0xf00a0000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 6 10 (.force 38 54 (.force 34 46 (.fork 50 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600028_20020004008880 : Winning 27 0x2002600028 0x20020004008880 :=
  nodePacked 56 0 false
    [(0x82000c0000900705, .force 17 29 (.force 49 13 (.force 33 1 (.force 19 28 (.fork 18 16 48))))),
    (0x2002000000002002, .force 17 29 (.force 19 28 (.force 16 18 (.force 51 35 (.force 0 34 (.force 32 48 (.fork 42 47 63))))))),
    (0x5cddf1dff90f5050, .force 23 20 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
