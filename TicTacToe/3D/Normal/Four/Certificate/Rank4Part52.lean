module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208208_2000020000000082 : Winning 29 0x208208 0x2000020000000082 :=
  nodePacked 0 2 false
    [(0xdefffdfffbdf6004, .force 10 5 (.force 8 11 (.fork 12 4 6))),
    (0x100000000001950, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208208_2000020000000802 : Winning 29 0x208208 0x2000020000000802 :=
  nodePacked 26 0 false
    [(0x8420840180010401, .force 12 6 (.force 14 13 (.force 38 50 (.force 51 25 (.force 37 48 (.fork 39 27 36)))))),
    (0x5bde79de7bde71f4, .force 31 16 (.force 63 47 (.force 42 0 (.force 58 10 (.fork 48 37 53))))),
    (0x1002000000000, .force 31 16 (.force 12 6 (.force 14 13 (.force 63 47 (.force 29 46 (.force 38 50 (.fork 25 17 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020000021 : Winning 29 0x208408 0x2020000021 :=
  nodePacked 26 1 false
    [(0x7776735e53567356, .force 7 11 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0x800000008000880, .force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 60 41 (.fork 30 18 45)))))),
    (0x8089888180890000, .force 42 58 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 56 40 41)))))),
    (0x40000000000, .force 31 16 (.force 11 7 (.force 9 8 (.force 41 56 (.force 22 60 (.force 25 57 (.force 19 28 (.fork 27 23 24))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020000022 : Winning 29 0x208408 0x2020000022 :=
  nodePacked 9 0 false
    [(0xffffffdfdfdf7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.fork 25 51 59))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2020000122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2020000822,
     True.intro⟩

public theorem win_208408_2020000024 : Winning 29 0x208408 0x2020000024 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x7bff7bdf5bde7bd2, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 42 0 (.force 43 23 (.force 26 58 (.force 41 40 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020000030 : Winning 29 0x208408 0x2020000030 :=
  nodePacked 6 0 false
    [(0xffffffdfdfdf0983, .force 14 2 (.fork 12 9 13)),
    (0x6004, .force 11 7 (.fork 9 8 12)),
    (0x200, .force 2 14 (.force 1 0 (.force 11 7 (.force 41 61 (.force 26 56 (.force 42 58 (.fork 22 60 62))))))),
    (0x1000, .force 2 14 (.force 0 1 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20200000a0 : Winning 29 0x208408 0x20200000a0 :=
  nodePacked 22 0 false
    [(0x1000010000000001, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.force 48 33 (.fork 58 42 53))))))),
    (0x6bff72df5b0e7b06, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.fork 31 16 47))))),
    (0x400800084010000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x100000, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.force 11 59 (.force 26 56 (.force 9 8 (.fork 25 24 57)))))))))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 30 18 45)))))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40400000d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_4040000070,
     True.intro⟩

