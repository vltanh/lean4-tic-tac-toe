module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21808_22200080 : Winning 29 0x21808 0x22200080 :=
  nodePacked 0 1 false
    [(0xffffffffdddde006, .force 9 6 (.fork 8 4 10)),
    (0x770, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21808_22200100 : Winning 29 0x21808 0x22200100 :=
  nodePacked 41 0 false
    [(0xe6fed8dd88056677, .force 15 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33))))),
    (0x2200008080, .force 6 9 (.force 26 56 (.force 22 60 (.force 38 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))))),
    (0x50d80000, .force 9 6 (.force 15 7 (.force 13 14 (.force 26 56 (.force 37 48 (.force 33 45 (.fork 1 5 49))))))),
    (0x10001000000, .force 60 22 (.force 15 7 (.force 45 30 (.force 37 33 (.fork 26 48 56))))),
    (0x4000000, .force 7 15 (.force 6 9 (.force 22 60 (.force 37 52 (.force 38 54 (.force 35 44 (.force 39 36 (.force 43 47 (.fork 23 55 63))))))))),
    (0x1000200000000000, .force 9 6 (.force 15 7 (.force 13 14 (.force 26 56 (.force 48 37 (.force 33 18 (.fork 1 5 49))))))),
    (0x1000000000000, .force 9 6 (.force 15 7 (.force 14 13 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 56 (.force 38 50 (.fork 44 28 35))))))))),
    (0x100000000000000, .force 9 6 (.force 15 7 (.force 14 13 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 38 50 (.fork 44 28 35)))))))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208011_222000400080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208011_10222000000080,
     True.intro⟩

