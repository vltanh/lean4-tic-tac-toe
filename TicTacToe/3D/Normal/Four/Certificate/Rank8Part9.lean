module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20021c0a08_8000044e11000 : Winning 25 0x20021c0a08 0x8000044e11000 :=
  nodePacked 31 0 false
    [(0xedb6dddd3902e5f7, .force 41 57 (.fork 33 45 48)),
    (0x1241220200000000, .force 8 10 (.force 42 59 (.force 15 7 (.fork 47 32 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002298018_204441121 : Winning 25 0x2002298018 0x204441121 :=
  nodePacked 30 1 false
    [(0xff76ff05b0926ec6, .force 38 55 (.force 39 36 (.fork 51 27 35))),
    (0x8900d809000000, .force 13 49 (.force 45 60 (.fork 29 17 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408219_8024000201062 : Winning 25 0x2002408219 0x8024000201062 :=
  nodePacked 61 2 false
    [(0xdfe7ed97fd9f6504, .fork 7 11 52),
    (0x10000000000880, .force 13 49 (.force 45 29 (.force 30 60 (.fork 26 18 48))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381008_1208020010430001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000406381008_1048020010430001,
     True.intro⟩

public theorem win_2002408219_8024800201060 : Winning 25 0x2002408219 0x8024800201060 :=
  nodePacked 44 1 false
    [(0xdfe7ed97fd9f6504, .fork 7 11 52),
    (0x2010000000000880, .force 1 2 (.force 49 13 (.force 33 17 (.fork 48 18 26))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802409043_1000124000200238,
     True.intro⟩

public theorem win_2002408219_8124000201060 : Winning 25 0x2002408219 0x8124000201060 :=
  nodePacked 35 1 false
    [(0xdfe7ed97ed976504, .force 28 19 (.fork 7 11 52)),
    (0x2010000000080880, .force 1 2 (.force 49 13 (.force 33 17 (.fork 48 18 26))))]
    [1, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408219_8124000201062,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408219_8124010201060,
     True.intro⟩

public theorem win_20024110b0_10800084208048 : Winning 25 0x20024110b0 0x10800084208048 :=
  nodePacked 63 0 false
    [(0x1108110819980101, .force 13 49 (.force 29 46 (.force 45 61 (.force 41 33 (.fork 9 1 57))))),
    (0x6ee76ed760066e06, .force 28 19 (.force 20 24 (.force 0 8 (.fork 60 40 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024110b0_8010000084208048 : Winning 25 0x20024110b0 0x8010000084208048 :=
  nodePacked 47 0 false
    [(0x101, .force 42 32 (.force 28 19 (.force 24 20 (.force 36 48 (.fork 38 39 51))))),
    (0x77ef73de791e6e06, .force 42 32 (.fork 8 0 59)),
    (0x800040100000000, .force 0 8 (.force 28 19 (.force 20 24 (.fork 60 40 44))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20814200b01_10800000a488408,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20814200b01_108008002488408,
     True.intro⟩

public theorem win_2002449201_1011220240000008 : Winning 25 0x2002449201 0x1011220240000008 :=
  nodePacked 56 1 false
    [(0xeeecddddbdbb0df6, .fork 13 14 49),
    (0x2000000006000, .force 10 5 (.fork 8 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002449900_1011220240000008 : Winning 25 0x2002449900 0x1011220240000008 :=
  nodePacked 56 0 false
    [(0xeeecddddbdbb06f7, .fork 13 14 49),
    (0x2000000006000, .force 10 9 (.fork 0 4 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002489042_2008020030202008 : Winning 25 0x2002489042 0x2008020030202008 :=
  nodePacked 45 0 false
    [(0xcff0dddd09934fb5, .force 26 48 (.fork 30 18 60)),
    (0x1000000004040000, .force 7 52 (.force 4 5 (.force 8 0 (.force 42 59 (.force 47 32 (.force 46 44 (.fork 38 34 54))))))),
    (0x6000280000000, .force 30 60 (.fork 26 18 48)),
    (0x1000000000000, .force 7 52 (.force 5 4 (.force 10 0 (.force 2 14 (.force 42 62 (.force 26 58 (.fork 30 18 60)))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5084201481_8010002001518010,
     True.intro⟩

public theorem win_2002489042_2008220010202008 : Winning 25 0x2002489042 0x2008220010202008 :=
  nodePacked 29 0 false
    [(0xcdb6dd0fc8974fb5, .force 38 54 (.force 36 39 (.fork 48 24 26))),
    (0x124100d005000000, .force 7 52 (.force 4 5 (.force 8 0 (.force 42 59 (.force 63 46 (.fork 47 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024d0801_1000200b4020008 : Winning 25 0x20024d0801 0x1000200b4020008 :=
  nodePacked 30 1 false
    [(0x20e6399a09b022a2, .force 32 48 (.force 42 47 (.force 8 59 (.force 12 4 (.force 62 2 (.force 46 14 (.fork 38 34 51))))))),
    (0x4e00840400000504, .force 48 32 (.force 7 52 (.force 49 13 (.force 51 50 (.force 38 12 (.force 39 36 (.force 55 23 (.force 4 21 (.fork 6 5 54))))))))),
    (0x8000000001010, .force 32 48 (.force 42 47 (.force 8 59 (.force 2 62 (.force 10 9 (.force 6 14 (.force 38 54 (.fork 34 46 50)))))))),
    (0xc040, .force 32 48 (.force 42 47 (.force 63 21 (.force 8 59 (.force 9 10 (.force 2 62 (.force 34 50 (.force 38 46 (.fork 12 4 51))))))))),
    (0x1010404000000000, .force 48 32 (.force 49 13 (.force 50 51 (.force 2 34 (.force 42 62 (.force 8 59 (.force 10 9 (.force 5 15 (.fork 21 53 63)))))))))]
    [32, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201b414001_4004184981000,
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10002402018e8_1000202000448710),
     moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002009207228_28049002008446)),
     True.intro⟩

public theorem win_20024d0801_1000200d4020008 : Winning 25 0x20024d0801 0x1000200d4020008 :=
  nodePacked 29 1 false
    [(0x60ee39de099066e6, .force 32 48 (.force 42 47 (.force 8 59 (.force 12 4 (.fork 63 21 46))))),
    (0xe00400000009110, .force 13 49 (.force 32 48 (.force 42 47 (.force 63 21 (.force 62 2 (.fork 61 45 60)))))),
    (0x8000040000200000, .force 48 32 (.force 49 13 (.force 51 50 (.force 38 12 (.force 6 54 (.force 39 36 (.force 15 27 (.force 7 52 (.fork 5 4 10))))))))),
    (0x1010800000000000, .force 48 32 (.force 49 13 (.force 50 51 (.force 2 34 (.force 42 62 (.force 8 59 (.force 12 4 (.fork 63 21 46))))))))]
    [32, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2013c14001_400418c181000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2013c14001_500408c181000,
     True.intro⟩

public theorem win_20024d0801_100020194020008 : Winning 25 0x20024d0801 0x100020194020008 :=
  nodePacked 38 1 false
    [(0x12, .force 49 13 (.force 51 12 (.force 50 48 (.force 2 34 (.force 36 39 (.force 62 42 (.fork 54 6 58))))))),
    (0xde0ffd0e0900f724, .force 36 39 (.force 52 7 (.force 4 20 (.force 55 21 (.fork 54 6 53))))),
    (0x20f0009000b000c0, .force 13 49 (.force 12 51 (.force 15 14 (.force 10 5 (.fork 8 4 9)))))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28064000d1_b0124000000128,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28064000d1_d0124000000128,
     True.intro⟩

public theorem win_20024d0801_101020094020008 : Winning 25 0x20024d0801 0x101020094020008 :=
  nodePacked 21 1 false
    [(0x62ce79df09906096, .force 5 53 (.force 10 15 (.force 8 9 (.fork 42 59 63)))),
    (0x20000000000060, .force 52 7 (.force 20 23 (.force 4 36 (.force 12 8 (.fork 38 51 55))))),
    (0x9c00840000009700, .force 52 7 (.force 53 5 (.force 55 54 (.force 4 38 (.fork 20 23 36)))))]
    [29, 30, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026d0801_1010200b4020008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026d0801_1010200d4020008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026d0801_111020094020008,
     True.intro⟩

public theorem win_20026000d1_90024800001028 : Winning 25 0x20026000d1 0x90024800001028 :=
  nodePacked 44 1 false
    [(0x6e066086fc07ef06, .force 20 23 (.force 40 60 (.force 32 36 (.fork 42 47 63)))),
    (0x11088d1001900000, .force 19 28 (.force 17 29 (.force 16 18 (.force 48 32 (.fork 26 15 31))))),
    (0x8001000100000000, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [19, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802602203_2002124010001028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802602203_2022124000001028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802602203_2202124000001028,
     True.intro⟩

public theorem win_20026000d1_90124000001028 : Winning 25 0x20026000d1 0x90124000001028 :=
  nodePacked 35 1 false
    [(0x67062990cd99ef06, .force 17 29 (.force 34 51 (.force 32 33 (.fork 42 47 63)))),
    (0x20060000, .force 28 19 (.force 20 23 (.force 16 24 (.force 48 32 (.fork 26 15 31))))),
    (0x9809c40700000000, .force 28 19 (.force 29 17 (.force 31 30 (.force 16 26 (.fork 20 23 24)))))]
    [28, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20026d0801_111020094020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20026d0801_1010200b4020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20026d0801_1010200d4020008,
     True.intro⟩

public theorem win_20026000d1_b0024000001028 : Winning 25 0x20026000d1 0xb0024000001028 :=
  nodePacked 54 1 false
    [(0x6d07a093dd0def06, .force 17 29 (.force 51 34 (.force 20 23 (.fork 60 40 57)))),
    (0x1000400020020000, .force 20 23 (.force 28 19 (.force 16 24 (.force 48 32 (.fork 26 15 31))))),
    (0x2080d0400900000, .force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 26 15 31))))),
    (0x8000000000000000, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201b610001_1004084985000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201b610001_5004084981000,
     True.intro⟩

public theorem win_20026000d1_d0024000001028 : Winning 25 0x20026000d1 0xd0024000001028 :=
  nodePacked 53 1 false
    [(0x3b0aa092799e6b06, .force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))),
    (0xc4014d0500008400, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29))))),
    (0x4000084010000, .force 49 13 (.force 20 23 (.force 60 40 (.force 61 57 (.fork 63 42 62)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2013e10001_100408c185000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2013e10001_500408c181000,
     True.intro⟩

public theorem win_2002600c0c_20070004008042 : Winning 25 0x2002600c0c 0x20070004008042 :=
  nodePacked 43 0 false
    [(0x7fdff0dff90f73b1, .fork 23 20 63),
    (0x100000, .force 19 28 (.force 27 59 (.fork 23 31 63))),
    (0x800000, .force 19 28 (.force 17 29 (.force 18 16 (.force 34 50 (.fork 51 0 35))))),
    (0x8000000000000000, .force 19 28 (.force 27 59 (.fork 23 20 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600c0c_200e0004008042 : Winning 25 0x2002600c0c 0x200e0004008042 :=
  nodePacked 40 0 false
    [(0xfedff0dfe8065091, .force 8 9 (.force 20 23 (.force 24 56 (.fork 28 16 19)))),
    (0x100000001902320, .force 17 29 (.force 19 28 (.force 51 35 (.force 34 0 (.fork 18 16 50))))),
    (0x10090000, .force 8 9 (.force 20 23 (.force 56 24 (.force 52 7 (.fork 60 0 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002622201_8002024220001002 : Winning 25 0x2002622201 0x8002024220001002 :=
  nodePacked 46 2 false
    [(0x6ffdad954000cdfc, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))),
    (0x10000000900d0000, .force 5 53 (.force 15 10 (.force 51 34 (.force 27 39 (.fork 26 24 48))))),
    (0x9900000, .force 19 28 (.force 16 18 (.force 48 32 (.fork 26 15 31)))),
    (0x4000000, .force 20 23 (.force 28 19 (.force 16 24 (.force 60 40 (.force 52 7 (.fork 48 32 56))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e00038_108084a000100081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e00038_108004a100100081,
     True.intro⟩

public theorem win_2002632004_300012004000b : Winning 25 0x2002632004 0x300012004000b :=
  nodePacked 33 4 false
    [(0xfff0ffd4cc00dff0, .force 28 19 (.fork 20 23 24)),
    (0x811180000, .force 52 7 (.force 53 5 (.force 42 62 (.force 54 55 (.force 6 38 (.force 10 14 (.fork 26 31 58))))))),
    (0x800000, .force 28 19 (.force 24 20 (.fork 26 27 31)))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2103780010_1101010811101,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2103780010_1001001010811101,
     True.intro⟩

public theorem win_2002632004_700012000000b : Winning 25 0x2002632004 0x700012000000b :=
  nodePacked 51 4 false
    [(0xfff0ffde1990dff0, .force 18 19 (.fork 26 30 31)),
    (0xc4080000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 38 4 12))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000224111009_152e60000,
     True.intro⟩

public theorem win_2002632004_7000120800003 : Winning 25 0x2002632004 0x7000120800003 :=
  nodePacked 51 3 false
    [(0xfff0ffdecd10dff8, .fork 19 18 28),
    (0x100c0000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 38 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002632004_b00012000000b : Winning 25 0x2002632004 0xb00012000000b :=
  nodePacked 50 4 false
    [(0xfff0ffd2dd90dff0, .fork 18 19 34),
    (0xc00000000, .fork 19 18 28)]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2912620002_900022009000d,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2912620002_b00002009000d,
     True.intro⟩

public theorem win_2002632004_b000120800003 : Winning 25 0x2002632004 0xb000120800003 :=
  nodePacked 50 3 false
    [(0xfff0ffdecd10dff8, .fork 19 18 28),
    (0x100c0000, .force 52 7 (.force 62 42 (.force 54 58 (.fork 53 5 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002632008_7000120000007 : Winning 25 0x2002632008 0x7000120000007 :=
  nodePacked 51 4 false
    [(0xfff0ffde1990dff0, .force 18 19 (.fork 26 30 31)),
    (0xc4080000, .force 60 41 (.force 54 57 (.fork 38 6 12)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000206111009_170e60000,
     True.intro⟩

public theorem win_2002632008_b000120000007 : Winning 25 0x2002632008 0xb000120000007 :=
  nodePacked 50 4 false
    [(0xfff0ffdecd90dff0, .fork 19 18 28),
    (0x100c0000, .force 7 52 (.force 15 11 (.force 14 12 (.fork 26 31 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026400c1_111004200008028 : Winning 25 0x20026400c1 0x111004200008028 :=
  nodePacked 60 1 false
    [(0xeeeefe9dfd0b7f16, .fork 20 23 40),
    (0x10000900000, .force 17 29 (.fork 19 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026400c1_1011004200008028 : Winning 25 0x20026400c1 0x1011004200008028 :=
  nodePacked 56 1 false
    [(0xeeeedf9d8d907f16, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 42 63 (.force 8 59 (.force 24 40 (.fork 26 27 30)))),
    (0x200000000000, .force 30 26 (.force 17 29 (.fork 19 16 28)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2813600201_1208000004181048,
     True.intro⟩

public theorem win_2002648003_1011220240000008 : Winning 25 0x2002648003 0x1011220240000008 :=
  nodePacked 56 2 false
    [(0xeeceddddbd9b7bd4, .fork 5 10 53),
    (0x20000000000420, .force 19 28 (.fork 17 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648201_1011220200000028 : Winning 25 0x2002648201 0x1011220200000028 :=
  nodePacked 56 1 false
    [(0xeeeecdddcd906dd6, .force 19 28 (.fork 17 16 29)),
    (0x1000300b1000, .force 26 30 (.force 24 27 (.force 8 40 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002662004_300022001000b : Winning 25 0x2002662004 0x300022001000b :=
  nodePacked 32 4 false
    [(0xbff87bd8dd98dff0, .force 50 34 (.fork 42 47 62)),
    (0x4000840400000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2102662004_700022001000b,
     True.intro⟩

public theorem win_2002662004_700022000000b : Winning 25 0x2002662004 0x700022000000b :=
  nodePacked 51 4 false
    [(0xfff0ffdd1990dff0, .force 16 19 (.fork 26 30 31)),
    (0xc4080000, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 12))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_20a86220001_b0001200d0008,
     True.intro⟩

public theorem win_20026c0201_8100014021048 : Winning 25 0x20026c0201 0x8100014021048 :=
  nodePacked 60 1 false
    [(0xeff7eedfe901edb6, .fork 20 23 40),
    (0x10000900000, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026c0201_1008000014021048 : Winning 25 0x20026c0201 0x1008000014021048 :=
  nodePacked 44 1 false
    [(0x122020000002822, .force 42 63 (.force 47 32 (.force 46 45 (.force 34 38 (.fork 2 50 62))))),
    (0xecd5eddfe991c594, .force 57 41 (.force 5 53 (.fork 13 1 49)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2813600041_1048000004181208,
     True.intro⟩

public theorem win_20026c0801_8100020014110008 : Winning 25 0x20026c0801 0x8100020014110008 :=
  nodePacked 24 1 false
    [(0x420000000008722, .force 17 29 (.force 51 34 (.force 49 13 (.force 48 50 (.fork 12 36 38))))),
    (0x7adc75df680250d4, .force 5 53 (.force 10 15 (.force 9 8 (.fork 13 1 49)))),
    (0x3000000002000, .force 53 5 (.force 17 29 (.force 51 34 (.force 52 7 (.force 55 54 (.fork 38 4 12)))))),
    (0x800080000000, .force 5 53 (.force 13 49 (.force 9 1 (.fork 10 8 15))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20036c0801_8100020014910008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20036c0801_81000a0014110008,
     True.intro⟩

public theorem win_20026c0801_8100020014810008 : Winning 25 0x20026c0801 0x8100020014810008 :=
  nodePacked 43 1 false
    [(0x42381000000a622, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 59 27 42))))),
    (0x7adc74df680250d4, .force 5 53 (.force 10 15 (.force 9 8 (.fork 13 1 49)))),
    (0x80000100, .force 5 53 (.force 15 10 (.force 27 59 (.force 51 39 (.fork 17 29 34)))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004630108_1800040082980001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004630108_180004008a180001,
     True.intro⟩

public theorem win_2002819600_84742020 : Winning 25 0x2002819600 0x84742020 :=
  nodePacked 30 0 false
    [(0xffffffdf390a4017, .force 11 8 (.fork 3 6 7)),
    (0x9c8, .force 41 57 (.fork 45 33 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002819600_c4702020 : Winning 25 0x2002819600 0xc4702020 :=
  nodePacked 18 0 false
    [(0xffffffdf090a4017, .force 11 8 (.fork 3 6 7)),
    (0x8, .force 38 51 (.force 36 39 (.force 41 57 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 48 0 24))))))),
    (0x9c0, .force 38 51 (.force 36 39 (.force 41 57 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 48 0 3)))))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002859600_d4702020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002859600_e4702020,
     True.intro⟩

public theorem win_2002849600_44712020 : Winning 25 0x2002849600 0x44712020 :=
  nodePacked 31 0 false
    [(0xffffffdf280a4017, .force 11 8 (.fork 3 6 7)),
    (0x9c8, .force 27 19 (.fork 51 38 39))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082849600_45712020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082849600_54712020,
     True.intro⟩

public theorem win_2002849600_c4702020 : Winning 25 0x2002849600 0xc4702020 :=
  nodePacked 16 0 false
    [(0xffffffdf090a4017, .force 11 8 (.fork 3 6 7)),
    (0x8, .force 38 51 (.force 36 39 (.force 41 57 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 48 0 24))))))),
    (0x9c0, .force 38 51 (.force 36 39 (.force 41 57 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 48 0 3)))))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002859600_d4702020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002859600_e4702020,
     True.intro⟩

public theorem win_2002859400_d4700020 : Winning 25 0x2002859400 0xd4700020 :=
  nodePacked 29 0 false
    [(0xfffdffdf090a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 38 51 (.force 36 39 (.force 48 24 (.force 3 33 (.fork 63 43 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002859400_e4700020 : Winning 25 0x2002859400 0xe4700020 :=
  nodePacked 28 0 false
    [(0xfffdffdf090a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 38 51 (.force 36 39 (.force 44 60 (.force 48 24 (.fork 32 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a09140_88800c0000000b0 : Winning 25 0x2002a09140 0x88800c0000000b0 :=
  nodePacked 63 0 false
    [(0x7775ff1ffd5f0e0f, .fork 13 14 49),
    (0x2000000006000, .fork 3 9 43)]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c010b0_8010084080008048 : Winning 25 0x2002c010b0 0x8010084080008048 :=
  nodePacked 47 0 false
    [(0x7fcf779f7d0f6f07, .fork 21 20 53),
    (0x20000000300000, .force 42 32 (.fork 8 0 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c010b0_8010884000008048 : Winning 25 0x2002c010b0 0x8010884000008048 :=
  nodePacked 31 0 false
    [(0x7fef771765376f07, .fork 19 27 28),
    (0x818080000, .force 39 55 (.fork 21 20 53))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082c010b0_801088c000008048,
     True.intro⟩

public theorem win_2002c08218_8100d000201080 : Winning 25 0x2002c08218 0x8100d000201080 :=
  nodePacked 24 0 false
    [(0xed7efd0ffc1f6d67, .fork 41 57 60),
    (0x1200020000000000, .force 27 26 (.fork 19 28 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002cc0801_81000b0014000008 : Winning 25 0x2002cc0801 0x81000b0014000008 :=
  nodePacked 42 1 false
    [(0x7efe70dee830f6f6, .force 16 17 (.fork 32 47 48)),
    (0x1800101030000, .force 8 59 (.force 4 12 (.force 52 7 (.fork 20 21 36))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004330108_18000d0082000801,
     True.intro⟩

public theorem win_2002cc0801_81000e0014000008 : Winning 25 0x2002cc0801 0x81000e0014000008 :=
  nodePacked 40 1 false
    [(0x7afff0dfc800f3f6, .force 17 16 (.fork 21 20 29)),
    (0x230000, .force 7 52 (.force 39 55 (.force 38 36 (.force 51 12 (.fork 27 15 31))))),
    (0x21100000, .force 7 52 (.force 16 17 (.force 39 55 (.force 36 38 (.fork 32 44 48)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2433404001_8004444004081400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2433404001_8404444004081000,
     True.intro⟩

public theorem win_2002e000c1_80100a4000100018 : Winning 25 0x2002e000c1 0x80100a4000100018 :=
  nodePacked 36 1 false
    [(0x76ebe0874000b726, .force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))),
    (0x9040000950d4800, .force 5 53 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 39 27 55))))),
    (0x28020000, .force 5 53 (.force 13 49 (.force 15 10 (.force 12 14 (.fork 48 24 26)))))]
    [35, 40, 42, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2003ec0001_80000a0014110808,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2003ec0001_80000b0014110008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2003ec0001_80000e0014110008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2003ec0001_81000a0014110008,
     True.intro⟩

public theorem win_2003448009_b00d008001000 : Winning 25 0x2003448009 0xb00d008001000 :=
  nodePacked 50 1 false
    [(0x400000006, .fork 7 11 52),
    (0xfff0ff0bf4bb6ff0, .fork 2 1 34)]
    [] (by decide +kernel)
    True.intro

public theorem win_20036c0001_8000020014110808 : Winning 25 0x20036c0001 0x8000020014110808 :=
  nodePacked 56 1 false
    [(0x7a0ef0cfe802e606, .force 7 52 (.force 5 53 (.force 8 40 (.fork 4 6 12)))),
    (0x4f0050000000170, .force 17 29 (.force 49 13 (.force 51 34 (.force 48 50 (.fork 12 36 38))))),
    (0x1001000001000, .force 49 13 (.force 53 5 (.force 8 40 (.force 57 61 (.fork 59 42 58)))))]
    [7, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2a02602201_8002124010021002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2a02602201_8002124020021002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2a02602201_8002524000021002,
     True.intro⟩

public theorem win_20036c0001_8000020014910008 : Winning 25 0x20036c0001 0x8000020014910008 :=
  nodePacked 43 1 false
    [(0x5ef0958b080087f6, .force 17 29 (.force 51 34 (.force 49 13 (.force 48 50 (.fork 12 36 38))))),
    (0x1000, .force 5 53 (.force 7 52 (.force 10 15 (.force 13 49 (.force 9 1 (.force 8 11 (.force 56 40 (.force 42 59 (.force 2 62 (.fork 6 4 14)))))))))),
    (0x3000000006000, .force 53 5 (.force 52 7 (.force 55 54 (.force 17 29 (.force 51 34 (.fork 38 4 12)))))),
    (0x200c6054e0020000, .force 5 53 (.force 7 52 (.force 4 6 (.force 15 10 (.force 12 8 (.fork 13 14 49))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400c630008_1000040082980101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400c630008_1800040082980001,
     True.intro⟩

public theorem win_20036c0001_80000a0014110008 : Winning 25 0x20036c0001 0x80000a0014110008 :=
  nodePacked 23 1 false
    [(0x7e4b6007e802b706, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x949058000040d0, .force 17 29 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 27 31 39))))),
    (0x20008000000020, .force 17 29 (.force 49 13 (.force 51 34 (.force 48 50 (.fork 12 36 38)))))]
    [11, 40, 42, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003ec0001_80000a0014110808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003ec0001_80000b0014110008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003ec0001_80000e0014110008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003ec0001_81000a0014110008,
     True.intro⟩

public theorem win_20036c0001_8100020014110008 : Winning 25 0x20036c0001 0x8100020014110008 :=
  nodePacked 11 1 false
    [(0x420000000008722, .force 17 29 (.force 51 34 (.force 49 13 (.force 48 50 (.fork 12 36 38))))),
    (0x7adc75df680250d4, .force 5 53 (.force 10 15 (.force 9 8 (.fork 13 1 49)))),
    (0x3000000002000, .force 53 5 (.force 17 29 (.force 51 34 (.force 52 7 (.force 55 54 (.fork 38 4 12)))))),
    (0x800080000000, .force 5 53 (.force 13 49 (.force 9 1 (.fork 10 8 15))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20036c0801_8100020014910008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20036c0801_81000a0014110008,
     True.intro⟩

public theorem win_2004001079_5000204780 : Winning 25 0x2004001079 0x5000204780 :=
  nodePacked 11 1 false
    [(0xfefedd8dfbdb2006, .force 48 15 (.force 33 18 (.fork 41 45 56))),
    (0x1000000008000, .force 41 56 (.force 45 33 (.force 60 22 (.force 44 28 (.force 47 46 (.force 42 32 (.fork 40 20 43))))))),
    (0x200040000, .force 48 15 (.force 32 16 (.force 42 47 (.force 2 1 (.force 41 56 (.fork 22 60 62)))))),
    (0x100220000000000, .force 1 2 (.force 48 15 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004001079_500020c380 : Winning 25 0x2004001079 0x500020c380 :=
  nodePacked 48 1 false
    [(0xeeeedd8dfb0b2006, .force 33 18 (.force 41 45 (.force 60 22 (.fork 56 11 52)))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 42 47 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.fork 58 10 53)))))))),
    (0x1110220000d00000, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10020026b8000_a0000bc040001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10020026b8000_a00007c040001,
     True.intro⟩

public theorem win_200400148b_21020000208064 : Winning 25 0x200400148b 0x21020000208064 :=
  nodePacked 63 4 false
    [(0x7b0eb10bdb5f6b10, .force 42 58 (.force 23 43 (.force 39 55 (.force 38 36 (.fork 46 29 34))))),
    (0xd0089000800000, .force 46 29 (.force 42 58 (.force 8 4 (.force 38 34 (.fork 25 51 59))))),
    (0x400400420000000, .force 4 8 (.force 23 43 (.force 39 55 (.force 52 22 (.fork 36 20 38))))),
    (0x44000000000, .force 4 8 (.force 29 46 (.force 22 52 (.force 30 18 (.force 28 31 (.force 25 19 (.force 13 49 (.force 61 45 (.fork 60 44 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400828b_1020200200864 : Winning 25 0x200400828b 0x1020200200864 :=
  nodePacked 38 4 false
    [(0x77767505f2572110, .force 39 36 (.force 23 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))),
    (0x8880889009800400, .force 14 50 (.force 12 13 (.force 22 52 (.force 18 30 (.force 51 25 (.force 17 34 (.fork 19 16 35))))))),
    (0x8000800081000, .force 22 52 (.force 30 18 (.force 60 45 (.force 40 20 (.force 36 39 (.force 32 44 (.force 47 42 (.force 63 31 (.force 62 61 (.fork 14 46 50))))))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200440d301_10400030024d0,
     True.intro⟩

public theorem win_2004009093_2001024000200d00 : Winning 25 0x2004009093 0x2001024000200d00 :=
  nodePacked 9 2 false
    [(0x4c, .fork 13 5 14),
    (0xdffeed97fbdf6020, .fork 3 2 6)]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009293_2001024800200d00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009293_2001124000200d00,
     True.intro⟩

public theorem win_2004009093_2001024800200500 : Winning 25 0x2004009093 0x2001024800200500 :=
  nodePacked 44 2 false
    [(0x6264, .force 11 3 (.force 22 52 (.force 60 28 (.fork 30 18 45)))),
    (0xdffeed97fbdf0008, .force 13 14 (.fork 5 6 9))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200408c10d_801040012402022,
     True.intro⟩

public theorem win_2004009093_2001124000200500 : Winning 25 0x2004009093 0x2001124000200500 :=
  nodePacked 35 2 false
    [(0x204, .force 11 3 (.force 6 5 (.force 13 14 (.force 25 49 (.force 27 24 (.force 43 59 (.fork 39 47 51))))))),
    (0x8, .force 13 14 (.fork 5 6 9)),
    (0xdffeed97fbdf6060, .fork 3 2 11)]
    [11] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004089905_40010400124000b0,
     True.intro⟩

end TicTacToe.Qubic