public theorem win_208408_2020000120 : Winning 29 0x208408 0x2020000120 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x7bff7bde5bde7ad6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020000220 : Winning 29 0x208408 0x2020000220 :=
  nodePacked 1 0 false
    [(0x4000000000000005, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 22 60 (.force 63 47 (.fork 23 20 43))))))),
    (0xfffd1dfdf0f59d0, .force 0 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x3000220000002000, .force 0 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80000d00000, .force 0 2 (.force 41 61 (.force 42 63 (.force 26 58 (.fork 11 7 56))))),
    (0x40000000000, .force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 26 56 (.force 31 16 (.fork 63 43 47))))))),
    (0x8000000000000000, .force 2 0 (.force 11 7 (.force 41 61 (.force 26 56 (.force 42 58 (.fork 22 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020000820 : Winning 29 0x208408 0x2020000820 :=
  nodePacked 22 0 false
    [(0x1000010000000001, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 18 30 (.force 48 33 (.fork 58 42 53))))))),
    (0x63ff72df530e73d6, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.fork 31 16 47))))),
    (0xc00800088010000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x100000, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 38 44 (.force 55 4 (.fork 51 19 59)))))))))),
    (0xc0004800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020001020 : Winning 29 0x208408 0x2020001020 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x7bff7bde5bde6bd6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x400800184010000, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020004020 : Winning 29 0x208408 0x2020004020 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x7bff7bdf5bde3bd6, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x400800084010000, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2020800020 : Winning 29 0x208408 0x2020800020 :=
  nodePacked 41 0 false
    [(0xa000600000003007, .force 11 7 (.force 26 56 (.force 31 16 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0xfff90dfdf0f4bd0, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x50000d0000500000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2022000020 : Winning 29 0x208408 0x2022000020 :=
  nodePacked 1 0 false
    [(0x5, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 22 60 (.fork 23 20 43))))))),
    (0xffedffdfdd9f0010, .force 2 0 (.force 6 14 (.force 11 7 (.fork 9 8 12)))),
    (0x5bc0, .force 0 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x10000000400000, .force 2 0 (.force 6 14 (.force 9 12 (.fork 11 7 8))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20840a_2022002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20840a_2002022000020,
     True.intro⟩

public theorem win_208408_2200000021 : Winning 29 0x208408 0x2200000021 :=
  nodePacked 63 1 false
    [(0x7777555977557356, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x888000408000880, .force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))),
    (0x800080020000, .force 11 7 (.force 23 43 (.force 9 8 (.force 22 20 (.force 60 41 (.force 45 30 (.force 61 62 (.force 29 13 (.fork 12 6 46))))))))),
    (0x88000880000, .force 11 7 (.force 9 8 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62)))))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_1000000740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_1000000d40000,
     True.intro⟩

public theorem win_208408_2200000022 : Winning 29 0x208408 0x2200000022 :=
  nodePacked 9 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.fork 25 51 59))))))))]
    [8, 11, 17, 41, 45, 49] (by decide +kernel)
    ⟨moveForcesPacked 12 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209688_2200000962)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2200000822,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2200020022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_22200000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_202200000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002200000022,
     True.intro⟩

public theorem win_208408_2200000024 : Winning 29 0x208408 0x2200000024 :=
  nodePacked 22 0 false
    [(0x8400840084010001, .force 11 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x7bff51546a0e7bd2, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 42 0 58))))),
    (0x288911900000, .force 41 60 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.fork 42 0 58))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_44400000042,
     True.intro⟩

