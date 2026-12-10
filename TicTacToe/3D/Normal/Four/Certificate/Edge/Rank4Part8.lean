module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1089_1408100 : Winning 29 0x1089 0x1408100 :=
  nodePacked 51 1 false
    [(0x7002b00040006, .force 38 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9)))))),
    (0xfef0fed0fab16e70, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 6 9 (.force 4 5 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))),
    (0x4080000, .force 6 9 (.force 5 4 (.force 17 34 (.force 1 2 (.force 49 33 (.force 25 38 (.force 21 29 (.fork 37 13 53))))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_2022004000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_222004000000008,
     True.intro⟩

public theorem win_1089_1408200 : Winning 29 0x1089 0x1408200 :=
  nodePacked 51 1 false
    [(0x7737fbbbdc9d6c26, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x88c0044022200150, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2408010 : Winning 29 0x1089 0x2408010 :=
  nodePacked 48 1 false
    [(0x8000000000002, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 40 (.force 38 41 (.force 39 37 (.force 23 55 (.fork 43 47 63))))))))),
    (0xfff0fff8edb06f60, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 6 9 (.force 36 24 (.force 2 1 (.force 33 18 (.force 32 16 (.force 35 34 (.force 19 51 (.force 44 40 (.force 10 14 (.force 41 38 (.force 37 45 (.force 42 47 (.force 26 58 (.force 56 11 (.fork 60 28 52))))))))))))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 16, 17, 18, 19, 28, 32, 33, 34] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000800028,
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2002640080_10000004021028),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000010028,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002e00040_1004000180028),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000040028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004200000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004020000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004010000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004080000028,
     True.intro⟩

public theorem win_1089_2408020 : Winning 29 0x1089 0x2408020 :=
  nodePacked 48 1 false
    [(0xeeeefeeeeca66e46, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1110011001100110, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000040018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004200000018,
     True.intro⟩

public theorem win_1089_2408040 : Winning 29 0x1089 0x2408040 :=
  nodePacked 48 1 false
    [(0xe000600060006, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0xffb0ffb8edb06f30, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28)))))))))]
    [19, 28, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004200000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000000888,
     True.intro⟩

public theorem win_1089_2408100 : Winning 29 0x1089 0x2408100 :=
  nodePacked 42 1 false
    [(0x7200134080100670, .force 1 2 (.force 63 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x800, .force 63 21 (.force 23 43 (.force 2 1 (.force 6 9 (.force 10 14 (.force 58 26 (.force 55 39 (.force 48 53 (.force 18 33 (.force 50 34 (.fork 51 49 59))))))))))),
    (0x57760b76d876000, .force 1 2 (.force 6 9 (.force 4 5 (.force 21 63 (.force 41 61 (.force 40 43 (.force 38 55 (.force 60 20 (.fork 44 28 35))))))))),
    (0x888080800000000, .force 1 2 (.force 6 9 (.force 5 4 (.force 21 63 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x800000000000, .force 63 21 (.force 6 9 (.force 5 4 (.force 2 1 (.force 10 14 (.force 58 26 (.force 48 53 (.force 16 32 (.force 18 33 (.force 34 50 (.force 38 46 (.fork 17 19 51))))))))))))]
    [1, 2, 19, 21, 28, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_24000008014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_24000008012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_24800008010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_64000008010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_124000008010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_8000024000008010,
     True.intro⟩

public theorem win_1089_2408200 : Winning 29 0x1089 0x2408200 :=
  nodePacked 48 1 false
    [(0xeceefceeeca66c66, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1110011001100110, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 5 6 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28)))))))))]
    [19, 28, 41, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_11004000040008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_11004200000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1011004000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_111004000000008,
     True.intro⟩

public theorem win_1089_2480800 : Winning 29 0x1089 0x2480800 :=
  nodePacked 28 1 false
    [(0x20002000000e666, .force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0xfdfffdffedb70100, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 4 15))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_19801_84200180,
     True.intro⟩

public theorem win_1089_2488000 : Winning 29 0x1089 0x2488000 :=
  nodePacked 28 1 false
    [(0xfdfffdffedb76c06, .force 6 9 (.fork 4 5 8)),
    (0x200020000000260, .force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100, .force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 6 9 (.fork 4 5 52))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_19801_84200108,
     True.intro⟩

public theorem win_1089_4200042 : Winning 29 0x1089 0x4200042 :=
  nodePacked 41 2 false
    [(0xeeaeecaf2a8aee24, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))),
    (0x111011001040110, .force 15 11 (.force 14 13 (.force 60 22 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x500000, .force 11 15 (.force 8 4 (.force 9 10 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x1040100050000000, .force 11 15 (.force 8 4 (.force 9 10 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51))))))))),
    (0x4000000000, .force 4 8 (.force 15 11 (.force 22 60 (.force 37 52 (.force 33 45 (.force 48 18 (.force 16 32 (.force 24 36 (.force 28 20 (.force 25 19 (.fork 13 14 49)))))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_24800000402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_124000000402,
     True.intro⟩

public theorem win_1089_4208010 : Winning 29 0x1089 0x4208010 :=
  nodePacked 38 1 false
    [(0x3000002, .force 6 9 (.force 22 54 (.force 37 52 (.force 36 39 (.force 41 60 (.force 45 33 (.force 44 35 (.force 47 46 (.fork 32 40 42))))))))),
    (0xe000e080e2004, .force 6 9 (.force 22 54 (.force 37 52 (.force 60 41 (.force 44 28 (.force 40 20 (.fork 36 32 39))))))),
    (0xfff0ff9170d04f60, .force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))]
    [16, 31, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_124000000018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_24800000018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_24000400018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000024000000018,
     True.intro⟩

public theorem win_1089_4208020 : Winning 29 0x1089 0x4208020 :=
  nodePacked 37 1 false
    [(0xeca6dd9729966d16, .force 9 6 (.force 22 52 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x248204842080240, .force 22 52 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))))),
    (0x1101000010000000, .force 2 1 (.force 8 4 (.force 22 52 (.force 42 62 (.force 25 59 (.force 38 51 (.fork 6 9 54))))))),
    (0x20000000000, .force 6 9 (.force 8 4 (.force 22 52 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62)))))))]
    [16, 22, 31, 52] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_842000000021,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_62000000021,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_42100000021,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_2000042000000021,
     True.intro⟩

