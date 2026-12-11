module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6006300044_8100080120b : Winning 25 0x6006300044 0x8100080120b :=
  nodePacked 63 4 false
    [(0xa00000000000a0, .force 13 49 (.fork 14 10 50)),
    (0x100, .force 4 55 (.fork 5 7 53)),
    (0x7f5ef78ff84fec00, .force 5 53 (.fork 4 7 55)),
    (0x1000000, .force 48 15 (.fork 14 10 50)),
    (0x1000000000000, .force 24 27 (.fork 16 28 31))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1026082c00020_84208800000080c8,
     True.intro⟩

public theorem win_6006300044_800000100080120b : Winning 25 0x6006300044 0x800000100080120b :=
  nodePacked 43 4 false
    [(0x20, .force 13 49 (.fork 14 10 50)),
    (0x4a1000000000080, .force 24 27 (.fork 16 28 31)),
    (0x100, .force 4 55 (.fork 5 7 53)),
    (0x7b5eb78fd84fec00, .force 5 53 (.fork 4 7 55)),
    (0x1000000, .force 48 15 (.fork 14 10 50)),
    (0x400000000000, .force 29 17 (.fork 14 10 50))]
    [4, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00022_100000800010848d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00022_100000804010840d,
     True.intro⟩

public theorem win_6006300104_100080105b : Winning 25 0x6006300104 0x100080105b :=
  nodePacked 9 5 false
    [(0x98090080, .force 5 53 (.force 11 10 (.fork 41 56 57))),
    (0x7ffff78f6046ec00, .force 24 27 (.fork 16 28 31)),
    (0x1000000, .force 48 15 (.force 41 57 (.fork 11 10 56)))]
    [5, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300304_100080107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300304_8100080105b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300304_800000100080105b,
     True.intro⟩

public theorem win_6006300104_100080121b : Winning 25 0x6006300104 0x100080121b :=
  nodePacked 6 5 false
    [(0x20, .force 13 49 (.fork 14 10 50)),
    (0x7fdaf78ff84fa880, .force 5 53 (.fork 14 10 50)),
    (0x25000000004400, .force 24 27 (.fork 16 28 31)),
    (0x1000000, .force 48 15 (.fork 14 10 50))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300144_8100080121b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300144_800000100080121b,
     True.intro⟩

public theorem win_6006300104_8100080101b : Winning 25 0x6006300104 0x8100080101b :=
  nodePacked 63 5 false
    [(0x42100000000eca0, .force 24 27 (.force 59 42 (.fork 16 28 31))),
    (0x7bdef78ff94f0000, .force 48 15 (.fork 53 5 58))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1026082400820_84208000008080c8,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1026082400820_84208800000080c8,
     True.intro⟩

public theorem win_6006300104_800000100080101b : Winning 25 0x6006300104 0x800000100080101b :=
  nodePacked 43 5 false
    [(0x7fffb78f4046eca0, .force 24 27 (.fork 16 28 31)),
    (0x400090090000, .force 29 17 (.force 59 42 (.fork 27 11 24))),
    (0x9000000, .force 48 15 (.force 14 50 (.force 42 59 (.fork 10 6 58))))]
    [6, 9, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00802_10000080001080ad,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00802_100000800010848d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00802_100000804010808d,
     True.intro⟩

public theorem win_6006300204_100080105b : Winning 25 0x6006300204 0x100080105b :=
  nodePacked 8 5 false
    [(0x98090080, .force 5 53 (.force 11 10 (.fork 41 56 57))),
    (0x7ffff78f6046ec00, .force 24 27 (.fork 16 28 31)),
    (0x1000000, .force 48 15 (.force 41 57 (.fork 11 10 56)))]
    [5, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300304_100080107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300304_8100080105b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300304_800000100080105b,
     True.intro⟩

public theorem win_6006300204_8100080104b : Winning 25 0x6006300204 0x8100080104b :=
  nodePacked 63 4 false
    [(0x77fff78f6046e4a0, .force 24 27 (.fork 16 28 31)),
    (0x900, .force 4 55 (.force 16 31 (.fork 24 27 28))),
    (0x800000099090000, .force 48 15 (.fork 53 5 58))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1044046200280_40020004d848,
     True.intro⟩

public theorem win_6006300204_800000100080104b : Winning 25 0x6006300204 0x800000100080104b :=
  nodePacked 43 4 false
    [(0x7fffb78f4046eca0, .force 24 27 (.fork 16 28 31)),
    (0x100, .force 4 55 (.force 24 27 (.fork 16 28 31))),
    (0x400098090000, .force 29 17 (.force 49 13 (.force 53 5 (.fork 57 41 61)))),
    (0x1000000, .force 48 15 (.force 14 50 (.force 49 13 (.force 57 41 (.fork 53 5 61)))))]
    [4, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00402_10000080001080ad,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00402_100000804010802d,
     True.intro⟩

public theorem win_6007400600_4040018001118 : Winning 25 0x6007400600 0x4040018001118 :=
  nodePacked 0 1 false
    [(0xeffaeb9fe0bf68c6, .fork 15 5 48),
    (0x8020, .force 6 54 (.force 14 2 (.force 41 57 (.force 44 35 (.force 45 33 (.force 46 47 (.fork 30 18 62))))))),
    (0x1000000000000, .force 5 15 (.fork 13 1 49))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400601_4140018001118,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007400601_1004040018001118,
     True.intro⟩

public theorem win_6007400600_4140018001018 : Winning 25 0x6007400600 0x4140018001018 :=
  nodePacked 60 0 false
    [(0x1, .force 8 11 (.force 15 48 (.fork 30 18 45))),
    (0xecfbe99fe0bfe0e6, .force 41 57 (.fork 11 8 56)),
    (0x300020000000800, .force 30 18 (.fork 15 45 48))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_24206428200_20100001020088e,
     True.intro⟩

public theorem win_6007400600_4140018001048 : Winning 25 0x6007400600 0x4140018001048 :=
  nodePacked 60 0 false
    [(0xecfbe99fe0bfe0b7, .force 41 57 (.fork 11 8 56)),
    (0x300020000000900, .force 15 48 (.fork 30 18 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400600_1004040018001018 : Winning 25 0x6007400600 0x1004040018001018 :=
  nodePacked 44 0 false
    [(0x200020800000001, .force 8 11 (.force 36 39 (.fork 40 32 56))),
    (0xedfbe997e0bfe8e6, .fork 41 35 57)]
    [8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22806440440_10804004008100e,
     True.intro⟩

public theorem win_6007400600_1004040018001048 : Winning 25 0x6007400600 0x1004040018001048 :=
  nodePacked 44 0 false
    [(0xedfbe997e0bfe9b7, .fork 41 35 57),
    (0x200020800000000, .force 36 39 (.force 40 32 (.fork 8 11 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007500001_1001000008215010 : Winning 25 0x6007500001 0x1001000008215010 :=
  nodePacked 41 1 false
    [(0xe0fee09fe08e04ee, .force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58)))),
    (0x800190000000900, .force 28 19 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 30 18 31))))),
    (0x600040010000200, .force 44 35 (.force 36 39 (.force 56 11 (.fork 40 8 32)))),
    (0x8000, .force 13 49 (.force 28 19 (.force 45 33 (.force 29 61 (.fork 30 18 31))))),
    (0x100000000000000, .force 52 7 (.force 28 19 (.force 36 39 (.force 44 35 (.force 32 40 (.force 45 33 (.fork 47 42 46)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26006400061_4000080028901a,
     True.intro⟩

public theorem win_6007500001_1001000008215080 : Winning 25 0x6007500001 0x1001000008215080 :=
  nodePacked 41 1 false
    [(0xe0fee09fe08e0476, .force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58)))),
    (0xe00040010000208, .force 44 35 (.force 36 39 (.force 40 32 (.fork 56 8 11)))),
    (0x90000008900, .force 13 49 (.force 28 19 (.force 45 33 (.force 29 61 (.fork 30 18 31))))),
    (0x100000000000, .force 28 19 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 30 18 31)))))]
    [13, 56] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26006400061_42000800289018,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26006400061_4200080020d018,
     True.intro⟩

public theorem win_6007500001_1001000008217000 : Winning 25 0x6007500001 0x1001000008217000 :=
  nodePacked 15 1 false
    [(0xefeeef0fe08e0f6e, .force 52 7 (.fork 36 4 39)),
    (0x109000000090, .force 28 19 (.force 6 54 (.force 10 5 (.force 42 58 (.force 8 59 (.force 56 40 (.fork 11 9 41)))))))]
    [28, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007508001_1001000018217000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007508001_1011000008217000,
     True.intro⟩

public theorem win_6007500001_1001000018215000 : Winning 25 0x6007500001 0x1001000018215000 :=
  nodePacked 44 1 false
    [(0xefeeef0fe08e0f6e, .force 52 7 (.fork 36 4 39)),
    (0x9000008090, .force 13 49 (.force 6 54 (.force 41 35 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58)))))))]
    [13, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22806460001_9000040290888,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22806460001_b000040290808,
     True.intro⟩

public theorem win_6007500001_1001001008215000 : Winning 25 0x6007500001 0x1001001008215000 :=
  nodePacked 41 1 false
    [(0xe0fee08ee08e04fe, .force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58)))),
    (0xc001d0100000b00, .force 28 19 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 30 18 31))))),
    (0x8000, .force 13 49 (.force 28 19 (.force 45 33 (.force 29 61 (.fork 30 18 31))))),
    (0x10000000, .force 44 35 (.force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58))))),
    (0x100000000000000, .force 52 7 (.force 28 19 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 30 18 31)))))),
    (0x200000000000000, .force 28 19 (.force 44 35 (.force 56 11 (.force 8 40 (.force 45 33 (.force 46 47 (.fork 42 34 59)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26006400061_40000800289218,
     True.intro⟩

public theorem win_6007500001_1001008008215000 : Winning 25 0x6007500001 0x1001008008215000 :=
  nodePacked 15 1 false
    [(0xeca6ff1f60002b0e, .force 28 19 (.force 5 10 (.force 6 54 (.fork 7 4 52)))),
    (0x2480000808e00d0, .force 10 5 (.force 42 58 (.force 8 59 (.force 56 40 (.fork 11 9 41))))),
    (0x100000000000000, .force 52 7 (.force 49 13 (.force 10 5 (.force 42 58 (.force 34 46 (.force 17 51 (.force 1 33 (.fork 2 3 62))))))))]
    [5, 10, 28, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007508001_1001008008215020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007508001_1001008008215400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007508001_1001008018215000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6007508001_1011008008215000,
     True.intro⟩

public theorem win_6007500001_1011000008215000 : Winning 25 0x6007500001 0x1011000008215000 :=
  nodePacked 56 1 false
    [(0xeee6ec06e08e06fe, .force 36 39 (.force 40 8 (.force 44 32 (.fork 41 11 35)))),
    (0x10000000100, .force 36 39 (.force 41 11 (.force 28 19 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 30 18 31))))))),
    (0x800, .force 36 39 (.force 40 8 (.force 44 32 (.force 41 35 (.force 9 57 (.force 13 49 (.force 1 5 (.force 2 3 (.fork 42 43 62))))))))),
    (0x8000, .force 13 49 (.force 8 40 (.force 42 59 (.force 10 58 (.fork 11 9 41))))),
    (0x8109900000000, .force 28 19 (.force 8 40 (.force 41 11 (.force 57 9 (.fork 59 42 58))))),
    (0x20000000000, .force 6 54 (.force 8 40 (.force 42 59 (.force 10 58 (.force 5 15 (.force 13 49 (.fork 9 1 11)))))))]
    [13, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22a06420001_11920000028000a,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22a06420001_10b20000028000a,
     True.intro⟩

public theorem win_6010029041_1000000026214020 : Winning 25 0x6010029041 0x1000000026214020 :=
  nodePacked 31 1 false
    [(0xeff7ff0b40dc2f9e, .force 39 36 (.fork 51 27 34)),
    (0x8009400000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6090029041_1000000027214020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6090029041_100000002e214020,
     True.intro⟩

public theorem win_6010029041_1000000027204020 : Winning 25 0x6010029041 0x1000000027204020 :=
  nodePacked 27 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018029041_1000000027214020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018029041_10000000a7204020,
     True.intro⟩

public theorem win_6010029041_100000002e204020 : Winning 25 0x6010029041 0x100000002e204020 :=
  nodePacked 24 1 false
    [(0xeffeff0f40dc2f9e, .fork 36 39 48),
    (0x1009080000000, .force 16 20 (.force 3 9 (.force 7 11 (.fork 22 52 54))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6011029041_100000002e214020,
     True.intro⟩

public theorem win_6010029041_10000000a6204020 : Winning 25 0x6010029041 0x10000000a6204020 :=
  nodePacked 16 1 false
    [(0xeffeff0e40dc2f9e, .force 36 39 (.fork 48 24 32)),
    (0x1009108000000, .force 24 20 (.force 3 9 (.force 7 11 (.fork 22 52 54))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6010039041_10000000a7204020,
     True.intro⟩

public theorem win_6014160004_2ae84000 : Winning 25 0x6014160004 0x2ae84000 :=
  nodePacked 31 0 false
    [(0xfff6ff0f40000ffb, .force 24 16 (.force 48 15 (.fork 36 12 39))),
    (0x1000, .force 16 24 (.force 34 50 (.force 0 51 (.fork 48 15 32)))),
    (0x8009001012000, .force 34 50 (.force 42 46 (.force 47 32 (.fork 15 48 63)))),
    (0x1000000008000, .force 34 50 (.force 42 46 (.force 32 47 (.force 35 33 (.force 44 41 (.fork 36 39 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014160004_a2e84000 : Winning 25 0x6014160004 0xa2e84000 :=
  nodePacked 27 0 false
    [(0xc000400000001, .force 24 16 (.force 36 39 (.fork 48 12 15))),
    (0xfff3ff0b41013ffa, .force 34 50 (.force 39 36 (.fork 51 0 15))),
    (0x8000, .force 16 24 (.force 34 50 (.force 0 51 (.force 3 1 (.fork 48 32 33))))),
    (0x9000000000, .force 16 24 (.force 34 50 (.force 0 51 (.force 3 1 (.fork 48 15 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200015_4080040002488100 : Winning 25 0x6014200015 0x4080040002488100 :=
  nodePacked 59 1 false
    [(0xb31bfb9fe997300a, .force 14 50 (.force 6 10 (.fork 5 7 53))),
    (0x464000000004ee0, .force 16 31 (.force 20 24 (.fork 36 39 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200114_4888040002480000 : Winning 25 0x6014200114 0x4888040002480000 :=
  nodePacked 63 0 false
    [(0x3356fb97e9977ec3, .force 53 5 (.fork 48 15 58)),
    (0x421000000008020, .force 16 31 (.force 20 24 (.fork 36 39 52)))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1006082400882_b110020004210000,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1006082400882_7110020004210000,
     True.intro⟩

public theorem win_6014220208_200020002488021 : Winning 25 0x6014220208 0x200020002488021 :=
  nodePacked 10 1 false
    [(0xfdfbfd9fe9952992, .force 14 50 (.fork 6 2 12)),
    (0x4000000005044, .force 4 55 (.force 16 31 (.force 20 24 (.fork 36 39 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014220208_201020002490001 : Winning 25 0x6014220208 0x201020002490001 :=
  nodePacked 32 1 false
    [(0xedfeec0ee994edb6, .force 12 6 (.force 36 39 (.fork 44 40 60))),
    (0x1040, .force 5 53 (.force 1 13 (.force 42 47 (.force 34 46 (.fork 33 35 49))))),
    (0x1000119000000000, .force 4 55 (.force 5 53 (.fork 6 7 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014220408_20002488221 : Winning 25 0x6014220408 0x20002488221 :=
  nodePacked 57 1 false
    [(0x7d6f7d0f600459c4, .force 4 55 (.force 16 31 (.force 20 24 (.fork 36 39 52)))),
    (0x8090809009900010, .force 14 50 (.force 42 58 (.force 31 16 (.force 30 29 (.fork 46 34 62))))),
    (0x80010000, .force 4 55 (.force 42 58 (.force 34 46 (.force 50 14 (.force 18 2 (.force 33 48 (.fork 32 35 47)))))))]
    [1, 13] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1024442300080_18002004470001,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1024442300080_180020044e0001,
     True.intro⟩

public theorem win_6014220408_200020002488021 : Winning 25 0x6014220408 0x200020002488021 :=
  nodePacked 9 1 false
    [(0xfdfbfd9fe9952992, .force 14 50 (.fork 6 2 12)),
    (0x4000000005044, .force 4 55 (.force 16 31 (.force 20 24 (.fork 36 39 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014221008_1020002480211 : Winning 25 0x6014221008 0x1020002480211 :=
  nodePacked 57 1 false
    [(0xa9a2ec0ee1840de6, .force 60 44 (.force 14 50 (.force 51 54 (.force 39 36 (.fork 15 13 27))))),
    (0x1001900810a000, .force 60 44 (.force 50 14 (.force 54 51 (.force 62 58 (.force 61 63 (.fork 53 5 49)))))),
    (0x4000000004000, .force 60 44 (.force 5 53 (.force 51 54 (.force 39 36 (.force 15 27 (.force 30 45 (.fork 31 16 29))))))),
    (0x100000000, .force 16 31 (.force 20 24 (.force 60 44 (.force 14 50 (.force 51 54 (.force 15 13 (.fork 39 27 36))))))),
    (0x5440100000000000, .force 14 50 (.force 39 36 (.force 15 13 (.force 7 11 (.force 23 55 (.force 63 43 (.fork 31 16 47))))))),
    (0x8000000000000, .force 36 39 (.force 60 44 (.force 53 5 (.force 61 49 (.force 50 14 (.force 63 62 (.force 29 46 (.force 30 31 (.fork 45 13 15)))))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623000_200200700001b,
     True.intro⟩

public theorem win_6014221008_1020002490011 : Winning 25 0x6014221008 0x1020002490011 :=
  nodePacked 32 1 false
    [(0xedfeec0ee994ede6, .force 36 39 (.fork 44 40 60)),
    (0x1200119000000000, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114221008_1020002490211,
     True.intro⟩

public theorem win_6014221008_1020082480201 : Winning 25 0x6014221008 0x1020082480201 :=
  nodePacked 57 1 false
    [(0xed00ed9e6114edc6, .force 60 44 (.force 54 51 (.force 55 4 (.fork 53 5 52)))),
    (0xb0000000000030, .force 60 44 (.force 14 50 (.force 51 54 (.force 39 36 (.fork 15 13 27))))),
    (0x1040100000000000, .force 39 36 (.force 14 50 (.force 15 13 (.force 7 11 (.fork 55 4 23))))),
    (0x6000000000000, .force 60 44 (.force 53 5 (.force 55 4 (.fork 54 51 52)))),
    (0x8000000000000, .force 4 55 (.force 5 53 (.force 7 6 (.force 15 11 (.fork 14 13 50)))))]
    [16, 23, 27, 32] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623000_200200200700000b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623000_2022002007000009,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623000_2202002007000009,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623000_200200200700000d,
     True.intro⟩

public theorem win_6014221008_1020082490001 : Winning 25 0x6014221008 0x1020082490001 :=
  nodePacked 32 1 false
    [(0xedfeec0e6114edf6, .force 36 39 (.fork 44 40 60)),
    (0x1200119000000000, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9, 23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114221008_1020082490201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114221008_1020082c90001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114221008_102008a490001,
     True.intro⟩

public theorem win_6014221008_1020082c80001 : Winning 25 0x6014221008 0x1020082c80001 :=
  nodePacked 27 1 false
    [(0xfdf0fd0e61140df6, .force 14 50 (.force 15 13 (.fork 39 36 51))),
    (0xe00100000e000, .force 4 55 (.force 5 53 (.fork 6 7 9))),
    (0x200008000000000, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601c221008_1020082c80201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601c221008_1020082c90001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601c221008_1020182c80001,
     True.intro⟩

public theorem win_6014221008_102008a480001 : Winning 25 0x6014221008 0x102008a480001 :=
  nodePacked 23 1 false
    [(0xfd7efd0e6114ed66, .force 39 36 (.fork 55 4 7)),
    (0x280009000000090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014a21008_102008a480201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014a21008_102008a490001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014a21008_102018a480001,
     True.intro⟩

public theorem win_6014221008_1020182480001 : Winning 25 0x6014221008 0x1020182480001 :=
  nodePacked 16 1 false
    [(0xfd6efd0e6004ede6, .force 4 55 (.force 20 24 (.fork 36 39 52))),
    (0x290009001100010, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9, 23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014231008_1020182480201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014231008_1020182c80001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014231008_102018a480001,
     True.intro⟩

public theorem win_6014620010_800000c2881001 : Winning 25 0x6014620010 0x800000c2881001 :=
  nodePacked 27 1 false
    [(0xff76ff0f20156fee, .force 39 36 (.fork 15 48 51)),
    (0x9009001008000, .force 7 52 (.fork 5 6 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014620010_800000ca801001 : Winning 25 0x6014620010 0x800000ca801001 :=
  nodePacked 19 1 false
    [(0xff0fff9f2115ef0e, .force 7 52 (.fork 5 6 53)),
    (0x60000000000060, .force 16 18 (.force 20 24 (.fork 36 39 52))),
    (0x10000000000080, .force 39 36 (.force 48 15 (.force 18 16 (.force 3 33 (.force 35 51 (.fork 41 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6016210040_41100080141020 : Winning 25 0x6016210040 0x41100080141020 :=
  nodePacked 41 0 false
    [(0xdfbc0d8d48c8cf9d, .force 33 45 (.force 1 61 (.fork 17 29 49))),
    (0x2002e00020022002, .force 9 57 (.force 11 56 (.force 10 8 (.fork 14 2 50)))),
    (0x1000000, .force 36 39 (.force 33 45 (.force 1 61 (.fork 17 29 49)))),
    (0x1000000000, .force 24 27 (.force 1 61 (.force 17 29 (.fork 33 45 49))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24206600090_80201001021828,
     True.intro⟩

public theorem win_6016600200_1002120800081008 : Winning 25 0x6016600200 0x1002120800081008 :=
  nodePacked 51 0 false
    [(0xeff5ed970990edf7, .force 31 16 (.fork 30 18 29)),
    (0xe0070000, .force 27 24 (.fork 15 39 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018009041_1000000007214020 : Winning 25 0x6018009041 0x1000000007214020 :=
  nodePacked 31 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000020000, .force 29 30 (.fork 63 46 47))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6091009028_800000004e482040,
     True.intro⟩

public theorem win_6018009041_1000000007224020 : Winning 25 0x6018009041 0x1000000007224020 :=
  nodePacked 29 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000010000, .force 31 30 (.fork 63 46 47))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6038009041_1000000087224020,
     True.intro⟩

public theorem win_6018009041_1000000027204020 : Winning 25 0x6018009041 0x1000000027204020 :=
  nodePacked 17 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018029041_1000000027214020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018029041_10000000a7204020,
     True.intro⟩

public theorem win_6018009041_1000000087204020 : Winning 25 0x6018009041 0x1000000087204020 :=
  nodePacked 16 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018019041_1000000087224020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018019041_10000000a7204020,
     True.intro⟩

public theorem win_6018038020_e6244000 : Winning 25 0x6018038020 0xe6244000 :=
  nodePacked 22 0 false
    [(0xbff7bf0f01983fdf, .fork 39 36 51),
    (0x8009000000000, .force 6 54 (.fork 7 4 52))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018438020_4000e6244000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6018438020_40000000e6244000,
     True.intro⟩

public theorem win_6018038020_4000e6204000 : Winning 25 0x6018038020 0x4000e6204000 :=
  nodePacked 62 0 false
    [(0x3ff7bf0f01982fdf, .fork 39 36 51),
    (0x8009000400000, .force 18 19 (.force 0 10 (.force 48 32 (.force 3 33 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13))))))))]
    [12, 18, 63] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849100_900008c0b0001,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849100_90008880b0001,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849100_90000882b0001,
     True.intro⟩

public theorem win_6018038020_40000000e6204000 : Winning 25 0x6018038020 0x40000000e6204000 :=
  nodePacked 46 0 false
    [(0xbff7bf0f01983fdf, .fork 39 36 51),
    (0x8009000400000, .force 18 19 (.force 0 10 (.force 42 34 (.fork 32 47 48))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a091040208_8000000ed80080,
     True.intro⟩

public theorem win_601c140004_82ea4000 : Winning 25 0x601c140004 0x82ea4000 :=
  nodePacked 29 0 false
    [(0xfff6ff0f41013ffb, .force 15 48 (.fork 39 36 51)),
    (0x1000000008000, .force 34 50 (.force 39 36 (.force 42 46 (.force 47 32 (.force 43 35 (.force 11 59 (.fork 41 40 56))))))),
    (0x8009000000000, .force 16 24 (.force 48 15 (.force 0 32 (.fork 3 1 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601c140004_a2e84000 : Winning 25 0x601c140004 0xa2e84000 :=
  nodePacked 17 0 false
    [(0xc000400000001, .force 24 16 (.force 36 39 (.fork 48 12 15))),
    (0xfff3ff0b41013ffa, .force 34 50 (.force 39 36 (.fork 51 0 15))),
    (0x8000, .force 16 24 (.force 34 50 (.force 0 51 (.force 3 1 (.fork 48 32 33))))),
    (0x9000000000, .force 16 24 (.force 34 50 (.force 0 51 (.force 3 1 (.fork 48 15 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6020049018_10400044404081 : Winning 25 0x6020049018 0x10400044404081 :=
  nodePacked 62 1 false
    [(0xbfeebf0d9abb2f66, .force 48 33 (.fork 36 24 39)),
    (0x1009201000000, .force 25 51 (.fork 21 17 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_6021019100_8e282010 : Winning 25 0x6021019100 0x8e282010 :=
  nodePacked 23 0 false
    [(0xfffeff0f40464eef, .force 28 20 (.fork 36 39 48)),
    (0x1009000100000, .force 63 46 (.force 3 43 (.force 9 6 (.fork 11 7 10))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6021819100_9e282010,
     True.intro⟩

public theorem win_6021019100_8ea02010 : Winning 25 0x6021019100 0x8ea02010 :=
  nodePacked 19 0 false
    [(0xfffeff0f50064eef, .fork 36 39 48),
    (0x1009000400000, .force 20 28 (.force 40 56 (.force 46 63 (.force 42 34 (.force 47 32 (.force 44 45 (.fork 41 35 43)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6021099100_8eb02010,
     True.intro⟩

public theorem win_60210c1040_d6412000 : Winning 25 0x60210c1040 0xd6412000 :=
  nodePacked 21 0 false
    [(0xfffeff0f0892cfbf, .fork 36 39 48),
    (0x1009000000000, .force 4 55 (.fork 5 7 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_6021700008_8021401000801040 : Winning 25 0x6021700008 0x8021401000801040 :=
  nodePacked 58 0 false
    [(0x7bdebf8fcc04efb7, .force 25 17 (.fork 28 16 19)),
    (0x120b0000, .force 41 60 (.force 44 35 (.force 61 1 (.fork 45 13 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6022a08001_8021000008423000 : Winning 25 0x6022a08001 0x8021000008423000 :=
  nodePacked 58 1 false
    [(0x7b5eff0fd41d4f6e, .force 55 4 (.fork 39 7 36)),
    (0x80000001000090, .force 36 39 (.force 10 5 (.force 42 26 (.force 34 46 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))),
    (0x8000000000, .force 10 5 (.force 42 26 (.force 59 8 (.force 47 32 (.force 57 56 (.force 46 34 (.force 45 44 (.fork 41 9 33))))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_1028046401400_1208040018048040,
     True.intro⟩

public theorem win_6024280104_4800440012404000 : Winning 25 0x6024280104 0x4800440012404000 :=
  nodePacked 30 0 false
    [(0xb77fb30f0006b66b, .force 31 16 (.force 23 27 (.force 39 36 (.fork 55 4 7)))),
    (0x80089089910890, .force 15 48 (.force 45 60 (.force 61 13 (.fork 41 1 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60248c0004_12734000 : Winning 25 0x60248c0004 0x12734000 :=
  nodePacked 24 0 false
    [(0xfffeff0fc8002ffb, .force 36 39 (.fork 48 12 15)),
    (0x1000000009000, .force 36 39 (.force 34 50 (.force 42 46 (.force 10 58 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))),
    (0x9000000000, .force 48 15 (.force 50 34 (.force 51 49 (.fork 3 33 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60248c0004_13724000 : Winning 25 0x60248c0004 0x13724000 :=
  nodePacked 16 0 false
    [(0xfff6ff0f40002ffb, .force 15 48 (.force 27 31 (.fork 39 36 51))),
    (0x1000000009000, .force 34 50 (.force 36 39 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 44 40 41)))))),
    (0x8009088000000, .force 48 15 (.force 0 32 (.fork 3 1 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6025400028_8021401000001240 : Winning 25 0x6025400028 0x8021401000001240 :=
  nodePacked 58 0 false
    [(0x7bdebf8f00b3ed97, .force 30 18 (.force 25 27 (.fork 28 19 31))),
    (0xda0c0000, .force 50 14 (.force 62 54 (.fork 42 2 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6025400220_8001401000041048 : Winning 25 0x6025400220 0x8001401000041048 :=
  nodePacked 33 0 false
    [(0x7bdeb78dd019ed97, .force 25 27 (.fork 21 17 53)),
    (0xa220000, .force 45 41 (.fork 13 1 61)),
    (0x400000000000000, .force 53 21 (.force 25 27 (.fork 41 45 57)))]
    [23, 43, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225400220_8001401000841048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225400220_8001481000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225400220_8021401000041048,
     True.intro⟩

end TicTacToe.Qubic