public theorem win_208408_2200000030 : Winning 29 0x208408 0x2200000030 :=
  nodePacked 22 0 false
    [(0x7000040000000047, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0xfeff1cdff0f7b00, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x100000, .force 7 11 (.force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))),
    (0x10081000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))),
    (0x8000000000000000, .force 7 11 (.force 23 20 (.force 39 55 (.force 41 60 (.force 51 27 (.force 19 35 (.force 25 28 (.force 9 57 (.fork 12 6 38)))))))))]
    [7, 41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_44000000d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_444000000c0,
     True.intro⟩

public theorem win_208408_22000000a0 : Winning 29 0x208408 0x22000000a0 :=
  nodePacked 22 0 false
    [(0x7000000000000007, .force 23 20 (.force 63 43 (.force 31 47 (.force 16 26 (.force 19 27 (.force 25 28 (.fork 17 18 29))))))),
    (0xffff1ddff0f7b00, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x100000, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.force 11 59 (.force 26 56 (.force 9 8 (.fork 25 24 57)))))))))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 45 30 (.force 0 40 (.force 2 1 (.force 6 14 (.force 38 54 (.force 42 62 (.force 46 34 (.force 44 47 (.fork 12 9 28)))))))))))]
    [4, 6, 41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_44000000d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_4400000070,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_44400000050,
     True.intro⟩

public theorem win_208408_2200000120 : Winning 29 0x208408 0x2200000120 :=
  nodePacked 41 0 false
    [(0x1, .force 11 7 (.force 1 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 40 58))))))),
    (0x2000040000000006, .force 7 11 (.force 22 60 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))))),
    (0x4ffff0ddff0f7ad0, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42))))),
    (0x90000d00000, .force 1 61 (.force 0 2 (.force 42 63 (.force 26 58 (.fork 11 7 56))))),
    (0x1000000000000000, .force 11 7 (.force 1 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 0 40))))))),
    (0x8000000000000000, .force 11 7 (.force 1 61 (.force 2 0 (.force 26 56 (.force 42 58 (.fork 22 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2200000220 : Winning 29 0x208408 0x2200000220 :=
  nodePacked 41 0 false
    [(0x1, .force 1 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 40 58))))))),
    (0x5000000000000004, .force 1 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 0 40))))))),
    (0xffff1ddff0f79d0, .force 1 61 (.force 22 60 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0x80000d00000, .force 1 61 (.force 0 2 (.force 42 63 (.force 26 58 (.fork 11 7 56))))),
    (0xa000040000000000, .force 11 7 (.force 26 56 (.force 31 16 (.force 22 60 (.force 23 20 (.force 19 27 (.force 35 51 (.force 30 18 (.fork 28 25 29)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200009_570000,
     True.intro⟩

public theorem win_208408_2200000820 : Winning 29 0x208408 0x2200000820 :=
  nodePacked 41 0 false
    [(0x80000c0000900001, .force 61 1 (.force 60 22 (.force 45 30 (.force 13 29 (.force 12 14 (.force 9 6 (.force 25 57 (.force 38 51 (.fork 44 28 35))))))))),
    (0x6000000000000006, .force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 42 0 58)))))),
    (0xffff1ddff0f73d0, .force 1 61 (.force 22 60 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0x1000000000000000, .force 1 61 (.force 0 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 38 44 (.force 55 4 (.fork 51 19 59)))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200009_40000540002,
     True.intro⟩

public theorem win_208408_2200001020 : Winning 29 0x208408 0x2200001020 :=
  nodePacked 41 0 false
    [(0xf000000000000005, .force 11 7 (.force 26 56 (.force 31 16 (.force 8 9 (.force 42 58 (.force 59 25 (.fork 43 27 40))))))),
    (0x40000000002, .force 7 11 (.force 22 60 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))))),
    (0xfffe1ddef0f6bd0, .force 1 61 (.force 22 60 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0x180010d00000, .force 1 61 (.force 0 2 (.force 42 63 (.force 26 58 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2200004020 : Winning 29 0x208408 0x2200004020 :=
  nodePacked 41 0 false
    [(0xb000040000000007, .force 11 7 (.force 9 8 (.force 25 57 (.force 17 29 (.force 26 56 (.force 16 31 (.force 19 18 (.force 51 35 (.fork 27 24 39))))))))),
    (0x4ffff0ddff0f3bd0, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42))))),
    (0x90000d00000, .force 1 61 (.force 0 2 (.force 42 63 (.force 26 58 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2200020020 : Winning 29 0x208408 0x2200020020 :=
  nodePacked 9 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.fork 25 51 59)))))))),
    (0x800, .force 6 12 (.force 2 14 (.force 1 0 (.force 41 61 (.force 57 25 (.force 60 22 (.force 30 45 (.force 51 54 (.force 19 35 (.force 27 39 (.force 31 23 (.force 26 16 (.force 58 42 (.force 59 56 (.fork 63 47 55)))))))))))))))]
    [1, 8, 41, 45, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2200020022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2200020120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_22200020020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_202200020020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002200020020,
     True.intro⟩

public theorem win_208408_22000000021 : Winning 29 0x208408 0x22000000021 :=
  nodePacked 63 1 false
    [(0x77f7451177557356, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x8081044080a0880, .force 31 47 (.force 26 16 (.force 42 58 (.force 23 43 (.force 22 20 (.force 62 2 (.force 60 61 (.fork 30 18 45)))))))),
    (0x80000800000, .force 11 7 (.force 31 47 (.force 26 16 (.force 42 58 (.force 8 9 (.force 25 59 (.force 27 24 (.force 29 17 (.force 12 46 (.fork 51 38 39)))))))))),
    (0x80000000, .force 7 11 (.force 23 43 (.force 55 39 (.force 38 4 (.force 22 20 (.force 6 54 (.force 14 2 (.fork 12 9 13)))))))),
    (0x8800000000, .force 11 7 (.force 31 47 (.force 26 16 (.force 42 58 (.force 8 9 (.force 25 59 (.force 27 24 (.fork 23 19 43)))))))),
    (0x800000000000, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.force 31 19 (.force 26 16 (.force 42 58 (.force 22 20 (.force 62 2 (.force 60 61 (.fork 30 18 45)))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_1000000740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_1000000e40000,
     True.intro⟩

public theorem win_208408_22000000022 : Winning 29 0x208408 0x22000000022 :=
  nodePacked 9 0 false
    [(0xffffddddffdf7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.fork 25 51 59))))))))]
    [8, 11, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_22000000122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_22000000822,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_22200000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_222000000022,
     True.intro⟩

public theorem win_208408_22000000024 : Winning 29 0x208408 0x22000000024 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bff59dd7bde7bd2, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 11 7 (.force 43 23 (.force 42 0 (.force 8 9 (.fork 59 25 27)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_100740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_100e40000,
     True.intro⟩

public theorem win_208408_22000000030 : Winning 29 0x208408 0x22000000030 :=
  nodePacked 2 0 false
    [(0x1, .force 6 14 (.force 11 7 (.fork 9 8 12))),
    (0xffffddddffdf2002, .force 6 14 (.force 9 12 (.fork 11 7 8))),
    (0x5140, .force 7 11 (.force 0 1 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 22 62 (.fork 18 30 33)))))))),
    (0x880, .force 6 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 26 58 (.fork 30 18 45)))))))),
    (0x200, .force 7 11 (.force 14 6 (.force 0 1 (.force 13 12 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20840c_22200000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20840c_222000000030,
     True.intro⟩

public theorem win_208408_22000000060 : Winning 29 0x208408 0x22000000060 :=
  nodePacked 42 0 false
    [(0x1, .force 7 11 (.force 26 58 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x7bff59dd7bde7b06, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x10, .force 7 11 (.force 26 58 (.force 31 16 (.fork 63 0 47)))),
    (0x400000004010000, .force 63 0 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0x80000000, .force 7 11 (.force 0 63 (.force 2 1 (.force 26 58 (.force 22 62 (.force 30 18 (.force 20 23 (.fork 60 40 45)))))))),
    (0x800000000000, .force 7 11 (.force 26 58 (.force 31 16 (.force 63 0 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))]
    [7, 33, 45, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_60000000444,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_e0000000440,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_70000000440,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_1060000000440,
     True.intro⟩

public theorem win_208408_220000000a0 : Winning 29 0x208408 0x220000000a0 :=
  nodePacked 42 0 false
    [(0x1, .force 26 58 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.force 59 8 (.fork 51 39 55)))))))),
    (0x7bef59dd7b9e7b06, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400800084010000, .force 63 0 (.force 23 43 (.force 22 20 (.force 2 62 (.force 6 14 (.force 12 9 (.force 46 29 (.fork 38 34 54))))))))]
    [4, 6, 22, 33, 45, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_60000004404,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_60000000444,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_60000400404,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_e0000000404,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_70000000404,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_4000060000000404,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_1060000000404,
     True.intro⟩

public theorem win_208408_22000000120 : Winning 29 0x208408 0x22000000120 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bff59dc7bde7ad6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 23 43 (.force 22 20 (.force 42 0 (.force 62 2 (.force 60 61 (.force 26 58 (.fork 30 18 45)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_2000000740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_2000000e40000,
     True.intro⟩

public theorem win_208408_22000000220 : Winning 29 0x208408 0x22000000220 :=
  nodePacked 13 0 false
    [(0x4000000010, .force 14 12 (.force 2 6 (.force 7 11 (.force 0 1 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 22 62 (.fork 18 30 33)))))))))),
    (0x399a9999999f0900, .force 14 12 (.force 2 6 (.force 0 1 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))),
    (0x4465400464400000, .force 14 12 (.force 2 6 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))))]
    [0, 1, 2, 6, 7, 12, 14, 25, 33, 42, 45, 57, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000000061,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000000070,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000000160,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000000260,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000002060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000000068,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000000860,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_6000400060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_7000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_46000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_e000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_40006000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209480_8000006000000060,
     True.intro⟩

public theorem win_208408_22000000820 : Winning 29 0x208408 0x22000000820 :=
  nodePacked 26 0 false
    [(0x400000000000001, .force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.force 28 29 (.fork 19 25 27))))))),
    (0x7bff59dd7bde73d6, .force 31 16 (.force 63 47 (.fork 42 0 58))),
    (0x800080010000, .force 42 58 (.force 63 0 (.force 23 43 (.force 22 20 (.force 30 18 (.force 62 2 (.fork 60 45 61)))))))]
    [33, 42, 45, 63] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_618001_d000000080100000,
     moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 47 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104210029_1062080000402)),
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_618001_b000000080100000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_618001_9000002080100000,
     True.intro⟩

