module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_288a401028_808888800000a200 : Winning 24 0x288a401028 0x808888800000a200 :=
  nodePacked 59 0 false
    [(0x7777775770064dd7, .force 23 19 (.force 26 24 (.fork 21 16 20))),
    (0x10000, .force 23 19 (.force 26 24 (.fork 21 20 53))),
    (0x5a80000, .force 7 52 (.force 4 6 (.fork 8 0 42))),
    (0x100000, .force 23 19 (.force 26 24 (.fork 21 16 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_288a401028_880888800000a040 : Winning 24 0x288a401028 0x880888800000a040 :=
  nodePacked 55 0 false
    [(0x7777775765374f97, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_288a401028_880888800000a200 : Winning 24 0x288a401028 0x880888800000a200 :=
  nodePacked 55 0 false
    [(0x7777775765374dd7, .fork 19 23 28),
    (0x10880000, .force 52 7 (.fork 53 21 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_2980640801_80004080b8088 : Winning 24 0x2980640801 0x80004080b8088 :=
  nodePacked 39 1 false
    [(0xfff7735277907776, .fork 47 42 43),
    (0x8c0000000000, .force 38 36 (.force 41 44 (.fork 26 30 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2980640801_80084000b8088 : Winning 24 0x2980640801 0x80084000b8088 :=
  nodePacked 27 1 false
    [(0x7f777b5277107776, .fork 42 47 63),
    (0x8080840000000000, .force 23 20 (.force 5 53 (.force 26 30 (.force 41 56 (.force 1 61 (.force 9 13 (.fork 25 24 57)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988640801_80084008b8088,
     True.intro⟩

public theorem win_2988620800_80080008d8088 : Winning 24 0x2988620800 0x80080008d8088 :=
  nodePacked 55 0 false
    [(0x7f71f75055105771, .force 33 34 (.force 25 29 (.fork 49 1 13))),
    (0x8006000422002006, .force 43 59 (.force 53 5 (.force 54 52 (.fork 38 4 6))))]
    [33, 43] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1080058120109_1000100074d0800,
     transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_1080058120109_1000100874d0000,
     True.intro⟩

public theorem win_2988620800_80082000d8088 : Winning 24 0x2988620800 0x80082000d8088 :=
  nodePacked 48 0 false
    [(0xf776735455107677, .force 25 29 (.force 42 47 (.fork 59 8 43))),
    (0x880080022000100, .force 23 20 (.force 42 47 (.force 53 5 (.fork 63 0 58)))),
    (0x840000000000, .force 25 29 (.force 13 49 (.force 26 24 (.force 5 53 (.force 9 1 (.fork 41 56 57))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002988620800_80082008d8088,
     True.intro⟩

public theorem win_2988640800_80080008b8088 : Winning 24 0x2988640800 0x80080008b8088 :=
  nodePacked 55 0 false
    [(0x3f71735077107771, .force 34 33 (.force 42 47 (.fork 2 50 62))),
    (0xc006840200000006, .force 43 59 (.force 38 4 (.force 41 44 (.fork 26 30 56))))]
    [34, 43] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2000306284024_100000007224b,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2000306284024_100040007220b,
     True.intro⟩

public theorem win_2988640800_80084000b8088 : Winning 24 0x2988640800 0x80084000b8088 :=
  nodePacked 0 1 false
    [(0x7f777b5277107776, .fork 42 47 63),
    (0x8080840000000000, .force 23 20 (.force 5 53 (.force 26 30 (.force 41 56 (.force 1 61 (.force 9 13 (.fork 25 24 57)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2988640801_80084008b8088,
     True.intro⟩

public theorem win_2a0a610001_b0000440e0008 : Winning 24 0x2a0a610001 0xb0000440e0008 :=
  nodePacked 50 1 false
    [(0x7ff07bd0b190fff6, .force 32 34 (.fork 42 47 63)),
    (0x8000840500000000, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a4a210001_90200044e0008 : Winning 24 0x2a4a210001 0x90200044e0008 :=
  nodePacked 60 1 false
    [(0x6ef079d0b190f7f2, .force 32 34 (.fork 42 47 63)),
    (0x8004840500000004, .force 49 13 (.force 15 45 (.fork 5 10 53)))]
    [11, 49, 56] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040c24c11000_880040022e0009,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040c24c11000_80040022e000d,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040c24c11000_80040022e0019,
     True.intro⟩

public theorem win_2a4a210001_b0000044e0008 : Winning 24 0x2a4a210001 0xb0000044e0008 :=
  nodePacked 50 1 false
    [(0x6ff079d0b190fff6, .force 32 34 (.fork 42 47 63)),
    (0x40500000000, .force 41 45 (.force 38 44 (.force 9 57 (.force 4 55 (.force 8 12 (.force 10 11 (.fork 5 15 53))))))),
    (0x800000000000, .force 41 45 (.force 44 38 (.force 32 34 (.force 40 36 (.fork 42 43 63))))),
    (0x9000000000000000, .force 41 45 (.force 44 38 (.force 32 34 (.force 40 36 (.fork 42 43 47)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_1040c24c10002_80040022e000d,
     True.intro⟩

public theorem win_2a82610001_b0000440e0008 : Winning 24 0x2a82610001 0xb0000440e0008 :=
  nodePacked 50 1 false
    [(0x7ff07bd03990fff6, .force 32 34 (.fork 42 47 63)),
    (0x8000840500000000, .force 53 5 (.force 52 7 (.force 55 54 (.force 41 45 (.fork 38 4 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2ac2210001_90200044e0008 : Winning 24 0x2ac2210001 0x90200044e0008 :=
  nodePacked 60 1 false
    [(0xeef0fcd50880f7f6, .force 28 29 (.fork 20 24 40)),
    (0x4010031100000, .force 49 13 (.force 5 53 (.fork 15 10 45)))]
    [11, 49, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1020c50221001_10480000064d0008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1020c50221001_10080000074d0008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1020c50221001_12080000064d0008,
     True.intro⟩

public theorem win_2ac2210001_b0000044e0008 : Winning 24 0x2ac2210001 0xb0000044e0008 :=
  nodePacked 50 1 false
    [(0x6ff079d03990fff6, .force 32 34 (.fork 42 47 63)),
    (0x8000840500000000, .force 28 29 (.force 20 24 (.force 60 40 (.fork 45 15 41)))),
    (0x1000000000000000, .force 41 45 (.force 32 34 (.fork 42 47 63)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000c58221001_10080000074d0008,
     True.intro⟩

public theorem win_2c02e48000_800a000104180088 : Winning 24 0x2c02e48000 0x800a000104180088 :=
  nodePacked 38 0 false
    [(0x3770bb92d9036f73, .force 42 46 (.fork 2 50 62)),
    (0x800000000000004, .force 55 4 (.force 46 42 (.force 44 41 (.force 47 45 (.fork 39 36 43))))),
    (0x4000440020001000, .force 6 54 (.force 5 53 (.force 10 0 (.fork 2 14 50)))),
    (0x1000000000000, .force 50 2 (.force 44 41 (.force 46 42 (.force 47 45 (.fork 39 36 43)))))]
    [50, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6304721000_1007000802810011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6304721000_1015000802810011,
     True.intro⟩

public theorem win_2c02e48000_800a000204180088 : Winning 24 0x2c02e48000 0x800a000204180088 :=
  nodePacked 38 0 false
    [(0x3f60bb81d9016f01, .force 55 4 (.force 42 46 (.fork 2 50 62))),
    (0x66, .force 17 29 (.force 39 36 (.force 47 43 (.fork 42 32 46)))),
    (0x4000441020001010, .force 6 54 (.force 5 53 (.force 10 0 (.fork 2 14 50)))),
    (0x11000000000000, .force 50 2 (.force 42 46 (.force 47 32 (.fork 39 36 43))))]
    [17, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6304721000_1005000402850011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6304721000_1007000402810011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6304721000_1015000402810011,
     True.intro⟩

public theorem win_2c02e48000_800e000004180088 : Winning 24 0x2c02e48000 0x800e000004180088 :=
  nodePacked 48 0 false
    [(0x2220000000010421, .force 32 33 (.force 42 47 (.force 38 46 (.force 36 39 (.fork 44 40 41))))),
    (0x5150fb90f9023b56, .force 5 53 (.force 0 10 (.fork 32 16 33))),
    (0x200000000, .force 5 53 (.force 0 10 (.force 32 16 (.force 42 47 (.force 38 46 (.force 36 39 (.fork 44 40 41))))))),
    (0x400040000000000, .force 5 53 (.force 32 33 (.fork 0 10 16)))]
    [14, 32, 38, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e48000_800e000004184088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e48000_800e000104180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e48000_800e004004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e48000_808e000004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e48000_880e000004180088,
     True.intro⟩

public theorem win_2c02e48000_80880000041a0088 : Winning 24 0x2c02e48000 0x80880000041a0088 :=
  nodePacked 59 0 false
    [(0x77777bd0f9017e77, .force 42 8 (.fork 32 33 47)),
    (0x840300000100, .force 5 53 (.force 2 50 (.force 10 0 (.force 14 6 (.fork 13 12 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c02e48000_808a000004180088 : Winning 24 0x2c02e48000 0x808a000004180088 :=
  nodePacked 59 0 false
    [(0x3770fbd3f9037e73, .force 42 8 (.fork 2 50 62)),
    (0x4000000000000004, .force 42 8 (.fork 32 33 47)),
    (0x1040000000100, .force 50 2 (.force 33 32 (.force 41 45 (.force 57 9 (.force 58 56 (.force 54 62 (.fork 38 6 44)))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15004608142_4000210001501d,
     True.intro⟩

public theorem win_2c02e48000_88080000041a0088 : Winning 24 0x2c02e48000 0x88080000041a0088 :=
  nodePacked 55 0 false
    [(0x7707ff83f9017f07, .force 53 5 (.force 54 52 (.fork 38 4 6))),
    (0x70005000000070, .force 32 33 (.force 42 47 (.fork 2 50 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c02e48000_880a000004180088 : Winning 24 0x2c02e48000 0x880a000004180088 :=
  nodePacked 55 0 false
    [(0x7770cd90f9037f67, .force 33 32 (.force 41 45 (.fork 38 4 44))),
    (0x324000000010, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x1000300000000, .force 50 2 (.force 53 5 (.force 54 52 (.fork 38 4 6))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15004608144_4000210001501b,
     True.intro⟩

public theorem win_2c04601900_888444002080008 : Winning 24 0x2c04601900 0x888444002080008 :=
  nodePacked 63 0 false
    [(0x76779990f997e6f7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 53 5 (.fork 48 15 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c04601900_8808444002080008 : Winning 24 0x2c04601900 0x8808444002080008 :=
  nodePacked 55 0 false
    [(0x7767bb13f907e677, .force 23 20 (.fork 7 39 52)),
    (0x10008000100080, .force 33 32 (.fork 41 45 56))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004982600c00_8400842004808088,
     True.intro⟩

public theorem win_2c06600840_8444020081208 : Winning 24 0x2c06600840 0x8444020081208 :=
  nodePacked 63 0 false
    [(0x7ef79990d997e5b7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 7 52 (.fork 5 4 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c06600a00_8444020081048 : Winning 24 0x2c06600a00 0x8444020081048 :=
  nodePacked 63 0 false
    [(0x7cf7b993d997e5b7, .fork 41 56 57),
    (0x300020000000000, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_3402608140_18014000121011 : Winning 24 0x3402608140 0x18014000121011 :=
  nodePacked 60 1 false
    [(0xefe6de8bb9896eae, .force 30 45 (.fork 26 18 48)),
    (0x1200044040000, .force 42 59 (.force 62 2 (.force 63 61 (.fork 47 31 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3402608140_1018004000121011 : Winning 24 0x3402608140 0x1018004000121011 :=
  nodePacked 40 1 false
    [(0x64276a8aec8c6eae, .force 56 24 (.force 42 59 (.fork 32 44 47))),
    (0x100000001010000, .force 48 26 (.force 42 59 (.fork 32 44 47))),
    (0x10000000, .force 44 32 (.force 42 59 (.force 2 62 (.force 18 50 (.fork 26 30 48))))),
    (0x100100000000, .force 28 19 (.force 42 59 (.force 2 62 (.force 10 14 (.fork 26 48 58))))),
    (0x8880840000000000, .force 26 48 (.force 56 24 (.force 41 11 (.force 33 45 (.fork 32 35 44)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12602608204_120a02000012000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12602608204_104a02000012000b,
     True.intro⟩

public theorem win_3800619001_1011124011100000 : Winning 24 0x3800619001 0x1011124011100000 :=
  nodePacked 56 1 false
    [(0xeeceed87ee8e6bde, .fork 5 10 53),
    (0x20000000000420, .force 31 26 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_3801609001_1011124010110000 : Winning 24 0x3801609001 0x1011124010110000 :=
  nodePacked 56 1 false
    [(0xeeceed87ee8e6bde, .fork 5 10 53),
    (0x20000000000420, .fork 8 4 40)]
    [] (by decide +kernel)
    True.intro

public theorem win_3812208048_1048124000403000 : Winning 24 0x3812208048 0x1048124000403000 :=
  nodePacked 57 0 false
    [(0xed07ed87ed9f4707, .force 5 53 (.fork 7 4 11)),
    (0xb00000000008b0, .force 29 17 (.force 31 30 (.fork 26 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000604588_80000000009273 : Winning 24 0x5000604588 0x80000000009273 :=
  nodePacked 13 2 false
    [(0xff6fff0fff9f0804, .fork 37 39 52),
    (0x1000a000000000, .force 26 50 (.force 30 18 (.force 42 58 (.fork 62 2 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000604588_8000000000b271 : Winning 24 0x5000604588 0x8000000000b271 :=
  nodePacked 1 2 false
    [(0xff6fff0fff9f0804, .fork 37 39 52),
    (0x1000a000000000, .fork 41 60 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_5000609422_80008040dd : Winning 24 0x5000609422 0x80008040dd :=
  nodePacked 55 8 false
    [(0x7f5ef70ffa1f2b00, .force 37 53 (.fork 48 24 26)),
    (0x21002005000000, .force 9 13 (.force 41 61 (.fork 25 51 57)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_2000416c20009_d0010011d0004,
     transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_2000416c20009_d0000011d1004,
     True.intro⟩

public theorem win_5000669002_c00840008008d : Winning 24 0x5000669002 0xc00840008008d :=
  nodePacked 35 4 false
    [(0xdf71ed21ff116f70, .force 49 33 (.fork 41 44 61)),
    (0x800000, .force 55 4 (.fork 41 44 61)),
    (0x2002120200000000, .force 48 24 (.fork 26 30 37)),
    (0x80000000000000, .force 23 20 (.fork 41 44 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_5001e88002_800801012008d : Winning 24 0x5001e88002 0x800801012008d :=
  nodePacked 34 4 false
    [(0xeff6fe0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x100208c011000, .force 41 61 (.force 42 46 (.force 40 43 (.fork 44 32 35))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88002_801801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88002_100800801012008d,
     True.intro⟩

public theorem win_5001e88002_800841010008d : Winning 24 0x5001e88002 0x800841010008d :=
  nodePacked 17 4 false
    [(0xeff3fe2b62007f70, .force 31 27 (.fork 16 18 26)),
    (0x8c010000, .force 29 25 (.force 61 41 (.force 13 45 (.fork 12 14 48)))),
    (0x4000000000000, .force 18 16 (.force 25 29 (.fork 26 27 30)))]
    [18, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8002_800841014008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8002_801841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8002_100800841010008d,
     True.intro⟩

public theorem win_5001e88002_801801010008d : Winning 24 0x5001e88002 0x801801010008d :=
  nodePacked 60 4 false
    [(0xeff2de0baa016f70, .force 30 45 (.force 26 18 (.fork 48 12 37))),
    (0x5202044041000, .force 31 27 (.force 63 47 (.fork 61 41 62)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10404c4421080_800040020085c808,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10404c4421080_800048020005c808,
     True.intro⟩

public theorem win_5001e88002_100800801010008d : Winning 24 0x5001e88002 0x100800801010008d :=
  nodePacked 40 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x201000100010000, .force 54 6 (.force 27 31 (.force 26 25 (.force 41 61 (.fork 56 8 11))))),
    (0x2000120800000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88002_100800801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88002_100800841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88002_104800801010008d,
     True.intro⟩

public theorem win_5001e88004_800801012008b : Winning 24 0x5001e88004 0x800801012008b :=
  nodePacked 34 4 false
    [(0xaff5ba29ee057f70, .fork 42 46 62),
    (0x4000440000000000, .force 18 50 (.force 26 30 (.fork 31 16 27)))]
    [33, 40, 49, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_800821012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_801801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_a00801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_100800801012008b,
     True.intro⟩

public theorem win_5001e88004_800841010008b : Winning 24 0x5001e88004 0x800841010008b :=
  nodePacked 17 4 false
    [(0xeff7fe2b62007f70, .force 31 27 (.fork 16 18 26)),
    (0x8c050000, .force 6 54 (.force 14 10 (.fork 12 13 48)))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8004_801841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8004_100800841010008b,
     True.intro⟩

public theorem win_5001e88004_801801010008b : Winning 24 0x5001e88004 0x801801010008b :=
  nodePacked 60 4 false
    [(0xeff7de2b20017f70, .force 27 31 (.force 30 45 (.fork 26 18 25))),
    (0x2000ce040000, .force 6 54 (.force 14 10 (.fork 12 13 48)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1014110280409_500060c84110000,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1014110280409_400060c84110800,
     True.intro⟩

public theorem win_5001e88004_100800801010008b : Winning 24 0x5001e88004 0x100800801010008b :=
  nodePacked 40 4 false
    [(0xedb6ee0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x208c001000, .force 44 32 (.force 41 35 (.fork 42 43 62))),
    (0x201000000010000, .force 54 6 (.force 42 62 (.force 41 43 (.fork 44 32 35)))),
    (0x100000000000, .force 12 48 (.force 14 13 (.fork 6 10 54)))]
    [17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88004_100800801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88004_100800841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88004_104800801010008b,
     True.intro⟩

public theorem win_5001ea8000_800841010008b : Winning 24 0x5001ea8000 0x800841010008b :=
  nodePacked 2 4 false
    [(0xeff7fe2b62007f70, .force 31 27 (.fork 16 18 26)),
    (0x8c050000, .force 6 54 (.force 14 10 (.fork 12 13 48)))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8004_801841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8004_100800841010008b,
     True.intro⟩

public theorem win_5001ea8000_800841010008d : Winning 24 0x5001ea8000 0x800841010008d :=
  nodePacked 1 4 false
    [(0xeff3fe2b62007f70, .force 31 27 (.fork 16 18 26)),
    (0x8c010000, .force 29 25 (.force 61 41 (.force 13 45 (.fork 12 14 48)))),
    (0x4000000000000, .force 18 16 (.force 25 29 (.fork 26 27 30)))]
    [18, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8002_800841014008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8002_801841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5001ea8002_100800841010008d,
     True.intro⟩

public theorem win_5001ea8000_8018410100089 : Winning 24 0x5001ea8000 0x8018410100089 :=
  nodePacked 60 1 false
    [(0xeff7de2baa007f70, .force 30 45 (.fork 18 16 26)),
    (0x200044050000, .force 31 27 (.force 63 47 (.force 29 25 (.fork 12 46 48))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_100c038700008_b010481000881000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_100c038700008_d010481000881000,
     True.intro⟩

public theorem win_5001ea8000_1008008410100089 : Winning 24 0x5001ea8000 0x1008008410100089 :=
  nodePacked 40 1 false
    [(0xedb6ee2062007f70, .force 44 32 (.force 31 27 (.fork 16 18 26))),
    (0x201000b00050000, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100004000000, .force 12 48 (.force 29 25 (.force 31 27 (.fork 63 46 47)))),
    (0x88000000, .force 18 16 (.force 26 30 (.force 29 25 (.fork 48 12 37))))]
    [1, 2, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8000_100800841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8000_100800841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8000_1048008410100089,
     True.intro⟩

public theorem win_5002e08012_8001880010008d : Winning 24 0x5002e08012 0x8001880010008d :=
  nodePacked 60 5 false
    [(0xed377627fd0f6d20, .force 51 12 (.fork 54 6 57)),
    (0x248000000001240, .force 19 28 (.force 61 41 (.force 31 27 (.fork 63 47 62))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1000402409c11_88044c0000001e0,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1000402409c11_80044c0008001e0,
     True.intro⟩

public theorem win_5002e08012_8008880010008d : Winning 24 0x5002e08012 0x8008880010008d :=
  nodePacked 47 5 false
    [(0x6f7f762764067f60, .force 19 28 (.fork 31 27 63)),
    (0x8000000099090000, .force 51 12 (.force 6 54 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26222012081_22000400e880a,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26222012081_10022000000e880a,
     True.intro⟩

public theorem win_5002e08012_8080880010008d : Winning 24 0x5002e08012 0x8080880010008d :=
  nodePacked 43 5 false
    [(0xef7f762740007f60, .force 19 28 (.force 17 29 (.force 31 27 (.fork 16 18 26)))),
    (0xbd070000, .force 41 61 (.force 9 57 (.force 13 5 (.fork 12 14 51)))),
    (0x80000, .force 51 12 (.force 17 29 (.force 49 33 (.force 48 50 (.fork 37 13 26)))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a004701084_1018110080001b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a004701084_801010110080001b,
     True.intro⟩

public theorem win_5002e08012_108000880010008d : Winning 24 0x5002e08012 0x108000880010008d :=
  nodePacked 40 5 false
    [(0xe26a020000007220, .force 19 28 (.force 44 32 (.force 31 27 (.force 16 26 (.fork 17 18 29))))),
    (0xd157427fd070d40, .force 41 61 (.force 9 57 (.force 13 5 (.fork 12 14 51)))),
    (0x80000, .force 51 12 (.force 17 29 (.force 49 33 (.force 48 50 (.fork 37 13 26)))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15002e08012_108008880010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15002e08012_108080880010008d,
     True.intro⟩

public theorem win_5004402588_200020d071 : Winning 24 0x5004402588 0x200020d071 :=
  nodePacked 53 1 false
    [(0x6edff98ffb9f0006, .force 11 9 (.fork 41 56 60)),
    (0x20000000a00, .force 42 58 (.force 25 59 (.force 34 46 (.force 19 28 (.force 35 51 (.force 33 32 (.fork 18 30 48))))))),
    (0x100000000000000, .force 42 58 (.force 59 25 (.force 11 9 (.force 43 27 (.fork 41 40 60))))),
    (0x9000000000000000, .force 42 58 (.force 59 25 (.force 11 9 (.force 43 27 (.fork 41 40 56)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym37 (by decide +kernel) (by decide +kernel) win_1040c24c10002_80040022e000d,
     True.intro⟩

public theorem win_5004402588_2000200000d071 : Winning 24 0x5004402588 0x2000200000d071 :=
  nodePacked 21 1 false
    [(0xeedffd8ffb9f0006, .force 11 9 (.fork 41 56 60)),
    (0x1100020000000a00, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604128_40220000110d1 : Winning 24 0x5004604128 0x40220000110d1 :=
  nodePacked 48 1 false
    [(0xfffadd8dbb9aae06, .fork 18 30 33),
    (0x40000, .force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 34 46 (.force 62 2 (.force 60 61 (.force 56 52 (.fork 59 25 57))))))))),
    (0x200040000000, .force 33 18 (.force 23 20 (.force 63 43 (.force 58 53 (.force 42 10 (.force 34 46 (.force 35 32 (.force 19 51 (.fork 25 28 59)))))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1005004604128_40222000110d1,
     True.intro⟩

public theorem win_5004604128_40220000810d1 : Winning 24 0x5004604128 0x40220000810d1 :=
  nodePacked 42 1 false
    [(0xbffb9989bb93ae02, .force 62 2 (.fork 46 30 34)),
    (0x4000000440040004, .force 23 20 (.force 43 63 (.force 59 25 (.force 11 27 (.fork 10 9 58))))),
    (0x400000000000, .force 18 30 (.force 58 10 (.force 23 20 (.force 63 43 (.fork 48 33 53)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26000628214_8080000e00202b,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_26000628214_8080000700202b,
     True.intro⟩

public theorem win_5004604128_40220100010d1 : Winning 24 0x5004604128 0x40220100010d1 :=
  nodePacked 33 1 false
    [(0xeffaed8dab9bae06, .fork 18 30 48),
    (0x40000000, .force 23 20 (.force 48 18 (.force 63 43 (.force 58 53 (.force 42 10 (.force 34 46 (.force 35 32 (.force 19 51 (.fork 31 16 27))))))))),
    (0x1000000000000, .force 23 20 (.force 30 18 (.force 62 46 (.force 63 43 (.force 60 61 (.force 15 45 (.fork 31 16 47)))))))]
    [18, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604128_40220100410d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604128_41220100010d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604128_10040220100010d1,
     True.intro⟩

public theorem win_5004604128_40220800010d1 : Winning 24 0x5004604128 0x40220800010d1 :=
  nodePacked 33 1 false
    [(0xfffafd8d3b9bae06, .fork 18 30 48),
    (0x40000000, .force 23 20 (.force 63 43 (.force 48 18 (.force 58 53 (.force 42 10 (.force 34 46 (.force 35 32 (.force 19 51 (.fork 25 28 59))))))))),
    (0x1000000000000, .force 20 23 (.force 30 18 (.force 46 62 (.force 34 42 (.force 32 35 (.force 40 44 (.force 24 56 (.force 28 16 (.fork 25 19 27)))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604128_40220800410d1,
     True.intro⟩

public theorem win_5004604128_40222000010d1 : Winning 24 0x5004604128 0x40222000010d1 :=
  nodePacked 45 1 false
    [(0xffb9589bb0b2e02, .force 30 18 (.force 23 20 (.force 60 15 (.force 62 46 (.fork 63 43 61))))),
    (0xf000480400008004, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x40040000, .force 31 16 (.force 23 20 (.force 19 27 (.force 51 35 (.force 63 43 (.force 59 55 (.fork 25 28 42))))))),
    (0x900000, .force 30 18 (.force 46 62 (.force 47 44 (.force 31 16 (.fork 15 60 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604128_42220000010d1 : Winning 24 0x5004604128 0x42220000010d1 :=
  nodePacked 33 1 false
    [(0xfffadd8dbb9bae06, .fork 18 30 48),
    (0x40000, .force 23 20 (.force 31 16 (.force 19 27 (.force 51 35 (.force 63 43 (.force 59 55 (.fork 25 28 42))))))),
    (0x40000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 48))))),
    (0x1000000000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604188_4022000009071 : Winning 24 0x5004604188 0x4022000009071 :=
  nodePacked 10 1 false
    [(0xbbfb9989bb9b2a02, .force 30 18 (.force 42 58 (.fork 62 2 46))),
    (0x4400040440040004, .force 11 9 (.force 23 20 (.force 43 63 (.force 27 59 (.fork 31 16 19))))),
    (0x400000000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 42 58 (.fork 25 19 59)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604588_4022200009071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604588_4222000009071,
     True.intro⟩

public theorem win_5004604188_4022200001071 : Winning 24 0x5004604188 0x4022200001071 :=
  nodePacked 45 1 false
    [(0xeffbdd8dbb9b2606, .force 15 11 (.fork 30 18 60)),
    (0x800, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x1000000040040000, .force 15 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348182_2000000044401079,
     True.intro⟩

public theorem win_5004604188_4022200081051 : Winning 24 0x5004604188 0x4022200081051 :=
  nodePacked 45 1 false
    [(0xeffbdd8dbb932626, .force 15 11 (.fork 30 18 60)),
    (0x48800, .force 23 20 (.force 39 55 (.force 43 63 (.force 47 35 (.force 46 44 (.force 62 30 (.fork 42 2 34))))))),
    (0x1000000040000000, .force 15 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004604188_4022210001051 : Winning 24 0x5004604188 0x4022210001051 :=
  nodePacked 45 1 false
    [(0xeffbcd8dab9b2626, .force 15 11 (.fork 30 18 60)),
    (0x8800, .force 23 20 (.force 39 55 (.force 43 63 (.force 47 35 (.force 30 18 (.fork 46 44 62)))))),
    (0x40040000, .force 15 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348182_2000000144411031,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348182_2001000144401031,
     True.intro⟩

public theorem win_5004604188_4022280001051 : Winning 24 0x5004604188 0x4022280001051 :=
  nodePacked 45 1 false
    [(0xeffbdd8d3b9b2626, .force 15 11 (.fork 30 18 60)),
    (0x8800, .force 30 18 (.force 46 62 (.force 47 44 (.force 23 20 (.force 39 55 (.fork 43 35 63)))))),
    (0x40040000, .force 15 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63)))))),
    (0x1000000000000000, .force 30 18 (.force 46 62 (.force 11 15 (.force 10 9 (.fork 42 34 58)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
