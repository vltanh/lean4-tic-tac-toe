module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5008608081_1002007003010 : Winning 25 0x5008608081 0x1002007003010 :=
  nodePacked 49 1 false
    [(0xff74ff0ff00f4f6e, .force 39 51 (.fork 23 20 55)),
    (0x88008000900000, .force 3 11 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008608081_3002007001010 : Winning 25 0x5008608081 0x3002007001010 :=
  nodePacked 13 1 false
    [(0x8000448600020002, .force 20 23 (.force 3 11 (.fork 60 40 41))),
    (0x7ff4bb09f09d4f6c, .force 51 39 (.force 34 17 (.fork 42 46 63)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500860a081_b002007001010,
     True.intro⟩

public theorem win_500860c001_b000007001020 : Winning 25 0x500860c001 0xb000007001020 :=
  nodePacked 50 1 false
    [(0xff60ff8ff00f0fce, .force 20 23 (.fork 4 52 55)),
    (0x90000000902010, .force 37 39 (.force 6 54 (.force 2 10 (.fork 42 62 63))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1002812000249_104a124000401000,
     True.intro⟩

public theorem win_500860c001_d000007001020 : Winning 25 0x500860c001 0xd000007001020 :=
  nodePacked 49 1 false
    [(0xff60ffaff00f2fce, .force 20 23 (.fork 4 52 55)),
    (0x90000000900010, .force 6 54 (.force 2 10 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014680001_1040003111100 : Winning 25 0x5014680001 0x1040003111100 :=
  nodePacked 59 1 false
    [(0xf60efa0fe886ee0e, .force 6 54 (.force 37 39 (.force 4 55 (.fork 7 5 52)))),
    (0x8000a000000090, .force 50 14 (.force 18 30 (.force 2 34 (.force 3 1 (.force 41 60 (.fork 35 44 51)))))),
    (0x70000000000060, .force 30 18 (.force 31 29 (.force 23 27 (.force 55 4 (.fork 39 7 37)))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004414682000_a002202070001,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004414682000_a002002070003,
     True.intro⟩

public theorem win_5014680001_d000003111000 : Winning 25 0x5014680001 0xd000003111000 :=
  nodePacked 49 1 false
    [(0xff00ff0fe0866f0e, .force 55 4 (.force 37 39 (.force 52 7 (.fork 54 6 53)))),
    (0xf00000000000f0, .force 39 37 (.force 30 18 (.force 31 29 (.force 23 27 (.force 63 42 (.force 47 15 (.fork 43 3 35))))))),
    (0x8008000, .force 54 6 (.force 55 4 (.force 53 52 (.fork 37 5 39)))),
    (0xa000000000, .force 6 54 (.force 4 55 (.force 30 18 (.force 31 29 (.force 5 7 (.force 23 27 (.force 15 10 (.fork 63 42 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014680001_801040003111000 : Winning 25 0x5014680001 0x801040003111000 :=
  nodePacked 8 1 false
    [(0xf70efb0fe886ee0e, .force 55 4 (.force 37 39 (.force 52 7 (.fork 53 5 54)))),
    (0x90000000000090, .force 37 39 (.force 14 50 (.force 5 53 (.force 10 15 (.fork 6 2 54))))),
    (0x6000a000000060, .force 18 30 (.force 50 14 (.force 2 34 (.force 3 1 (.force 35 51 (.fork 41 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014680001_8001000023111000 : Winning 25 0x5014680001 0x8001000023111000 :=
  nodePacked 46 1 false
    [(0x3bd0bfaf8882affe, .force 14 50 (.fork 30 18 62)),
    (0x400e000040044000, .force 55 4 (.force 37 39 (.force 52 7 (.fork 53 5 54))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50486410008_10480000003e0001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50486410008_12080000003e0001,
     True.intro⟩

public theorem win_5014680001_8001400003111000 : Winning 25 0x5014680001 0x8001400003111000 :=
  nodePacked 29 1 false
    [(0x7bdebfaf0882effe, .fork 30 18 31),
    (0xc0040000, .force 4 55 (.force 6 54 (.force 7 5 (.fork 37 39 52))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5034680001_8021400003111000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5034680001_8401400003111000,
     True.intro⟩

public theorem win_5014680001_8021000003111000 : Winning 25 0x5014680001 0x8021000003111000 :=
  nodePacked 58 1 false
    [(0x3b9abfafc8860fbe, .force 50 14 (.fork 54 6 62)),
    (0x4044000000004040, .force 42 10 (.force 37 39 (.force 32 47 (.force 44 40 (.force 35 41 (.fork 34 33 46)))))),
    (0xa000, .force 54 6 (.fork 50 14 62))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000414021089_1a0020024d0000,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000414021089_180020024d2000,
     True.intro⟩

public theorem win_5014680001_8401000003111000 : Winning 25 0x5014680001 0x8401000003111000 :=
  nodePacked 53 1 false
    [(0x7bdebf0fc886efde, .fork 37 5 39),
    (0xa000000020, .force 55 4 (.fork 54 6 52))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000400425809_10c024804040004,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000400425809_10c124004040004,
     True.intro⟩

public theorem win_50282c1000_d7410000 : Winning 25 0x50282c1000 0xd7410000 :=
  nodePacked 20 0 false
    [(0xff6fffaf0082efef, .fork 4 52 55),
    (0x90000000000010, .force 37 39 (.force 46 63 (.force 42 34 (.force 47 32 (.force 45 44 (.force 61 13 (.fork 41 1 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5084409008_800800b880080 : Winning 25 0x5084409008 0x800800b880080 :=
  nodePacked 55 0 false
    [(0xff37ff2f70376d37, .fork 6 9 54),
    (0x40000000000240, .fork 21 4 16)]
    [] (by decide +kernel)
    True.intro

public theorem win_5084700001_d000003811000 : Winning 25 0x5084700001 0xd000003811000 :=
  nodePacked 49 1 false
    [(0xff60ffaf780eefee, .fork 4 52 55),
    (0x90000000000010, .force 63 42 (.force 15 47 (.force 5 10 (.fork 37 39 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5092840001_8000045710000 : Winning 25 0x5092840001 0x8000045710000 :=
  nodePacked 3 1 false
    [(0x3000208022006, .force 63 43 (.force 15 47 (.force 39 37 (.fork 7 11 55)))),
    (0xfff4ff0d20085ff0, .force 37 39 (.force 33 48 (.force 49 13 (.fork 1 2 17)))),
    (0xa000008000, .force 27 19 (.force 43 63 (.force 2 1 (.force 34 50 (.force 59 11 (.fork 42 8 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204608001_5000222040004008 : Winning 25 0x5204608001 0x5000222040004008 :=
  nodePacked 46 1 false
    [(0xf6f9d8dbb0f3fe6, .force 4 55 (.fork 20 23 52)),
    (0x2090000000900010, .force 63 42 (.fork 31 16 47))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26008321008_1011001007008010,
     True.intro⟩

public theorem win_5204608001_d000222040000008 : Winning 25 0x5204608001 0xd000222040000008 :=
  nodePacked 61 1 false
    [(0xbbbd58dbb1f3b92, .force 14 50 (.force 10 5 (.fork 6 2 54))),
    (0x444080000000464, .force 23 20 (.force 4 55 (.force 12 8 (.force 16 31 (.fork 48 24 32)))))]
    [14, 23] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1046018400408_1008101107001000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1046018400408_1048101007001000,
     True.intro⟩

public theorem win_5232081000_8110d00420000 : Winning 25 0x5232081000 0x8110d00420000 :=
  nodePacked 0 1 false
    [(0x77f7aaa0cd95eeee, .force 8 4 (.force 42 59 (.fork 63 21 46))),
    (0x8800440000200110, .force 24 48 (.force 31 30 (.fork 27 23 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5806450000_9000041081048 : Winning 25 0x5806450000 0x9000041081048 :=
  nodePacked 9 0 false
    [(0xfdf0eda7b8b2edb7, .fork 41 44 57),
    (0x202120000000000, .force 50 14 (.force 21 31 (.force 4 55 (.fork 20 23 52))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5806450200_d000041081048,
     True.intro⟩

public theorem win_5806450000_d000041081008 : Winning 25 0x5806450000 0xd000041081008 :=
  nodePacked 49 0 false
    [(0xfff0ff07b8b2cdb7, .fork 37 13 39),
    (0xa000002200, .force 6 54 (.force 21 31 (.force 4 55 (.fork 20 23 52))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6005402850_4100100004d088,
     True.intro⟩

public theorem win_5806c10000_9000081081048 : Winning 25 0x5806c10000 0x9000081081048 :=
  nodePacked 9 0 false
    [(0xfdf0eda70832edb7, .force 18 30 (.fork 41 44 57)),
    (0x202120070000000, .force 50 14 (.force 20 21 (.force 37 39 (.fork 52 4 7))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5806c10200_90000810c1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5806c10200_d000081081048,
     True.intro⟩

public theorem win_5806c10000_90000810c1008 : Winning 25 0x5806c10000 0x90000810c1008 :=
  nodePacked 33 0 false
    [(0xedb0eca07832efb7, .force 6 54 (.force 44 41 (.fork 32 34 40))),
    (0x1242130500000000, .force 50 14 (.force 20 21 (.force 37 39 (.fork 52 4 7))))]
    [6, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5a06c10000_90000810c1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5a06c10000_d0000810c1008,
     True.intro⟩

public theorem win_5806c10000_d000081081008 : Winning 25 0x5806c10000 0xd000081081008 :=
  nodePacked 49 0 false
    [(0xfff0ff057832cdb7, .fork 37 13 39),
    (0xa000002200, .force 6 54 (.force 21 20 (.force 41 44 (.force 1 61 (.fork 17 29 33))))),
    (0x200000000, .force 18 30 (.fork 37 13 39))]
    [6, 18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6005c02810_8100100004d088,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6005c02810_8100100000d0c8,
     True.intro⟩

public theorem win_6000128209_402e000e0 : Winning 25 0x6000128209 0x402e000e0 :=
  nodePacked 4 1 false
    [(0xff6fff0bed057d06, .fork 36 39 52),
    (0x10001000000000, .force 12 8 (.force 14 13 (.fork 26 48 50))),
    (0x80000000000000, .force 39 36 (.force 12 8 (.force 14 13 (.fork 26 48 50))))]
    [19, 28, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000128219_402e800e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000128219_412e000e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000128219_8402e000e0,
     True.intro⟩

public theorem win_6000128209_402e80060 : Winning 25 0x6000128209 0x402e80060 :=
  nodePacked 28 1 false
    [(0xfffeff9a60047516, .force 7 11 (.force 16 24 (.fork 48 26 32))),
    (0x1000105010800, .force 1 2 (.force 33 49 (.force 45 41 (.fork 60 30 40))))]
    [7, 27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010128209_402e800e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010128209_40ae80060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010128209_482e80060,
     True.intro⟩

public theorem win_6000128209_412e00060 : Winning 25 0x6000128209 0x412e00060 :=
  nodePacked 19 1 false
    [(0xfff7ff03e5057d06, .force 39 36 (.fork 51 27 35)),
    (0x8009808000010, .force 7 11 (.force 18 16 (.fork 48 26 33)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60001a8209_412e000e0,
     True.intro⟩

public theorem win_6000601281_1800800000e022 : Winning 25 0x6000601281 0x1800800000e022 :=
  nodePacked 27 2 false
    [(0xff67ff1ff79f0c4c, .fork 4 8 55),
    (0x80000000000110, .fork 6 3 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_6000601482_1008000080404d : Winning 25 0x6000601482 0x1008000080404d :=
  nodePacked 63 4 false
    [(0x888000002000010, .force 36 39 (.force 53 5 (.fork 48 24 58))),
    (0x7767f79ffd1fab20, .force 51 25 (.fork 55 4 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000601482_801000000080404d : Winning 25 0x6000601482 0x801000000080404d :=
  nodePacked 43 4 false
    [(0xfef6507ff1fab30, .force 41 61 (.force 35 44 (.fork 39 36 47))),
    (0x7000929800000000, .force 5 53 (.force 13 9 (.fork 25 49 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000708202_1240020002800021 : Winning 25 0x6000708202 0x1240020002800021 :=
  nodePacked 51 2 false
    [(0xedb7fd0ff50f7ddc, .fork 39 27 36),
    (0x9008000000, .force 55 4 (.force 63 59 (.force 31 47 (.fork 26 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600120a220_2002000e004802 : Winning 25 0x600120a220 0x2002000e004802 :=
  nodePacked 56 0 false
    [(0x40050000001501, .force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22)))),
    (0xf60ff09ff0df00cc, .force 4 55 (.force 8 40 (.fork 0 10 12))),
    (0x90000000000010, .force 36 39 (.force 40 8 (.force 32 44 (.force 0 10 (.fork 42 47 63)))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_10c07201100_100764008000010,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_10c07201100_100d64008000010,
     True.intro⟩

public theorem win_600120a220_12002000e004002 : Winning 25 0x600120a220 0x12002000e004002 :=
  nodePacked 11 0 false
    [(0x501, .force 4 55 (.fork 7 3 6)),
    (0xfedffd9ff0df10dc, .fork 10 0 8)]
    [] (by decide +kernel)
    True.intro

public theorem win_6001602018_8100100000d044 : Winning 25 0x6001602018 0x8100100000d044 :=
  nodePacked 10 0 false
    [(0xff70ff8fec060ba3, .force 25 49 (.force 28 19 (.fork 20 16 23))),
    (0xe000012990000, .force 5 53 (.force 1 9 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6001602018_8100100000d440 : Winning 25 0x6001602018 0x8100100000d440 :=
  nodePacked 2 0 false
    [(0x1, .force 5 53 (.force 41 60 (.fork 1 9 61))),
    (0xc000040000000002, .force 20 23 (.force 28 16 (.fork 25 19 49))),
    (0x3f7efb8ffe9f0ba0, .force 0 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_6001608018_81001000007044 : Winning 25 0x6001608018 0x81001000007044 :=
  nodePacked 10 0 false
    [(0xff6eff8ffe9f0323, .fork 7 11 52),
    (0x10000000000880, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_6001608018_81001000007440 : Winning 25 0x6001608018 0x81001000007440 :=
  nodePacked 2 0 false
    [(0xff6eff8ffe9f0323, .fork 7 11 52),
    (0x10000000000880, .force 0 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_6001718000_1000001016800021 : Winning 25 0x6001718000 0x1000001016800021 :=
  nodePacked 42 1 false
    [(0x802e98fe80e0012, .force 2 62 (.force 7 52 (.force 6 54 (.force 14 10 (.force 3 11 (.fork 12 9 13)))))),
    (0x6004000000004004, .force 6 54 (.force 7 52 (.force 3 11 (.force 12 9 (.force 46 34 (.force 47 32 (.fork 63 29 31))))))),
    (0x111020000000888, .force 6 54 (.force 2 62 (.force 14 10 (.force 12 13 (.force 46 34 (.force 47 32 (.fork 63 29 31))))))),
    (0x6e8000000002740, .force 2 62 (.force 7 52 (.force 3 11 (.force 32 47 (.force 34 46 (.force 33 35 (.fork 18 48 50))))))),
    (0x8000000000000000, .force 6 54 (.force 7 52 (.force 3 11 (.force 12 9 (.force 46 34 (.force 62 2 (.fork 14 13 30)))))))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_22e02601000_1244100020209,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_22e02601000_1244100030208,
     True.intro⟩

public theorem win_6001718000_1010000016800021 : Winning 25 0x6001718000 0x1010000016800021 :=
  nodePacked 41 1 false
    [(0xee6e0800e80e7f5e, .force 44 35 (.force 45 33 (.force 47 46 (.force 36 39 (.fork 32 40 42))))),
    (0x80c50d00000080, .force 61 1 (.force 45 33 (.force 13 29 (.force 12 14 (.fork 36 39 48))))),
    (0x200000000, .force 44 35 (.force 36 39 (.force 32 40 (.force 47 42 (.force 46 45 (.force 63 31 (.fork 12 29 48))))))),
    (0x1000000000, .force 6 54 (.force 44 35 (.force 45 33 (.force 46 47 (.force 61 1 (.force 13 29 (.force 14 12 (.force 2 10 (.fork 42 34 62))))))))),
    (0x8000000000, .force 6 54 (.force 44 35 (.force 45 33 (.force 47 46 (.force 32 42 (.force 36 40 (.force 61 1 (.force 13 29 (.fork 12 14 48))))))))),
    (0x200000000000, .force 6 54 (.force 44 35 (.force 36 39 (.force 40 32 (.force 12 48 (.force 56 8 (.force 14 13 (.force 2 10 (.fork 42 43 62)))))))))]
    [44, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_22e06201000_3244100010208,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_22e06201000_b244100000208,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_22e06201000_7244100000208,
     True.intro⟩

public theorem win_6001e81000_800000100e100048 : Winning 25 0x6001e81000 0x800000100e100048 :=
  nodePacked 42 0 false
    [(0x44c000040074101, .force 2 62 (.force 47 32 (.force 46 34 (.force 44 45 (.force 35 41 (.force 39 43 (.fork 7 52 55))))))),
    (0x333bb8bb000aea2, .force 4 55 (.force 2 62 (.force 0 8 (.force 34 46 (.force 18 50 (.fork 17 16 51)))))),
    (0x6000000000000004, .force 7 52 (.force 4 55 (.force 0 8 (.force 34 46 (.force 32 47 (.force 16 48 (.fork 17 18 51))))))),
    (0x880000000000010, .force 52 7 (.force 5 53 (.force 2 62 (.force 34 46 (.force 18 50 (.force 17 16 (.force 32 47 (.force 33 35 (.force 1 49 (.fork 41 45 61)))))))))),
    (0x400000000, .force 5 53 (.force 4 55 (.force 0 8 (.force 15 10 (.force 14 13 (.force 32 47 (.force 48 16 (.force 52 7 (.force 62 2 (.force 30 46 (.fork 60 45 56))))))))))),
    (0x400000000000, .force 2 62 (.force 4 55 (.force 8 0 (.force 40 56 (.force 41 43 (.force 45 33 (.force 44 35 (.force 61 1 (.force 13 29 (.force 60 28 (.fork 15 14 30))))))))))),
    (0x1000000000000000, .force 5 53 (.force 4 55 (.force 0 8 (.force 15 10 (.force 14 13 (.force 46 34 (.fork 62 2 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002108228_100010044400d0 : Winning 25 0x6002108228 0x100010044400d0 :=
  nodePacked 30 0 false
    [(0xffedff8fb9ab5d05, .fork 13 1 49),
    (0x2000000002002, .force 60 45 (.fork 0 10 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002108228_100010444000d0 : Winning 25 0x6002108228 0x100010444000d0 :=
  nodePacked 18 0 false
    [(0xffedff8fb9ab5d05, .fork 13 1 49),
    (0x2000000002002, .force 41 57 (.fork 33 45 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002204122_2000040002b011 : Winning 25 0x6002204122 0x2000040002b011 :=
  nodePacked 51 2 false
    [(0x306200024040e04, .force 36 39 (.force 42 59 (.force 32 47 (.force 44 40 (.fork 41 35 61))))),
    (0xdcd1dd9bd9d900c8, .force 26 50 (.force 41 61 (.force 11 56 (.fork 9 10 57)))),
    (0x2000020000000000, .force 26 50 (.force 24 27 (.force 40 56 (.force 31 16 (.force 36 39 (.force 32 44 (.fork 42 47 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002204122_2800000002b011 : Winning 25 0x6002204122 0x2800000002b011 :=
  nodePacked 34 2 false
    [(0xf7d7bb1bf5dd0ecc, .fork 42 46 59),
    (0x800440008000000, .force 39 36 (.force 41 61 (.force 35 44 (.fork 33 32 45))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_6005402850_4100100004d088,
     True.intro⟩

public theorem win_6002238008_8020024080821 : Winning 25 0x6002238008 0x8020024080821 :=
  nodePacked 56 1 false
    [(0x6660fd0fd8440746, .force 13 49 (.force 4 55 (.force 36 39 (.force 12 14 (.force 48 24 (.fork 52 20 60)))))),
    (0x8880000000900010, .force 36 39 (.force 13 49 (.force 12 14 (.force 48 24 (.force 6 9 (.force 22 54 (.fork 52 7 60))))))),
    (0x10000000000080, .force 13 49 (.force 12 14 (.force 6 9 (.force 22 54 (.force 20 23 (.force 24 28 (.fork 36 39 48))))))),
    (0x1007000000007000, .force 4 55 (.force 36 39 (.force 20 52 (.force 23 22 (.force 63 43 (.force 47 31 (.force 32 42 (.force 40 44 (.fork 24 8 28))))))))),
    (0x9001000000, .force 13 49 (.force 12 14 (.force 6 9 (.force 22 54 (.force 23 20 (.force 52 7 (.force 63 43 (.force 47 31 (.force 42 32 (.force 62 2 (.fork 60 48 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002278000_a000024480021 : Winning 25 0x6002278000 0xa000024480021 :=
  nodePacked 41 1 false
    [(0xdff04000d9905fde, .force 35 44 (.force 39 36 (.force 47 43 (.force 33 45 (.fork 32 34 42))))),
    (0x20009d0500002000, .force 55 4 (.force 39 36 (.force 7 23 (.force 3 11 (.fork 33 45 48))))),
    (0x200000000, .force 9 57 (.force 35 44 (.force 39 36 (.force 43 47 (.force 55 4 (.force 7 23 (.force 11 3 (.force 8 10 (.fork 42 40 59))))))))),
    (0x1000000000, .force 35 44 (.force 33 45 (.force 32 34 (.force 47 42 (.force 43 39 (.force 63 31 (.fork 3 23 48))))))),
    (0x8000000000, .force 9 57 (.force 35 44 (.force 33 45 (.force 34 32 (.force 3 48 (.force 50 2 (.force 11 7 (.force 8 10 (.fork 42 46 59))))))))),
    (0x200000000000, .force 9 57 (.force 35 44 (.force 39 36 (.force 47 43 (.force 32 42 (.force 33 34 (.force 55 4 (.force 7 23 (.fork 3 11 48)))))))))]
    [35, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_22e06201000_3244100010208,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_22e06201000_b244100000208,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_22e06201000_7244100000208,
     True.intro⟩

public theorem win_6002304180_1000000040b031 : Winning 25 0x6002304180 0x1000000040b031 :=
  nodePacked 10 1 false
    [(0x4000004000002, .force 9 11 (.force 2 6 (.force 36 39 (.force 41 57 (.force 42 59 (.force 32 47 (.fork 40 43 44))))))),
    (0xf3ebfb9ff98f084c, .force 26 50 (.fork 42 58 59)),
    (0xc00040000000000, .force 26 50 (.force 16 31 (.fork 24 27 28)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002304580_1000000040b231,
     True.intro⟩

public theorem win_6002304180_1000800000b031 : Winning 25 0x6002304180 0x1000800000b031 :=
  nodePacked 10 1 false
    [(0xc04040004000002, .force 9 11 (.force 22 23 (.fork 6 2 54))),
    (0xf3e3fb1ff1cf084c, .force 26 50 (.fork 42 58 59))]
    [9, 27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002304580_1000800000b231,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002304580_1000800800b031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002304580_1800800000b031,
     True.intro⟩

public theorem win_6002304180_1000800800b011 : Winning 25 0x6002304180 0x1000800800b011 :=
  nodePacked 51 1 false
    [(0xb7a7f31f7507020a, .force 22 23 (.force 42 59 (.force 2 62 (.fork 6 10 54)))),
    (0x4040080080c80844, .force 50 26 (.force 48 49 (.force 59 42 (.force 63 55 (.fork 53 5 58))))),
    (0x800040000000400, .force 5 53 (.force 26 50 (.force 16 31 (.force 28 24 (.fork 22 19 23)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006004c02810_8000100100d0c8,
     True.intro⟩

public theorem win_6002304180_1800800000b011 : Winning 25 0x6002304180 0x1800800000b011 :=
  nodePacked 27 1 false
    [(0xffe3ff1bf0cd0a4e, .fork 26 24 50),
    (0x400, .force 5 53 (.fork 26 24 50)),
    (0x4000405000000, .force 17 29 (.force 22 23 (.force 42 59 (.force 2 62 (.fork 6 10 54)))))]
    [5, 17] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005c02810_8100100000d0c8,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005c02810_8100100004d088,
     True.intro⟩

public theorem win_6002414041_40040104209400 : Winning 25 0x6002414041 0x40040104209400 :=
  nodePacked 58 1 false
    [(0xfba7fb0ee0862b2e, .force 28 19 (.force 20 24 (.force 36 39 (.fork 52 4 7)))),
    (0x10009001100090, .force 49 13 (.force 19 28 (.force 17 18 (.force 33 1 (.force 41 45 (.force 51 34 (.fork 35 3 44))))))),
    (0x10080000, .force 52 7 (.force 36 39 (.force 20 4 (.force 60 40 (.force 56 48 (.force 57 59 (.fork 41 3 9))))))),
    (0x8000008000000, .force 28 19 (.force 52 7 (.force 20 24 (.fork 36 4 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002621004_8040024000419 : Winning 25 0x6002621004 0x8040024000419 :=
  nodePacked 58 1 false
    [(0x7bd6fb07d0956bc2, .force 36 39 (.force 48 24 (.fork 53 5 63))),
    (0x8000, .force 5 53 (.force 54 6 (.force 50 62 (.force 18 34 (.fork 19 16 28))))),
    (0x8021009809000000, .force 19 28 (.force 54 6 (.force 50 62 (.fork 18 16 34))))]
    [5, 19] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_16804648000_90e0040800088,
     transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_16804648000_d0e0040000088,
     True.intro⟩

public theorem win_6002621004_8040024080019 : Winning 25 0x6002621004 0x8040024080019 :=
  nodePacked 35 1 false
    [(0x2000320200000002, .force 6 54 (.force 13 49 (.fork 14 10 15))),
    (0xdbf5c995d995cbe0, .force 41 44 (.force 1 61 (.fork 33 45 49))),
    (0x2000000002000, .force 20 23 (.force 36 39 (.force 44 41 (.force 28 60 (.fork 24 16 48)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104648002_1020042010289,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104648002_201020042010089,
     True.intro⟩

public theorem win_6002621004_408040024000019 : Winning 25 0x6002621004 0x408040024000019 :=
  nodePacked 10 1 false
    [(0xfbb7fb9f0995aba2, .force 19 28 (.fork 6 14 54)),
    (0x400000d0004040, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002621404_408040024080019,
     True.intro⟩

public theorem win_6002681002_1048120810000008 : Winning 25 0x6002681002 0x1048120810000008 :=
  nodePacked 57 0 false
    [(0xedb5ed95cd95cff5, .force 49 13 (.fork 17 29 33)),
    (0x2000220022000, .force 55 4 (.force 39 36 (.fork 7 23 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002a08120_28000000421091 : Winning 25 0x6002a08120 0x28000000421091 :=
  nodePacked 34 1 false
    [(0xf7d7bb9bfd1d6e4e, .fork 42 46 59),
    (0x800440000000000, .force 26 48 (.force 27 24 (.force 36 39 (.fork 31 16 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6010020289_20000002780060 : Winning 25 0x6010020289 0x20000002780060 :=
  nodePacked 23 1 false
    [(0xff5fff0fed05fd16, .fork 39 36 55),
    (0x80009000000000, .force 1 2 (.force 15 11 (.force 33 49 (.fork 48 18 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6010020289_20000002e80060 : Winning 25 0x6010020289 0x20000002e80060 :=
  nodePacked 20 1 false
    [(0xffd7ff0b65057516, .force 15 11 (.force 39 36 (.fork 51 27 34))),
    (0x8009400008800, .force 1 2 (.force 16 24 (.force 48 32 (.fork 33 18 49))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010120289_2000000ae80060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010120289_20000082e80060,
     True.intro⟩

public theorem win_6010028209_4026800e0 : Winning 25 0x6010028209 0x4026800e0 :=
  nodePacked 4 1 false
    [(0x4007040204044406, .force 36 39 (.force 20 52 (.force 60 40 (.fork 12 8 44)))),
    (0xbff8fb99e9013900, .force 1 2 (.force 33 49 (.fork 48 18 26)))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010028219_4027800e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010028219_402e800e0,
     True.intro⟩

public theorem win_6010028209_402780060 : Winning 25 0x6010028209 0x402780060 :=
  nodePacked 23 1 false
    [(0xff7fff0bed057516, .force 7 11 (.fork 39 36 55)),
    (0x80009000000800, .force 1 2 (.force 33 49 (.fork 48 18 26)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010828209_4027800e0,
     True.intro⟩

public theorem win_6010028209_402e80060 : Winning 25 0x6010028209 0x402e80060 :=
  nodePacked 20 1 false
    [(0xfffeff9a60047516, .force 7 11 (.force 16 24 (.fork 48 26 32))),
    (0x1000105010800, .force 1 2 (.force 33 49 (.force 45 41 (.fork 60 30 40))))]
    [7, 27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010128209_402e800e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010128209_40ae80060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010128209_482e80060,
     True.intro⟩

public theorem win_6010e80200_8008042101048 : Winning 25 0x6010e80200 0x8008042101048 :=
  nodePacked 26 0 false
    [(0xfff7ff1f21066db7, .fork 31 16 27),
    (0x18000, .force 27 31 (.force 5 53 (.force 1 13 (.force 14 50 (.force 41 61 (.force 11 56 (.force 43 59 (.force 42 40 (.fork 10 8 58))))))))),
    (0x88000000, .force 15 48 (.force 4 55 (.force 5 53 (.force 1 13 (.force 10 0 (.force 11 8 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024009201_201460002002100 : Winning 25 0x6024009201 0x201460002002100 :=
  nodePacked 59 1 false
    [(0xe5fab09dd9bb0892, .force 10 5 (.force 6 3 (.fork 14 2 50))),
    (0x200444424, .force 39 36 (.force 27 51 (.force 3 6 (.fork 11 7 43)))),
    (0x1004000000000048, .force 39 36 (.force 51 27 (.force 55 63 (.force 21 4 (.fork 5 10 53)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1044082101021_8000004e50410,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1044082101021_8000044e10410,
     True.intro⟩

public theorem win_6024009201_201470002002000 : Winning 25 0x6024009201 0x201470002002000 :=
  nodePacked 43 1 false
    [(0xfdfeb09fd9ff40ce, .force 8 4 (.fork 10 5 11)),
    (0xc30, .force 3 6 (.force 39 36 (.force 47 35 (.fork 63 23 31))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14042201409_408040004540104,
     True.intro⟩

public theorem win_6024009201_2014e0002002000 : Winning 25 0x6024009201 0x2014e0002002000 :=
  nodePacked 40 1 false
    [(0xfdfeb09fd9ff40ce, .force 8 4 (.fork 10 5 11)),
    (0xc30, .force 60 20 (.force 28 44 (.fork 30 31 45)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14002241409_408040044500104,
     True.intro⟩

end TicTacToe.Qubic