public theorem win_208408_22000001020 : Winning 29 0x208408 0x22000001020 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bff59dc7bde6bd6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 11 7 (.force 43 23 (.force 42 0 (.force 8 9 (.fork 59 25 27)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_8000000740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_8000000e40000,
     True.intro⟩

public theorem win_208408_22000004020 : Winning 29 0x208408 0x22000004020 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bff59dd7bde3bd6, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 11 7 (.force 43 23 (.force 42 0 (.force 8 9 (.fork 59 25 27)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_800740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008009_800e40000,
     True.intro⟩

public theorem win_208408_22000400020 : Winning 29 0x208408 0x22000400020 :=
  nodePacked 42 0 false
    [(0x1, .force 7 11 (.force 26 58 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x7bef59dd7b9e7b56, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400800084010000, .force 0 63 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x10000000000000, .force 7 11 (.force 26 58 (.force 31 16 (.fork 63 0 47))))]
    [7, 33, 45, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_60000400404,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_e0000400400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_70000400400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000029_1060000400400,
     True.intro⟩

public theorem win_208408_22200000020 : Winning 29 0x208408 0x22200000020 :=
  nodePacked 45 0 false
    [(0xb8899dd9b992000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 42 63 (.force 26 58 (.force 22 62 (.fork 30 18 60))))))))),
    (0x7465400064040000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))))]
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 14, 17, 22, 42, 49, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000001200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000002200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000004200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000300,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000600,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000a00,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000210,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000220,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000280,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000201,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222000000204,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222020000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_222004000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_226000000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_2000222000000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_100222000000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008048_8222000000200,
     True.intro⟩

