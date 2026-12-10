module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204009201_1020040440008 : Winning 27 0x204009201 0x1020040440008 :=
  nodePacked 60 1 false
    [(0xeffefdfdbbbb60c6, .force 8 4 (.fork 10 5 11)),
    (0xd30, .force 28 44 (.force 20 40 (.force 24 16 (.force 25 27 (.force 14 13 (.fork 38 50 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009201_111000000040028 : Winning 27 0x204009201 0x111000000040028 :=
  nodePacked 60 1 false
    [(0x2eee0ffd0bfb0dd6, .force 28 44 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))),
    (0xc000d000b0006000, .force 45 30 (.force 41 37 (.force 25 57 (.force 51 38 (.fork 27 24 39))))),
    (0x200040000000, .force 44 28 (.force 14 13 (.force 38 50 (.force 41 35 (.fork 25 51 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204009201_1001000000440028 : Winning 27 0x204009201 0x1001000000440028 :=
  nodePacked 41 1 false
    [(0xeca2fdbdf9bb0dd6, .force 14 13 (.force 25 57 (.fork 38 50 51))),
    (0x25c004002006000, .force 56 11 (.force 8 4 (.force 40 24 (.force 42 43 (.force 37 45 (.force 47 32 (.fork 63 21 31)))))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000449041_1011020200000408,
     True.intro⟩

public theorem win_204009201_1001000040440008 : Winning 27 0x204009201 0x1001000040440008 :=
  nodePacked 41 1 false
    [(0x6c22, .force 25 57 (.force 27 24 (.fork 51 38 39))),
    (0xeefefdfdbbbb01d4, .force 56 11 (.force 5 10 (.fork 13 1 14)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2000449041_1011220200000008,
     True.intro⟩

public theorem win_204009201_1001020000040028 : Winning 27 0x204009201 0x1001020000040028 :=
  nodePacked 22 1 false
    [(0x2acef9fdfbbb0002, .force 8 4 (.force 10 11 (.force 14 13 (.force 42 58 (.fork 2 6 62))))),
    (0x4000000000006004, .force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 27 24 (.fork 51 38 39)))))),
    (0x8020000000000990, .force 14 13 (.force 38 50 (.force 51 25 (.force 6 54 (.force 2 10 (.force 34 17 (.fork 42 46 62))))))),
    (0x400040000000440, .force 4 8 (.force 14 13 (.force 38 50 (.force 21 55 (.force 16 31 (.force 20 23 (.force 24 28 (.fork 25 27 51))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204409201_1011020000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204409201_1101020000040028,
     True.intro⟩

public theorem win_204009201_1011000000040028 : Winning 27 0x204009201 0x1011000000040028 :=
  nodePacked 56 1 false
    [(0xeeeefdedfbab6006, .force 8 4 (.fork 11 10 41)),
    (0x10005005d0, .force 41 11 (.force 25 57 (.force 51 38 (.fork 27 24 39)))),
    (0x800, .force 8 4 (.force 24 40 (.force 25 27 (.force 14 13 (.fork 38 50 51)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802201042_42124000400008,
     True.intro⟩

public theorem win_204009201_1101000000040028 : Winning 27 0x204009201 0x1101000000040028 :=
  nodePacked 52 1 false
    [(0xe6e0f809f0ab0cc2, .force 4 8 (.force 36 20 (.force 14 13 (.force 38 50 (.force 51 25 (.fork 39 27 37)))))),
    (0xe000400006004, .force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 29 46 (.force 47 31 (.force 37 32 (.force 41 45 (.fork 25 57 59))))))))),
    (0x50001000110, .force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.force 37 36 (.force 41 45 (.force 34 17 (.fork 35 32 44)))))))),
    (0x80000b00a100000, .force 4 8 (.force 14 13 (.force 38 50 (.force 21 55 (.force 31 16 (.fork 63 42 47)))))),
    (0x4000000000, .force 8 4 (.force 10 11 (.force 42 58 (.force 59 25 (.force 63 21 (.force 55 51 (.force 29 46 (.force 47 31 (.force 37 32 (.force 13 14 (.fork 45 41 61)))))))))))]
    [22, 41] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1002008024009_800c00004b000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1002008024009_800800204b000,
     True.intro⟩

public theorem win_204018408_1000d00020001 : Winning 27 0x204018408 0x1000d00020001 :=
  nodePacked 51 1 false
    [(0xeee6ddd0bbbc7376, .force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37)))),
    (0x1110222040400880, .force 27 39 (.force 31 21 (.force 23 19 (.fork 63 43 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204018408_9000d00000001 : Winning 27 0x204018408 0x9000d00000001 :=
  nodePacked 17 1 false
    [(0x7ff073f073507bf2, .force 19 18 (.force 31 21 (.force 23 27 (.fork 63 43 47)))),
    (0x80048c0088ac0004, .force 49 1 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204038408_b000d00000001,
     True.intro⟩

public theorem win_20401c001_10008000e0008 : Winning 27 0x20401c001 0x10008000e0008 :=
  nodePacked 51 1 false
    [(0xfff2ffb5f9f00ff6, .force 12 13 (.fork 38 25 50)),
    (0x4004002003000, .force 10 5 (.force 42 58 (.fork 21 31 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20401c001_90000000e0008 : Winning 27 0x20401c001 0x90000000e0008 :=
  nodePacked 35 1 false
    [(0x7bd0fbf57bd03bd6, .force 10 5 (.force 42 58 (.fork 21 31 63))),
    (0x8420040000000420, .force 12 13 (.force 4 8 (.force 21 31 (.fork 38 50 55)))),
    (0x80200000, .force 10 5 (.force 34 32 (.force 42 58 (.fork 38 46 50)))),
    (0x2000000000000, .force 50 38 (.force 10 5 (.force 42 58 (.fork 21 31 63))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_502083008_b000000070001,
     True.intro⟩

public theorem win_204028408_9000d00000001 : Winning 27 0x204028408 0x9000d00000001 :=
  nodePacked 16 1 false
    [(0x7ff073f073507bf2, .force 19 18 (.force 31 21 (.force 23 27 (.fork 63 43 47)))),
    (0x80048c0088ac0004, .force 49 1 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 37)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204038408_b000d00000001,
     True.intro⟩

public theorem win_20402c001_90000000d0008 : Winning 27 0x20402c001 0x90000000d0008 :=
  nodePacked 35 1 false
    [(0x7bd0bbb0fbf03bd6, .force 10 5 (.force 34 32 (.force 42 58 (.fork 38 46 50)))),
    (0x8420040100000420, .force 38 50 (.force 49 1 (.force 41 44 (.force 37 45 (.fork 13 12 25))))),
    (0x4004400000000, .force 49 1 (.force 13 12 (.force 25 37 (.force 21 29 (.force 24 27 (.force 10 5 (.fork 42 58 63))))))),
    (0x2400000000000, .force 50 38 (.force 10 5 (.force 2 6 (.force 32 34 (.force 42 58 (.force 47 37 (.fork 63 21 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204081009_768000 : Winning 27 0x204081009 0x768000 :=
  nodePacked 23 1 false
    [(0x7ff77fb550016ff6, .force 27 31 (.force 51 35 (.fork 25 24 38))),
    (0x8008800889000000, .force 8 4 (.force 9 6 (.force 11 10 (.force 41 56 (.force 25 57 (.force 37 45 (.force 13 49 (.fork 1 2 5)))))))),
    (0x4000000000, .force 27 31 (.force 35 51 (.force 32 34 (.force 48 16 (.fork 24 25 36)))))]
    [25, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204881009_2768000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204881009_20768000,
     True.intro⟩

public theorem win_204081009_e68000 : Winning 27 0x204081009 0xe68000 :=
  nodePacked 20 1 false
    [(0xefeeeeecc8006ee6, .force 60 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x1011111111010010, .force 2 1 (.force 6 9 (.force 14 10 (.force 38 50 (.fork 51 25 35))))),
    (0x100, .force 60 40 (.force 28 44 (.force 24 16 (.force 25 27 (.fork 51 35 38)))))]
    [25, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204181009_2e68000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204181009_20e68000,
     True.intro⟩

public theorem win_204081009_2668000 : Winning 27 0x204081009 0x2668000 :=
  nodePacked 29 1 false
    [(0x20e0224000006e62, .force 4 8 (.force 35 51 (.force 32 34 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0x4, .force 35 51 (.force 34 32 (.force 46 63 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 42 38 58))))))),
    (0x110002000000190, .force 2 1 (.force 6 9 (.force 10 14 (.force 35 51 (.force 34 32 (.force 42 58 (.fork 46 38 63))))))),
    (0xde0fdd9dd9010000, .force 8 4 (.force 9 6 (.force 11 10 (.force 41 56 (.force 45 37 (.force 13 61 (.fork 1 2 5)))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224081009_2768000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224081009_2e68000,
     True.intro⟩

public theorem win_204081009_20668000 : Winning 27 0x204081009 0x20668000 :=
  nodePacked 25 1 false
    [(0xfff7ffb5d9016ff6, .fork 51 35 38),
    (0x8004800000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 58 (.fork 8 4 59)))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206081009_20768000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206081009_20e68000,
     True.intro⟩

public theorem win_204088009_800760000 : Winning 27 0x204088009 0x800760000 :=
  nodePacked 23 1 false
    [(0x7fff77f551017ff6, .force 31 27 (.fork 63 43 47)),
    (0x8000880088000000, .force 11 7 (.force 37 48 (.fork 41 45 56)))]
    [25, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204888009_802760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204888009_820760000,
     True.intro⟩

public theorem win_204088009_800e60000 : Winning 27 0x204088009 0x800e60000 :=
  nodePacked 20 1 false
    [(0xeffedcd599017ff6, .force 37 48 (.force 60 40 (.fork 45 30 41))),
    (0x1001232040000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [25, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204188009_802e60000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204188009_820e60000,
     True.intro⟩

public theorem win_204088009_802660000 : Winning 27 0x204088009 0x802660000 :=
  nodePacked 29 1 false
    [(0xfefeddd5d9017776, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x880, .force 1 2 (.force 37 48 (.force 45 41 (.force 13 61 (.fork 5 9 10))))),
    (0x101222000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224088009_802760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224088009_802e60000,
     True.intro⟩

public theorem win_204088009_820660000 : Winning 27 0x204088009 0x820660000 :=
  nodePacked 25 1 false
    [(0xff77ff7550017776, .force 7 11 (.force 27 24 (.force 39 51 (.fork 23 31 55)))),
    (0x88008089000880, .force 1 2 (.force 5 10 (.force 37 48 (.fork 13 9 49))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206088009_820760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206088009_820e60000,
     True.intro⟩

public theorem win_204088009_2000470080 : Winning 27 0x204088009 0x2000470080 :=
  nodePacked 52 1 false
    [(0x7bc7730573107b06, .force 51 35 (.force 10 5 (.force 27 39 (.force 23 31 (.force 42 58 (.fork 63 21 43)))))),
    (0x8420040080200010, .force 2 1 (.force 51 35 (.force 27 39 (.force 25 24 (.force 38 12 (.force 14 50 (.fork 10 5 6))))))),
    (0x460, .force 2 1 (.force 51 35 (.force 27 39 (.force 23 31 (.force 25 24 (.force 43 63 (.force 59 11 (.force 8 42 (.fork 12 4 38))))))))),
    (0x889008800000, .force 2 1 (.force 35 51 (.force 10 5 (.force 34 32 (.force 42 58 (.force 38 46 (.fork 14 6 50))))))),
    (0x8004800000000, .force 1 2 (.force 10 5 (.force 42 58 (.force 21 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 56 11 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204100029_2000e40080 : Winning 27 0x204100029 0x2000e40080 :=
  nodePacked 52 1 false
    [(0x40000000002346, .force 36 4 (.force 60 40 (.force 48 56 (.force 24 12 (.fork 16 28 32))))),
    (0x5000001010, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 60 40 56)))))),
    (0xff2fff0dfb0bcc00, .force 4 36 (.force 12 8 (.force 9 6 (.fork 1 2 13))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080840409_5710020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080840409_14710020,
     True.intro⟩

public theorem win_204100029_10002000e40000 : Winning 27 0x204100029 0x10002000e40000 :=
  nodePacked 7 1 false
    [(0xffefffddfb0b7356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 9 12 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200029_1022000008012 : Winning 27 0x204200029 0x1022000008012 :=
  nodePacked 23 2 false
    [(0x7ffef1ddfb5f7fc4, .fork 63 42 43),
    (0x80000c0000000000, .force 22 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200029_1022000008014 : Winning 27 0x204200029 0x1022000008014 :=
  nodePacked 51 1 false
    [(0xfff6fdd0fbd57fc2, .force 35 19 (.fork 34 17 32)),
    (0x500020000, .force 19 35 (.force 31 16 (.force 23 27 (.fork 63 42 43)))),
    (0x800080000, .force 17 34 (.force 1 49 (.force 25 29 (.force 9 13 (.fork 12 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200089_10002000540010 : Winning 27 0x204200089 0x10002000540010 :=
  nodePacked 36 1 false
    [(0x7beffbcdfb8b7346, .force 15 11 (.force 10 5 (.fork 42 58 63))),
    (0x8400040000008c20, .force 16 31 (.force 32 48 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200089_10003000540000 : Winning 27 0x204200089 0x10003000540000 :=
  nodePacked 4 1 false
    [(0xff0fff8dfb8bec06, .force 38 55 (.force 6 5 (.fork 12 8 9))),
    (0xe0000000001360, .force 11 15 (.force 41 56 (.fork 1 2 61)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204200099_10007000540000,
     True.intro⟩

public theorem win_204201003_1022000020014 : Winning 27 0x204201003 0x1022000020014 :=
  nodePacked 15 3 false
    [(0xfffefdddfbdd0988, .force 5 10 (.fork 13 9 14)),
    (0x6660, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_204201003_1022000020104 : Winning 27 0x204201003 0x1022000020104 :=
  nodePacked 15 3 false
    [(0xfffefdddfbdd0898, .force 13 14 (.fork 5 9 10)),
    (0x6660, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_204201021_1002000048088 : Winning 27 0x204201021 0x1002000048088 :=
  nodePacked 11 1 false
    [(0x7beefbddfb9b6046, .force 8 4 (.force 10 9 (.fork 42 58 63))),
    (0x8400040000000710, .force 41 56 (.force 1 61 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201821_1002000448088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201821_11002000048088,
     True.intro⟩

public theorem win_204201021_1002000048808 : Winning 27 0x204201021 0x1002000048808 :=
  nodePacked 7 1 false
    [(0xfffeffddfbdb6606, .fork 4 6 8),
    (0x150, .force 63 42 (.force 29 46 (.force 25 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204208009_1060000020802 : Winning 27 0x204208009 0x1060000020802 :=
  nodePacked 40 2 false
    [(0xffe08dc0ac007f4, .force 31 16 (.force 60 20 (.force 30 45 (.force 63 47 (.force 62 61 (.force 46 14 (.fork 29 12 28))))))),
    (0xc000d02100005000, .force 5 10 (.force 31 16 (.force 60 20 (.force 30 45 (.force 28 29 (.force 22 18 (.force 19 25 (.force 27 23 (.fork 51 35 39))))))))),
    (0x1000000000002000, .force 5 10 (.force 31 16 (.force 37 53 (.force 63 47 (.force 23 43 (.force 22 20 (.force 18 30 (.force 27 19 (.force 24 25 (.force 39 51 (.fork 7 52 55))))))))))),
    (0x20002000f10d0000, .force 5 10 (.force 37 53 (.force 20 60 (.force 22 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 9 6 (.force 14 13 (.fork 38 50 55))))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404209001_1044000124010,
     True.intro⟩

public theorem win_204208009_8001020000020802 : Winning 27 0x204208009 0x8001020000020802 :=
  nodePacked 38 2 false
    [(0x7350fdbdfbdd06e4, .force 4 55 (.force 14 50 (.fork 12 8 13))),
    (0x880000000000110, .force 10 5 (.force 14 50 (.force 6 2 (.fork 12 9 13)))),
    (0x8000000001000, .force 5 10 (.force 16 31 (.force 55 4 (.force 53 37 (.force 54 52 (.force 22 6 (.force 20 23 (.force 30 18 (.fork 60 40 45))))))))),
    (0x6000000006000, .force 5 10 (.force 4 55 (.force 6 7 (.fork 12 8 9))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2402401009_1048040000040104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2402401009_1208040000040104,
     True.intro⟩

public theorem win_204208208_222000010840 : Winning 27 0x204208208 0x222000010840 :=
  nodePacked 0 1 false
    [(0x6426, .force 18 48 (.force 22 30 (.force 23 20 (.fork 63 42 43)))),
    (0xffffddddfbde1190, .force 1 2 (.fork 5 10 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_204208208_222000040840 : Winning 27 0x204208208 0x222000040840 :=
  nodePacked 0 1 false
    [(0x6426, .force 31 16 (.fork 63 42 47)),
    (0xffffddddfbdb1190, .force 5 10 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_204210003_62180000400 : Winning 27 0x204210003 0x62180000400 :=
  nodePacked 47 2 false
    [(0x400100000000404c, .force 17 49 (.force 25 29 (.force 24 27 (.force 19 18 (.fork 28 20 22))))),
    (0xbffc70dc7b90bbb0, .force 3 2 (.force 18 48 (.fork 17 19 49))),
    (0xa0000, .force 3 2 (.force 18 48 (.force 22 30 (.force 23 20 (.force 43 63 (.force 39 35 (.force 55 7 (.force 38 4 (.force 6 54 (.force 14 50 (.force 12 9 (.force 15 13 (.fork 51 25 27))))))))))))),
    (0x40000, .force 17 49 (.force 25 29 (.force 24 27 (.force 28 20 (.force 19 22 (.force 51 34 (.fork 3 2 35))))))),
    (0x400000, .force 17 49 (.force 25 29 (.force 24 27 (.force 28 20 (.force 19 18 (.force 51 34 (.fork 3 2 35))))))),
    (0x2000000000000, .force 3 2 (.force 18 48 (.force 19 17 (.force 22 30 (.force 23 20 (.force 43 63 (.fork 35 39 51)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10812401100_564000080040,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10812401100_164400080040,
     True.intro⟩

public theorem win_204210003_72080000400 : Winning 27 0x204210003 0x72080000400 :=
  nodePacked 43 2 false
    [(0x400080000044404c, .force 32 48 (.force 34 35 (.fork 17 49 51))),
    (0xbffe70dc7b9abbb0, .force 3 2 (.fork 48 18 32)),
    (0x1000000000000, .force 17 49 (.force 51 34 (.force 19 18 (.fork 3 2 35))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_200140a280_1002004e000800,
     True.intro⟩

public theorem win_204210003_e2080000400 : Winning 27 0x204210003 0xe2080000400 :=
  nodePacked 40 2 false
    [(0x400080000044404c, .force 32 48 (.force 17 49 (.fork 34 35 51))),
    (0xbffe70dc7b9abbb0, .force 3 2 (.fork 48 18 32)),
    (0x1000000000000, .force 17 49 (.force 25 29 (.force 20 60 (.fork 24 27 28))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404210011_446180000400,
     True.intro⟩

public theorem win_204220009_1550002 : Winning 27 0x204220009 0x1550002 :=
  nodePacked 28 2 false
    [(0xc404422001004, .force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 41 56 (.fork 37 45 48)))))),
    (0x8800040000000110, .force 29 25 (.force 31 30 (.force 51 34 (.force 19 35 (.force 27 23 (.force 15 39 (.force 5 10 (.fork 37 48 53)))))))),
    (0x77f3bbb9c888eee0, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204220009_1d50000 : Winning 27 0x204220009 0x1d50000 :=
  nodePacked 28 1 false
    [(0x2000000000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xfffdfffdea08fff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_204220009_10550002 : Winning 27 0x204220009 0x10550002 :=
  nodePacked 24 2 false
    [(0xfffffffdc088fff4, .fork 25 27 29),
    (0x8000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x20000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 27)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205220009_12550002,
     True.intro⟩

public theorem win_204220009_10d50000 : Winning 27 0x204220009 0x10d50000 :=
  nodePacked 24 1 false
    [(0xfffffffdc008fff6, .fork 25 27 29),
    (0x28000000, .fork 1 2 49)]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205220009_12d50000,
     True.intro⟩

public theorem win_204220009_12540002 : Winning 27 0x204220009 0x12540002 :=
  nodePacked 19 2 false
    [(0xfff7fff1e880fff4, .fork 51 34 35),
    (0x8000c01000000, .force 16 31 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 48 32 37)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2042a0009_12550002,
     True.intro⟩

public theorem win_204220009_12d40000 : Winning 27 0x204220009 0x12d40000 :=
  nodePacked 19 1 false
    [(0x2000001000006, .force 16 31 (.fork 51 34 35)),
    (0xfffdfffde800fff0, .fork 1 2 49)]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2042a0009_12d50000,
     True.intro⟩

public theorem win_204220009_1222040008000 : Winning 27 0x204220009 0x1222040008000 :=
  nodePacked 60 1 false
    [(0x2000000000006, .force 51 34 (.force 19 35 (.fork 16 18 31))),
    (0xeffcddddbbdd7ff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_204220009_2000001550000 : Winning 27 0x204220009 0x2000001550000 :=
  nodePacked 28 1 false
    [(0x77f1bbb9c888eee2, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x4000400000004, .force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 25 29 (.fork 8 9 59)))))),
    (0x8808404022001010, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 45 48))))),
    (0x40000000100, .force 25 29 (.force 51 34 (.force 35 19 (.force 38 12 (.force 4 55 (.force 41 44 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204220009_1001222000008000 : Winning 27 0x204220009 0x1001222000008000 :=
  nodePacked 30 1 false
    [(0x2000000000006, .force 31 16 (.fork 29 25 28)),
    (0xeeecddddbbdd7ff0, .fork 1 2 49)]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244220009_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244220009_1101222000008000,
     True.intro⟩

public theorem win_204240003_1022000030004 : Winning 27 0x204240003 0x1022000030004 :=
  nodePacked 38 3 false
    [(0x3bd0b999bb98bff8, .force 42 63 (.force 14 50 (.force 46 34 (.fork 30 22 62)))),
    (0xc40e440400004000, .force 4 55 (.force 22 30 (.force 12 8 (.force 6 54 (.force 9 3 (.fork 5 7 13)))))),
    (0x20000040400000, .force 4 55 (.force 12 8 (.force 14 50 (.force 15 13 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204240003_8000022000030004 : Winning 27 0x204240003 0x8000022000030004 :=
  nodePacked 60 3 false
    [(0x6ffffcddbb08fff8, .force 22 30 (.fork 20 23 40)),
    (0x10000900000, .force 3 48 (.force 30 22 (.force 15 45 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))),
    (0x40400000, .force 20 40 (.force 48 3 (.force 52 56 (.force 4 36 (.force 38 55 (.force 50 14 (.force 51 49 (.fork 12 8 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204280009_1570000 : Winning 27 0x204280009 0x1570000 :=
  nodePacked 28 1 false
    [(0x2720200000a426, .force 35 51 (.force 34 32 (.force 42 63 (.force 38 46 (.force 44 41 (.force 12 60 (.fork 4 8 55))))))),
    (0x9dd8d9d9ca805bd0, .force 1 2 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 48))))),
    (0x6200020420000000, .force 2 1 (.force 42 63 (.force 10 58 (.force 5 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21428000d_40001570002),
     True.intro⟩

public theorem win_204280009_10570000 : Winning 27 0x204280009 0x10570000 :=
  nodePacked 24 1 false
    [(0x7ffff3fd0000fff6, .force 27 25 (.force 23 31 (.fork 63 42 43))),
    (0x80000800ea800000, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 45 48))))),
    (0x40000000000, .force 27 25 (.force 51 35 (.force 15 39 (.force 5 10 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204400029_400062100000004 : Winning 27 0x204400029 0x400062100000004 :=
  nodePacked 47 1 false
    [(0xfbfe70dcbbbbffd2, .fork 18 30 48),
    (0x1000040040000, .force 15 10 (.force 11 7 (.force 63 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6018008208_400000064c0080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6018008208_40000046480080,
     True.intro⟩

public theorem win_204400029_400072000000004 : Winning 27 0x204400029 0x400072000000004 :=
  nodePacked 43 1 false
    [(0xfbfe70dcbbbbffd2, .fork 18 30 48),
    (0x1000040040000, .force 63 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2401201401_44c004004010,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2401201401_444c004000010,
     True.intro⟩

public theorem win_204400029_4000e2000000004 : Winning 27 0x204400029 0x4000e2000000004 :=
  nodePacked 40 1 false
    [(0xfbfe70dcbbbbffd2, .fork 18 30 48),
    (0x1000040040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 60 20 (.force 54 38 (.force 51 57 (.force 34 17 (.fork 35 19 32))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406001021_400446100000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406001021_400c46000000100,
     True.intro⟩

public theorem win_204400029_400862000000004 : Winning 27 0x204400029 0x400862000000004 :=
  nodePacked 32 1 false
    [(0xfbfe70dcfbbaffd2, .fork 48 16 18),
    (0x1000000050000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 34 35 (.fork 17 49 51)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304400029_400872000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304400029_4008e2000000004,
     True.intro⟩

public theorem win_204401041_1222040008000 : Winning 27 0x204401041 0x1222040008000 :=
  nodePacked 60 1 false
    [(0xefb0cd1da1b76fbe, .force 38 54 (.force 25 51 (.fork 28 19 44))),
    (0x4e10c01a080000, .force 20 40 (.force 21 23 (.force 42 63 (.force 2 62 (.fork 10 14 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204401401_1011020000040008 : Winning 27 0x204401401 0x1011020000040008 :=
  nodePacked 56 1 false
    [(0x4400440000e266, .force 8 4 (.force 24 40 (.force 25 27 (.fork 42 58 59)))),
    (0xeeaafdb9fbbb0990, .force 15 5 (.force 14 13 (.force 6 2 (.fork 38 50 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204401401_1101020000040008 : Winning 27 0x204401401 0x1101020000040008 :=
  nodePacked 52 1 false
    [(0x4400440000e266, .force 4 8 (.force 20 36 (.force 21 23 (.fork 42 58 63)))),
    (0xeeaafdb9fbbb0990, .force 15 5 (.force 14 13 (.force 6 2 (.fork 38 50 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20440c020_2002000022202 : Winning 27 0x20440c020 0x2002000022202 :=
  nodePacked 25 0 false
    [(0x440804040000044d, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0xbbf5fbd9f9bd1990, .force 10 0 (.force 42 58 (.fork 2 6 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20440c200_2002000022022 : Winning 27 0x20440c200 0x2002000022022 :=
  nodePacked 25 0 false
    [(0xffd1ff1df09d0ddd, .force 27 24 (.force 38 50 (.fork 51 12 39))),
    (0xc00c009001000, .force 18 30 (.force 41 57 (.fork 3 48 60)))]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640c200_2002000222022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20640c200_22002000022022,
     True.intro⟩

public theorem win_204600003_62040020004 : Winning 27 0x204600003 0x62040020004 :=
  nodePacked 32 3 false
    [(0xfffef0dc3b9cfff8, .fork 16 31 48),
    (0x80010000, .force 20 23 (.force 40 60 (.force 36 44 (.force 4 52 (.force 12 8 (.force 38 55 (.force 25 51 (.fork 24 27 48))))))))]
    [40, 43, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304600003_72040020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304600003_e2040020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304600003_1062040020004,
     True.intro⟩

public theorem win_204600003_62100020004 : Winning 27 0x204600003 0x62100020004 :=
  nodePacked 47 3 false
    [(0xfffb70d80000fff8, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0x40004a2090000, .force 23 20 (.force 18 30 (.force 3 48 (.force 43 63 (.force 39 35 (.force 7 55 (.force 15 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))))))),
    (0x40000, .force 23 20 (.force 31 16 (.force 19 27 (.force 15 63 (.force 5 10 (.force 28 25 (.force 30 29 (.force 60 45 (.force 12 44 (.fork 13 9 14)))))))))),
    (0x59900000, .force 31 16 (.force 15 63 (.force 5 10 (.force 13 9 (.force 14 12 (.force 38 50 (.force 4 55 (.fork 6 7 54))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10802601100_564001000010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10802601100_164401000010,
     True.intro⟩

public theorem win_204600003_72000020004 : Winning 27 0x204600003 0x72000020004 :=
  nodePacked 43 3 false
    [(0x1000000000008, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0xfffe70dc3b98fff0, .force 18 30 (.force 48 3 (.fork 16 31 32))),
    (0x80010000, .force 18 30 (.force 3 48 (.fork 23 20 63))),
    (0x40000000, .force 16 31 (.force 23 20 (.force 3 63 (.fork 48 18 32))))]
    [18, 32, 47] (by decide +kernel)
    ⟨moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2402207500_2444004008230)),
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2402201500_444004004210,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2402201500_4444004000210,
     True.intro⟩

end TicTacToe.Qubic