public theorem win_21808_22200200 : Winning 29 0x21808 0x22200200 :=
  nodePacked 41 0 false
    [(0xeeeedddd999d6577, .force 15 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))),
    (0x2000000080, .force 26 56 (.force 22 60 (.force 18 30 (.force 19 16 (.force 51 35 (.force 0 34 (.force 1 2 (.fork 33 48 49)))))))),
    (0x200200008000, .force 56 26 (.force 60 22 (.force 28 44 (.force 48 52 (.force 24 36 (.force 40 8 (.fork 20 0 16))))))),
    (0x1010000040400000, .force 26 56 (.force 15 7 (.force 14 13 (.force 38 50 (.force 35 44 (.force 19 51 (.force 18 16 (.fork 48 33 37)))))))),
    (0x1000000000000, .force 15 7 (.force 14 13 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 56 (.force 38 50 (.fork 44 28 35)))))))),
    (0x100000000000000, .force 15 7 (.force 14 13 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 38 50 (.fork 44 28 35))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208011_226000000020,
     True.intro⟩

public theorem win_23001_22200002 : Winning 29 0x23001 0x22200002 :=
  nodePacked 48 2 false
    [(0xce6efcaeccccceec, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1190015001100110, .force 16 32 (.force 14 15 (.force 18 19 (.force 34 51 (.force 2 50 (.force 6 10 (.fork 3 9 33))))))),
    (0x10010000, .force 8 4 (.force 24 36 (.force 56 40 (.force 15 14 (.force 10 5 (.force 11 9 (.fork 26 37 41))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 15 14 (.force 5 10 (.force 51 34 (.force 37 26 (.force 27 39 (.fork 7 6 22)))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_181009_4e10000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_181009_80e10000,
     True.intro⟩

public theorem win_23001_22200020 : Winning 29 0x23001 0x22200020 :=
  nodePacked 3 1 false
    [(0x6, .force 15 14 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0xdfdffddfdddd0990, .force 2 1 (.force 14 15 (.fork 6 9 10))),
    (0x200002000000c640, .force 34 51 (.force 1 2 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23009_2022200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23009_20000022200020,
     True.intro⟩

public theorem win_23001_22200040 : Winning 29 0x23001 0x22200040 :=
  nodePacked 3 1 false
    [(0x6, .force 4 8 (.force 15 14 (.force 10 5 (.force 7 11 (.force 51 34 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))))),
    (0xfdfffdffdddd0990, .force 1 2 (.force 5 9 (.fork 15 10 14))),
    (0x20002000000c620, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23001_22200100 : Winning 29 0x23001 0x22200100 :=
  nodePacked 3 1 false
    [(0x266, .force 15 14 (.force 11 7 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xf7fffbffddddcc90, .force 1 2 (.fork 9 5 6))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23009_40022200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23009_800000022200100,
     True.intro⟩

public theorem win_23001_22200200 : Winning 29 0x23001 0x22200200 :=
  nodePacked 48 1 false
    [(0xa000e8404000e, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0xfdf4fdf059d8cdf0, .force 34 51 (.force 32 16 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 51 (.force 33 35 (.force 1 49 (.fork 3 2 18))))))))),
    (0x100000000, .force 15 14 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 51 34 (.force 49 50 (.force 33 1 (.fork 18 3 19))))))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_181009_4e40000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_181009_40e40000,
     True.intro⟩

public theorem win_23001_22200400 : Winning 29 0x23001 0x22200400 :=
  nodePacked 3 1 false
    [(0x2, .force 15 14 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x4, .force 4 8 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 5 6))))))),
    (0xffffffffdddd8990, .force 1 2 (.fork 9 5 6)),
    (0x4260, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.fork 48 32 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23001_22204000 : Winning 29 0x23001 0x22204000 :=
  nodePacked 48 1 false
    [(0xa000e8404000e, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0xfff4fff059d88ff0, .force 34 51 (.force 32 16 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0x10000, .force 51 34 (.force 49 50 (.force 1 33 (.force 9 5 (.fork 3 2 6))))),
    (0x100000000, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 51 34 (.force 49 50 (.force 33 1 (.force 18 3 (.fork 16 19 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23001_22208000 : Winning 29 0x23001 0x22208000 :=
  nodePacked 3 1 false
    [(0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 9 6 (.fork 1 5 49)))))),
    (0xffffffffdddd4d90, .force 1 2 (.fork 9 5 6)),
    (0x260, .force 34 51 (.force 1 2 (.force 33 49 (.force 32 35 (.fork 48 16 18)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23009_22208002,
     True.intro⟩

public theorem win_28009_1000004002800 : Winning 29 0x28009 0x1000004002800 :=
  nodePacked 41 1 false
    [(0x2242200000006, .force 51 34 (.force 35 19 (.force 38 44 (.force 60 22 (.force 57 54 (.fork 25 9 12)))))),
    (0xaff0d9ddb9b957f0, .force 1 2 (.force 33 49 (.force 60 22 (.fork 45 30 37)))),
    (0x500c000042440000, .force 1 2 (.force 5 10 (.force 21 61 (.force 37 53 (.fork 33 45 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1002000000180 : Winning 29 0x28009 0x1002000000180 :=
  nodePacked 22 1 false
    [(0xe1100c0000b00006, .force 51 34 (.force 19 35 (.force 18 16 (.force 60 41 (.fork 30 26 45))))),
    (0xeeef1dfff0d7e70, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x1000020000000000, .force 2 1 (.force 10 5 (.force 6 14 (.force 38 54 (.force 51 34 (.fork 12 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1022200000000 : Winning 29 0x28009 0x1022200000000 :=
  nodePacked 45 1 false
    [(0x100000004003776, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0x80, .force 1 2 (.force 5 10 (.force 13 9 (.force 29 61 (.force 25 21 (.force 51 34 (.fork 12 14 38))))))),
    (0x800, .force 2 1 (.force 10 5 (.force 6 14 (.force 51 34 (.force 35 19 (.force 60 30 (.force 54 57 (.force 38 22 (.fork 12 9 25))))))))),
    (0xfefeddddfbfd4000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1040001001000 : Winning 29 0x28009 0x1040001001000 :=
  nodePacked 36 1 false
    [(0x77f6332076756776, .force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63)))))),
    (0x8800080000000880, .force 2 1 (.force 10 5 (.force 6 14 (.force 51 34 (.force 35 19 (.force 39 27 (.force 38 37 (.force 22 54 (.fork 41 44 60))))))))),
    (0x840cc88880000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 33 (.force 25 37 (.force 29 21 (.force 45 61 (.force 60 30 (.force 20 40 (.force 4 52 (.fork 7 6 11))))))))))),
    (0x800300000000, .force 11 7 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1041000001000 : Winning 29 0x28009 0x1041000001000 :=
  nodePacked 24 1 false
    [(0x77763323f6756776, .force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))),
    (0x8000000000080, .force 5 10 (.force 1 2 (.force 13 9 (.force 49 33 (.force 25 37 (.force 21 29 (.force 26 27 (.force 16 31 (.force 19 18 (.fork 28 20 22)))))))))),
    (0x8000000000000800, .force 1 2 (.force 51 34 (.force 19 35 (.force 27 39 (.force 26 25 (.force 31 23 (.fork 16 18 21))))))),
    (0x880c8cc08880000, .force 1 2 (.force 10 5 (.force 11 7 (.force 8 9 (.force 40 56 (.force 33 49 (.force 60 20 (.force 45 30 (.fork 41 22 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1800004000800 : Winning 29 0x28009 0x1800004000800 :=
  nodePacked 41 1 false
    [(0x40000000006, .force 51 34 (.force 35 19 (.force 27 39 (.force 38 44 (.force 12 25 (.force 22 60 (.fork 6 9 54))))))),
    (0xaff059ddbbb977f0, .force 1 2 (.force 33 49 (.force 60 22 (.fork 45 30 37)))),
    (0x500e202240440000, .force 1 2 (.force 5 10 (.force 9 13 (.force 25 57 (.fork 21 29 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8400000100002 : Winning 29 0x28009 0x8400000100002 :=
  nodePacked 48 2 false
    [(0xfff6bffcffe07ff4, .force 16 32 (.fork 18 19 33)),
    (0x3000d0000, .force 26 37 (.force 11 7 (.force 10 5 (.force 41 56 (.force 42 58 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8410000000002 : Winning 29 0x28009 0x8410000000002 :=
  nodePacked 48 2 false
    [(0xfff6befcfff07ff4, .force 18 33 (.fork 16 19 32)),
    (0x3000d0000, .force 5 10 (.force 7 11 (.force 37 26 (.force 21 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_4008400000000002 : Winning 29 0x28009 0x4008400000000002 :=
  nodePacked 60 2 false
    [(0x8fe60dddbb997774, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x11002200000880, .force 20 40 (.force 22 41 (.force 21 23 (.force 25 29 (.force 19 28 (.force 18 16 (.fork 30 26 45))))))),
    (0x2000900000240000, .force 11 7 (.force 41 22 (.force 26 56 (.force 37 48 (.fork 45 30 33))))),
    (0x220004400000, .force 5 10 (.force 7 11 (.force 4 6 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 16 32 (.fork 18 19 33)))))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400004_2000240000042000,
     True.intro⟩

public theorem win_28009_4008400000004000 : Winning 29 0x28009 0x4008400000004000 :=
  nodePacked 30 1 false
    [(0x8000004022003ff6, .force 60 45 (.force 22 41 (.force 26 18 (.force 20 40 (.force 21 23 (.force 16 31 (.fork 48 32 37))))))),
    (0x3ff7bfbf9dfd0000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_4008400040000000 : Winning 29 0x28009 0x4008400040000000 :=
  nodePacked 14 1 false
    [(0x6, .force 5 10 (.force 7 11 (.force 4 6 (.fork 12 8 13)))),
    (0xbff7bfffbffd3b90, .force 2 1 (.fork 10 5 6)),
    (0x460, .force 1 2 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28011_22200008 : Winning 29 0x28011 0x22200008 :=
  nodePacked 48 1 false
    [(0xe6eeeaee50cc6ee6, .force 12 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x100000100, .force 5 10 (.force 7 6 (.force 51 34 (.force 37 26 (.force 52 22 (.force 20 36 (.fork 60 40 56))))))),
    (0x1000, .force 16 32 (.force 51 34 (.force 5 10 (.force 6 7 (.force 18 19 (.force 26 37 (.force 22 30 (.force 38 54 (.fork 50 14 49))))))))),
    (0x1910151089110000, .force 26 37 (.force 5 10 (.force 51 34 (.force 49 50 (.force 1 33 (.force 13 9 (.fork 12 8 14))))))),
    (0x4000000, .force 5 10 (.force 7 6 (.force 12 8 (.force 51 34 (.force 49 50 (.force 1 33 (.fork 13 9 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28011_22200020 : Winning 29 0x28011 0x22200020 :=
  nodePacked 37 1 false
    [(0xf7f2fb0bd1dd0ece, .force 26 48 (.force 51 34 (.force 39 27 (.force 12 8 (.force 38 36 (.fork 14 13 50)))))),
    (0x80004d000007100, .force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.force 51 34 (.fork 49 1 50)))))),
    (0x4000408000000, .force 12 8 (.force 48 26 (.force 24 36 (.force 16 32 (.force 18 19 (.force 28 20 (.force 33 3 (.force 45 41 (.fork 60 30 44))))))))),
    (0x1000000000000, .force 51 34 (.force 39 27 (.force 36 38 (.force 52 20 (.force 7 22 (.force 23 55 (.force 3 11 (.force 43 63 (.fork 35 19 47))))))))),
    (0x8000000000000, .force 12 8 (.force 13 14 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 7 11 (.force 24 36 (.force 22 52 (.force 20 28 (.fork 60 40 41)))))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202001808_226000000200,
     True.intro⟩

public theorem win_28011_22200100 : Winning 29 0x28011 0x22200100 :=
  nodePacked 3 1 false
    [(0xf7fffbffdddd7006, .force 5 10 (.fork 7 6 11)),
    (0xee0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28019_40022200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28019_800000022200100,
     True.intro⟩

public theorem win_28011_22200400 : Winning 29 0x28011 0x22200400 :=
  nodePacked 3 1 false
    [(0xffdfffdfdddd6006, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x20002000001be0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28028_22200001 : Winning 29 0x28028 0x22200001 :=
  nodePacked 12 1 false
    [(0x7ffffbffdddd6506, .force 7 11 (.fork 6 4 9)),
    (0x890, .force 9 6 (.fork 13 1 14)),
    (0x40, .force 7 11 (.force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))))]
    [9, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29028_22200201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29028_40022200001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29028_8000000022200001,
     True.intro⟩

public theorem win_28048_8000400000003 : Winning 29 0x28048 0x8000400000003 :=
  nodePacked 22 2 false
    [(0x1105220204040004, .force 7 11 (.force 4 5 (.force 52 37 (.force 20 36 (.force 21 23 (.fork 38 54 55)))))),
    (0xeee2ddd9fbb97730, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x10002000000880, .force 12 9 (.force 13 14 (.force 60 41 (.force 28 44 (.force 25 19 (.force 45 30 (.fork 29 21 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400000005 : Winning 29 0x28048 0x8000400000005 :=
  nodePacked 22 1 false
    [(0xeee2dddbbbb97732, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x111002004000880, .force 60 41 (.force 45 30 (.force 12 9 (.force 28 44 (.force 25 19 (.force 13 14 (.fork 29 21 61))))))),
    (0x1000220040000000, .force 7 11 (.force 5 4 (.force 12 9 (.force 13 14 (.force 37 52 (.force 21 53 (.fork 25 29 49)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_100020002000a,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_300020000000a,
     True.intro⟩

public theorem win_28048_8000400000021 : Winning 29 0x28048 0x8000400000021 :=
  nodePacked 60 1 false
    [(0xeee6ddd9bbbd7716, .force 11 7 (.force 41 22 (.force 26 56 (.force 45 30 (.fork 37 33 48))))),
    (0x111022204400880, .force 45 30 (.force 12 9 (.force 13 14 (.force 29 61 (.force 44 28 (.fork 46 47 63)))))),
    (0x200040000000, .force 12 9 (.force 28 44 (.force 13 14 (.force 22 41 (.force 25 19 (.force 37 49 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400000081 : Winning 29 0x28048 0x8000400000081 :=
  nodePacked 60 1 false
    [(0xff70ffb8ffd0d36, .force 45 30 (.force 12 9 (.force 13 14 (.force 29 61 (.force 44 28 (.fork 46 47 63)))))),
    (0x3200, .force 30 45 (.force 22 41 (.force 26 18 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))),
    (0x200040004000, .force 41 22 (.force 9 12 (.force 25 57 (.force 21 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))))),
    (0xe000d00030000000, .force 30 45 (.force 22 41 (.force 26 18 (.force 12 9 (.force 38 54 (.fork 14 13 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400000201 : Winning 29 0x28048 0x8000400000201 :=
  nodePacked 22 1 false
    [(0xede0ddd8b9b87532, .force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.fork 7 11 52))))),
    (0x1207220346050004, .force 7 11 (.force 4 5 (.force 52 37 (.force 20 36 (.force 21 23 (.fork 38 54 55)))))),
    (0x10000000000080, .force 38 54 (.force 60 41 (.force 30 45 (.force 26 18 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))),
    (0x800, .force 38 54 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))))))),
    (0x2000000000, .force 7 11 (.force 4 5 (.force 38 54 (.force 21 55 (.force 23 20 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400000401 : Winning 29 0x28048 0x8000400000401 :=
  nodePacked 48 1 false
    [(0xeef6ddd0bbb97336, .force 18 33 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60))))),
    (0x880, .force 37 26 (.force 33 18 (.force 49 1 (.force 13 25 (.fork 12 9 14))))),
    (0x200040000, .force 12 9 (.force 36 24 (.force 37 26 (.force 38 39 (.force 22 54 (.fork 7 11 52)))))),
    (0x1100222944400000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400000801 : Winning 29 0x28048 0x8000400000801 :=
  nodePacked 60 1 false
    [(0x4ff70ffb0ffd00b6, .force 45 30 (.force 12 9 (.force 44 28 (.force 46 47 (.force 13 14 (.fork 29 61 63)))))),
    (0x100010007700, .force 30 45 (.force 22 41 (.force 26 18 (.force 37 48 (.force 7 52 (.force 4 5 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))))),
    (0xa000e000e0000000, .force 22 41 (.force 12 9 (.force 28 44 (.force 25 19 (.force 13 14 (.force 37 49 (.force 52 7 (.fork 48 26 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400002001 : Winning 29 0x28048 0x8000400002001 :=
  nodePacked 22 1 false
    [(0xcee6dddb9bb95736, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x10002000000880, .force 12 9 (.force 60 41 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45)))))),
    (0x3101220064040000, .force 7 11 (.force 4 5 (.force 52 37 (.force 20 36 (.force 21 23 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400004001 : Winning 29 0x28048 0x8000400004001 :=
  nodePacked 48 1 false
    [(0xeee6fdd0bbb93736, .force 11 7 (.force 18 33 (.force 26 37 (.force 41 56 (.fork 22 30 60))))),
    (0x200040880, .force 12 9 (.force 26 37 (.force 24 36 (.force 25 27 (.force 21 29 (.force 16 31 (.force 28 20 (.force 60 44 (.fork 22 19 41))))))))),
    (0x1110022944400000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400010001 : Winning 29 0x28048 0x8000400010001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 55 21 23))))))),
    (0xfff0ffd9f9f80db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400040001 : Winning 29 0x28048 0x8000400040001 :=
  nodePacked 22 1 false
    [(0xff03ff0bff097702, .force 7 11 (.force 4 5 (.force 52 37 (.force 20 36 (.force 21 23 (.fork 38 54 55)))))),
    (0xf000f000b008b0, .force 12 9 (.force 13 14 (.force 60 41 (.force 45 30 (.force 44 28 (.force 46 47 (.fork 29 61 63)))))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_100020002000a,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241021_3000200020008,
     True.intro⟩

public theorem win_28048_8000400080001 : Winning 29 0x28048 0x8000400080001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0ffd9f9f10db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400100001 : Winning 29 0x28048 0x8000400100001 :=
  nodePacked 60 1 false
    [(0xeee6ddd9bb0d7736, .force 11 7 (.force 41 22 (.force 26 56 (.force 45 30 (.fork 37 33 48))))),
    (0x111022204e00880, .force 12 9 (.force 28 44 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))),
    (0x200040000000, .force 12 9 (.force 28 44 (.force 13 14 (.force 22 41 (.force 25 19 (.force 37 49 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400200001 : Winning 29 0x28048 0x8000400200001 :=
  nodePacked 38 1 false
    [(0x2100220040040002, .force 7 11 (.force 12 9 (.force 22 54 (.force 37 52 (.force 36 39 (.fork 48 24 26)))))),
    (0x4e06d99bbb997734, .force 7 11 (.force 22 54 (.force 60 41 (.force 30 45 (.force 37 52 (.fork 26 18 48)))))),
    (0x1090000000000880, .force 12 9 (.force 14 13 (.force 26 50 (.force 48 37 (.force 18 33 (.fork 22 30 54)))))),
    (0x400000, .force 11 7 (.force 12 9 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.force 60 28 (.force 45 30 (.fork 37 33 48))))))))),
    (0x1000004000000, .force 22 54 (.force 12 9 (.force 14 13 (.force 2 10 (.force 60 41 (.force 30 45 (.fork 62 42 46))))))),
    (0x60002000000000, .force 11 7 (.force 12 9 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28)))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1002004040008,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1002000048008,
     True.intro⟩

public theorem win_28048_8000400400001 : Winning 29 0x28048 0x8000400400001 :=
  nodePacked 63 1 false
    [(0x100000000022, .force 31 47 (.force 12 9 (.force 13 14 (.force 29 46 (.force 45 61 (.fork 30 28 60)))))),
    (0x2ff70ffb0fbd0d94, .force 47 31 (.force 12 9 (.force 14 13 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x400030003200, .force 23 43 (.force 31 47 (.force 19 27 (.force 18 16 (.force 48 33 (.force 37 26 (.force 53 58 (.force 5 21 (.fork 7 4 11))))))))),
    (0x5000a000c0004000, .force 7 11 (.force 23 43 (.force 4 5 (.force 12 9 (.force 29 46 (.force 21 25 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000400800001 : Winning 29 0x28048 0x8000400800001 :=
  nodePacked 37 1 false
    [(0xeee6dddbbb397736, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))),
    (0x1110200040400880, .force 12 9 (.force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26))))),
    (0x1020004040000, .force 7 11 (.force 5 4 (.force 12 9 (.force 13 14 (.force 21 53 (.fork 25 29 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000401000001 : Winning 29 0x28048 0x8000401000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 37 26 (.force 7 11 (.force 22 52 (.force 38 54 (.force 39 36 (.force 55 23 (.fork 4 5 21))))))),
    (0xfff0ffd9f8f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000402000001 : Winning 29 0x28048 0x8000402000001 :=
  nodePacked 38 1 false
    [(0x7f07fb0bfd0d7706, .force 7 11 (.force 4 5 (.force 55 21 (.force 39 23 (.force 37 36 (.fork 22 52 54)))))),
    (0x80f0049000b00010, .force 11 7 (.force 12 9 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28))))))),
    (0x8a0, .force 22 54 (.force 9 12 (.force 60 41 (.force 30 45 (.force 26 18 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))))),
    (0x400000, .force 7 11 (.force 12 9 (.force 13 14 (.force 4 5 (.force 55 21 (.force 23 39 (.force 63 43 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))))))),
    (0x2000000000, .force 7 11 (.force 22 54 (.force 4 5 (.force 21 55 (.force 23 20 (.force 63 43 (.force 31 47 (.force 16 26 (.fork 19 18 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000404000001 : Winning 29 0x28048 0x8000404000001 :=
  nodePacked 63 1 false
    [(0x4ff30bbb0bfd0db6, .force 31 47 (.force 12 9 (.force 13 14 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))),
    (0x400020003200, .force 7 11 (.force 23 43 (.force 55 39 (.force 4 5 (.force 38 21 (.force 54 22 (.force 53 52 (.force 48 58 (.force 18 33 (.force 19 16 (.fork 31 27 47))))))))))),
    (0x3000b000c0004000, .force 7 11 (.force 23 43 (.force 4 5 (.force 12 9 (.force 29 46 (.force 21 25 (.fork 55 38 39))))))),
    (0x4044010000000, .force 47 31 (.force 12 9 (.force 14 13 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000408000001 : Winning 29 0x28048 0x8000408000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0ffd9f1f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000410000001 : Winning 29 0x28048 0x8000410000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0ffd9e9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000420000001 : Winning 29 0x28048 0x8000420000001 :=
  nodePacked 37 1 false
    [(0x202000002007202, .force 48 26 (.force 7 11 (.force 33 18 (.force 22 52 (.fork 41 45 60))))),
    (0xfdf4fdd9d9f90db4, .force 12 9 (.force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26))))),
    (0x1020204040000, .force 7 11 (.force 4 5 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 55 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000440000001 : Winning 29 0x28048 0x8000440000001 :=
  nodePacked 37 1 false
    [(0xeee2ddd9bbb97732, .force 7 11 (.force 22 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x1114200000400884, .force 12 9 (.force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26))))),
    (0x1020204040000, .force 7 11 (.force 5 4 (.force 12 9 (.force 21 53 (.force 25 29 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000480000001 : Winning 29 0x28048 0x8000480000001 :=
  nodePacked 60 1 false
    [(0xff70ffb0ffd0db6, .force 12 9 (.force 13 14 (.force 44 28 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))),
    (0xe000f00070007200, .force 22 41 (.force 7 11 (.force 4 5 (.force 37 52 (.force 38 54 (.force 39 36 (.fork 55 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8000500000001 : Winning 29 0x28048 0x8000500000001 :=
  nodePacked 48 1 false
    [(0x6000000043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0ffd0f9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2806004000, .force 33 18 (.force 7 11 (.force 5 4 (.force 1 49 (.fork 9 12 13)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004280010_d2400000,
     True.intro⟩

public theorem win_28048_8000600000001 : Winning 29 0x28048 0x8000600000001 :=
  nodePacked 48 1 false
    [(0xfea6fd00f0bd6036, .force 37 26 (.force 7 11 (.force 22 52 (.force 12 9 (.force 36 24 (.fork 38 39 54)))))),
    (0x110021000400880, .force 37 26 (.force 12 9 (.force 13 14 (.force 25 49 (.force 29 21 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))))),
    (0xb001700, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 55 21 23))))))),
    (0x4000c004000000, .force 7 11 (.force 4 5 (.force 12 9 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56))))))),
    (0x2000000000, .force 7 11 (.force 12 9 (.force 36 24 (.force 13 14 (.force 4 5 (.force 52 20 (.force 60 56 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004280010_d2400000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004280010_b2400000,
     True.intro⟩

public theorem win_28048_8000c00000001 : Winning 29 0x28048 0x8000c00000001 :=
  nodePacked 48 1 false
    [(0x6000000043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0ffd0f9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2106004000, .force 33 18 (.force 7 11 (.force 5 4 (.force 1 49 (.fork 9 12 13)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004280010_b2400000,
     True.intro⟩

public theorem win_28048_8001400000001 : Winning 29 0x28048 0x8001400000001 :=
  nodePacked 48 1 false
    [(0xeef6dd00bbb97736, .force 18 33 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60))))),
    (0x200040880, .force 37 26 (.force 12 9 (.force 13 14 (.force 25 49 (.force 29 21 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))))),
    (0x110022e944400000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8002400000001 : Winning 29 0x28048 0x8002400000001 :=
  nodePacked 22 1 false
    [(0x4000400042007202, .force 7 11 (.force 4 5 (.force 38 54 (.force 21 55 (.force 23 20 (.force 63 43 (.force 31 47 (.force 16 26 (.fork 19 18 27))))))))),
    (0xdf70ddb8d9d0db4, .force 12 9 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 44 28 (.fork 46 47 63))))))),
    (0xa000b20030200000, .force 12 9 (.force 14 13 (.force 2 10 (.force 38 54 (.force 26 50 (.force 30 18 (.fork 62 42 46))))))),
    (0x1200000000000000, .force 12 9 (.force 14 13 (.force 2 10 (.force 54 38 (.force 62 42 (.force 46 30 (.force 58 50 (.force 63 29 (.force 23 43 (.force 48 53 (.force 18 33 (.force 19 16 (.fork 31 27 47)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8008400000001 : Winning 29 0x28048 0x8008400000001 :=
  nodePacked 21 1 false
    [(0xffd5ff5bdddd0006, .force 7 11 (.force 5 4 (.force 12 9 (.force 13 14 (.force 25 29 (.fork 37 49 53)))))),
    (0x20000008b0, .force 12 9 (.force 13 14 (.force 29 25 (.force 45 61 (.force 46 63 (.force 60 30 (.fork 44 28 47))))))),
    (0x22000022007700, .force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8010400000001 : Winning 29 0x28048 0x8010400000001 :=
  nodePacked 60 1 false
    [(0xeef6dcd0bbb97736, .force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56))))),
    (0x101022a04440880, .force 12 9 (.force 28 44 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))),
    (0x200140000000, .force 9 12 (.force 41 22 (.force 25 57 (.force 21 29 (.force 1 61 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8020400000001 : Winning 29 0x28048 0x8020400000001 :=
  nodePacked 63 1 false
    [(0x2000000000000022, .force 47 31 (.force 12 9 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0xdf70dfb1dfd0d94, .force 12 9 (.force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))),
    (0x4200400062007200, .force 7 11 (.force 23 43 (.force 55 39 (.force 4 5 (.force 38 21 (.force 54 22 (.force 53 52 (.force 48 58 (.force 18 33 (.force 19 16 (.fork 31 27 47))))))))))),
    (0x1000b00080000000, .force 11 7 (.force 43 23 (.force 27 59 (.force 12 9 (.force 13 14 (.force 29 46 (.force 25 21 (.force 26 24 (.fork 37 48 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8040400000001 : Winning 29 0x28048 0x8040400000001 :=
  nodePacked 38 1 false
    [(0x6d07fb0bff1d7706, .force 7 11 (.force 22 54 (.force 37 52 (.force 39 36 (.force 4 5 (.fork 55 21 23)))))),
    (0xb000b000800890, .force 12 9 (.force 14 13 (.force 26 50 (.force 22 54 (.force 60 41 (.fork 30 18 45)))))),
    (0x20, .force 12 9 (.force 7 11 (.force 22 54 (.force 37 52 (.force 36 39 (.fork 48 24 26)))))),
    (0x1240000000400000, .force 7 11 (.force 4 5 (.force 21 55 (.force 25 29 (.force 12 9 (.force 13 14 (.force 37 49 (.force 36 39 (.fork 48 24 26)))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1002004040008,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200501001_1000004048008,
     True.intro⟩

public theorem win_28048_8080400000001 : Winning 29 0x28048 0x8080400000001 :=
  nodePacked 37 1 false
    [(0x3000206047202, .force 7 11 (.force 4 5 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 55 21 23)))))),
    (0xfdf4f5d9f9f90db4, .force 12 9 (.force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26))))),
    (0x200020000000000, .force 12 9 (.force 48 26 (.force 33 18 (.force 49 1 (.fork 13 14 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8100400000001 : Winning 29 0x28048 0x8100400000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0efd9f9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8200400000001 : Winning 29 0x28048 0x8200400000001 :=
  nodePacked 48 1 false
    [(0x6000200043206, .force 7 11 (.force 4 5 (.force 37 26 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))))),
    (0xfff0dfd9f9f90db0, .force 12 9 (.force 13 14 (.force 33 18 (.force 49 1 (.fork 37 25 26))))),
    (0x2006004000, .force 7 11 (.force 5 4 (.force 33 18 (.force 1 49 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_8400400000001 : Winning 29 0x28048 0x8400400000001 :=
  nodePacked 38 1 false
    [(0xed07bf0bff1d7706, .force 7 11 (.force 22 54 (.force 37 52 (.force 39 36 (.force 4 5 (.fork 55 21 23)))))),
    (0xb0009000a008b0, .force 12 9 (.force 22 54 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 14 13 50)))))),
    (0x1040000000400000, .force 7 11 (.force 4 5 (.force 21 55 (.force 25 29 (.force 12 9 (.force 13 14 (.force 37 49 (.force 36 39 (.fork 48 24 26))))))))),
    (0x200002000000000, .force 12 9 (.force 14 13 (.force 26 50 (.force 11 7 (.force 41 56 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