public theorem win_208408_42020000020 : Winning 29 0x208408 0x42020000020 :=
  nodePacked 22 0 false
    [(0x7777735e57077357, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))),
    (0x880, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x88088088980000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 41 60 (.fork 1 0 61)))))),
    (0x8800000000000000, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 14 2 (.fork 12 9 13)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_24840000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_124040000040,
     True.intro⟩

public theorem win_208408_42200000020 : Winning 29 0x208408 0x42200000020 :=
  nodePacked 41 0 false
    [(0x801, .force 60 22 (.force 30 45 (.force 61 1 (.force 62 63 (.force 14 46 (.force 6 2 (.fork 12 9 13))))))),
    (0x2000000000005356, .force 22 60 (.force 23 20 (.force 63 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x80, .force 22 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 38 54 (.force 35 44 (.force 12 9 (.fork 51 19 25)))))))),
    (0xdfff79dcffdf2000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200009_10002000540000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204200009_2000540080,
     True.intro⟩

public theorem win_208408_62000000020 : Winning 29 0x208408 0x62000000020 :=
  nodePacked 43 0 false
    [(0x7e775154f3577357, .force 7 11 (.force 23 63 (.force 39 55 (.force 51 27 (.fork 35 19 47))))),
    (0x180000004080000, .force 11 7 (.force 27 59 (.force 39 51 (.force 63 23 (.fork 47 31 35))))),
    (0x8000808000000, .force 7 11 (.force 23 63 (.force 55 39 (.force 38 4 (.force 22 20 (.force 6 54 (.force 14 2 (.fork 12 9 13)))))))),
    (0x8000000000, .force 11 7 (.force 27 59 (.force 23 63 (.force 19 31 (.force 51 35 (.force 22 20 (.force 9 8 (.force 25 28 (.fork 12 6 38))))))))),
    (0x8000000000000000, .force 11 7 (.force 27 59 (.force 51 39 (.force 19 35 (.force 23 31 (.force 22 20 (.force 9 8 (.force 25 28 (.fork 12 6 38)))))))))]
    [7, 11, 23, 32, 33, 45, 47] (by decide +kernel)
    ⟨moveForcesPacked 23 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204440029_1062040000404)),
     moveForcesPacked 63 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 47 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_2040080a9_2000640c02)),
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204000029_2000640400,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204000029_862000000400,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204000029_2000740000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204000029_2000e40000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204000029_2000640080,
     True.intro⟩

