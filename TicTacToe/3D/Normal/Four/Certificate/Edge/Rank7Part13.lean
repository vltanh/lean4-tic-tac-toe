module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000c08602_514d : Winning 26 0x2000c08602 0x514d :=
  nodePacked 4 5 false
    [(0xffefffcfff0f2820, .force 52 7 (.fork 20 21 36)),
    (0x10001000300080, .force 13 5 (.force 25 49 (.force 19 28 (.force 27 31 (.fork 26 24 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c0900a_2000007002081 : Winning 26 0x2000c0900a 0x2000007002081 :=
  nodePacked 27 2 false
    [(0xfff5ff5770374f74, .force 51 39 (.fork 19 31 35)),
    (0x8008880080000, .force 41 60 (.fork 21 20 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c0900a_200000e002081 : Winning 26 0x2000c0900a 0x200000e002081 :=
  nodePacked 24 2 false
    [(0xcffdfcdff00f4f74, .force 21 20 (.fork 41 60 61)),
    (0x3000030000300000, .force 36 48 (.force 38 39 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c09402_40dd : Winning 26 0x2000c09402 0x40dd :=
  nodePacked 5 8 false
    [(0xffdfffdfff0f2b00, .fork 21 20 53),
    (0x20000000300000, .force 13 9 (.force 25 49 (.force 19 28 (.force 27 31 (.fork 26 24 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c09402_40ed : Winning 26 0x2000c09402 0x40ed :=
  nodePacked 4 8 false
    [(0x7feefbcffa0f2b00, .force 20 21 (.force 36 52 (.fork 48 24 26))),
    (0x100000, .force 48 26 (.force 36 24 (.force 38 39 (.force 25 51 (.force 49 13 (.force 17 33 (.fork 21 29 55))))))),
    (0x200000, .force 48 26 (.force 36 24 (.force 38 39 (.force 52 20 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))),
    (0x11041005000000, .force 21 20 (.force 38 55 (.force 25 51 (.force 17 29 (.fork 49 13 33))))),
    (0x8000000000000000, .force 48 26 (.force 36 24 (.force 38 39 (.force 25 51 (.force 49 13 (.force 17 33 (.fork 21 20 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c0c202_145d : Winning 26 0x2000c0c202 0x145d :=
  nodePacked 8 5 false
    [(0x20000000202020, .force 7 52 (.force 26 48 (.force 38 50 (.fork 39 36 55)))),
    (0xffdfffdfff0f0880, .force 5 13 (.fork 21 20 53)),
    (0x100000, .force 48 26 (.force 5 13 (.force 52 7 (.force 60 56 (.force 45 30 (.force 41 33 (.fork 21 53 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c0c202_154d : Winning 26 0x2000c0c202 0x154d :=
  nodePacked 4 5 false
    [(0x20000000302020, .force 7 52 (.force 26 48 (.force 38 50 (.fork 39 36 55)))),
    (0xffdfffdfff0f0880, .force 5 13 (.fork 21 20 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001403009_100800e008040 : Winning 26 0x2001403009 0x100800e008040 :=
  nodePacked 51 1 false
    [(0xeef6fc5ff0af4606, .force 8 4 (.force 40 56 (.fork 60 20 41))),
    (0x11000300001009b0, .force 2 1 (.force 35 19 (.force 34 17 (.force 42 62 (.fork 32 33 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001403009_900000e008040 : Winning 26 0x2001403009 0x900000e008040 :=
  nodePacked 39 1 false
    [(0xf7e0fb0ff0af4e26, .force 4 8 (.force 52 7 (.fork 36 20 38))),
    (0x810045000100190, .force 1 2 (.force 5 9 (.force 21 53 (.fork 41 60 61))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2422008109_8808444000001020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2422008109_8088444000001020,
     True.intro⟩

public theorem win_2001418011_8e220020 : Winning 26 0x2001418011 0x8e220020 :=
  nodePacked 29 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 3 11 (.force 20 28 (.fork 60 40 41))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002858003_d4700020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002858003_e4700020,
     True.intro⟩

public theorem win_2001418011_8e280020 : Winning 26 0x2001418011 0x8e280020 :=
  nodePacked 23 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001100001100, .force 7 52 (.force 3 11 (.force 20 28 (.fork 60 40 41))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c18011_8e2a0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c18011_ae280020,
     True.intro⟩

public theorem win_2001418011_8ea00020 : Winning 26 0x2001418011 0x8ea00020 :=
  nodePacked 19 1 false
    [(0xfffeffce50146ece, .force 48 32 (.fork 12 8 36)),
    (0x1001120001100, .force 17 18 (.force 7 52 (.force 3 11 (.fork 51 34 35))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001498011_8ea20020,
     True.intro⟩

public theorem win_2001418011_ae200020 : Winning 26 0x2001418011 0xae200020 :=
  nodePacked 17 1 false
    [(0xfffeffce40046ece, .force 28 20 (.force 48 32 (.fork 12 8 36))),
    (0x1001100901100, .force 19 18 (.force 7 52 (.force 3 11 (.fork 51 34 35))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438011_ae280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438011_be200020,
     True.intro⟩

public theorem win_2001428011_2e210020 : Winning 26 0x2001428011 0x2e210020 :=
  nodePacked 31 1 false
    [(0x19122a020000088e, .force 47 63 (.force 42 32 (.force 12 8 (.force 36 48 (.force 38 39 (.fork 34 46 51)))))),
    (0xe6edd5dd509c7740, .force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001428011_ae200020 : Winning 26 0x2001428011 0xae200020 :=
  nodePacked 16 1 false
    [(0xfffeffce40046ece, .force 28 20 (.force 48 32 (.fork 12 8 36))),
    (0x1001100901100, .force 19 18 (.force 7 52 (.force 3 11 (.fork 51 34 35))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438011_ae280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001438011_be200020,
     True.intro⟩

public theorem win_200149a000_8ea20000 : Winning 26 0x200149a000 0x8ea20000 :=
  nodePacked 29 0 false
    [(0xcfffdddd10145ff5, .force 45 61 (.force 60 30 (.fork 41 3 33))),
    (0x300022024000000a, .force 12 14 (.force 20 28 (.force 36 48 (.fork 52 4 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001648200_10400010e8 : Winning 26 0x2001648200 0x10400010e8 :=
  nodePacked 4 0 false
    [(0x7f7ef74f2a0a6d07, .force 20 23 (.force 26 48 (.fork 16 28 31))),
    (0x90010000, .force 23 20 (.force 26 48 (.force 25 27 (.force 29 17 (.force 41 57 (.force 45 33 (.fork 13 49 61))))))),
    (0x8080088000900000, .force 26 48 (.force 16 31 (.force 19 17 (.fork 25 27 28)))),
    (0x1000004000000, .force 20 23 (.force 28 16 (.force 25 19 (.force 13 49 (.force 29 17 (.force 41 57 (.fork 45 33 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200168a000_808e800080 : Winning 26 0x200168a000 0x808e800080 :=
  nodePacked 55 0 false
    [(0xff0fff1f70175f0f, .force 53 5 (.force 54 52 (.fork 38 4 6))),
    (0x50004000000050, .force 5 53 (.force 1 9 (.force 41 61 (.force 45 33 (.fork 60 3 30))))),
    (0x20000000000020, .force 12 14 (.force 38 4 (.force 6 54 (.force 3 9 (.force 35 51 (.fork 41 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200168a000_8000008e800080 : Winning 26 0x200168a000 0x8000008e800080 :=
  nodePacked 39 0 false
    [(0xff7aff0f70170f7f, .force 12 14 (.fork 36 38 48)),
    (0x5005000005000, .force 5 53 (.force 1 9 (.force 41 61 (.force 3 60 (.fork 0 2 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001809011_1004000700120 : Winning 26 0x2001809011 0x1004000700120 :=
  nodePacked 63 1 false
    [(0x7fb87f9f70070e8e, .force 13 14 (.force 31 47 (.force 27 19 (.fork 25 26 49)))),
    (0x6000006006000, .force 3 43 (.force 7 11 (.force 39 55 (.force 31 47 (.fork 27 19 51))))),
    (0x800088080000, .force 29 46 (.force 13 14 (.force 25 49 (.force 45 61 (.force 41 33 (.force 3 43 (.fork 9 6 57)))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_22800e18000_8088000004180088,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_22800e18000_8808000004180088,
     True.intro⟩

public theorem win_2001c1a000_8e2a0000 : Winning 26 0x2001c1a000 0x8e2a0000 :=
  nodePacked 29 0 false
    [(0xcfffdddd10145ff5, .force 45 61 (.force 60 30 (.fork 41 3 33))),
    (0x300022024000000a, .force 20 28 (.force 12 14 (.force 36 48 (.fork 52 4 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001c1a000_ae280000 : Winning 26 0x2001c1a000 0xae280000 :=
  nodePacked 17 0 false
    [(0xff0aff0f00140f6f, .force 7 52 (.force 12 14 (.force 39 55 (.fork 36 38 48)))),
    (0xf1009000000090, .force 28 20 (.force 12 14 (.force 60 44 (.force 45 30 (.fork 41 3 33))))),
    (0x4004040005000, .force 28 20 (.force 7 52 (.force 3 11 (.force 41 60 (.force 33 45 (.force 1 49 (.force 0 2 (.fork 48 18 32))))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001c3a000_be280000,
     True.intro⟩

public theorem win_2002081409_8060004000a20 : Winning 26 0x2002081409 0x8060004000a20 :=
  nodePacked 56 1 false
    [(0x46, .force 13 49 (.force 4 8 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 48)))))),
    (0xfef0f05ff1f70190, .force 13 49 (.force 14 15 (.fork 2 1 6))),
    (0x700800800e000, .force 1 2 (.force 8 4 (.force 40 24 (.force 60 20 (.fork 28 22 44)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1004014020809_4027c8000,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1004014020809_402ec8000,
     True.intro⟩

public theorem win_2002081409_8070004000220 : Winning 26 0x2002081409 0x8070004000220 :=
  nodePacked 43 1 false
    [(0x8008000046, .force 13 49 (.force 22 28 (.force 7 52 (.fork 15 11 14)))),
    (0xfef0f05ff1f70190, .force 13 49 (.force 14 15 (.fork 2 1 6))),
    (0x700000000e000, .force 1 2 (.force 4 8 (.force 23 63 (.force 22 28 (.force 52 7 (.fork 20 21 36))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2100429201_1020022200062,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2100429201_2001020022200060,
     True.intro⟩

public theorem win_2002081409_80e0004000220 : Winning 26 0x2002081409 0x80e0004000220 :=
  nodePacked 40 1 false
    [(0x6, .force 13 49 (.force 60 20 (.fork 28 22 44))),
    (0xaef7e0dfe9a7e1d0, .force 1 2 (.force 60 20 (.fork 28 22 44))),
    (0x5000100010500000, .force 13 49 (.force 14 15 (.fork 2 1 6)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2102808049_1004000700230,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2102808049_81004000700220,
     True.intro⟩

public theorem win_2002081409_108060004000220 : Winning 26 0x2002081409 0x108060004000220 :=
  nodePacked 11 1 false
    [(0xfef0f0dff9f70156, .force 13 49 (.fork 15 7 14)),
    (0x8080, .force 1 2 (.force 49 13 (.force 17 33 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 28 20 22))))))),
    (0x7000000006000, .force 1 2 (.force 22 28 (.fork 7 15 52)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002081c09_108070004000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002081c09_1080e0004000220,
     True.intro⟩

public theorem win_2002088049_24800c000401000 : Winning 26 0x2002088049 0x24800c000401000 :=
  nodePacked 60 1 false
    [(0x4426, .force 45 30 (.force 33 41 (.fork 48 18 26))),
    (0xedb7ff1ffdb72b90, .force 2 1 (.fork 10 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002088049_104800c000401000 : Winning 26 0x2002088049 0x104800c000401000 :=
  nodePacked 57 1 false
    [(0x4426, .force 41 9 (.force 33 45 (.fork 48 18 26))),
    (0xedb7ef1fedb72b90, .force 2 1 (.fork 10 5 14))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1000422400109_8808444000001040,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1000422400109_8088444000001040,
     True.intro⟩

public theorem win_2002281600_80000200a0008021 : Winning 26 0x2002281600 0x80000200a0008021 :=
  nodePacked 47 1 false
    [(0x77fe79de0dd660de, .force 42 32 (.fork 8 11 59)),
    (0x801040140010900, .force 28 22 (.force 3 6 (.fork 51 35 38)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_6100488220_8808800201048,
     True.intro⟩

public theorem win_2002281600_8000820020008021 : Winning 26 0x2002281600 0x8000820020008021 :=
  nodePacked 31 1 false
    [(0x7fff7ddf450769de, .force 22 28 (.fork 23 20 27)),
    (0x18d00000, .force 51 38 (.fork 3 6 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240804a_248020000002220 : Winning 26 0x200240804a 0x248020000002220 :=
  nodePacked 60 0 false
    [(0xeda7fddffdbf5515, .fork 7 11 52),
    (0x10000000000880, .force 30 45 (.fork 26 18 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002412088_120200a4200000 : Winning 26 0x2002412088 0x120200a4200000 :=
  nodePacked 1 0 false
    [(0x1000f40060005, .force 28 19 (.force 9 5 (.force 12 6 (.fork 15 11 14)))),
    (0xfeecfdd00990d770, .force 0 2 (.force 48 32 (.force 18 33 (.fork 19 17 28)))),
    (0x100000000080000, .force 11 15 (.force 9 5 (.force 10 8 (.force 6 12 (.fork 2 0 14)))))]
    [11, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200241208a_120200a4200800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200241208a_120200b4200000,
     True.intro⟩

public theorem win_2002600049_8000004080128020 : Winning 26 0x2002600049 0x8000004080128020 :=
  nodePacked 47 1 false
    [(0x4000040100000006, .force 9 12 (.fork 41 57 60)),
    (0x3fff7b9e7d8d7f90, .force 42 32 (.fork 2 1 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600049_8000804000128020 : Winning 26 0x2002600049 0x8000804000128020 :=
  nodePacked 31 1 false
    [(0x3000020000000006, .force 19 28 (.force 27 23 (.fork 26 16 24))),
    (0x4fff7d9f7d8d7f90, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600062_2000400000011d : Winning 26 0x2002600062 0x2000400000011d :=
  nodePacked 12 7 false
    [(0xffddff9ffd9fcc80, .fork 13 9 49),
    (0x2000000002200, .force 20 23 (.force 28 19 (.force 24 16 (.force 48 36 (.fork 26 15 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600062_2000400000101d : Winning 26 0x2002600062 0x2000400000101d :=
  nodePacked 8 7 false
    [(0xffddff9ffd9fcc80, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600064_2000400000011b : Winning 26 0x2002600064 0x2000400000011b :=
  nodePacked 12 7 false
    [(0xffddff9ffd9f0080, .force 14 10 (.fork 13 15 49)),
    (0x4e00, .force 20 23 (.force 28 19 (.force 24 16 (.force 48 36 (.fork 26 15 27))))),
    (0x200000000a000, .force 14 10 (.force 62 42 (.force 46 30 (.fork 29 17 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600064_2000400000101b : Winning 26 0x2002600064 0x2000400000101b :=
  nodePacked 8 7 false
    [(0xb7dffb9ffd9fee80, .fork 42 59 62),
    (0x4800040000000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600091_70004020008008 : Winning 26 0x2002600091 0x70004020008008 :=
  nodePacked 55 1 false
    [(0xff0fff1fdd0f7f66, .fork 23 20 39),
    (0x8000900000, .force 8 12 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600091_b0004020008008 : Winning 26 0x2002600091 0xb0004020008008 :=
  nodePacked 54 1 false
    [(0x770fbb9fdd9f0c26, .force 8 12 (.fork 42 59 63)),
    (0x8800440000006240, .force 12 8 (.force 28 19 (.force 60 44 (.fork 20 23 40)))),
    (0x1100, .force 19 28 (.force 20 23 (.force 60 40 (.force 57 51 (.force 5 6 (.force 9 41 (.fork 13 1 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026000c1_1000400400c028 : Winning 26 0x20026000c1 0x1000400400c028 :=
  nodePacked 50 1 false
    [(0xffe1ff9b08801f12, .force 13 49 (.force 17 29 (.force 19 28 (.force 18 16 (.fork 34 2 51))))),
    (0xf10f0004, .force 23 20 (.force 63 42 (.force 55 39 (.force 51 59 (.fork 49 13 48))))),
    (0xa000400100000, .force 17 29 (.force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20026c4001_e004014020008,
     True.intro⟩

public theorem win_20026000c1_10044080008028 : Winning 26 0x20026000c1 0x10044080008028 :=
  nodePacked 63 1 false
    [(0x7767bb0b5d0d7f06, .force 23 20 (.force 55 39 (.force 51 59 (.fork 17 29 34)))),
    (0x808009020020010, .force 20 23 (.force 60 40 (.force 61 62 (.force 49 13 (.force 57 53 (.fork 41 1 9)))))),
    (0x80000000900000, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.force 53 57 (.force 48 58 (.fork 51 34 50)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1026000208050_80000144401021,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1026000208050_80000104441021,
     True.intro⟩

public theorem win_20026000c1_14004004008028 : Winning 26 0x20026000c1 0x14004004008028 :=
  nodePacked 14 1 false
    [(0x3febfb9ff99f3b12, .force 2 10 (.fork 42 62 63)),
    (0xc000040000000404, .force 17 29 (.force 19 28 (.force 16 18 (.force 34 51 (.force 49 13 (.force 32 48 (.fork 33 1 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600160_2000400000101b : Winning 26 0x2002600160 0x2000400000101b :=
  nodePacked 2 7 false
    [(0xb7dffb9ffd9fee80, .fork 42 59 62),
    (0x4800040000000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600160_2000400000101d : Winning 26 0x2002600160 0x2000400000101d :=
  nodePacked 1 7 false
    [(0xffddff9ffd9fcc80, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600209_8000020080828020 : Winning 26 0x2002600209 0x8000020080828020 :=
  nodePacked 47 1 false
    [(0x4000040108000006, .force 19 28 (.force 51 35 (.fork 12 6 38))),
    (0x3fff79de75157dd0, .force 42 32 (.fork 2 1 62))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20806201401_80400010b0208,
     True.intro⟩

public theorem win_2002600209_8000820000828020 : Winning 26 0x2002600209 0x8000820000828020 :=
  nodePacked 31 1 false
    [(0x7f777d9f7d1d6c86, .force 12 6 (.force 4 8 (.fork 38 51 55))),
    (0x88004000000150, .force 28 19 (.force 30 29 (.fork 26 16 18))),
    (0x1000, .force 2 1 (.force 26 16 (.force 42 62 (.force 8 59 (.fork 10 11 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600218_12080000000800e0 : Winning 26 0x2002600218 0x12080000000800e0 :=
  nodePacked 54 0 false
    [(0xed07ff8f7507fd07, .force 20 23 (.force 55 38 (.fork 52 36 53))),
    (0xb0005088900000, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 8 12 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600228_20020000001017 : Winning 26 0x2002600228 0x20020000001017 :=
  nodePacked 8 6 false
    [(0x4c40, .force 17 29 (.force 19 28 (.force 18 16 (.force 48 33 (.fork 26 15 30))))),
    (0x10000000008080, .force 11 10 (.force 59 42 (.force 43 27 (.fork 23 20 63)))),
    (0xffcffddffd9f2000, .force 11 10 (.fork 7 15 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600228_20020000001107 : Winning 26 0x2002600228 0x20020000001107 :=
  nodePacked 4 6 false
    [(0x100000000000c0, .force 17 29 (.force 19 28 (.force 18 16 (.force 48 33 (.fork 26 15 30))))),
    (0xffcffddffd9fec00, .fork 7 6 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600241_400010b022 : Winning 26 0x2002600241 0x400010b022 :=
  nodePacked 14 2 false
    [(0x4000040000000404, .force 7 52 (.force 28 19 (.force 29 17 (.force 30 31 (.force 18 26 (.force 41 57 (.force 3 60 (.fork 33 45 48)))))))),
    (0x3ffffb9ffd8f0998, .force 2 10 (.fork 42 62 63)),
    (0x8000000000000000, .force 2 10 (.force 28 19 (.force 29 17 (.force 62 42 (.fork 30 31 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600281_10020000108038 : Winning 26 0x2002600281 0x10020000108038 :=
  nodePacked 36 1 false
    [(0xffe7fd0bdd8d6d46, .force 17 29 (.force 38 39 (.fork 51 12 34))),
    (0x20021000, .force 13 49 (.force 38 39 (.force 6 54 (.force 42 63 (.force 8 59 (.force 2 62 (.fork 10 11 14))))))),
    (0x800c400000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600281_10021000108028 : Winning 26 0x2002600281 0x10021000108028 :=
  nodePacked 4 1 false
    [(0xff67fd8ffd8f6c46, .force 12 8 (.fork 38 51 55)),
    (0x1100, .force 17 29 (.force 63 42 (.force 51 34 (.fork 55 38 59)))),
    (0x88004000000000, .force 8 12 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600441_40040004008098 : Winning 26 0x2002600441 0x40040004008098 :=
  nodePacked 11 1 false
    [(0x22000000002322, .force 17 29 (.force 19 28 (.force 18 16 (.force 34 51 (.fork 2 14 50))))),
    (0xff9dfbdff99f5004, .force 9 8 (.force 13 49 (.fork 5 1 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600608_70000808021 : Winning 26 0x2002600608 0x70000808021 :=
  nodePacked 43 1 false
    [(0xeff7e097ed076996, .force 19 28 (.force 51 35 (.fork 12 6 38))),
    (0x8104810080040, .force 11 8 (.force 17 29 (.force 27 59 (.force 49 13 (.force 33 1 (.force 18 48 (.fork 26 24 30))))))),
    (0x1000, .force 7 52 (.force 19 28 (.force 17 29 (.force 18 16 (.force 51 35 (.force 48 33 (.fork 49 13 50)))))))]
    [20, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004600601_e0000901048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004600601_80000e0000101048,
     True.intro⟩

public theorem win_2002600608_e0000808021 : Winning 26 0x2002600608 0xe0000808021 :=
  nodePacked 40 1 false
    [(0xfff7f097ed176906, .force 12 6 (.force 19 28 (.fork 51 35 38))),
    (0x80048000000d0, .force 17 29 (.force 49 13 (.force 33 1 (.force 18 48 (.fork 19 16 28))))),
    (0x10081000, .force 8 11 (.force 17 29 (.force 52 7 (.force 56 24 (.force 48 60 (.force 33 18 (.fork 49 1 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600841_440100080a8 : Winning 26 0x2002600841 0x440100080a8 :=
  nodePacked 51 1 false
    [(0xfff7bb9bcd9d7716, .fork 17 29 34),
    (0x20020000, .force 49 13 (.force 20 23 (.force 60 40 (.force 57 54 (.force 61 53 (.fork 41 1 9)))))),
    (0x400000000000, .force 34 17 (.force 49 13 (.force 20 23 (.force 60 40 (.force 57 54 (.force 61 53 (.fork 41 1 9)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2802648001_180400040a0408,
     True.intro⟩

public theorem win_2002600841_4440000080a8 : Winning 26 0x2002600841 0x4440000080a8 :=
  nodePacked 34 1 false
    [(0xfff7bb9bdd9d7716, .fork 17 29 51),
    (0x20000, .force 20 23 (.force 28 19 (.force 16 24 (.force 48 32 (.force 60 40 (.force 56 52 (.fork 26 31 41))))))),
    (0x20000000, .force 17 51 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x8000000000000, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600842_40000080ad : Winning 26 0x2002600842 0x40000080ad :=
  nodePacked 10 4 false
    [(0xddfffd9ffd9f7010, .force 41 61 (.fork 9 8 57)),
    (0x2200020000000300, .force 17 29 (.fork 49 13 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a01_60004008428 : Winning 26 0x2002600a01 0x60004008428 :=
  nodePacked 58 1 false
    [(0x7b67f00ff90f6046, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 38 51 55))))),
    (0x8090009000901190, .force 19 28 (.force 17 29 (.force 51 34 (.force 16 18 (.force 48 32 (.fork 49 13 50)))))),
    (0x8004000000000, .force 19 28 (.force 17 29 (.force 16 18 (.force 48 32 (.force 52 7 (.force 20 23 (.fork 60 40 56)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_26001a88000_800804e400008,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_26001a88000_800800e440008,
     True.intro⟩

public theorem win_2002600a01_10000200000080b8 : Winning 26 0x2002600a01 0x10000200000080b8 :=
  nodePacked 6 1 false
    [(0x67ffd9dfbd9f7006, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 17 29 (.force 38 54 (.fork 51 12 34)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600a41_10000200400080b8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600a41_10002200000080b8,
     True.intro⟩

public theorem win_2002600a01_10000200000080e8 : Winning 26 0x2002600a01 0x10000200000080e8 :=
  nodePacked 4 1 false
    [(0xefffdddfbd9f6006, .fork 8 10 12),
    (0x1500, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600a11_10000200400080e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600a11_10002200000080e8,
     True.intro⟩

public theorem win_2002600a01_10000200400080a8 : Winning 26 0x2002600a01 0x10000200400080a8 :=
  nodePacked 45 1 false
    [(0xcffddddf9d9d5506, .force 13 49 (.fork 29 17 61)),
    (0x2002000020022000, .force 8 10 (.fork 42 59 63))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5004602028_100200100d044,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5004602028_100200100d440,
     True.intro⟩

public theorem win_2002600a01_10002200000080a8 : Winning 26 0x2002600a01 0x10002200000080a8 :=
  nodePacked 30 1 false
    [(0x67ffd9dfbd9f7006, .force 8 10 (.fork 42 59 63)),
    (0x8800040000000500, .force 29 17 (.fork 28 19 31))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a604041_800c00000b022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a604041_800c00000b220,
     True.intro⟩

end TicTacToe.Qubic
