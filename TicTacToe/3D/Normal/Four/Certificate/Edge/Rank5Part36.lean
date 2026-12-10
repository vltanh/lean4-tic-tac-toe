module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_206200200_222080008000 : Winning 28 0x206200200 0x222080008000 :=
  nodePacked 63 0 false
    [(0xc00040000000d01, .force 29 17 (.force 12 46 (.force 3 6 (.force 48 18 (.fork 24 27 36))))),
    (0x63ffd9dd39df70fe, .force 42 0 (.force 10 58 (.fork 8 11 59)))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2002a41000_20004440a000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2002a41000_100000004440a000,
     True.intro⟩

public theorem win_206200200_1000222000008000 : Winning 28 0x206200200 0x1000222000008000 :=
  nodePacked 30 0 false
    [(0xefffdddd099c7df7, .force 29 17 (.fork 31 16 28)),
    (0x20020008, .force 22 18 (.force 20 23 (.force 28 19 (.fork 16 24 31)))),
    (0x90010000, .force 17 29 (.force 1 49 (.force 18 22 (.force 3 48 (.force 0 2 (.force 12 6 (.fork 51 34 38)))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200200_1000222000408000,
     True.intro⟩

public theorem win_206200400_1040020040008 : Winning 28 0x206200400 0x1040020040008 :=
  nodePacked 41 0 false
    [(0xfcfef9fdd9dbf0f7, .force 9 57 (.fork 11 8 56)),
    (0x300000000000b00, .force 1 61 (.force 49 17 (.fork 37 13 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200400_401000000060008 : Winning 28 0x206200400 0x401000000060008 :=
  nodePacked 0 1 false
    [(0x7bfe7bfd79d07bd6, .force 63 42 (.force 15 5 (.fork 31 16 47))),
    (0x8020, .force 63 42 (.force 16 31 (.force 24 27 (.force 20 28 (.force 60 40 (.force 61 62 (.force 41 1 (.force 11 56 (.fork 9 8 57))))))))),
    (0x800000080000, .force 16 31 (.force 27 24 (.force 63 42 (.force 15 5 (.force 51 39 (.force 55 59 (.fork 38 4 12))))))),
    (0x40080000000, .force 15 5 (.force 27 24 (.force 51 39 (.force 12 38 (.force 8 4 (.force 9 11 (.force 13 14 (.force 37 49 (.fork 41 45 57)))))))))]
    [16, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200401_401000000070008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200401_8401000000060008,
     True.intro⟩

public theorem win_206200400_401000020040008 : Winning 28 0x206200400 0x401000020040008 :=
  nodePacked 63 0 false
    [(0x7bfe7bfd59da7bd6, .force 0 42 (.force 15 5 (.fork 31 16 47))),
    (0x800080008020, .force 24 27 (.force 42 0 (.force 8 59 (.force 56 40 (.fork 11 9 41))))),
    (0x10000, .force 27 24 (.force 0 42 (.force 15 5 (.force 51 39 (.force 55 59 (.fork 38 4 12)))))),
    (0x40000000000, .force 27 24 (.force 31 16 (.force 15 47 (.force 51 39 (.force 55 59 (.fork 38 4 12))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5004428000_9008440000001,
     True.intro⟩

public theorem win_206200400_421000000040008 : Winning 28 0x206200400 0x421000000040008 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 27 24 (.force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 11 56 (.force 59 43 (.force 51 55 (.force 15 39 (.force 45 37 (.fork 60 30 54))))))))))),
    (0x7bde7bfd79da7bd6, .force 0 42 (.force 15 5 (.fork 31 16 47))),
    (0x800080018020, .force 17 29 (.force 0 42 (.force 51 34 (.force 55 59 (.fork 38 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200400_8401000000040008 : Winning 28 0x206200400 0x8401000000040008 :=
  nodePacked 53 0 false
    [(0x7bdcb7ddd959cbd5, .force 17 29 (.force 37 5 (.fork 49 1 13))),
    (0x2400020023002, .force 37 5 (.force 41 45 (.force 9 57 (.fork 11 8 56)))),
    (0x2000000020, .force 17 29 (.force 1 49 (.force 41 61 (.force 9 57 (.fork 11 8 56)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240600200_1001000041048,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2240600200_1000001041048,
     True.intro⟩

public theorem win_206300000_1000001440008 : Winning 28 0x206300000 0x1000001440008 :=
  nodePacked 12 0 false
    [(0x20020005, .force 16 31 (.force 38 51 (.force 4 55 (.force 36 52 (.force 37 39 (.force 41 45 (.force 9 57 (.force 1 61 (.fork 13 5 49))))))))),
    (0x1e00200000e882, .force 29 17 (.force 63 46 (.force 0 42 (.force 8 4 (.force 60 40 (.force 28 44 (.fork 31 16 30))))))),
    (0xefe0fd9dd8890770, .force 17 29 (.force 49 1 (.force 13 37 (.force 14 15 (.fork 38 50 51))))),
    (0x4000000000, .force 16 31 (.force 17 29 (.force 1 49 (.force 41 61 (.force 56 11 (.force 57 9 (.force 59 58 (.force 8 42 (.force 0 4 (.force 60 40 (.fork 51 34 54)))))))))))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206301000_1020001440008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206301000_1001000001440008,
     True.intro⟩

public theorem win_206300000_1020000440008 : Winning 28 0x206300000 0x1020000440008 :=
  nodePacked 60 0 false
    [(0xeffefdfd608afff7, .force 16 31 (.fork 24 27 28)),
    (0x99010000, .force 17 29 (.force 0 40 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206300000_1001000000440008 : Winning 28 0x206300000 0x1001000000440008 :=
  nodePacked 41 0 false
    [(0xceecfdfdd989fff5, .force 17 29 (.fork 1 49 61)),
    (0x2012000020020002, .force 56 11 (.force 16 31 (.fork 24 27 28)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_200a600040_800c00000b000,
     True.intro⟩

public theorem win_206300000_8001000000840008 : Winning 28 0x206300000 0x8001000000840008 :=
  nodePacked 43 0 false
    [(0x7bdef7fd6042fff7, .force 24 27 (.fork 16 28 31)),
    (0x99090000, .force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 42 40 (.force 58 10 (.fork 59 8 56)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_120a600000_1000001041208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_120a600000_1000001041048,
     True.intro⟩

public theorem win_206300000_8021000000040008 : Winning 28 0x206300000 0x8021000000040008 :=
  nodePacked 58 0 false
    [(0x7bdef7fd604afff7, .force 24 27 (.fork 16 28 31)),
    (0x80099010000, .force 23 22 (.force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.fork 56 11 59))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20a600040_1000001041208,
     True.intro⟩

public theorem win_206300000_8401000000040008 : Winning 28 0x206300000 0x8401000000040008 :=
  nodePacked 53 0 false
    [(0x7bdef7fd604afff7, .force 24 27 (.fork 16 28 31)),
    (0x80099010000, .force 23 22 (.force 37 5 (.force 49 13 (.fork 17 1 29))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20a600200_1000001041048,
     True.intro⟩

public theorem win_206402000_8000222000040000 : Winning 28 0x206402000 0x8000222000040000 :=
  nodePacked 51 0 false
    [(0x7ff7dd0df0bb0fff, .force 27 24 (.force 15 39 (.fork 12 14 38))),
    (0xd000005000, .force 27 24 (.force 19 28 (.force 23 31 (.force 35 3 (.force 34 32 (.force 17 0 (.fork 21 20 29))))))),
    (0x9008000, .force 19 28 (.force 35 3 (.force 34 32 (.force 17 0 (.force 38 12 (.force 50 14 (.fork 49 1 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206402000_8000222000080000 : Winning 28 0x206402000 0x8000222000080000 :=
  nodePacked 38 0 false
    [(0x7ff3dd9df9b70fff, .force 14 50 (.fork 12 15 51)),
    (0x8000000001000, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58))))),
    (0x400000000c000, .force 6 54 (.force 12 51 (.force 3 9 (.fork 18 30 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206500000_1000000041048 : Winning 28 0x206500000 0x1000000041048 :=
  nodePacked 9 0 false
    [(0xfffefffde0a2edb7, .force 24 27 (.fork 28 16 19)),
    (0x18090000, .force 21 23 (.force 41 57 (.force 1 61 (.fork 17 29 49))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206500200_1000001041048,
     True.intro⟩

public theorem win_206500000_1000000041208 : Winning 28 0x206500000 0x1000000041208 :=
  nodePacked 6 0 false
    [(0xfffefffde0a2edb7, .force 24 27 (.fork 28 16 19)),
    (0x18090000, .force 21 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206500040_1000001041208,
     True.intro⟩

public theorem win_206500000_1000001041008 : Winning 28 0x206500000 0x1000001041008 :=
  nodePacked 36 0 false
    [(0x5, .force 4 52 (.force 21 23 (.force 17 29 (.force 1 49 (.force 41 61 (.force 38 55 (.fork 37 39 45))))))),
    (0x20222002, .force 52 4 (.force 37 7 (.force 41 45 (.force 9 57 (.force 11 56 (.force 38 39 (.force 6 54 (.force 14 50 (.fork 10 2 8))))))))),
    (0x10, .force 21 23 (.force 17 29 (.force 49 1 (.force 37 13 (.force 38 39 (.force 14 50 (.force 45 41 (.force 6 54 (.force 28 19 (.force 2 10 (.force 62 42 (.force 46 30 (.force 31 16 (.force 47 44 (.force 63 15 (.force 61 60 (.fork 53 5 57))))))))))))))))),
    (0x7fecb7cdd809cc20, .force 21 23 (.force 17 29 (.force 52 4 (.force 49 1 (.fork 37 7 13))))),
    (0x180, .force 4 52 (.force 21 23 (.force 17 29 (.force 49 1 (.force 37 13 (.fork 38 39 55)))))),
    (0x8000480000800000, .force 52 4 (.force 37 7 (.force 41 45 (.force 49 13 (.force 1 17 (.force 61 21 (.fork 57 9 53))))))),
    (0x2000000000, .force 21 23 (.force 4 52 (.force 16 31 (.force 17 29 (.force 1 49 (.force 41 61 (.force 38 55 (.force 44 35 (.force 40 32 (.force 0 60 (.force 56 11 (.fork 42 43 63)))))))))))),
    (0x2000000000000, .force 21 23 (.force 52 4 (.force 37 7 (.force 41 45 (.force 9 57 (.force 5 53 (.force 61 1 (.force 39 38 (.force 17 29 (.force 11 56 (.force 8 10 (.force 59 42 (.force 43 27 (.force 47 35 (.force 31 16 (.force 63 15 (.force 51 55 (.force 60 62 (.fork 0 34 40))))))))))))))))))),
    (0x10000000000000, .force 21 23 (.force 17 29 (.force 49 1 (.force 37 13 (.force 38 39 (.force 14 50 (.force 45 41 (.force 5 53 (.force 6 54 (.force 55 4 (.force 2 10 (.force 62 42 (.force 46 30 (.force 31 16 (.force 47 44 (.force 63 15 (.force 60 61 (.force 51 59 (.fork 0 34 40)))))))))))))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1206420000_1000001041208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1206420000_1000001041048,
     True.intro⟩

public theorem win_206500000_1000008041008 : Winning 28 0x206500000 0x1000008041008 :=
  nodePacked 9 0 false
    [(0x5dfcb5ed5001edf5, .force 21 23 (.force 17 29 (.force 41 57 (.fork 1 49 61)))),
    (0x2002000000000002, .force 21 23 (.force 41 57 (.force 37 45 (.force 52 7 (.force 53 5 (.force 55 54 (.fork 4 36 38))))))),
    (0x80004800a00a0000, .force 41 57 (.force 37 45 (.force 13 49 (.force 1 5 (.fork 21 23 61))))),
    (0xa00000, .force 41 57 (.force 37 45 (.force 7 52 (.force 13 49 (.force 5 1 (.force 6 4 (.force 38 54 (.force 35 44 (.force 32 34 (.force 47 42 (.fork 39 36 43))))))))))),
    (0x200020000000000, .force 19 28 (.force 21 23 (.force 17 29 (.force 49 1 (.force 37 13 (.force 52 7 (.force 53 5 (.force 55 54 (.fork 4 36 38)))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206500200_1000009041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206500200_1001008041008,
     True.intro⟩

public theorem win_206500000_1001001040008 : Winning 28 0x206500000 0x1001001040008 :=
  nodePacked 12 0 false
    [(0x80044a400000115, .force 21 23 (.force 17 29 (.force 1 49 (.force 28 19 (.force 41 61 (.force 44 60 (.fork 38 35 51))))))),
    (0xe000000000002, .force 21 23 (.force 16 31 (.force 29 17 (.force 63 46 (.force 0 42 (.force 60 40 (.fork 28 19 44))))))),
    (0x77f0b309d809eee0, .force 21 23 (.force 17 29 (.force 1 49 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63))))))),
    (0x20000, .force 19 28 (.force 21 23 (.force 31 16 (.force 38 51 (.force 4 55 (.force 0 8 (.force 63 42 (.force 15 47 (.fork 14 13 50))))))))),
    (0x8000080020a00000, .force 28 19 (.force 44 60 (.force 38 51 (.force 35 41 (.force 34 32 (.force 42 46 (.force 50 14 (.force 54 6 (.fork 58 10 62))))))))),
    (0x4000000000, .force 19 28 (.force 21 23 (.force 29 17 (.force 31 16 (.force 63 46 (.force 15 47 (.force 13 14 (.force 37 49 (.fork 45 41 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206500000_8001000000840008 : Winning 28 0x206500000 0x8001000000840008 :=
  nodePacked 43 0 false
    [(0x7bdef7fd6022fff7, .force 24 27 (.fork 28 16 19)),
    (0x10000, .force 27 24 (.force 11 59 (.force 41 56 (.force 37 45 (.force 52 7 (.force 36 4 (.force 39 38 (.force 47 35 (.fork 42 32 40))))))))),
    (0x90080000, .force 27 24 (.force 11 59 (.force 41 56 (.force 40 42 (.force 37 45 (.force 52 7 (.force 36 4 (.force 44 32 (.fork 38 35 39)))))))))]
    [24, 27, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_120c600000_1000001841008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_120c600000_1000001141008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_120c600000_1000001041208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_120c600000_1000001041048,
     True.intro⟩

public theorem win_206500000_8001000001040008 : Winning 28 0x206500000 0x8001000001040008 :=
  nodePacked 41 0 false
    [(0x5bdcd5cdd800cff5, .force 37 45 (.force 49 13 (.force 1 17 (.fork 21 23 61)))),
    (0x2002202020032002, .force 19 28 (.force 9 57 (.force 11 56 (.force 8 10 (.force 59 42 (.force 27 43 (.fork 23 21 31))))))),
    (0x80000080000, .force 23 21 (.force 37 45 (.force 9 57 (.force 13 49 (.force 5 1 (.force 7 52 (.force 6 4 (.force 38 54 (.fork 39 36 55))))))))),
    (0x200000, .force 37 45 (.force 49 13 (.force 57 9 (.force 1 17 (.force 52 7 (.force 36 4 (.force 38 39 (.force 44 35 (.force 32 40 (.force 6 54 (.force 14 50 (.force 2 10 (.fork 42 47 62)))))))))))))]
    [12, 23, 36, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2206200400_1008000000028021,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2206200400_1000200000028021,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2206200400_1000000400028021,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2206200400_1000010000028021,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_2206200400_1000000000128021,
     True.intro⟩

public theorem win_206500000_8001000010040008 : Winning 28 0x206500000 0x8001000010040008 :=
  nodePacked 37 0 false
    [(0x200001, .force 7 52 (.force 24 27 (.force 41 45 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58))))))),
    (0x2080020022226, .force 23 21 (.force 7 52 (.force 27 24 (.force 39 55 (.force 51 15 (.fork 38 12 36)))))),
    (0x7bdcf7ddc909ddd0, .force 49 13 (.force 17 1 (.fork 21 23 29)))]
    [23, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206500000_8001000010840008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206500000_8021000010040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206500000_8401000010040008,
     True.intro⟩

public theorem win_206500000_8021000000040008 : Winning 28 0x206500000 0x8021000000040008 :=
  nodePacked 58 0 false
    [(0x7bd6f7e56802eff7, .force 28 19 (.force 16 24 (.fork 21 23 31))),
    (0x8001890291000, .force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43))))),
    (0x1000000, .force 23 21 (.force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.force 19 28 (.fork 27 31 43))))))),
    (0x80000000000, .force 23 21 (.force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.force 19 28 (.fork 27 24 31)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20c600040_1000001041208,
     True.intro⟩

public theorem win_206500000_8401000000040008 : Winning 28 0x206500000 0x8401000000040008 :=
  nodePacked 53 0 false
    [(0x7bdef7fde022fff7, .force 24 27 (.fork 28 16 19)),
    (0x80000010000, .force 23 21 (.force 19 28 (.fork 27 24 31))),
    (0x80000, .force 24 27 (.force 16 28 (.fork 21 23 31))),
    (0x8000000, .force 28 19 (.force 16 24 (.fork 21 23 31)))]
    [23, 24, 28] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20c600200_1000001041048,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20c600200_1000000841048,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20c600200_1000080041048,
     True.intro⟩

public theorem win_20c008001_b000000020002 : Winning 28 0x20c008001 0xb000000020002 :=
  nodePacked 50 2 false
    [(0x208195c, .force 10 5 (.force 42 58 (.force 38 14 (.force 34 46 (.force 35 32 (.force 41 44 (.force 40 43 (.force 60 20 (.fork 45 30 37))))))))),
    (0xfff0ff95f1f50080, .force 14 38 (.force 10 5 (.force 6 2 (.force 12 13 (.force 9 3 (.fork 8 4 11)))))),
    (0x200, .force 25 24 (.force 14 38 (.force 12 13 (.force 5 10 (.force 8 4 (.force 59 42 (.force 11 43 (.force 41 56 (.force 3 7 (.force 45 37 (.fork 60 22 30))))))))))),
    (0x400, .force 14 38 (.force 25 24 (.force 12 13 (.force 8 4 (.force 59 42 (.force 11 43 (.force 41 56 (.force 3 7 (.fork 9 6 57))))))))),
    (0x4800004000, .force 25 24 (.force 10 5 (.force 42 58 (.force 8 59 (.force 63 21 (.force 47 31 (.force 9 11 (.force 37 32 (.fork 41 45 57))))))))),
    (0x2000000000, .force 14 38 (.force 25 24 (.force 12 13 (.force 8 4 (.force 59 42 (.force 11 43 (.force 41 56 (.force 3 7 (.fork 9 6 10)))))))))]
    [5, 13] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_200841a000_10000017100000,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_200841a000_1017100000,
     True.intro⟩

public theorem win_20c208000_2002002020002 : Winning 28 0x20c208000 0x2002002020002 :=
  nodePacked 13 0 false
    [(0x88c00c000000111, .force 12 14 (.force 31 16 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60)))))),
    (0x77717b1d71dc0eec, .force 14 12 (.force 38 50 (.force 51 39 (.force 55 4 (.force 63 59 (.fork 31 16 47)))))),
    (0x8000040000005000, .force 31 16 (.force 19 23 (.force 51 39 (.force 3 35 (.force 18 48 (.force 22 30 (.force 41 60 (.fork 11 7 56)))))))),
    (0x80010000, .force 14 12 (.force 38 50 (.force 51 39 (.force 55 4 (.force 59 63 (.force 11 43 (.force 3 7 (.force 41 56 (.fork 35 19 44))))))))),
    (0x800000000000, .force 14 12 (.force 38 50 (.force 51 39 (.force 55 4 (.force 63 59 (.force 31 16 (.force 19 23 (.force 35 3 (.force 34 32 (.fork 42 0 46))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c208000_2022000000020002 : Winning 28 0x20c208000 0x2022000000020002 :=
  nodePacked 57 0 false
    [(0xdddcddddf0dd5ddd, .force 25 24 (.force 41 9 (.fork 37 45 48))),
    (0x1222003002220, .force 51 39 (.force 31 16 (.force 63 47 (.force 59 55 (.force 43 11 (.fork 23 3 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c208000_2202000000020002 : Winning 28 0x20c208000 0x2202000000020002 :=
  nodePacked 53 0 false
    [(0xdddcffddf3dd7fdd, .fork 37 5 48),
    (0x1002000000020, .force 51 39 (.force 31 16 (.force 63 47 (.force 59 55 (.force 43 11 (.fork 23 3 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220001009_2002220020 : Winning 28 0x220001009 0x2002220020 :=
  nodePacked 53 1 false
    [(0x7bdcbfddddd9cfd6, .force 63 46 (.fork 48 18 58)),
    (0x40000, .force 4 8 (.force 63 46 (.force 48 58 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0x8400400000000000, .force 9 6 (.force 4 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))]
    [13, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000602104_105b,
     moveForcesPacked 63 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_6002402104_204000000d011),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000602104_121b,
     True.intro⟩

public theorem win_220001009_2002222000 : Winning 28 0x220001009 0x2002222000 :=
  nodePacked 49 1 false
    [(0x2a1002000000cec6, .force 48 18 (.force 63 46 (.force 16 32 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x40000400110, .force 48 18 (.force 63 46 (.force 53 58 (.force 57 61 (.force 51 50 (.force 54 60 (.fork 55 52 59))))))),
    (0xd5cdf9dddd9d0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000602204_105b,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000602204_114b,
     True.intro⟩

public theorem win_220001009_4002220010 : Winning 28 0x220001009 0x4002220010 :=
  nodePacked 55 1 false
    [(0x2007000104044006, .force 6 9 (.force 63 46 (.force 23 43 (.force 39 7 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))),
    (0x5770bdb0d9d1afe0, .force 18 48 (.force 2 1 (.force 34 50 (.force 35 32 (.force 63 46 (.fork 51 19 59)))))),
    (0x808020000080000, .force 9 6 (.force 1 2 (.force 5 13 (.force 63 46 (.force 23 43 (.force 7 39 (.fork 15 10 11))))))),
    (0x8000400c00000000, .force 6 9 (.force 48 18 (.force 16 32 (.force 2 1 (.force 14 10 (.force 13 15 (.force 45 61 (.force 41 37 (.force 60 22 (.force 20 40 (.fork 28 24 44)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220001009_2002002220000 : Winning 28 0x220001009 0x2002002220000 :=
  nodePacked 13 1 false
    [(0x246, .force 15 14 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))),
    (0xffddffddddddcd90, .force 1 2 (.fork 9 5 6))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220003009_2002002220020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220003009_22002002220000,
     True.intro⟩

public theorem win_220001009_20002002220000 : Winning 28 0x220001009 0x20002002220000 :=
  nodePacked 5 1 false
    [(0x20002000000c606, .force 4 8 (.force 7 6 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0xfdddfddddddd09d0, .force 1 2 (.force 13 9 (.fork 15 10 14)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220001029_20002002222000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220001029_22002002220000,
     True.intro⟩

public theorem win_220001009_80000002220010 : Winning 28 0x220001009 0x80000002220010 :=
  nodePacked 38 1 false
    [(0x7776bbb0ddd8eee6, .force 46 63 (.force 34 42 (.force 32 35 (.fork 48 16 18)))),
    (0x800000900010100, .force 2 1 (.force 18 48 (.force 34 50 (.fork 46 42 63)))),
    (0x8009440400040000, .force 6 9 (.force 2 1 (.force 14 10 (.force 13 15 (.force 22 54 (.force 45 61 (.fork 41 37 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_2260002 : Winning 28 0x220008009 0x2260002 :=
  nodePacked 41 2 false
    [(0xefefdddddd907774, .force 7 11 (.force 37 45 (.fork 22 52 60))),
    (0x10002000000880, .force 5 10 (.force 60 22 (.force 30 45 (.force 28 31 (.force 12 44 (.force 46 63 (.fork 14 13 62))))))),
    (0x1000200000400000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 26 56 (.force 42 58 (.force 38 50 (.force 34 46 (.fork 35 32 44))))))))))]
    [16, 19] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_222009001_e22000002000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_222009001_722000002000,
     True.intro⟩

public theorem win_220008009_2260020 : Winning 28 0x220008009 0x2260020 :=
  nodePacked 30 1 false
    [(0x2fdf8fdd09d00fd6, .force 28 31 (.force 60 45 (.force 12 44 (.force 46 63 (.fork 14 13 62))))),
    (0x5000700004007000, .force 1 2 (.force 7 11 (.force 31 28 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0x90000000, .force 1 2 (.force 7 11 (.force 45 60 (.force 13 61 (.force 12 14 (.force 4 8 (.force 37 41 (.force 22 52 (.force 63 46 (.force 23 43 (.force 39 55 (.force 36 38 (.fork 48 24 26))))))))))))),
    (0x8000000000000000, .force 28 31 (.force 60 45 (.force 12 44 (.force 4 8 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))))]
    [16, 19, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260008009_2270020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260008009_22e0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260008009_2002260020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260008009_20000002260020,
     True.intro⟩

public theorem win_220008009_2260040 : Winning 28 0x220008009 0x2260040 :=
  nodePacked 19 1 false
    [(0x77f7777551507736, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x800000004010800, .force 5 10 (.force 51 35 (.force 27 39 (.force 31 23 (.force 30 28 (.force 45 60 (.force 13 61 (.fork 1 2 9)))))))),
    (0x8000888088800000, .force 2 1 (.force 5 10 (.force 11 7 (.force 35 51 (.force 32 34 (.force 48 16 (.force 26 37 (.force 41 56 (.force 38 44 (.force 14 50 (.force 13 12 (.force 45 61 (.fork 60 22 30)))))))))))))]
    [7, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_22600c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_802260040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_8000002260040,
     True.intro⟩

public theorem win_220008009_2260200 : Winning 28 0x220008009 0x2260200 :=
  nodePacked 41 1 false
    [(0xfefeddddd9d07576, .force 11 7 (.force 37 45 (.fork 26 48 56))),
    (0x101202004000880, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 12 (.force 38 34 (.force 6 54 (.fork 10 5 14)))))))))]
    [16, 19] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_222009001_e22000000200,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_222009001_722000000200,
     True.intro⟩

public theorem win_220008009_2260400 : Winning 28 0x220008009 0x2260400 :=
  nodePacked 19 1 false
    [(0x7777f37555517276, .force 11 7 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))),
    (0x800040000000900, .force 51 35 (.force 27 39 (.force 31 23 (.force 30 28 (.force 45 60 (.force 13 61 (.force 12 14 (.fork 63 46 47)))))))),
    (0x8080088088800000, .force 2 1 (.force 11 7 (.force 35 51 (.force 32 34 (.force 48 16 (.force 26 37 (.force 41 56 (.force 22 60 (.force 38 44 (.force 50 14 (.force 54 6 (.fork 62 42 58))))))))))))]
    [7, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_2260480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_802260400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_8000002260400,
     True.intro⟩

public theorem win_220008009_2260800 : Winning 28 0x220008009 0x2260800 :=
  nodePacked 30 1 false
    [(0x2726, .force 31 28 (.force 60 45 (.force 63 47 (.force 46 12 (.fork 62 14 61))))),
    (0xfffdffd9dd050d0, .force 5 10 (.force 45 60 (.force 13 61 (.fork 1 2 9)))),
    (0x3000200000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 31 28 (.force 63 47 (.fork 12 6 46)))))),
    (0xc000000000000000, .force 1 2 (.force 5 10 (.force 45 60 (.fork 13 9 61))))]
    [16, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260008009_2270800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260008009_22e0800,
     True.intro⟩

public theorem win_220008009_2270000 : Winning 28 0x220008009 0x2270000 :=
  nodePacked 19 1 false
    [(0x7777f37551507676, .force 11 7 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))),
    (0x88880c8808800080, .force 1 2 (.force 5 10 (.force 13 9 (.force 45 61 (.force 41 37 (.fork 60 22 30)))))),
    (0x900, .force 1 2 (.force 5 10 (.force 51 35 (.force 27 39 (.force 31 23 (.force 30 28 (.force 45 60 (.fork 13 9 61))))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_6270000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220088009_82270000,
     True.intro⟩

public theorem win_220008009_22e0000 : Winning 28 0x220008009 0x22e0000 :=
  nodePacked 16 1 false
    [(0xeeeedddcc0907776, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.fork 41 45 60))))),
    (0x80, .force 1 2 (.force 5 10 (.force 13 9 (.force 45 61 (.force 41 37 (.fork 60 22 30)))))),
    (0x800, .force 48 32 (.force 37 26 (.force 2 1 (.force 10 5 (.force 14 6 (.force 13 12 (.fork 45 41 61))))))),
    (0x111122210d000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [22, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220018009_26e0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220018009_122e0000,
     True.intro⟩

public theorem win_220008009_4002220010 : Winning 28 0x220008009 0x4002220010 :=
  nodePacked 55 1 false
    [(0x2000020000006726, .force 7 11 (.force 23 39 (.force 63 43 (.force 48 18 (.force 53 58 (.force 52 54 (.fork 37 22 26))))))),
    (0x2000000840, .force 2 1 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.force 63 59 (.force 47 31 (.fork 43 23 39)))))))),
    (0x24000004000080, .force 1 2 (.force 5 10 (.force 13 9 (.force 45 61 (.force 60 30 (.fork 41 22 37)))))),
    (0xdf53fd9dd9dd0000, .force 11 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2008604002_800c00000b000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2008604002_800800200b000,
     True.intro⟩

public theorem win_220008009_4002221000 : Winning 28 0x220008009 0x4002221000 :=
  nodePacked 51 1 false
    [(0xff76bbb0cd906fe6, .force 35 19 (.force 32 34 (.fork 48 16 18))),
    (0x440010410000, .force 18 48 (.force 2 1 (.force 34 50 (.fork 35 19 32)))),
    (0x1000d000c0000, .force 1 2 (.force 5 10 (.force 13 9 (.force 45 61 (.force 41 37 (.fork 60 22 30))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002600810_1000220000008088,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002600810_1000020040008088,
     True.intro⟩

public theorem win_220008009_40002220100 : Winning 28 0x220008009 0x40002220100 :=
  nodePacked 59 1 false
    [(0x4002000000007276, .force 48 18 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52))))),
    (0x880, .force 2 1 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.force 39 27 (.force 47 43 (.fork 63 31 55)))))))),
    (0x400002004400400, .force 11 7 (.force 27 43 (.force 51 39 (.force 2 1 (.force 18 48 (.force 34 50 (.fork 35 19 32))))))),
    (0xb3fdfbddd99d0000, .force 1 2 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_1000002220002 : Winning 28 0x220008009 0x1000002220002 :=
  nodePacked 41 2 false
    [(0xeffedddd8d057ff4, .force 60 22 (.fork 45 30 37)),
    (0x1000000050d80000, .force 5 10 (.force 45 37 (.force 13 61 (.force 12 14 (.force 7 11 (.fork 6 4 9)))))),
    (0x202000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 22 60 (.force 38 54 (.force 35 44 (.force 32 34 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_1000002220020 : Winning 28 0x220008009 0x1000002220020 :=
  nodePacked 37 1 false
    [(0xefeedddddd9d7756, .force 7 11 (.force 41 45 (.fork 22 52 60))),
    (0x10000000400880, .force 45 41 (.force 61 13 (.force 60 30 (.force 63 62 (.force 47 31 (.fork 46 12 44)))))),
    (0x200000000000, .force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60)))))))),
    (0x1000000000000000, .force 1 2 (.force 45 41 (.force 13 61 (.force 12 14 (.force 63 46 (.force 47 31 (.force 43 23 (.force 35 39 (.fork 32 34 42)))))))))]
    [41] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_22020b001_8000222002004020),
     True.intro⟩

public theorem win_220008009_1000002220040 : Winning 28 0x220008009 0x1000002220040 :=
  nodePacked 63 1 false
    [(0x7776773d55557726, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x88888c088880890, .force 12 46 (.force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_1000002220200 : Winning 28 0x220008009 0x1000002220200 :=
  nodePacked 41 1 false
    [(0xeffedddd8d057df6, .force 60 22 (.fork 45 30 37)),
    (0x1000000050d80000, .force 2 1 (.force 45 37 (.force 13 61 (.force 14 12 (.fork 10 5 6))))),
    (0x2000000000, .force 7 11 (.force 2 1 (.force 60 22 (.force 45 30 (.force 13 61 (.force 14 12 (.fork 10 5 6))))))),
    (0x200000000000, .force 11 7 (.force 10 5 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_1000002220400 : Winning 28 0x220008009 0x1000002220400 :=
  nodePacked 63 1 false
    [(0xfde9ddd9d9d0b92, .force 12 46 (.force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))),
    (0x7020622040407064, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_1000002220800 : Winning 28 0x220008009 0x1000002220800 :=
  nodePacked 45 1 false
    [(0xeffedddd9d9d77f6, .force 60 30 (.fork 41 22 37)),
    (0x1000022040400000, .force 13 61 (.force 1 2 (.fork 5 9 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_8004002220000 : Winning 28 0x220008009 0x8004002220000 :=
  nodePacked 12 1 false
    [(0xf7f7fbbddddd6006, .force 4 8 (.force 5 10 (.fork 6 7 9))),
    (0x800040000000fe0, .force 13 14 (.force 45 61 (.force 48 18 (.fork 37 26 41))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220009009_8004002220010,
     True.intro⟩

public theorem win_220008009_80004002220000 : Winning 28 0x220008009 0x80004002220000 :=
  nodePacked 4 1 false
    [(0xff77ffbddddd6306, .force 5 10 (.fork 7 6 11)),
    (0x8000000000ce0, .force 12 8 (.force 13 14 (.force 45 61 (.force 48 18 (.fork 37 26 41)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220008019_80004002221000,
     True.intro⟩

public theorem win_220008009_800000002220100 : Winning 28 0x220008009 0x800000002220100 :=
  nodePacked 42 1 false
    [(0xf3defbddd9d07ad6, .force 10 5 (.force 48 18 (.fork 26 37 58))),
    (0x4210000040d0020, .force 7 11 (.force 2 1 (.force 22 62 (.force 37 52 (.fork 41 45 60))))),
    (0x2000000400, .force 2 1 (.force 22 62 (.force 18 48 (.force 30 26 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220008009_800040002220000 : Winning 28 0x220008009 0x800040002220000 :=
  nodePacked 8 1 false
    [(0xf7fffbfddddd7056, .force 11 7 (.fork 10 5 9)),
    (0xea0, .force 12 4 (.force 13 14 (.force 45 61 (.force 48 18 (.fork 37 26 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224208000_8222000010000 : Winning 28 0x224208000 0x8222000010000 :=
  nodePacked 63 0 false
    [(0x500000001, .force 17 25 (.force 12 46 (.force 1 49 (.force 13 14 (.force 9 5 (.force 3 6 (.force 23 43 (.force 22 20 (.fork 18 30 48))))))))),
    (0x77730098d9de0eee, .force 0 42 (.force 12 46 (.force 4 8 (.force 38 55 (.fork 14 13 50))))),
    (0x880094002002110, .force 31 47 (.force 30 28 (.force 22 18 (.force 42 0 (.force 58 10 (.force 62 2 (.fork 46 12 14))))))),
    (0x4500000005000, .force 47 31 (.force 42 0 (.force 58 10 (.force 48 53 (.force 3 18 (.force 43 23 (.force 11 7 (.force 27 59 (.fork 25 17 24))))))))),
    (0x40000000000, .force 12 46 (.force 14 13 (.force 38 50 (.force 4 55 (.force 0 8 (.force 10 5 (.force 2 6 (.force 1 3 (.fork 17 25 49))))))))),
    (0x800000000000, .force 17 25 (.force 49 1 (.force 42 0 (.force 46 12 (.force 38 34 (.force 10 58 (.force 14 50 (.force 62 30 (.fork 2 6 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224208000_8222080000000 : Winning 28 0x224208000 0x8222080000000 :=
  nodePacked 42 0 false
    [(0x7bf7d9dd5bdf7bde, .force 10 58 (.fork 0 5 63)),
    (0x400000000000420, .force 25 17 (.force 59 8 (.force 27 24 (.force 11 43 (.force 3 7 (.force 18 48 (.force 22 30 (.force 2 62 (.fork 0 1 63))))))))),
    (0x8000000000000000, .force 25 17 (.force 27 24 (.force 10 58 (.force 0 5 (.force 59 8 (.force 11 43 (.force 3 7 (.force 2 1 (.force 22 62 (.fork 18 30 48))))))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_6022048000_8000044402001,
     True.intro⟩

public theorem win_224600000_8002000040020002 : Winning 28 0x224600000 0x8002000040020002 :=
  nodePacked 37 0 false
    [(0x6ffc5ddd1b907ff5, .force 48 15 (.force 3 18 (.fork 41 45 60))),
    (0x1001a200800d8008, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224600000_8002000080020002 : Winning 28 0x224600000 0x8002000080020002 :=
  nodePacked 38 0 false
    [(0x7f0d7f0d5b0d7f2d, .force 23 20 (.force 55 4 (.force 7 39 (.force 54 6 (.fork 52 37 53))))),
    (0xb000b000900090, .force 18 30 (.force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58))))),
    (0x40000000000040, .force 23 20 (.force 55 4 (.force 7 39 (.force 18 30 (.force 48 3 (.fork 37 15 52))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442600000_1004000010041004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2442600000_1004100010040004,
     True.intro⟩

public theorem win_242600000_1000000041048 : Winning 28 0x242600000 0x1000000041048 :=
  nodePacked 9 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 41 57 (.force 1 61 (.force 13 5 (.fork 37 45 49))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242600200_1000001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242600200_1001000041048,
     True.intro⟩

public theorem win_242600000_1000000041208 : Winning 28 0x242600000 0x1000000041208 :=
  nodePacked 6 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242600040_1000001041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242600040_1001000041208,
     True.intro⟩

public theorem win_242600000_1000000061008 : Winning 28 0x242600000 0x1000000061008 :=
  nodePacked 16 0 false
    [(0x7ffef7edac00edb7, .force 20 23 (.fork 28 19 24)),
    (0x80000, .force 31 26 (.force 20 23 (.fork 28 24 29))),
    (0x8000080000900000, .force 28 19 (.fork 31 26 29))]
    [6, 9, 24, 28, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_1000000061048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_1000000061208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_1000001061008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_1000010061008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_1001000061008,
     True.intro⟩

public theorem win_242600000_1000001041008 : Winning 28 0x242600000 0x1000001041008 :=
  nodePacked 36 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 41 45 (.force 9 57 (.fork 1 13 61)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120a600000_1000001041208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120a600000_1000001041048,
     True.intro⟩

end TicTacToe.Qubic