public theorem win_208408_82020000020 : Winning 29 0x208408 0x82020000020 :=
  nodePacked 22 0 false
    [(0x9000060000000001, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 14 2 (.fork 12 9 13))))))),
    (0x4000610200901006, .force 11 7 (.force 41 60 (.force 26 56 (.force 31 16 (.force 42 58 (.fork 63 0 47)))))),
    (0x2fff90dddf0f6bd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_202200000020 : Winning 29 0x208408 0x202200000020 :=
  nodePacked 41 0 false
    [(0x2000000000000007, .force 22 60 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.fork 23 20 43)))))),
    (0x20007bd0, .force 22 60 (.force 23 20 (.force 63 43 (.force 0 42 (.fork 1 2 61))))),
    (0xdfffdddddfdf0000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_222000000020 : Winning 29 0x208408 0x222000000020 :=
  nodePacked 33 0 false
    [(0x2, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.force 0 17 (.force 27 39 (.force 42 63 (.force 22 62 (.fork 26 30 58))))))))))))),
    (0x7bee59dc7b9a2000, .force 48 18 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 16 32 (.force 26 31 (.fork 42 58 63))))))))),
    (0x8400840080010000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))))))),
    (0x1000104040000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))))]
    [0, 2, 4, 6, 7, 8, 9, 11, 12, 14, 22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_2220000000a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000001020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000004020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_222000400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208408_10222000000020,
     True.intro⟩

public theorem win_208408_402020000020 : Winning 29 0x208408 0x402020000020 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x7bff3bdf5bde7bd6, .force 42 0 (.force 26 58 (.fork 31 16 47))),
    (0x800080000000, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_802020000020 : Winning 29 0x208408 0x802020000020 :=
  nodePacked 42 0 false
    [(0xf000400000901005, .force 26 58 (.force 11 7 (.force 8 9 (.force 41 56 (.force 43 40 (.fork 59 25 27)))))),
    (0x30000402202, .force 7 11 (.force 26 58 (.force 31 16 (.force 63 0 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0xfff38dfdf0f49d0, .force 0 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2002200000020 : Winning 29 0x208408 0x2002200000020 :=
  nodePacked 9 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))]
    [1, 8, 11, 13, 17, 25, 41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002200000022,
     moveForcesPacked 12 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209688_2002200000960)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002200000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002200002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002200020020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2002202000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2022200000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2202200000020,
     True.intro⟩

public theorem win_208408_10002020000020 : Winning 29 0x208408 0x10002020000020 :=
  nodePacked 22 0 false
    [(0x8000040000900001, .force 11 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x5000630200001006, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 42 0 58))))),
    (0x2fef98dddf0f6bd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_10002200000020 : Winning 29 0x208408 0x10002200000020 :=
  nodePacked 22 0 false
    [(0x7101840100000007, .force 11 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39)))))),
    (0xeee71dcff0f7bd0, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.fork 23 20 43))))),
    (0x8000080000900000, .force 41 60 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.fork 1 0 61))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_80044400000040,
     True.intro⟩

