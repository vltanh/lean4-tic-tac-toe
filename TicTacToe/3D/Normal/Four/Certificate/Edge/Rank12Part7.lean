module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3860046a00081_800000028847880a : Winning 21 0x3860046a00081 0x800000028847880a :=
  nodePacked 19 2 false
    [(0x7f74707531107774, .force 43 40 (.fork 39 35 55)),
    (0x80090800000000, .force 59 8 (.fork 37 13 32)),
    (0x8000000000, .force 51 50 (.fork 37 13 32)),
    (0x8000000000000, .force 39 55 (.force 59 8 (.fork 43 35 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3860046a00081_808000028047880a : Winning 21 0x3860046a00081 0x808000028047880a :=
  nodePacked 19 2 false
    [(0x777c79dc39105074, .force 59 8 (.fork 37 13 32)),
    (0x800002100002700, .force 51 50 (.force 12 38 (.fork 24 27 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_398420420000d_104073500040102 : Winning 21 0x398420420000d 0x104073500040102 :=
  nodePacked 24 4 false
    [(0x76f86088785a7ef0, .force 63 23 (.fork 31 15 16)),
    (0x8800000080818000, .force 25 27 (.force 35 39 (.fork 51 12 19)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_398420520000d_104073502040102,
     True.intro⟩

public theorem win_398420420000d_104073501040002 : Winning 21 0x398420420000d 0x104073501040002 :=
  nodePacked 8 4 false
    [(0x80000000001010, .force 63 23 (.fork 31 15 16)),
    (0xfe786088fadbeee0, .fork 4 12 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_7044034810009_80021027e4020 : Winning 21 0x7044034810009 0x80021027e4020 :=
  nodePacked 53 1 false
    [(0x7bc0fb9ec900bb56, .fork 58 10 63),
    (0x400000000000400, .force 46 34 (.fork 63 12 43)),
    (0x8000000000000000, .force 58 10 (.force 54 62 (.force 55 52 (.force 7 39 (.force 61 57 (.force 30 31 (.force 34 46 (.force 45 13 (.fork 15 11 60)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_9022058210407_2c000401074e0008,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_9022058210407_24000401074e0108,
     True.intro⟩

public theorem win_7044034810009_80021027e4080 : Winning 21 0x7044034810009 0x80021027e4080 :=
  nodePacked 52 1 false
    [(0x7fc0b39ac900af56, .force 63 43 (.fork 46 12 34)),
    (0x8000480400001000, .force 30 31 (.force 60 56 (.force 10 58 (.fork 15 5 45))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_9022020a24861_802088040200b28a,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_9022020a24861_802008048200b28a,
     True.intro⟩

public theorem win_7044034810009_180021027e4000 : Winning 21 0x7044034810009 0x180021027e4000 :=
  nodePacked 7 1 false
    [(0xfbc0fb8ec9003346, .force 10 58 (.fork 15 5 11)),
    (0x400000000008c00, .force 63 43 (.fork 46 12 34))]
    [4, 5, 36, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810089_180021027e4010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810089_180021027e4020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810089_180031027e4000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810089_380021027e4000,
     True.intro⟩

public theorem win_7044034810009_280021027e4000 : Winning 21 0x7044034810009 0x280021027e4000 :=
  nodePacked 5 1 false
    [(0xfbc0fb9ec9003b56, .fork 10 15 58),
    (0x400000000008400, .force 63 43 (.fork 46 12 34))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810029_280021027e4080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7044034810029_380021027e4000,
     True.intro⟩

public theorem win_9006090201688_804200000740a061 : Winning 21 0x9006090201688 0x804200000740a061 :=
  nodePacked 27 1 false
    [(0x5fb4df9700174916, .force 30 29 (.fork 19 23 35)),
    (0x2000200860880000, .force 18 33 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 60 44 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9014030c28201_90007e0400001048 : Winning 21 0x9014030c28201 0x90007e0400001048 :=
  nodePacked 47 1 false
    [(0xff60099cd156db6, .fork 25 19 21),
    (0x202280000, .force 37 26 (.fork 39 27 36))]
    [37, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_9052818604880_1114124007001101,
     transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_9052818604880_1114124007001300,
     transportedSparse sym177 (by decide +kernel) (by decide +kernel) win_9052818604880_1314124007001100,
     True.intro⟩

public theorem win_9014030c28201_9000de0400001048 : Winning 21 0x9014030c28201 0x9000de0400001048 :=
  nodePacked 45 1 false
    [(0x4ff60012cd154db6, .force 61 13 (.fork 25 19 21)),
    (0x802282000, .force 39 27 (.fork 37 26 36)),
    (0x100000000, .force 37 26 (.fork 39 27 36)),
    (0x2000000000, .force 32 16 (.fork 25 19 21))]
    [39, 61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_9024181602910_88828c280e008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_9024181602910_88828c200e008400,
     True.intro⟩

public theorem win_9014030c28201_b0005e0400001048 : Winning 21 0x9014030c28201 0xb0005e0400001048 :=
  nodePacked 62 1 false
    [(0xff600bbcd0d6db6, .fork 21 20 25),
    (0x2100000, .force 31 30 (.fork 27 19 39))]
    [21, 45, 47] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_1416405820a008_b0028074c1080,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_1416405820a008_b0028074d0080,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_1416405820a008_b0028074e0080,
     True.intro⟩

public theorem win_9014030c28201_d0005e0400001048 : Winning 21 0x9014030c28201 0xd0005e0400001048 :=
  nodePacked 61 1 false
    [(0xff680bb8d0d0db6, .force 45 13 (.fork 21 20 25)),
    (0x2306000, .force 30 31 (.fork 26 18 37))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_9024181602510_8d8284200e008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_9024181602510_8c8284200e008800,
     True.intro⟩

public theorem win_9024180602510_8c82842007008000 : Winning 21 0x9024180602510 0x8c82842007008000 :=
  nodePacked 27 0 false
    [(0x7074799e70075aef, .fork 23 19 20),
    (0x980000, .fork 0 12 16)]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9024188602510_8d82842007008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9024188602510_8e82842007008000,
     True.intro⟩

public theorem win_9024180602510_8c8284200e008000 : Winning 21 0x9024180602510 0x8c8284200e008000 :=
  nodePacked 24 0 false
    [(0x200000000011201, .force 56 40 (.fork 60 3 52)),
    (0x7074799e709e40ee, .force 11 9 (.fork 0 12 16))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9024181602510_8c8284200e008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9024181602510_8d8284200e008000,
     True.intro⟩

public theorem win_9024180602510_8d82842006008000 : Winning 21 0x9024180602510 0x8d82842006008000 :=
  nodePacked 57 0 false
    [(0x11001, .fork 60 3 54),
    (0x7074799e709e4aee, .fork 0 12 16)]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_14164011a0a008_b0028ce480080,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_14164011a0a008_b00288e4c0080,
     True.intro⟩

public theorem win_9024180602510_8e82842006008000 : Winning 21 0x9024180602510 0x8e82842006008000 :=
  nodePacked 56 0 false
    [(0x4044789e789f5ae7, .force 24 40 (.fork 60 3 52)),
    (0x1030010000000008, .force 61 1 (.fork 0 12 16))]
    [24, 61] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1416409120a008_b00284ec80080,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1416409120a008_8b00280ec80080,
     True.intro⟩

public theorem win_9024188602110_8882842007008400 : Winning 21 0x9024188602110 0x8882842007008400 :=
  nodePacked 58 0 false
    [(0x7374799e709e4aee, .fork 0 12 16),
    (0x11000, .fork 23 19 20)]
    [0] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1416401824a008_b002847481080,
     True.intro⟩

public theorem win_9024188602110_8c82842007008000 : Winning 21 0x9024188602110 0x8c82842007008000 :=
  nodePacked 10 0 false
    [(0x7074799e70075aef, .fork 23 19 20),
    (0x980000, .fork 0 12 16)]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9024188602510_8d82842007008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9024188602510_8e82842007008000,
     True.intro⟩

public theorem win_9026810104a20_10101010004091d8 : Winning 21 0x9026810104a20 0x10101010004091d8 :=
  nodePacked 0 1 false
    [(0xeee2cc84ebaf2406, .force 45 33 (.fork 26 50 56)),
    (0x104010204000000, .force 32 16 (.force 1 13 (.fork 21 53 61)))]
    [32, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026810104a21_10101011004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026810104a21_10103010004091d8,
     True.intro⟩

public theorem win_9026810104a20_10101011004090d8 : Winning 21 0x9026810104a20 0x10101011004090d8 :=
  nodePacked 40 0 false
    [(0x6000204000001, .force 8 10 (.fork 24 16 56)),
    (0xefe0cc84ebaf2406, .force 45 33 (.fork 50 26 49))]
    [8, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036810104a20_10101011004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9036810104a20_10103011004090d8,
     True.intro⟩

public theorem win_9026810104a20_10101110004090d8 : Winning 21 0x9026810104a20 0x10101110004090d8 :=
  nodePacked 32 0 false
    [(0x201010001, .force 8 10 (.fork 50 26 49)),
    (0xefe6cc84eeae2406, .force 45 33 (.fork 16 0 24)),
    (0x100, .force 0 16 (.fork 33 34 45))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026910104a20_10103110004090d8,
     True.intro⟩

public theorem win_9026810104a20_10103010004090d8 : Winning 21 0x9026810104a20 0x10103010004090d8 :=
  nodePacked 30 0 false
    [(0xeee20c86abaf2007, .force 8 10 (.fork 26 50 56)),
    (0x104800004000400, .force 46 62 (.force 1 13 (.fork 21 53 61)))]
    [8, 32, 40, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a20_10103010004091d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a20_10103011004090d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a20_10103110004090d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9026850104a20_10107010004090d8,
     True.intro⟩

public theorem win_9070012e08020_1200082061181101 : Winning 21 0x9070012e08020 0x1200082061181101 :=
  nodePacked 4 1 false
    [(0x6d76b01f84076e4e, .force 55 38 (.fork 39 7 27)),
    (0x8000c008000080, .force 50 49 (.force 62 2 (.force 58 54 (.force 26 10 (.force 11 56 (.force 31 16 (.fork 63 47 53)))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9070012e08030_1200482061181101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9070012e08030_9200082061181101,
     True.intro⟩

public theorem win_9070012e08020_1200482061181001 : Winning 21 0x9070012e08020 0x1200482061181001 :=
  nodePacked 63 1 false
    [(0x2576b0df8c072ece, .fork 59 8 55),
    (0x10, .force 8 59 (.force 62 2 (.force 58 53 (.fork 50 49 54)))),
    (0x880000000004000, .force 62 2 (.force 58 53 (.fork 50 49 54)))]
    [8, 62] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_9074040e08018_1080181404101261,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_9074040e08018_1080081404101263,
     True.intro⟩

public theorem win_9070012e08020_9200082061181001 : Winning 21 0x9070012e08020 0x9200082061181001 :=
  nodePacked 46 1 false
    [(0xd36b09b8c076e0e, .force 38 34 (.force 4 55 (.fork 6 7 54))),
    (0xc00000000000d0, .force 8 59 (.force 50 49 (.force 34 38 (.fork 2 18 62)))),
    (0x4400000000, .force 39 27 (.force 7 55 (.force 8 59 (.force 11 3 (.force 56 26 (.force 9 10 (.fork 1 13 61))))))),
    (0x2000000000000000, .force 62 2 (.force 39 27 (.force 55 7 (.fork 38 4 34)))),
    (0x4000000000000000, .force 61 1 (.force 38 34 (.force 4 55 (.fork 6 7 54))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_9074040e08210_1080181404101069,
     True.intro⟩

public theorem win_9074040e00018_1080081404101445 : Winning 21 0x9074040e00018 0x1080081404101445 :=
  nodePacked 14 1 false
    [(0xef76e0a1ab032b82, .force 18 33 (.fork 35 19 44)),
    (0x200040000, .force 50 49 (.fork 35 19 44)),
    (0x10080000, .force 44 35 (.force 33 18 (.force 50 49 (.force 45 37 (.fork 46 47 62))))),
    (0x800000000, .force 33 18 (.force 50 49 (.force 37 45 (.force 62 46 (.force 58 54 (.fork 53 5 63))))))]
    [5, 15, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074040e04018_1080081404101465,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074040e04018_1080081404109445,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074040e04018_1080181404101445,
     True.intro⟩

public theorem win_9074040e00018_1080081404105045 : Winning 21 0x9074040e00018 0x1080081404105045 :=
  nodePacked 10 1 false
    [(0xef76e0a1ab030ba2, .force 18 33 (.fork 35 19 44)),
    (0x200040000, .force 50 49 (.fork 35 19 44)),
    (0x800080000, .force 1 61 (.force 33 18 (.force 50 49 (.force 37 45 (.force 7 52 (.force 15 11 (.force 47 32 (.force 53 5 (.fork 63 31 58))))))))),
    (0x10000000, .force 44 35 (.force 33 18 (.force 50 49 (.force 37 45 (.force 7 52 (.force 15 11 (.force 27 39 (.force 47 32 (.fork 31 19 63)))))))))]
    [13, 15, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074040e00418_1080081404107045,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074040e00418_108008140410d045,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074040e00418_1080181404105045,
     True.intro⟩

public theorem win_9074040e00018_1080181404101043 : Winning 21 0x9074040e00018 0x1080181404101043 :=
  nodePacked 28 2 false
    [(0xef76e0a3a907efa4, .fork 19 25 35),
    (0x802080000, .force 2 62 (.force 31 29 (.force 33 18 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 47 32 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074040e00018_1080181404101045 : Winning 21 0x9074040e00018 0x1080181404101045 :=
  nodePacked 28 1 false
    [(0xef70e0a3a907aba2, .force 50 49 (.fork 19 25 35)),
    (0x802080000, .force 61 1 (.force 29 31 (.force 45 13 (.fork 33 18 37)))),
    (0x6000000000000, .force 18 33 (.fork 19 25 35))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074050e00018_1080181404101445,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9074050e00018_1080181404105045,
     True.intro⟩

public theorem win_9074040e00018_1080181404101241 : Winning 21 0x9074040e00018 0x1080181404101241 :=
  nodePacked 28 1 false
    [(0xef76e0a3a907eda6, .fork 19 25 35),
    (0x802080000, .force 1 61 (.force 33 18 (.fork 49 17 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074040e00018_1080183404101041 : Winning 21 0x9074040e00018 0x1080183404101041 :=
  nodePacked 28 1 false
    [(0xef76e083a907efa6, .fork 19 25 35),
    (0x802080000, .force 1 61 (.force 33 18 (.fork 49 17 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074040e00018_1082181404101041 : Winning 21 0x9074040e00018 0x1082181404101041 :=
  nodePacked 28 1 false
    [(0xef74e0a3a907efa6, .fork 19 25 35),
    (0x802080000, .force 29 31 (.force 33 18 (.force 61 1 (.fork 45 13 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074040e00018_1084181404101041 : Winning 21 0x9074040e00018 0x1084181404101041 :=
  nodePacked 28 1 false
    [(0xef72e0a0a903efa6, .force 18 33 (.fork 19 25 35)),
    (0x300040000, .force 2 62 (.fork 19 25 35)),
    (0x802080000, .force 29 31 (.force 61 1 (.force 45 13 (.fork 33 18 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074040e00210_1080181404101049 : Winning 21 0x9074040e00210 0x1080181404101049 :=
  nodePacked 28 1 false
    [(0x200000000000002, .force 2 62 (.force 29 31 (.fork 25 17 19))),
    (0x2000004, .force 1 61 (.force 5 13 (.force 29 31 (.force 37 53 (.force 33 45 (.fork 49 17 50)))))),
    (0xed76e0aba907eda0, .fork 25 19 57),
    (0x80000, .force 2 62 (.force 29 31 (.fork 25 17 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_91620a4004440_8400e14040409004 : Winning 21 0x91620a4004440 0x8400e14040409004 :=
  nodePacked 60 0 false
    [(0x6ae6089f1bbf23bb, .fork 56 11 52),
    (0x110000000000800, .force 57 54 (.force 25 9 (.fork 49 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1416401820a008_b002807481080 : Winning 21 0x1416401820a008 0xb002807481080 :=
  nodePacked 36 0 false
    [(0xffe0e086a0934f77, .fork 40 32 43),
    (0x90100000000, .fork 4 20 55)]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1416501820a008_b0028074c1080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1416501820a008_b002847481080,
     True.intro⟩

public theorem win_1416401820a008_b0028074c0080 : Winning 21 0x1416401820a008 0xb0028074c0080 :=
  nodePacked 30 0 false
    [(0xefe0e997a0900f77, .fork 12 14 60),
    (0x1000000000004000, .force 29 31 (.fork 61 1 45))]
    [12, 16, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1416405820a008_b0028074c1080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1416405820a008_b0028074d0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1416405820a008_b0028074e0080,
     True.intro⟩

public theorem win_1416401820a008_b002847480080 : Winning 21 0x1416401820a008 0xb002847480080 :=
  nodePacked 18 0 false
    [(0xefe0e997a0930f77, .fork 12 14 60),
    (0x1000000000004000, .fork 34 2 46)]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1416401824a008_b002847481080,
     True.intro⟩

end TicTacToe.Qubic