public theorem win_1089_4208040 : Winning 29 0x1089 0x4208040 :=
  nodePacked 51 1 false
    [(0x4000000004006, .force 4 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 37 52 (.force 39 36 (.force 23 55 (.fork 43 47 63))))))))),
    (0xfff0ffd17bd02b30, .force 17 34 (.force 1 2 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600060400, .force 19 35 (.force 25 38 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))),
    (0x80000, .force 4 8 (.force 17 34 (.force 1 2 (.force 49 33 (.force 25 38 (.force 37 13 (.force 22 52 (.force 60 41 (.force 54 57 (.force 44 28 (.force 40 20 (.force 32 36 (.fork 48 16 50))))))))))))),
    (0x800000000, .force 2 1 (.force 34 17 (.force 25 38 (.force 50 18 (.force 49 48 (.force 37 13 (.force 22 52 (.force 42 62 (.fork 8 4 59)))))))))]
    [16, 31, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_8004000020081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_8004400000081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_8004000001081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_8004002000081,
     True.intro⟩

public theorem win_1089_4208100 : Winning 29 0x1089 0x4208100 :=
  nodePacked 37 1 false
    [(0xeca6dd9729966c36, .force 9 6 (.force 22 52 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x8004012080240, .force 2 1 (.force 22 52 (.force 42 62 (.force 32 47 (.force 41 60 (.force 40 43 (.force 36 44 (.fork 48 16 24)))))))),
    (0x10000800400000, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 49 (.force 38 51 (.force 39 36 (.force 23 55 (.force 63 43 (.force 29 46 (.force 45 61 (.fork 41 33 57))))))))))),
    (0x1341220040000000, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 49 (.force 22 52 (.force 19 28 (.fork 51 35 38)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_842000004001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20900a_42100004001,
     True.intro⟩

public theorem win_1089_4208200 : Winning 29 0x1089 0x4208200 :=
  nodePacked 38 1 false
    [(0x2002, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 4 5 8)))))),
    (0xe000e080e0004, .force 4 8 (.force 6 5 (.force 22 54 (.force 60 41 (.force 20 40 (.fork 52 36 37)))))),
    (0xfdf0fd9170d04d70, .force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x200000001000000, .force 4 8 (.force 6 5 (.force 22 54 (.force 25 51 (.force 60 41 (.fork 28 19 44)))))),
    (0x2000000, .force 4 8 (.force 6 5 (.force 22 54 (.force 37 52 (.force 36 39 (.force 41 60 (.force 44 35 (.force 32 40 (.fork 48 16 24))))))))),
    (0x20000000000, .force 4 8 (.force 6 5 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 52 36 37))))))))]
    [16, 31, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_124000000408,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_24800000408,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_24000400408,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000024000000408,
     True.intro⟩

public theorem win_1089_4210002 : Winning 29 0x1089 0x4210002 :=
  nodePacked 31 2 false
    [(0xdffffdff7bdeec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_20084200800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_100000084200800,
     True.intro⟩

public theorem win_1089_4218000 : Winning 29 0x1089 0x4218000 :=
  nodePacked 31 1 false
    [(0xfffeffdf7bde6c06, .force 6 9 (.fork 4 5 8))]
    [4, 5, 6, 8, 9, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_84204001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_84200401,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_84200041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_84202001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_84200201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_40084200001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_8000000084200001,
     True.intro⟩

public theorem win_1089_4400210 : Winning 29 0x1089 0x4400210 :=
  nodePacked 51 1 false
    [(0x4007040600030006, .force 35 19 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0xbff0fbf1bbb0ed60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 15 11 (.force 39 27 (.force 23 55 (.force 25 38 (.force 21 29 (.fork 63 42 43)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_18000000080028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_18000800000028,
     True.intro⟩

public theorem win_1089_4400220 : Winning 29 0x1089 0x4400220 :=
  nodePacked 18 1 false
    [(0xc000c020a0004, .force 8 4 (.force 48 33 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))),
    (0xfff2fff0e9b0cd50, .force 48 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x110012000, .force 1 2 (.force 8 4 (.force 33 48 (.force 17 49 (.force 51 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))))))]
    [1, 33, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_2200444,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2801d_402200442),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2801d_8000002200442),
     True.intro⟩

public theorem win_1089_4400240 : Winning 29 0x1089 0x4400240 :=
  nodePacked 18 1 false
    [(0xc0004000a6026, .force 8 4 (.force 48 33 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))),
    (0xffb2ffb8fbb08d10, .force 2 1 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32))))),
    (0x1000100010000, .force 2 1 (.force 34 50 (.force 51 17 (.force 38 25 (.force 42 46 (.force 21 63 (.fork 4 8 55))))))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 34 50 (.force 17 51 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_2002200420,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_20000002200420,
     True.intro⟩

public theorem win_1089_4400300 : Winning 29 0x1089 0x4400300 :=
  nodePacked 10 1 false
    [(0xffffffffbbbb6056, .fork 15 5 11),
    (0x800, .force 2 1 (.force 5 15 (.fork 6 4 14)))]
    [5, 15, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_4400320,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_4408300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_4440300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_44400300,
     True.intro⟩

public theorem win_1089_4400600 : Winning 29 0x1089 0x4400600 :=
  nodePacked 42 1 false
    [(0x77b3fbbb9999a826, .force 8 4 (.force 25 59 (.force 51 38 (.force 21 63 (.fork 17 29 34))))),
    (0x110, .force 11 15 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 55 39 (.fork 51 25 59))))))),
    (0x44004420024040, .force 63 21 (.force 23 43 (.force 55 39 (.force 8 4 (.fork 59 25 51))))),
    (0x200000, .force 8 4 (.force 15 11 (.force 13 14 (.force 25 59 (.force 38 51 (.force 37 49 (.force 32 47 (.force 36 39 (.fork 48 16 24))))))))),
    (0x808000002000000, .force 63 21 (.force 15 11 (.force 8 4 (.force 13 14 (.force 29 46 (.force 45 61 (.force 31 47 (.fork 30 28 60)))))))),
    (0x8000000000000000, .force 2 1 (.force 8 4 (.force 25 59 (.force 51 38 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_22200000060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_222000000060,
     True.intro⟩

public theorem win_1089_4400810 : Winning 29 0x1089 0x4400810 :=
  nodePacked 51 1 false
    [(0x4, .force 17 34 (.force 25 38 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.force 37 13 (.force 41 45 (.fork 9 6 57))))))))),
    (0xbef0f9f1bbb0e760, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x3000a00090000, .force 17 34 (.force 25 38 (.force 21 29 (.force 1 2 (.force 41 61 (.fork 9 6 57)))))),
    (0x4004040000000000, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [1, 17, 18, 30, 34, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_48000000100028,
     moveForcesPacked 19 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004620020_20000020041081),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_48000000080028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_48000800000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_48000080000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1048000000000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_248000000000028,
     True.intro⟩

public theorem win_1089_4400820 : Winning 29 0x1089 0x4400820 :=
  nodePacked 41 1 false
    [(0x70bff0bfb91be406, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))),
    (0x8d00090000800110, .force 9 6 (.force 1 2 (.force 25 57 (.force 21 61 (.force 17 29 (.fork 51 34 38)))))),
    (0x240, .force 1 2 (.force 8 4 (.force 21 61 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0x200000, .force 2 1 (.force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x200000002000000, .force 1 2 (.force 4 8 (.force 21 61 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x40004000000000, .force 1 2 (.force 21 61 (.force 42 63 (.force 8 4 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 21 55 (.fork 1 2 61))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_44400000210,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_444000000210,
     True.intro⟩

public theorem win_1089_4400840 : Winning 29 0x1089 0x4400840 :=
  nodePacked 38 1 false
    [(0x7677b1bb919be626, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880080000200110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000008000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x440420000000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))]
    [18, 30, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22200000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22004000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_100022000000820,
     True.intro⟩

public theorem win_1089_4400a00 : Winning 29 0x1089 0x4400a00 :=
  nodePacked 25 1 false
    [(0x7677b1bb919be466, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x88804c0028200010, .force 2 1 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))),
    (0x4400000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))))]
    [8, 18, 30, 41, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_44000b0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_444000a0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_44400a0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_20044000a0,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209811_80000000044001a0),
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_100000044000a0,
     True.intro⟩

public theorem win_1089_4400c00 : Winning 29 0x1089 0x4400c00 :=
  nodePacked 42 1 false
    [(0x7677b9bb1908e266, .force 8 4 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59))))),
    (0x880000000000110, .force 9 6 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x8004402030000, .force 1 2 (.force 8 4 (.force 21 63 (.force 41 61 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x80004000a0900000, .force 2 1 (.force 8 4 (.force 25 59 (.force 51 38 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50)))))))),
    (0x200000, .force 2 1 (.force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29)))))))))]
    [18, 30, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_222000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_2220000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_220004000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_100220000000a0,
     True.intro⟩

public theorem win_1089_4402010 : Winning 29 0x1089 0x4402010 :=
  nodePacked 18 1 false
    [(0xc000000020002, .force 11 15 (.force 9 6 (.force 8 10 (.force 48 33 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x4, .force 11 15 (.force 9 6 (.force 48 33 (.force 16 32 (.force 19 17 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 10 56))))))))),
    (0xfff2fff0e9b0cf60, .force 48 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x1000100010000, .force 2 1 (.force 9 6 (.force 15 11 (.force 34 50 (.force 51 17 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))),
    (0x400080000, .force 2 1 (.force 11 15 (.force 9 6 (.force 8 10 (.force 48 33 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))))))),
    (0x812000000, .force 2 1 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32))))),
    (0x200000000, .force 2 1 (.force 11 15 (.force 9 6 (.force 8 10 (.force 34 50 (.force 17 51 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4402040 : Winning 29 0x1089 0x4402040 :=
  nodePacked 38 1 false
    [(0x7777bbbb999bce26, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880440000000110, .force 2 1 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))),
    (0x200000, .force 8 4 (.force 11 15 (.force 9 10 (.force 25 51 (.force 42 59 (.force 46 34 (.force 41 57 (.force 43 40 (.fork 63 23 29))))))))),
    (0x2000000, .force 15 11 (.force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x20000000, .force 8 4 (.force 11 15 (.force 9 10 (.force 25 51 (.force 42 59 (.force 46 34 (.force 41 57 (.force 43 40 (.fork 63 21 23))))))))),
    (0x8000400000000, .force 15 11 (.force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000024,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22200000024,
     True.intro⟩

public theorem win_1089_4408010 : Winning 29 0x1089 0x4408010 :=
  nodePacked 63 1 false
    [(0x7776331319186f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x888088c82830000, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x444020200000, .force 6 9 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [18, 30, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8808000000240000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8088000000240000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8008000000240001,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8008040000240000,
     True.intro⟩

public theorem win_1089_4408020 : Winning 29 0x1089 0x4408020 :=
  nodePacked 21 1 false
    [(0x7f32f30fb31b2e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8080088000800110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x4c001008004040, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [18, 30, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4448020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_44408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_2004408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000004408020,
     True.intro⟩

public theorem win_1089_4408040 : Winning 29 0x1089 0x4408040 :=
  nodePacked 38 1 false
    [(0x77763b9b39996e26, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8880800080200110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x440400020000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [18, 30, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22200000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22000400028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000022000000028,
     True.intro⟩

public theorem win_1089_4408100 : Winning 29 0x1089 0x4408100 :=
  nodePacked 48 1 false
    [(0xe0046000a4006, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 5 9)))))),
    (0xfff0ffb8fbb02e70, .force 18 33 (.force 2 1 (.force 16 32 (.force 34 50 (.fork 17 19 51)))))]
    [16, 18, 32] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 5 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082ed0080_1000003c128028))))),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_28004000080008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_28004020000008,
     True.intro⟩

public theorem win_1089_4408200 : Winning 29 0x1089 0x4408200 :=
  nodePacked 25 1 false
    [(0x7776bb1b919b6c66, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8880448028200110, .force 2 1 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))),
    (0x4400000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57))))))))),
    (0x8000000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44)))))))))))))]
    [18, 30, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_44400028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_4440028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_20004400028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_1000000004400028,
     True.intro⟩

public theorem win_1089_4440200 : Winning 29 0x1089 0x4440200 :=
  nodePacked 30 1 false
    [(0xffbfffbfbbbb6006, .force 4 8 (.force 5 6 (.fork 15 10 11))),
    (0x40000000000150, .force 15 11 (.force 10 5 (.force 13 14 (.force 45 60 (.force 29 61 (.force 63 46 (.fork 31 28 47))))))),
    (0x4000000420, .force 15 11 (.force 8 4 (.force 14 13 (.force 1 2 (.force 60 45 (.force 28 44 (.force 29 31 (.fork 46 62 63))))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200050,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200041,
     True.intro⟩

public theorem win_1089_4440800 : Winning 29 0x1089 0x4440800 :=
  nodePacked 30 1 false
    [(0xfefffdffbbbbe006, .force 6 9 (.fork 4 5 8)),
    (0x100, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 4 15))))]
    [4, 5, 6, 9, 10, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200810,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200410,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200210,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200050,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200030,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_4022200010,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_80000022200010,
     True.intro⟩

public theorem win_1089_4442000 : Winning 29 0x1089 0x4442000 :=
  nodePacked 30 1 false
    [(0xffffffffbbbbcc06, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 15 11 (.force 10 5 (.force 60 45 (.force 28 44 (.force 29 31 (.force 20 40 (.force 46 63 (.force 14 62 (.fork 6 2 9))))))))),
    (0x260, .force 15 11 (.force 8 4 (.force 60 45 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_4448000 : Winning 29 0x1089 0x4448000 :=
  nodePacked 30 1 false
    [(0xfffeffdfbbbb6c06, .force 6 9 (.fork 4 5 8)),
    (0x10, .force 6 9 (.force 2 1 (.force 14 10 (.force 46 62 (.force 63 29 (.force 23 43 (.force 42 21 (.force 38 34 (.force 55 39 (.fork 51 25 59))))))))))]
    [5, 6, 8, 9, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200401,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200201,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200081,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_22200041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_40022200001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8000000022200001,
     True.intro⟩

public theorem win_1089_8400012 : Winning 29 0x1089 0x8400012 :=
  nodePacked 63 2 false
    [(0x57773133d50de764, .force 42 21 (.force 46 29 (.force 38 34 (.force 23 43 (.force 55 39 (.fork 51 25 59)))))),
    (0x800000000800, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x288842cc22020000, .force 43 23 (.force 15 11 (.force 5 10 (.force 21 42 (.force 37 53 (.force 31 47 (.fork 26 16 48))))))),
    (0xb00000, .force 46 29 (.force 15 11 (.force 5 10 (.force 14 13 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x40000000000, .force 46 29 (.force 6 9 (.force 15 11 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x80000000000, .force 46 29 (.force 9 6 (.force 42 21 (.force 38 34 (.force 25 51 (.force 8 59 (.fork 11 10 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8400042 : Winning 29 0x1089 0x8400042 :=
  nodePacked 38 2 false
    [(0x7777bbbbf59dee24, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8080440400200110, .force 15 11 (.force 13 14 (.force 25 51 (.force 37 49 (.force 36 39 (.fork 48 24 26)))))),
    (0x8000002020000, .force 15 11 (.force 14 13 (.force 4 8 (.force 21 55 (.force 26 50 (.force 31 16 (.fork 63 42 47))))))),
    (0x800000000000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 51 25 (.fork 34 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8400810 : Winning 29 0x1089 0x8400810 :=
  nodePacked 17 1 false
    [(0x2, .force 51 34 (.force 19 35 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 48 32 37)))))))))),
    (0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 21 29 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))),
    (0xf7f4f7f0f7b0e760, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x9000d000d0000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x2000200000000, .force 1 2 (.force 51 34 (.force 25 38 (.force 21 29 (.force 35 19 (.force 41 61 (.fork 9 6 57)))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21089_80008400810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21089_800000008400810,
     True.intro⟩

public theorem win_1089_8400820 : Winning 29 0x1089 0x8400820 :=
  nodePacked 51 1 false
    [(0x3000b000d0006, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0xf7f4f7f0f7b0e750, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_4044000000000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_444000000000018,
     True.intro⟩

public theorem win_1089_8400840 : Winning 29 0x1089 0x8400840 :=
  nodePacked 38 1 false
    [(0x7777b3bbf59de026, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8080440000200710, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x8000400020000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_82008000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_800082000000820,
     True.intro⟩

public theorem win_1089_8400c00 : Winning 29 0x1089 0x8400c00 :=
  nodePacked 51 1 false
    [(0x77b7b3bbd59de226, .force 8 4 (.force 17 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0x8040444022200050, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x100, .force 9 6 (.force 38 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))),
    (0x20000, .force 4 8 (.force 9 6 (.force 38 25 (.force 21 55 (.force 2 1 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))),
    (0x400000000, .force 4 8 (.force 9 6 (.force 38 25 (.force 55 21 (.force 23 39 (.fork 63 43 59))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_40c4000000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_4c4000000000008,
     True.intro⟩

public theorem win_1089_10480800 : Winning 29 0x1089 0x10480800 :=
  nodePacked 25 1 false
    [(0xffffffffedb7e006, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 1 2 (.force 9 6 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x660, .force 38 51 (.force 8 4 (.force 42 59 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_10488000 : Winning 29 0x1089 0x10488000 :=
  nodePacked 25 1 false
    [(0xffffffffedb76c06, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 1 2 (.force 9 6 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x260, .force 38 51 (.force 8 4 (.force 42 59 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_12408000 : Winning 29 0x1089 0x12408000 :=
  nodePacked 19 1 false
    [(0xfdfffdffedb76c06, .force 6 9 (.fork 4 5 8)),
    (0x200020000000370, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_40408010 : Winning 29 0x1089 0x40408010 :=
  nodePacked 41 1 false
    [(0xe000440000024006, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 56 8 (.fork 26 11 27)))))))))),
    (0xd9d99bf99992920, .force 1 2 (.force 9 6 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x262000000000640, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))))),
    (0x20200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 38 51 (.force 35 44 (.force 39 36 (.force 43 47 (.fork 23 55 63)))))))))),
    (0x2000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 42 63 (.force 40 43 (.force 37 53 (.force 47 32 (.force 45 33 (.force 44 46 (.fork 60 20 28))))))))))),
    (0x4000000000, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57)))))))))))]
    [18, 26, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_440400001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_444000001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_440020001800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_8000440000001800,
     True.intro⟩

public theorem win_1089_40408020 : Winning 29 0x1089 0x40408020 :=
  nodePacked 21 1 false
    [(0x6f37d30fb31b6e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8080088000800110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x48003008000040, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [18, 26, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_40448020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_44408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_200040408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000000040408020,
     True.intro⟩

public theorem win_1089_40408040 : Winning 29 0x1089 0x40408040 :=
  nodePacked 38 1 false
    [(0x67779b3f91996e26, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880448028200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x20000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 19 25)))))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [18, 26, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_202200000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_22200000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_2200040028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1002200000028,
     True.intro⟩

public theorem win_1089_40408100 : Winning 29 0x1089 0x40408100 :=
  nodePacked 18 1 false
    [(0xe0004000a0004, .force 6 9 (.force 4 5 (.force 48 33 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))),
    (0xeff0dff8bfb06e70, .force 48 33 (.force 2 1 (.force 16 32 (.force 34 50 (.fork 17 19 51))))),
    (0x1000100010000, .force 2 1 (.force 34 50 (.force 51 17 (.force 38 25 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9))))))))]
    [1, 33, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_20201804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_420201800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_400020201800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_8000000020201800,
     True.intro⟩

public theorem win_1089_40408200 : Winning 29 0x1089 0x40408200 :=
  nodePacked 18 1 false
    [(0xe0004000a2026, .force 4 8 (.force 48 33 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))),
    (0xeff0dff8bfb04d50, .force 48 33 (.force 2 1 (.force 16 32 (.force 34 50 (.fork 17 19 51))))),
    (0x1000100010000, .force 2 1 (.force 4 8 (.force 34 50 (.force 51 17 (.force 38 25 (.force 21 55 (.fork 42 46 63))))))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 34 50 (.force 17 51 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_400020201400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_8000000020201400,
     True.intro⟩

public theorem win_1089_40440800 : Winning 29 0x1089 0x40440800 :=
  nodePacked 26 1 false
    [(0xffffffffbbbbe006, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 58 (.force 21 63 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))))]
    [5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_d00402,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_d00042,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_d00202,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_d00022,
     True.intro⟩

public theorem win_1089_40442000 : Winning 29 0x1089 0x40442000 :=
  nodePacked 26 1 false
    [(0xffffffffbbbbcc06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 48 37 (.force 24 36 (.force 25 27 (.force 16 32 (.force 21 31 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_40448000 : Winning 29 0x1089 0x40448000 :=
  nodePacked 26 1 false
    [(0xefffdfffbbbb6c06, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 6 9 (.force 2 1 (.force 10 14 (.force 42 58 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))))))),
    (0x20, .force 9 6 (.force 8 4 (.force 11 10 (.force 41 56 (.force 25 57 (.force 59 42 (.fork 27 24 43)))))))]
    [6, 9, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_d00041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_d00201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_10000d00001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_1000000000d00001,
     True.intro⟩

public theorem win_1089_44400200 : Winning 29 0x1089 0x44400200 :=
  nodePacked 18 1 false
    [(0xffbfffbfbbbb6006, .force 4 8 (.force 5 6 (.fork 15 10 11))),
    (0x40004000008d70, .force 48 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_44400800 : Winning 29 0x1089 0x44400800 :=
  nodePacked 18 1 false
    [(0xfefffdffbbbbe006, .force 6 9 (.fork 4 5 8)),
    (0x770, .force 2 1 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32)))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_40022200100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_800000022200100,
     True.intro⟩

public theorem win_1089_44402000 : Winning 29 0x1089 0x44402000 :=
  nodePacked 18 1 false
    [(0xffffffffbbbbcc06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 48 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_44408000 : Winning 29 0x1089 0x44408000 :=
  nodePacked 18 1 false
    [(0xeffedfdfbbbb6c06, .force 6 9 (.fork 4 5 8)),
    (0x2000000370, .force 48 33 (.force 2 1 (.force 16 32 (.force 34 50 (.fork 17 19 51)))))]
    [45, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_400022201000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_8000022201000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_8000000022201000,
     True.intro⟩

public theorem win_1089_80408010 : Winning 29 0x1089 0x80408010 :=
  nodePacked 63 1 false
    [(0x6240020000000246, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x1dbfb9bb5d9d6d20, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x402020000, .force 43 23 (.force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x200000, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x400020000000, .force 42 21 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x44000000000, .force 46 29 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_80408020 : Winning 29 0x1089 0x80408020 :=
  nodePacked 51 1 false
    [(0x77377bbb5d9d6e06, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x8c0004022200150, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 4 8 (.force 9 6 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))),
    (0x40000000000, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_404400000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_44400000018,
     True.intro⟩

public theorem win_1089_80408040 : Winning 29 0x1089 0x80408040 :=
  nodePacked 48 1 false
    [(0x6eae7eae6eae6e26, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1110011011100110, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [38, 47, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4400008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_404400000088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4400000888,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44400000088,
     True.intro⟩

public theorem win_1089_80408100 : Winning 29 0x1089 0x80408100 :=
  nodePacked 51 1 false
    [(0x80002, .force 6 9 (.force 5 4 (.force 17 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 48 50 (.force 36 24 (.force 32 16 (.fork 42 47 63))))))))))),
    (0x7002b04040004, .force 38 25 (.force 6 9 (.force 34 17 (.force 4 5 (.force 42 46 (.fork 21 55 63)))))),
    (0x7ff07fd07bb16e70, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 1 2 (.force 6 9 (.force 4 5 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44)))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_20404400000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_20044400000008,
     True.intro⟩

public theorem win_1089_80408200 : Winning 29 0x1089 0x80408200 :=
  nodePacked 51 1 false
    [(0x77377bbb5d9d6c26, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x8c0044022200150, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10404400000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10044400000008,
     True.intro⟩

end TicTacToe.Qubic