public theorem win_208408_10022000000020 : Winning 29 0x208408 0x10022000000020 :=
  nodePacked 23 0 false
    [(0x1400051080510011, .force 7 11 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x6bef50cd7b0e7bc6, .force 22 20 (.force 63 43 (.force 42 0 (.force 26 58 (.fork 31 16 47))))),
    (0x880004000000, .force 22 20 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.fork 42 62 63))))))),
    (0x8000000000000000, .force 7 11 (.force 22 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 25 28 (.force 17 29 (.force 0 34 (.force 2 1 (.force 6 14 (.fork 12 9 38)))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501201_80044400000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501201_80444000000040,
     True.intro⟩

public theorem win_208408_20002000000021 : Winning 29 0x208408 0x20002000000021 :=
  nodePacked 26 1 false
    [(0x7f56735673507356, .force 7 11 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))),
    (0x8000880, .force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 60 41 (.fork 30 18 45)))))),
    (0x80898089808f0000, .force 11 7 (.force 8 9 (.force 56 41 (.force 24 40 (.force 25 27 (.fork 42 58 59)))))),
    (0xc0000000000, .force 31 16 (.force 11 7 (.force 9 8 (.force 41 56 (.force 22 60 (.force 30 18 (.force 28 29 (.fork 25 19 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000000022 : Winning 29 0x208408 0x20002000000022 :=
  nodePacked 9 0 false
    [(0xffdfffdfffdf7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.fork 25 51 59))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_20002000000122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_20002000000822,
     True.intro⟩

public theorem win_208408_20002000000024 : Winning 29 0x208408 0x20002000000024 :=
  nodePacked 22 0 false
    [(0x84008c8995910001, .force 11 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 29 17 (.force 61 1 (.force 13 45 (.fork 12 6 14)))))))),
    (0x7bdf73566a0e7bd2, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 42 0 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000000041 : Winning 29 0x208408 0x20002000000041 :=
  nodePacked 26 1 false
    [(0x7706735e73567336, .force 7 11 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0x810000008000880, .force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 60 41 (.fork 30 18 45)))))),
    (0x80c9808180890000, .force 11 7 (.force 8 9 (.force 56 41 (.force 24 40 (.force 25 27 (.fork 42 58 59)))))),
    (0xc0000000000, .force 31 16 (.force 11 7 (.force 9 8 (.force 41 56 (.force 22 60 (.force 30 18 (.force 28 29 (.fork 25 19 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000000081 : Winning 29 0x208408 0x20002000000081 :=
  nodePacked 22 1 false
    [(0x9ddd0ddbb0b7b72, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 26 58 (.fork 30 18 45))))))),
    (0x6602220240000004, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 26 (.force 25 28 (.fork 17 18 29))))))),
    (0x4040000, .force 23 20 (.force 63 43 (.force 60 41 (.force 45 30 (.force 61 62 (.force 29 13 (.force 46 12 (.fork 47 31 44))))))))]
    [20, 23, 40, 42, 43, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40004000800018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40004000100018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40084000000018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40024000000018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40014000000018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_8040004000000018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1040004000000018,
     True.intro⟩

public theorem win_208408_20002000000082 : Winning 29 0x208408 0x20002000000082 :=
  nodePacked 22 0 false
    [(0x1080230200000021, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 26 (.force 25 28 (.fork 17 18 29))))))),
    (0xef5fdc5dff0f7b54, .force 20 23 (.force 60 41 (.fork 0 5 40))),
    (0x8000900000, .force 0 5 (.force 60 41 (.force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.fork 61 13 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000000084 : Winning 29 0x208408 0x20002000000084 :=
  nodePacked 22 0 false
    [(0x1080030000000071, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 26 (.force 17 18 (.fork 25 28 29))))))),
    (0xef5ffc5fff0f7b02, .force 0 5 (.force 20 23 (.fork 60 40 41))),
    (0x8000900000, .force 0 5 (.force 63 42 (.force 47 31 (.force 60 41 (.force 45 30 (.force 46 44 (.force 29 12 (.fork 61 13 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000000090 : Winning 29 0x208408 0x20002000000090 :=
  nodePacked 22 0 false
    [(0x1000020000000001, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 26 (.force 25 28 (.fork 17 18 29))))))),
    (0xef5fdc5dff0f7b06, .force 20 23 (.force 60 41 (.fork 0 5 40))),
    (0x40, .force 5 0 (.force 60 41 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 30 18 45))))))),
    (0x80218200900000, .force 41 60 (.force 1 61 (.fork 0 2 5)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_400040000000d0,
     True.intro⟩

public theorem win_208408_200020000000a0 : Winning 29 0x208408 0x200020000000a0 :=
  nodePacked 22 0 false
    [(0x7000220200000005, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 26 (.force 17 18 (.fork 25 28 29))))))),
    (0xfdfd1ddff0f7b02, .force 60 41 (.force 23 20 (.force 63 43 (.force 42 0 (.fork 62 2 61))))),
    (0x100000, .force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.force 11 59 (.force 26 56 (.force 9 8 (.fork 25 24 57)))))))))))),
    (0xc0000800000, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 9 12 (.force 54 38 (.force 51 57 (.force 34 17 (.force 50 18 (.fork 62 42 58)))))))))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_400040000000d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40004000000070,
     True.intro⟩

