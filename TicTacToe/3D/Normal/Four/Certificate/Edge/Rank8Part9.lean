module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200a105009_84e82020 : Winning 25 0x200a105009 0x84e82020 :=
  nodePacked 16 1 false
    [(0x5000150011000006, .force 9 6 (.force 4 8 (.force 36 52 (.fork 38 39 51)))),
    (0xafffeadf20028fd0, .force 1 2 (.force 28 24 (.fork 60 40 44)))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a115009_84ec2020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a115009_c4e82020,
     True.intro⟩

public theorem win_200a118003_84ec0020 : Winning 25 0x200a118003 0x84ec0020 :=
  nodePacked 30 2 false
    [(0xefffdedf31027fdc, .fork 60 40 45),
    (0x1000210000000000, .force 48 32 (.force 49 13 (.fork 51 39 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a118003_c4e80020 : Winning 25 0x200a118003 0xc4e80020 :=
  nodePacked 18 2 false
    [(0x100032000000c, .force 28 24 (.force 13 49 (.force 12 14 (.fork 51 38 39)))),
    (0xfffeffdc01027fd0, .force 48 32 (.fork 3 2 33))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a158003_d4e80020,
     True.intro⟩

public theorem win_200a15000a_d4e80000 : Winning 25 0x200a15000a 0xd4e80000 :=
  nodePacked 29 0 false
    [(0x1000300000005, .force 13 49 (.force 9 5 (.force 12 6 (.force 57 41 (.force 51 38 (.force 54 60 (.fork 15 14 39))))))),
    (0xfffeffdc0102fff0, .force 48 33 (.fork 0 2 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a208052_4003709 : Winning 25 0x200a208052 0x4003709 :=
  nodePacked 11 2 false
    [(0xfbdffbdff1df4004, .fork 5 7 53),
    (0x200000000000a0, .force 38 55 (.fork 39 36 51))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a208852_40004003709,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a208852_400000004003709,
     True.intro⟩

public theorem win_200a208052_4003b09 : Winning 25 0x200a208052 0x4003b09 :=
  nodePacked 10 2 false
    [(0xfedffddff1df4004, .fork 5 7 53),
    (0x1200000000000a0, .force 41 61 (.force 38 55 (.fork 39 36 51)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a208452_20004003b09,
     True.intro⟩

public theorem win_200a604041_800c00000b022 : Winning 25 0x200a604041 0x800c00000b022 :=
  nodePacked 9 2 false
    [(0xc000040000000404, .force 23 20 (.fork 19 28 31)),
    (0x3ff7fb1ff59f0998, .force 2 10 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a604041_800c00000b220 : Winning 25 0x200a604041 0x800c00000b220 :=
  nodePacked 1 2 false
    [(0x40c, .force 23 20 (.fork 19 28 31)),
    (0xfff7ff1ff59f0990, .fork 2 3 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_200a604048_800c00080b080 : Winning 25 0x200a604048 0x800c00080b080 :=
  nodePacked 55 0 false
    [(0xc000040000000427, .force 26 24 (.force 31 16 (.force 28 19 (.fork 29 17 30)))),
    (0x3f77fb1ff51f0b10, .force 2 10 (.force 42 62 (.fork 0 1 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a611004_b100001b : Winning 25 0x200a611004 0xb100001b :=
  nodePacked 30 5 false
    [(0xfff6ff1f009a6fe0, .force 51 38 (.force 15 39 (.fork 26 18 48))),
    (0x8000, .force 18 26 (.force 42 62 (.force 34 50 (.fork 38 46 51)))),
    (0x900c004040000, .force 62 42 (.force 13 49 (.fork 14 15 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a618004_b100008b : Winning 25 0x200a618004 0xb100008b :=
  nodePacked 30 4 false
    [(0xfffeffdf009a7f70, .fork 26 18 48),
    (0x1000004040000, .force 51 39 (.force 12 38 (.fork 13 14 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630008_80008b1080001 : Winning 25 0x200a630008 0x80008b1080001 :=
  nodePacked 30 1 false
    [(0xefe7ddd704947776, .force 7 52 (.force 15 11 (.fork 60 41 45))),
    (0x1010220000008880, .force 18 26 (.force 33 48 (.fork 49 1 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630008_80008e1080001 : Winning 25 0x200a630008 0x80008e1080001 :=
  nodePacked 28 1 false
    [(0x2222324700002022, .force 7 52 (.force 23 20 (.force 43 63 (.fork 11 15 59)))),
    (0xddd5cd900494dfd4, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630008_80200b1180000 : Winning 25 0x200a630008 0x80200b1180000 :=
  nodePacked 30 0 false
    [(0xffe6fdcf00807767, .force 7 52 (.force 15 11 (.fork 26 18 48))),
    (0x10001000008890, .force 49 13 (.force 33 1 (.fork 18 26 48))),
    (0x1000004040000, .force 5 53 (.force 7 52 (.force 4 6 (.force 11 15 (.force 43 59 (.force 55 38 (.fork 23 39 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630008_280000b1040001 : Winning 25 0x200a630008 0x280000b1040001 :=
  nodePacked 30 1 false
    [(0x3002220200002002, .force 7 52 (.force 11 15 (.force 43 59 (.fork 23 20 63)))),
    (0xcfd5dddd0498dff4, .force 49 13 (.force 1 33 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630008_280000b1080001 : Winning 25 0x200a630008 0x280000b1080001 :=
  nodePacked 30 1 false
    [(0x3002220200002002, .force 7 52 (.force 15 11 (.fork 26 18 48))),
    (0xcfd5dddd0494dff4, .force 49 13 (.force 1 33 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a630008_280000e1080001 : Winning 25 0x200a630008 0x280000e1080001 :=
  nodePacked 28 1 false
    [(0x2002220200002002, .force 7 52 (.force 23 20 (.force 43 63 (.fork 11 15 59)))),
    (0xcfd5dddd0494dff4, .force 49 13 (.force 1 33 (.fork 41 60 61))),
    (0x1000000000000000, .force 7 52 (.force 15 11 (.force 48 26 (.force 33 18 (.fork 49 1 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a641800_800002408a088 : Winning 25 0x200a641800 0x800002408a088 :=
  nodePacked 35 0 false
    [(0x17f353d051134673, .force 59 43 (.force 42 8 (.force 2 62 (.force 32 47 (.fork 34 33 50))))),
    (0x4004000480000104, .force 43 59 (.force 47 39 (.force 42 32 (.force 41 40 (.force 45 33 (.fork 44 38 46)))))),
    (0x200800000, .force 43 59 (.force 39 47 (.force 38 36 (.force 41 44 (.force 9 57 (.force 8 10 (.fork 4 0 55))))))),
    (0x8000800100000000, .force 5 53 (.force 23 20 (.force 59 43 (.force 8 42 (.force 4 0 (.force 38 55 (.force 41 44 (.fork 9 10 57)))))))),
    (0x40000000000, .force 5 53 (.force 20 23 (.force 43 59 (.force 39 47 (.force 38 36 (.force 44 41 (.force 60 28 (.force 0 40 (.fork 4 8 55)))))))))]
    [43, 45, 59, 61] (by decide +kernel)
    ⟨moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280ae41800_808002418a088),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a641800_820002408a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a641800_80800002408a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280a641800_200800002408a088,
     True.intro⟩

public theorem win_200a641800_800002480a088 : Winning 25 0x200a641800 0x800002480a088 :=
  nodePacked 38 0 false
    [(0x40400020537, .force 39 36 (.force 43 59 (.force 28 19 (.force 35 47 (.fork 44 41 60))))),
    (0x5777d303d1114240, .force 4 55 (.force 39 36 (.force 8 0 (.fork 59 42 43)))),
    (0x800000000, .force 19 28 (.force 4 55 (.force 39 36 (.force 8 0 (.fork 59 42 43))))),
    (0x800000000000000, .force 6 54 (.force 19 28 (.force 16 17 (.force 36 39 (.force 55 4 (.force 48 24 (.force 0 32 (.force 53 5 (.fork 63 42 58))))))))),
    (0x8000000000000000, .force 43 59 (.force 55 4 (.force 6 54 (.force 19 28 (.force 39 36 (.force 47 35 (.force 42 32 (.force 2 62 (.fork 34 46 50)))))))))]
    [19, 36, 39, 43, 45, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005628100_1000042115011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005628100_1008042105011,
     moveForcesPacked 55 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 43 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1046004c04222_400110020a44d)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005628100_1010042105011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005628100_1400042105011,
     moveForcesPacked 39 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_7005628100_11008042105011),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005628100_4001000042105011,
     True.intro⟩

public theorem win_200a641800_820002400a088 : Winning 25 0x200a641800 0x820002400a088 :=
  nodePacked 61 0 false
    [(0xcff7dfdf01034777, .force 19 28 (.fork 23 20 31)),
    (0x90900000, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [19, 30, 60] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000408403809_4020007048204,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000408403809_402000704c004,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000408403809_4024007048004,
     True.intro⟩

public theorem win_200a641800_200800002400a088 : Winning 25 0x200a641800 0x200800002400a088 :=
  nodePacked 45 0 false
    [(0xdff7dfdf01034777, .force 19 28 (.fork 23 20 31)),
    (0xd0900000, .force 41 33 (.force 9 57 (.force 8 10 (.fork 59 42 43))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_502c602001_801000008210d010,
     True.intro⟩

public theorem win_200a680201_8028010028088 : Winning 25 0x200a680201 0x8028010028088 :=
  nodePacked 11 1 false
    [(0xfff7fd5f65057576, .fork 23 20 31),
    (0x80100000, .force 8 10 (.fork 59 42 43))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a680a01_8028010828088,
     True.intro⟩

public theorem win_200ae00018_800c00010b080 : Winning 25 0x200ae00018 0x800c00010b080 :=
  nodePacked 14 0 false
    [(0xfff7ff1f65070f67, .fork 19 28 31),
    (0x90080000, .force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200ae00048_800c00010b080 : Winning 25 0x200ae00048 0x800c00010b080 :=
  nodePacked 14 0 false
    [(0xfff7ff1f65070f37, .fork 19 28 31),
    (0x90080000, .force 2 10 (.force 42 62 (.fork 0 1 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200ae40008_b008004188000 : Winning 25 0x200ae40008 0xb008004188000 :=
  nodePacked 50 0 false
    [(0x400020005, .force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60)))),
    (0x3ff0f35bf1017ff2, .force 2 34 (.force 42 62 (.fork 63 0 43))),
    (0xc0000c0000000000, .force 2 34 (.force 41 60 (.fork 1 0 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600218_8200020082848000 : Winning 25 0x200c600218 0x8200020082848000 :=
  nodePacked 47 0 false
    [(0x75377d1f711b6d27, .force 38 55 (.fork 6 12 54)),
    (0x8c800c0000010c0, .force 5 53 (.force 42 32 (.force 2 62 (.fork 1 0 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600860_2000401000808b : Winning 25 0x200c600860 0x2000401000808b :=
  nodePacked 2 4 false
    [(0xbbdffb9fe39f3310, .force 42 62 (.fork 10 14 58)),
    (0x4400040000004400, .force 31 16 (.fork 23 19 20))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600860_2000401000808d : Winning 25 0x200c600860 0x2000401000808d :=
  nodePacked 1 4 false
    [(0xdedffd9fe39f7710, .fork 41 56 61),
    (0x2100020000000000, .force 13 9 (.fork 25 24 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e201220_2082008100a001 : Winning 25 0x200e201220 0x2082008100a001 :=
  nodePacked 63 1 false
    [(0x7fdf3ddf50dd4dde, .fork 29 17 46),
    (0x400020020000, .force 3 6 (.force 43 23 (.force 59 11 (.fork 51 38 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e201220_2802008100a001 : Winning 25 0x200e201220 0x2802008100a001 :=
  nodePacked 63 1 false
    [(0x7fd7bddb50dd4dde, .fork 29 17 46),
    (0x400020000000, .force 3 6 (.force 23 43 (.force 22 20 (.force 28 19 (.force 60 44 (.force 52 7 (.force 18 30 (.fork 48 33 56)))))))),
    (0x400000000, .force 17 29 (.force 3 6 (.force 23 43 (.force 22 20 (.force 28 19 (.force 60 44 (.force 52 7 (.force 18 30 (.fork 48 33 56)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_7022308001_8021008000423010,
     True.intro⟩

public theorem win_200e201220_802002008100a001 : Winning 25 0x200e201220 0x802002008100a001 :=
  nodePacked 47 1 false
    [(0x735679de70de40de, .force 42 32 (.force 8 59 (.fork 10 11 58))),
    (0x40100010500, .force 6 3 (.force 38 51 (.fork 4 7 55))),
    (0x888000000000800, .force 42 32 (.force 58 10 (.force 6 3 (.force 7 4 (.force 22 52 (.force 54 38 (.fork 62 2 50)))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_7022304001_900800042b010,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_7022304001_100800842b010,
     True.intro⟩

public theorem win_200e300088_9008001881800 : Winning 25 0x200e300088 0x9008001881800 :=
  nodePacked 36 0 false
    [(0xffe0ff4ff007e767, .fork 52 4 22),
    (0x14000000400010, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2244623000_1011200030044008,
     True.intro⟩

public theorem win_200e300088_9009001880800 : Winning 25 0x200e300088 0x9009001880800 :=
  nodePacked 12 0 false
    [(0x7bd0ff4ff047e507, .force 5 53 (.fork 6 4 9)),
    (0x8424000000000270, .force 49 13 (.force 17 29 (.force 1 33 (.force 22 52 (.fork 41 60 61)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200e301088_b009001880800,
     True.intro⟩

public theorem win_200e300088_b008001880800 : Winning 25 0x200e300088 0xb008001880800 :=
  nodePacked 50 0 false
    [(0x7750ff0ff047a707, .force 38 14 (.force 4 55 (.fork 5 6 53))),
    (0x88a0004000004070, .force 22 52 (.force 18 30 (.force 2 34 (.force 0 1 (.fork 60 40 41)))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_7004c12001_800810110d010,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_7004c12001_810910d010,
     True.intro⟩

public theorem win_200ea04008_800100148b000 : Winning 25 0x200ea04008 0x800100148b000 :=
  nodePacked 48 0 false
    [(0x7bd6f7cff0170fd7, .force 63 43 (.fork 53 5 58)),
    (0x20, .force 63 43 (.force 58 53 (.fork 42 0 10))),
    (0x8420080000000000, .force 18 33 (.force 50 38 (.force 2 34 (.force 0 1 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200ea04008_900000148b000 : Winning 25 0x200ea04008 0x900000148b000 :=
  nodePacked 36 0 false
    [(0xfff0ff0ff0170ff7, .fork 38 39 50),
    (0xc000000000, .force 43 63 (.force 59 11 (.force 42 8 (.force 40 41 (.fork 32 44 47))))),
    (0x2000000000000, .force 50 38 (.force 43 63 (.force 59 11 (.force 42 8 (.force 40 41 (.fork 32 44 47))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2264601800_1101000012048088,
     True.intro⟩

public theorem win_200ed02000_9002000001288001 : Winning 25 0x200ed02000 0x9002000001288001 :=
  nodePacked 42 1 false
    [(0x400000080001002, .force 47 32 (.force 7 52 (.force 39 55 (.force 43 35 (.fork 59 8 11))))),
    (0xfd50df300742cc, .force 59 8 (.force 11 43 (.force 56 41 (.fork 58 10 57)))),
    (0x30, .force 10 58 (.force 7 52 (.force 30 18 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 2 6 62))))))),
    (0xb002b0000000900, .force 30 18 (.force 62 2 (.force 14 46 (.force 50 38 (.fork 58 10 54))))),
    (0x2000000000000000, .force 62 2 (.force 30 18 (.force 14 46 (.force 50 38 (.fork 58 10 54)))))]
    [10, 30, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24007b04000_9004000008411208,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24007b04000_9004000028411008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24007b04000_9004100008411008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24007b04000_b004000008411008,
     True.intro⟩

public theorem win_2012e48000_80080000e0180008 : Winning 25 0x2012e48000 0x80080000e0180008 :=
  nodePacked 35 0 false
    [(0x7747bf070d036f07, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x2000d000000070, .force 13 49 (.force 12 14 (.force 52 7 (.force 60 44 (.fork 48 26 56))))),
    (0x10000000000080, .force 48 26 (.force 13 49 (.force 12 14 (.force 36 24 (.force 38 39 (.fork 44 41 60))))))]
    [12, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_80080000e0181008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_80084000e0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_80880000e0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2812e48000_88080000e0180008,
     True.intro⟩

public theorem win_2014a09040_80210040e0400000 : Winning 25 0x2014a09040 0x80210040e0400000 :=
  nodePacked 58 0 false
    [(0x5bdedb9f0b1f0bbb, .force 14 13 (.fork 10 2 42)),
    (0x2000200000006004, .force 3 9 (.force 7 11 (.force 5 4 (.fork 10 0 42)))),
    (0x40000000400, .force 13 14 (.force 25 49 (.force 9 3 (.force 1 5 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2018a49000_888e4400000 : Winning 25 0x2018a49000 0x888e4400000 :=
  nodePacked 47 0 false
    [(0x8020000000000421, .force 44 60 (.force 13 14 (.force 46 45 (.force 42 32 (.force 25 49 (.fork 38 34 51)))))),
    (0x7fdf7356031b6bde, .force 5 53 (.force 0 10 (.fork 42 32 63))),
    (0x40100000000, .force 13 14 (.force 5 53 (.force 9 1 (.force 10 0 (.force 11 8 (.fork 3 6 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2018a49000_8880e4400000 : Winning 25 0x2018a49000 0x8880e4400000 :=
  nodePacked 35 0 false
    [(0xaff12517011b0ff7, .force 13 14 (.force 25 49 (.force 44 60 (.fork 38 41 51)))),
    (0x400e400002006008, .force 5 53 (.force 0 10 (.force 4 8 (.force 38 55 (.fork 44 41 60))))),
    (0x1000124000000000, .force 5 53 (.force 0 10 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a630000_80000e1080009 : Winning 25 0x201a630000 0x80000e1080009 :=
  nodePacked 35 1 false
    [(0xddd4ddd50490dfd0, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.force 33 34 (.fork 49 1 13))))))),
    (0x2203220200042000, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))]
    [1, 2, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281a630000_80000e108000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281a630000_80000e108000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_281a630000_280000e1080009,
     True.intro⟩

public theorem win_201a630000_80008e1080001 : Winning 25 0x201a630000 0x80008e1080001 :=
  nodePacked 3 1 false
    [(0x2222324700002022, .force 7 52 (.force 23 20 (.force 43 63 (.fork 11 15 59)))),
    (0xddd5cd900494dfd4, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a630000_280000e1080001 : Winning 25 0x201a630000 0x280000e1080001 :=
  nodePacked 3 1 false
    [(0x2002220200002002, .force 7 52 (.force 23 20 (.force 43 63 (.fork 11 15 59)))),
    (0xcfd5dddd0494dff4, .force 49 13 (.force 1 33 (.fork 41 60 61))),
    (0x1000000000000000, .force 7 52 (.force 15 11 (.force 48 26 (.force 33 18 (.fork 49 1 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2022e00081_10000004128038 : Winning 25 0x2022e00081 0x10000004128038 :=
  nodePacked 36 1 false
    [(0xff6fff0fd90d7f46, .fork 39 38 55),
    (0x8000c000000000, .force 13 49 (.force 28 19 (.force 61 45 (.force 63 42 (.force 60 62 (.fork 12 44 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2022e00081_10001004128028 : Winning 25 0x2022e00081 0x10001004128028 :=
  nodePacked 4 1 false
    [(0xff6fff0fd90d7f46, .fork 55 38 39),
    (0x8000c000000000, .force 12 8 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024c09020_10000022400d8 : Winning 25 0x2024c09020 0x10000022400d8 :=
  nodePacked 33 0 false
    [(0xdd7edd9dd91b0d05, .force 45 41 (.fork 13 14 61)),
    (0x2200220000006202, .force 63 46 (.force 47 31 (.force 42 32 (.fork 10 0 58))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224c09020_10040022400d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2224c09020_810000022400d8,
     True.intro⟩

public theorem win_2024c09020_10040022000d8 : Winning 25 0x2024c09020 0x10040022000d8 :=
  nodePacked 55 0 false
    [(0xcf7edd9d991b0b01, .force 13 14 (.force 45 61 (.fork 30 18 60))),
    (0x3000220040006006, .force 63 46 (.force 47 31 (.force 42 32 (.fork 10 0 58)))),
    (0x200000400, .force 18 30 (.force 63 46 (.force 31 47 (.force 27 19 (.fork 51 39 59)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_203c208208_8021020082c80000,
     True.intro⟩

public theorem win_2024c09020_810000022000d8 : Winning 25 0x2024c09020 0x810000022000d8 :=
  nodePacked 38 0 false
    [(0xff7aff9dd91b0f07, .fork 14 13 50),
    (0x4000200006000, .force 18 30 (.force 46 63 (.force 42 34 (.fork 10 0 58))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_202c608208_8021020092880000,
     True.intro⟩

public theorem win_2024e00090_8010080000120248 : Winning 25 0x2024e00090 0x8010080000120248 :=
  nodePacked 12 0 false
    [(0x7f6ff71fdb0ded27, .fork 55 38 39),
    (0x8000c000000000, .force 31 16 (.fork 30 18 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024e00090_8010080000121048 : Winning 25 0x2024e00090 0x8010080000121048 :=
  nodePacked 9 0 false
    [(0x7f6ff71fdb0ded27, .fork 55 38 39),
    (0x8000c000000000, .force 31 16 (.fork 30 18 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_20280cc008_d6412000 : Winning 25 0x20280cc008 0xd6412000 :=
  nodePacked 21 0 false
    [(0xfff7ff5700821ff7, .fork 51 35 39),
    (0x8008800000000, .force 5 53 (.force 7 11 (.force 6 4 (.fork 10 0 2))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282cc008_d6512000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20282cc008_d7412000,
     True.intro⟩

public theorem win_20282c0011_d7410000 : Winning 25 0x20282c0011 0xd7410000 :=
  nodePacked 20 1 false
    [(0xff6fff0f0082ffee, .force 36 52 (.fork 38 39 55)),
    (0x9000d000000000, .force 12 8 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028818009_80000000026e0080 : Winning 25 0x2028818009 0x80000000026e0080 :=
  nodePacked 28 1 false
    [(0x7ffeffde81107f76, .fork 48 26 32),
    (0x1000104000000, .force 30 31 (.force 20 24 (.fork 60 40 45))),
    (0x40000000, .force 26 48 (.force 2 1 (.force 10 5 (.force 39 51 (.force 38 36 (.fork 14 6 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028818009_80000000122e0080 : Winning 25 0x2028818009 0x80000000122e0080 :=
  nodePacked 22 1 false
    [(0x7ffeffdec1107f76, .fork 48 26 32),
    (0x1000104000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 41 60 (.fork 45 33 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028848009_80000000026b0080 : Winning 25 0x2028848009 0x80000000026b0080 :=
  nodePacked 28 1 false
    [(0x7ffeffdd41107f76, .fork 48 26 33),
    (0x1000004000000, .force 31 30 (.force 1 2 (.force 5 10 (.force 13 9 (.force 39 51 (.force 38 36 (.force 45 61 (.force 41 33 (.force 44 35 (.fork 12 14 60)))))))))),
    (0x280000000, .force 26 48 (.force 39 51 (.force 38 36 (.force 50 14 (.fork 2 1 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028848009_80000000062b0080 : Winning 25 0x2028848009 0x80000000062b0080 :=
  nodePacked 31 1 false
    [(0xe008400000006, .force 33 48 (.force 45 41 (.force 61 13 (.fork 30 28 60)))),
    (0x5ff0fd5941107f70, .force 2 1 (.force 50 34 (.force 51 39 (.fork 48 33 49)))),
    (0x2000020000400000, .force 28 30 (.force 1 2 (.force 5 10 (.force 9 13 (.force 39 51 (.force 48 33 (.force 36 38 (.fork 12 6 24)))))))),
    (0x1000200000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 45 61 (.fork 30 28 60)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8848009_80000000162b0080,
     True.intro⟩

public theorem win_2028848009_80000000122b0080 : Winning 25 0x2028848009 0x80000000122b0080 :=
  nodePacked 22 1 false
    [(0x7ffeffdf80007f76, .fork 26 30 48),
    (0x1000040000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 41 60 (.fork 45 33 61)))))]
    [20, 24, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028c48009_80000000123b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028c48009_80000000132b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028c48009_80000000162b0080,
     True.intro⟩

public theorem win_2028c08009_80000000122b0080 : Winning 25 0x2028c08009 0x80000000122b0080 :=
  nodePacked 18 1 false
    [(0x7ffeffdf80007f76, .fork 26 30 48),
    (0x1000040000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 41 60 (.fork 45 33 61)))))]
    [20, 24, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028c48009_80000000123b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028c48009_80000000132b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028c48009_80000000162b0080,
     True.intro⟩

public theorem win_2028c08009_80000000122e0080 : Winning 25 0x2028c08009 0x80000000122e0080 :=
  nodePacked 16 1 false
    [(0x7ffeffdec1107f76, .fork 48 26 32),
    (0x1000104000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 41 60 (.fork 45 33 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028c48008_123b0080 : Winning 25 0x2028c48008 0x123b0080 :=
  nodePacked 24 0 false
    [(0xfffeffdf80007f77, .fork 26 30 48),
    (0x1000040000000, .force 41 60 (.force 45 33 (.force 13 61 (.force 12 14 (.fork 63 43 46)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2029c48008_163b0080,
     True.intro⟩

public theorem win_2028c48008_132b0080 : Winning 25 0x2028c48008 0x132b0080 :=
  nodePacked 20 0 false
    [(0xfffeffdf80007f77, .fork 26 30 48),
    (0x1000040000000, .force 41 60 (.force 45 33 (.force 13 61 (.force 12 14 (.fork 63 43 46)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2028d48008_172b0080,
     True.intro⟩

public theorem win_2028c48008_162b0080 : Winning 25 0x2028c48008 0x162b0080 :=
  nodePacked 31 0 false
    [(0x7fff77df40007f77, .fork 63 43 47),
    (0x8000880000000000, .force 41 60 (.fork 33 45 48))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8c48008_163b0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8c48008_172b0080,
     True.intro⟩

public theorem win_2038409001_100047212000 : Winning 25 0x2038409001 0x100047212000 :=
  nodePacked 31 1 false
    [(0x7fff2fdf009e4ffe, .fork 63 46 47),
    (0x8000c00000000000, .force 7 52 (.force 39 51 (.fork 23 19 55)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