public theorem win_208408_200020000000c0 : Winning 29 0x208408 0x200020000000c0 :=
  nodePacked 22 0 false
    [(0x1000020000000001, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 16 26 (.force 25 28 (.fork 17 18 29))))))),
    (0xef5fdc5dff0f7b06, .force 20 23 (.force 60 41 (.fork 0 5 40))),
    (0x10, .force 5 0 (.force 60 41 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 30 18 45))))))),
    (0x80218200900000, .force 41 60 (.force 1 61 (.fork 0 2 5)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40004000000070,
     True.intro⟩

public theorem win_208408_20002000000120 : Winning 29 0x208408 0x20002000000120 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bdf7bde7bde7ad6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000000220 : Winning 29 0x208408 0x20002000000220 :=
  nodePacked 0 1 false
    [(0x7202020000500004, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xdddf1dfff0f79d0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000800000, .force 1 2 (.force 41 61 (.force 22 60 (.force 11 7 (.force 26 56 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))))),
    (0x8000000000000000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208409_20002000000222,
     True.intro⟩

public theorem win_208408_20002000000820 : Winning 29 0x208408 0x20002000000820 :=
  nodePacked 6 0 false
    [(0xffdfffdfffdf0193, .force 14 2 (.fork 12 9 13)),
    (0x2200, .force 2 14 (.force 1 0 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 55 4 (.force 39 27 (.fork 23 7 20)))))))))),
    (0x1000, .force 2 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208448_20002000000824,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208448_20002000004820,
     True.intro⟩

public theorem win_208408_20002000001020 : Winning 29 0x208408 0x20002000001020 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bdf7bde7bde6bd6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
