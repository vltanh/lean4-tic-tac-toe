module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004220008_20002480001 : Winning 28 0x2004220008 0x20002480001 :=
  nodePacked 28 1 false
    [(0x790efd0e60047506, .force 5 53 (.force 15 48 (.force 7 11 (.force 4 6 (.force 16 31 (.force 38 55 (.force 20 24 (.fork 36 39 52)))))))),
    (0x4d000c100000890, .force 5 53 (.force 16 31 (.force 24 20 (.force 48 15 (.force 33 18 (.force 1 49 (.force 9 13 (.fork 12 6 36)))))))),
    (0x20000000000040, .force 16 31 (.force 24 20 (.force 48 15 (.force 36 12 (.force 33 18 (.force 38 39 (.force 49 1 (.fork 50 14 51)))))))),
    (0x8000000080010000, .force 5 53 (.force 48 15 (.force 33 18 (.force 1 49 (.force 9 13 (.force 12 6 (.force 36 24 (.force 38 39 (.force 4 55 (.force 52 20 (.fork 60 44 56))))))))))),
    (0x1009900000, .force 5 53 (.force 15 48 (.force 7 11 (.force 4 6 (.force 38 55 (.force 14 50 (.force 12 13 (.force 60 44 (.force 30 45 (.fork 31 16 29))))))))))]
    [5, 9, 15, 48, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004381000_4012400021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004381000_4012400041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004381000_4012408001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004381000_1004012400001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004381000_40004012400001,
     True.intro⟩

public theorem win_2004220008_20012400001 : Winning 28 0x2004220008 0x20012400001 :=
  nodePacked 19 1 false
    [(0xfdfffddf6990fdf6, .fork 16 18 31),
    (0x80050000, .force 48 15 (.force 51 35 (.force 50 49 (.force 38 14 (.force 55 4 (.force 63 59 (.fork 53 5 58)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042a0008_20012400201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042a0008_200020012400001,
     True.intro⟩

public theorem win_2004220008_200020002400001 : Winning 28 0x2004220008 0x200020002400001 :=
  nodePacked 9 1 false
    [(0xfdfefddd699079d6, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x280040420, .force 12 6 (.force 15 48 (.force 7 11 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 55 4 23))))))),
    (0x18000, .force 5 53 (.force 6 12 (.force 4 7 (.force 38 55 (.force 1 13 (.force 14 50 (.force 10 2 (.force 42 58 (.force 32 47 (.force 34 46 (.fork 33 35 49))))))))))),
    (0x1000000000000, .force 5 53 (.force 12 6 (.force 13 1 (.force 15 14 (.force 7 11 (.force 16 31 (.force 19 18 (.force 51 35 (.force 39 27 (.force 38 36 (.fork 55 4 23)))))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220208_200020002480001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220208_200020012400001,
     True.intro⟩

public theorem win_2004220080_20002040201 : Winning 28 0x2004220080 0x20002040201 :=
  nodePacked 57 1 false
    [(0xfd0ffd0ff989ed06, .force 5 53 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x1000100058, .force 48 15 (.force 52 22 (.force 60 56 (.force 54 51 (.fork 53 5 55))))),
    (0xe000c000001020, .force 15 48 (.force 3 11 (.force 22 52 (.force 23 20 (.force 63 43 (.fork 31 16 47)))))),
    (0x400000, .force 5 53 (.force 48 15 (.force 4 6 (.force 38 55 (.force 50 14 (.force 51 49 (.force 60 54 (.force 52 56 (.fork 36 20 39))))))))),
    (0x10000000000000, .force 5 53 (.force 15 48 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 63 59 (.fork 31 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220080_200020002040001 : Winning 28 0x2004220080 0x200020002040001 :=
  nodePacked 9 1 false
    [(0x100010001ec0e, .force 22 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0xfddefddef9d80110, .force 15 48 (.force 3 11 (.force 12 6 (.force 13 14 (.fork 5 1 53))))),
    (0x20000000001060, .force 15 48 (.force 3 11 (.force 22 52 (.force 23 20 (.force 63 43 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220200_200020002010001 : Winning 28 0x2004220200 0x200020002010001 :=
  nodePacked 38 1 false
    [(0x200e00020000f002, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))),
    (0xddd0fd9df9dc0ddc, .force 48 15 (.force 5 53 (.force 1 13 (.force 49 33 (.fork 50 14 51))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 15 48 (.force 32 47 (.force 51 27 (.force 46 34 (.force 63 59 (.force 12 29 (.fork 3 6 11))))))))))))))),
    (0x20000000000000, .force 48 15 (.force 50 14 (.force 49 51 (.force 33 1 (.force 3 18 (.force 12 6 (.fork 36 24 39)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400040_444000008088,
     True.intro⟩

public theorem win_2004221000_8044402000000 : Winning 28 0x2004221000 0x8044402000000 :=
  nodePacked 46 0 false
    [(0x73d6bb9bd9dd6edf, .force 53 5 (.force 63 29 (.fork 48 15 58))),
    (0x8420000020000020, .force 16 31 (.force 15 48 (.force 14 13 (.force 30 62 (.fork 18 19 22))))),
    (0x1000000008000, .force 29 63 (.force 31 16 (.force 28 30 (.force 44 60 (.force 45 47 (.force 61 13 (.fork 41 1 33)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2426000001_8000444000200010,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2426000001_8080444000200000,
     True.intro⟩

public theorem win_2004221000_8404402000000 : Winning 28 0x2004221000 0x8404402000000 :=
  nodePacked 42 0 false
    [(0x8420000000000421, .force 16 31 (.force 48 15 (.force 47 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 18 19 30))))))),
    (0x7bd6bb9bf9dd6bde, .force 5 53 (.force 10 58 (.fork 0 15 63))),
    (0x1000000008000, .force 0 63 (.force 8 4 (.force 53 5 (.force 10 58 (.force 11 9 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004222000_2044400000002 : Winning 28 0x2004222000 0x2044400000002 :=
  nodePacked 46 0 false
    [(0x77fcbb9bd9dd0efd, .force 29 25 (.force 12 63 (.fork 15 14 48))),
    (0x800000002000100, .force 15 48 (.force 12 14 (.force 63 29 (.fork 31 16 47)))),
    (0x800100000000d000, .force 25 29 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22))))),
    (0x20000000, .force 16 31 (.force 15 48 (.force 14 12 (.force 30 62 (.fork 18 19 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004222000_2444000000002 : Winning 28 0x2004222000 0x2444000000002 :=
  nodePacked 34 0 false
    [(0x262d000000008421, .force 25 29 (.force 24 27 (.force 16 31 (.force 19 18 (.fork 28 20 22))))),
    (0x59d0bb9bfbdd5bdc, .force 5 53 (.force 15 48 (.fork 0 10 51)))]
    [63] (by decide +kernel)
    ⟨moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406222000_8002444020000002),
     True.intro⟩

public theorem win_2004280004_4000044000400040 : Winning 28 0x2004280004 0x4000044000400040 :=
  nodePacked 54 0 false
    [(0x8001000000008001, .force 16 31 (.force 17 18 (.force 53 5 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x80038007000a, .force 48 15 (.force 53 5 (.force 55 52 (.force 63 58 (.force 51 59 (.force 49 50 (.fork 57 60 61))))))),
    (0x3fbe3b987b907fb0, .force 16 31 (.force 18 17 (.force 48 15 (.force 0 32 (.fork 3 1 33)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800012_80004000700040,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800012_c0004000700000,
     True.intro⟩

public theorem win_2004280004_4000044400400000 : Winning 28 0x2004280004 0x4000044400400000 :=
  nodePacked 46 0 false
    [(0x8001000000008001, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x800b0006000a, .force 53 5 (.force 31 16 (.force 27 23 (.force 48 15 (.force 63 58 (.force 12 29 (.fork 24 25 36))))))),
    (0x3fbe3b907b907fb0, .force 48 15 (.force 16 31 (.force 18 17 (.force 0 32 (.fork 3 1 33))))),
    (0x80010000, .force 15 48 (.force 5 53 (.force 0 10 (.force 1 3 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024080004_12e20000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024080004_12720000,
     True.intro⟩

public theorem win_2004280004_4000444000400000 : Winning 28 0x2004280004 0x4000444000400000 :=
  nodePacked 34 0 false
    [(0xbfbbbb9b3b90bfbb, .force 16 31 (.fork 18 17 50)),
    (0x4000080070000, .force 5 53 (.force 15 48 (.force 0 10 (.force 3 1 (.force 11 7 (.force 41 56 (.force 33 45 (.fork 35 32 51))))))))]
    [6, 14, 30, 54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400212_2200020002220000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400212_2202020002200000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400212_2220020002200000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400212_2200020022200000,
     True.intro⟩

public theorem win_2004280004_4040044000400000 : Winning 28 0x2004280004 0x4040044000400000 :=
  nodePacked 6 0 false
    [(0x1000000008001, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0xbb9abb9bbb973b9a, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x20000040004420, .force 16 31 (.force 18 17 (.force 48 15 (.force 0 32 (.fork 3 1 33)))))]
    [34, 46, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4040044400400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4040444000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4044044000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4440044000400000,
     True.intro⟩

public theorem win_2004280010_b2400000 : Winning 28 0x2004280010 0xb2400000 :=
  nodePacked 30 0 false
    [(0x8c20040000006fe3, .force 15 48 (.force 45 60 (.force 41 33 (.force 38 55 (.force 39 36 (.force 51 27 (.fork 35 3 44))))))),
    (0x73defbdf09970004, .force 5 53 (.force 6 7 (.force 15 48 (.force 0 10 (.force 12 8 (.force 13 14 (.fork 9 1 3))))))),
    (0x1000000009008, .force 5 53 (.force 6 7 (.force 38 55 (.force 14 50 (.force 46 62 (.force 42 34 (.fork 10 2 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280010_d2400000 : Winning 28 0x2004280010 0xd2400000 :=
  nodePacked 29 0 false
    [(0x40000000001, .force 48 15 (.force 38 55 (.force 36 39 (.force 12 24 (.force 63 46 (.fork 53 5 58)))))),
    (0x33debbdf09976aca, .force 5 53 (.force 15 48 (.force 0 10 (.force 63 42 (.fork 12 8 46))))),
    (0x4420000000000424, .force 15 48 (.force 38 55 (.force 14 50 (.force 12 13 (.force 0 8 (.fork 63 42 46)))))),
    (0x8800400000001100, .force 5 53 (.force 6 7 (.force 38 55 (.force 14 50 (.force 10 2 (.fork 15 0 48)))))),
    (0x1000000008000, .force 5 53 (.force 6 7 (.force 38 55 (.force 14 50 (.force 10 2 (.force 42 58 (.force 63 0 (.fork 46 12 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280040_40004000410001 : Winning 28 0x2004280040 0x40004000410001 :=
  nodePacked 41 1 false
    [(0xfe0efd9efb966606, .force 5 53 (.force 7 4 (.force 11 56 (.fork 15 3 48)))),
    (0x190000000008998, .force 33 45 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20, .force 45 33 (.force 56 11 (.force 61 1 (.force 13 29 (.force 49 25 (.force 57 53 (.force 58 59 (.force 42 10 (.force 15 48 (.force 32 47 (.force 43 40 (.force 60 30 (.force 63 62 (.force 3 23 (.fork 12 9 14))))))))))))))),
    (0x20000100001000, .force 48 15 (.force 1 61 (.force 33 45 (.force 49 17 (.force 51 50 (.fork 3 18 35))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010001,
     True.intro⟩

public theorem win_2004280040_40004000410020 : Winning 28 0x2004280040 0x40004000410020 :=
  nodePacked 41 0 false
    [(0x1, .force 45 33 (.force 56 11 (.force 61 1 (.force 13 29 (.force 49 25 (.force 57 53 (.force 58 59 (.force 42 10 (.force 15 48 (.force 32 47 (.force 43 40 (.force 60 30 (.force 63 62 (.force 3 23 (.fork 12 9 14))))))))))))))),
    (0x2006200260062402, .force 15 48 (.force 11 56 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xcfb0dd959b905b94, .force 1 61 (.force 33 45 (.force 48 15 (.force 3 18 (.force 49 17 (.fork 51 35 50)))))),
    (0x8, .force 45 33 (.force 48 15 (.force 61 1 (.force 13 29 (.force 49 25 (.force 53 57 (.force 51 50 (.force 63 58 (.force 62 60 (.force 11 56 (.force 59 55 (.force 43 27 (.fork 42 0 40))))))))))))),
    (0x1008000800000000, .force 15 48 (.force 45 33 (.force 61 1 (.force 13 29 (.force 12 14 (.force 3 9 (.fork 11 7 56)))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010020,
     True.intro⟩

public theorem win_2004280040_40004000418000 : Winning 28 0x2004280040 0x40004000418000 :=
  nodePacked 41 0 false
    [(0xdd95dd9dd9944f9d, .force 45 33 (.force 61 1 (.force 13 29 (.force 49 25 (.fork 53 5 57))))),
    (0x200020001000, .force 56 11 (.force 53 5 (.force 61 1 (.force 57 49 (.force 58 59 (.force 63 48 (.fork 42 0 10))))))),
    (0x8000202020000, .force 1 61 (.force 5 53 (.force 4 7 (.force 9 13 (.force 12 3 (.force 11 56 (.fork 8 0 10))))))),
    (0x220000000000000, .force 1 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 9 5 (.force 3 12 (.force 51 35 (.fork 48 18 50))))))))]
    [1, 5, 13, 49, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_210020002018000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_280020002018000,
     True.intro⟩

public theorem win_2004280040_40044000400004 : Winning 28 0x2004280040 0x40044000400004 :=
  nodePacked 62 0 false
    [(0x3000200170007001, .force 15 48 (.force 5 53 (.force 7 4 (.force 3 11 (.force 51 35 (.force 27 39 (.fork 31 16 23))))))),
    (0xfbe1b9a0b960fba, .force 31 16 (.force 15 48 (.force 63 47 (.force 60 61 (.force 30 45 (.force 46 14 (.fork 29 12 28))))))),
    (0x8001800000008000, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x80010000, .force 15 48 (.force 5 53 (.force 0 10 (.force 4 7 (.force 12 8 (.force 13 14 (.fork 9 1 3)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6014800004_27a0000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6014800004_22780000,
     True.intro⟩

public theorem win_2004280040_40044400400000 : Winning 28 0x2004280040 0x40044400400000 :=
  nodePacked 46 0 false
    [(0x8001000000009001, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x3fbe3b8a50146fba, .force 31 16 (.force 27 23 (.force 15 48 (.force 63 47 (.force 29 12 (.fork 25 17 24)))))),
    (0x8011ab830000, .force 15 48 (.force 5 53 (.force 7 4 (.force 3 11 (.force 12 9 (.force 14 13 (.fork 10 0 2)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024800004_27a0000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6024800004_12720000,
     True.intro⟩

public theorem win_2004280040_40444000400000 : Winning 28 0x2004280040 0x40444000400000 :=
  nodePacked 34 0 false
    [(0x1000000008001, .force 16 31 (.force 17 18 (.force 53 5 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0xadb6bb9a79906fba, .force 16 31 (.force 17 18 (.force 0 51 (.fork 48 15 32)))),
    (0x1208000002001000, .force 16 31 (.force 18 17 (.force 48 15 (.force 32 0 (.fork 33 3 35))))),
    (0x180070000, .force 5 53 (.force 7 4 (.force 15 48 (.force 3 11 (.force 0 10 (.force 9 12 (.fork 1 2 13)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420210_200020022200002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004420210_2200020022200000,
     True.intro⟩

public theorem win_2004280040_41004000410000 : Winning 28 0x2004280040 0x41004000410000 :=
  nodePacked 41 0 false
    [(0x2, .force 5 53 (.force 7 4 (.force 11 56 (.force 3 15 (.force 9 12 (.force 8 10 (.force 25 57 (.force 59 42 (.fork 27 24 43))))))))),
    (0xdf94dd9cd994cd9c, .force 1 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x8000000001200, .force 45 33 (.force 53 5 (.force 61 1 (.force 13 29 (.fork 49 25 57))))),
    (0x2002000, .force 1 61 (.force 5 53 (.force 7 4 (.force 11 56 (.force 3 15 (.force 0 2 (.force 51 35 (.force 17 34 (.fork 33 45 49))))))))),
    (0x2200220020000, .force 5 53 (.force 7 4 (.force 11 56 (.force 3 15 (.force 9 12 (.fork 1 13 61)))))),
    (0x20000000000000, .force 1 61 (.force 11 56 (.force 33 45 (.force 49 17 (.force 13 25 (.force 9 5 (.force 12 3 (.force 10 8 (.fork 14 2 15))))))))),
    (0x2000000000000000, .force 5 53 (.force 7 4 (.force 11 56 (.force 3 15 (.force 9 12 (.force 13 1 (.fork 25 49 57)))))))]
    [0, 5, 32] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_201020102010000,
     True.intro⟩

public theorem win_2004280040_50004000410000 : Winning 28 0x2004280040 0x50004000410000 :=
  nodePacked 41 0 false
    [(0xdd8ddd9dd994df9d, .force 53 5 (.force 45 33 (.force 61 1 (.force 13 29 (.fork 49 25 57))))),
    (0x2202000000002022, .force 11 56 (.force 33 45 (.force 48 15 (.force 3 18 (.force 12 9 (.force 24 36 (.force 27 25 (.force 23 31 (.fork 43 59 63))))))))),
    (0x200222020000, .force 48 15 (.force 56 11 (.force 53 5 (.force 61 1 (.force 58 63 (.fork 57 49 59))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_222020002010000,
     True.intro⟩

public theorem win_2004280040_60004000410000 : Winning 28 0x2004280040 0x60004000410000 :=
  nodePacked 41 0 false
    [(0x9, .force 1 61 (.force 11 56 (.force 33 45 (.force 49 17 (.force 13 25 (.force 9 5 (.force 10 8 (.force 14 2 (.fork 15 12 48))))))))),
    (0x68067506f0166536, .force 11 56 (.force 15 48 (.force 3 7 (.force 9 12 (.force 51 35 (.force 27 39 (.fork 25 24 57))))))),
    (0x30808980b801a80, .force 15 48 (.force 45 33 (.force 60 30 (.force 61 1 (.force 63 62 (.force 47 31 (.fork 42 0 32))))))),
    (0x9401800100008000, .force 1 61 (.force 11 56 (.force 33 45 (.force 49 17 (.force 13 25 (.force 9 5 (.force 10 8 (.force 2 14 (.fork 3 0 12)))))))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_222020002010000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_2220020002010000,
     True.intro⟩

public theorem win_2004280040_70004000400000 : Winning 28 0x2004280040 0x70004000400000 :=
  nodePacked 55 0 false
    [(0x8000800100000001, .force 48 15 (.force 31 16 (.force 27 23 (.force 25 24 (.force 17 29 (.force 49 13 (.force 51 50 (.force 3 35 (.fork 33 1 18))))))))),
    (0x37063b9a7b907fba, .force 16 31 (.force 17 18 (.force 48 15 (.force 0 32 (.force 63 42 (.fork 51 34 59)))))),
    (0x4808440400060004, .force 31 16 (.force 23 27 (.force 7 39 (.force 15 48 (.force 63 47 (.fork 3 11 43)))))),
    (0x8000, .force 31 16 (.force 27 23 (.force 25 24 (.force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.force 9 5 (.force 3 12 (.force 2 0 (.force 10 14 (.force 42 58 (.fork 8 11 59)))))))))))))]
    [16, 31, 48] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006180002_88e02000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006180002_2000088e00000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006180002_88e08000,
     True.intro⟩

public theorem win_2004280040_c0004000410000 : Winning 28 0x2004280040 0xc0004000410000 :=
  nodePacked 41 0 false
    [(0xdd1ddd9dd994df9d, .force 53 5 (.force 45 33 (.force 61 1 (.force 13 29 (.fork 49 25 57))))),
    (0x2202200222022022, .force 11 56 (.force 15 48 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_2220020002010000,
     True.intro⟩

public theorem win_2004280040_248004000400000 : Winning 28 0x2004280040 0x248004000400000 :=
  nodePacked 60 0 false
    [(0x848188010001, .force 5 53 (.force 7 4 (.force 15 48 (.force 45 30 (.force 11 3 (.fork 41 33 56)))))),
    (0x69967b1e71966f9e, .force 53 5 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 63 42 58))))),
    (0x8420000000000020, .force 31 16 (.force 15 48 (.force 30 45 (.force 29 28 (.force 27 23 (.fork 25 17 24)))))),
    (0x1000000008000, .force 5 53 (.force 31 16 (.force 27 23 (.force 25 24 (.force 29 17 (.force 28 30 (.force 12 44 (.force 9 3 (.fork 13 1 49)))))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1000400208108_80004002001011,
     transportedSparse sym55 (by decide +kernel) (by decide +kernel) win_1000400208108_88004000001011,
     True.intro⟩

public theorem win_2004280040_440004000410000 : Winning 28 0x2004280040 0x440004000410000 :=
  nodePacked 41 0 false
    [(0x300afd9ffb967707, .force 5 53 (.force 7 4 (.force 11 56 (.fork 15 3 48)))),
    (0x8b91000000008898, .force 1 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 1 61 (.force 33 45 (.force 48 15 (.force 3 18 (.force 49 17 (.fork 51 35 50))))))]
    [50, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_700020002010000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_e00020002010000,
     True.intro⟩

public theorem win_2004280040_440004080400000 : Winning 28 0x2004280040 0x440004080400000 :=
  nodePacked 41 0 false
    [(0x300afd9f7b977707, .force 5 53 (.force 7 4 (.force 11 56 (.fork 15 3 48)))),
    (0x8b91000000008898, .force 1 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 48 15 (.force 33 45 (.force 18 3 (.force 17 16 (.fork 1 49 61)))))]
    [50, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_700020082000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6014200200_e00020082000000,
     True.intro⟩

public theorem win_2004280040_444004000400000 : Winning 28 0x2004280040 0x444004000400000 :=
  nodePacked 62 0 false
    [(0x8091840100008401, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x3b007b9e7b967b9e, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x2a000000000020, .force 16 31 (.force 18 17 (.force 48 15 (.force 33 3 (.force 41 45 (.force 11 56 (.force 61 1 (.force 0 32 (.fork 63 42 60)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6014800004_4000001710000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_6014800004_1714000,
     True.intro⟩

public theorem win_2004280040_1240004000400000 : Winning 28 0x2004280040 0x1240004000400000 :=
  nodePacked 51 0 false
    [(0xedb6fd1f73167fb7, .force 31 16 (.force 27 23 (.fork 15 39 48))),
    (0x1008088818000, .force 3 35 (.force 5 53 (.force 4 7 (.force 12 9 (.force 0 8 (.force 1 2 (.force 17 34 (.force 25 29 (.fork 49 13 33)))))))))]
    [3, 41] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004421010_8000400022200001,
     moveForcesPacked 3 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004421011_8000440022200100),
     True.intro⟩

public theorem win_2004280040_4040044000400000 : Winning 28 0x2004280040 0x4040044000400000 :=
  nodePacked 2 0 false
    [(0x1000000008001, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0xbb9abb9bbb973b9a, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x20000040004420, .force 16 31 (.force 18 17 (.force 48 15 (.force 0 32 (.fork 3 1 33)))))]
    [34, 46, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4040044400400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4040444000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4044044000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280044_4440044000400000,
     True.intro⟩

public theorem win_2004280040_4440004000400000 : Winning 28 0x2004280040 0x4440004000400000 :=
  nodePacked 50 0 false
    [(0x80b0800100000421, .force 31 16 (.force 48 15 (.force 27 23 (.force 25 24 (.fork 49 13 51))))),
    (0x3b0a7b9e7b967b9a, .force 5 53 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x1000000008000, .force 16 31 (.force 17 18 (.force 53 5 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x80010000, .force 48 15 (.force 49 51 (.force 25 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))))]
    [2, 42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004422010_2000200022200002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004422010_2000220022200000,
     True.intro⟩

public theorem win_2004280040_8040004000410000 : Winning 28 0x2004280040 0x8040004000410000 :=
  nodePacked 41 0 false
    [(0x7a0efd9ffb967707, .force 5 53 (.force 7 4 (.force 11 56 (.fork 15 3 48)))),
    (0x591000000008898, .force 45 33 (.force 61 1 (.force 13 29 (.force 53 5 (.fork 49 25 57))))),
    (0x20000000000020, .force 1 61 (.force 33 45 (.force 48 15 (.force 3 18 (.force 49 17 (.fork 51 35 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280100_800060002000200 : Winning 28 0x2004280100 0x800060002000200 :=
  nodePacked 57 0 false
    [(0x1000100008001, .force 5 53 (.force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x64ee70ce68c66cee, .force 16 31 (.force 48 15 (.force 0 32 (.force 12 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))),
    (0x9110801011101010, .force 48 15 (.force 53 5 (.force 49 61 (.force 51 50 (.force 3 35 (.force 18 33 (.fork 16 17 31))))))),
    (0x80010000, .force 48 15 (.force 53 5 (.force 63 58 (.force 61 49 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014800004_22780000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014800004_27a0000,
     True.intro⟩

public theorem win_2004280100_800070002000000 : Winning 28 0x2004280100 0x800070002000000 :=
  nodePacked 43 0 false
    [(0x65fe70df71167cf7, .force 31 16 (.force 23 27 (.force 63 3 (.fork 15 47 48)))),
    (0x8001800008008008, .force 16 31 (.force 18 17 (.force 5 53 (.force 22 30 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x1000000080c10000, .force 5 53 (.force 15 48 (.force 0 10 (.force 4 12 (.force 7 6 (.force 3 11 (.force 51 35 (.force 39 27 (.fork 38 36 55)))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014020004_22780000,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6014020004_22e80000,
     True.intro⟩

public theorem win_2004280100_8000e0002000000 : Winning 28 0x2004280100 0x8000e0002000000 :=
  nodePacked 40 0 false
    [(0x8001801100009011, .force 16 31 (.force 24 56 (.force 20 28 (.force 18 17 (.fork 22 23 30))))),
    (0x74fe70ce70d664ee, .force 48 15 (.force 16 31 (.force 0 32 (.force 12 4 (.fork 24 36 56))))),
    (0x100000080010000, .force 5 53 (.force 15 48 (.force 0 10 (.force 4 12 (.force 7 6 (.force 52 22 (.fork 20 36 60))))))),
    (0x1000000, .force 5 53 (.force 15 48 (.force 0 10 (.force 20 60 (.force 31 16 (.fork 23 22 27))))))]
    [9, 11, 27, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200004_4000444000400040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200004_4000444000404000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200004_4000444040400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200004_4040444000400000,
     True.intro⟩

public theorem win_2004280100_a00060002000000 : Winning 28 0x2004280100 0xa00060002000000 :=
  nodePacked 9 0 false
    [(0x1000000008001, .force 5 53 (.force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xf0def0dff1d770de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x20000008000c20, .force 16 31 (.force 18 17 (.force 48 15 (.force 0 32 (.force 12 4 (.fork 3 6 33))))))]
    [40, 43, 56, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_a00070002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_a000e0002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_b00060002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_e00060002000000,
     True.intro⟩

public theorem win_2004280200_200020082000020 : Winning 28 0x2004280200 0x200020082000020 :=
  nodePacked 38 0 false
    [(0xfd6afd0f78470507, .force 39 36 (.force 55 4 (.force 7 23 (.force 15 48 (.force 3 11 (.force 12 6 (.fork 14 13 50))))))),
    (0x4000000006008, .force 48 15 (.force 4 55 (.force 36 39 (.force 12 24 (.force 0 8 (.force 32 16 (.fork 42 47 63))))))),
    (0x900090019008d0, .force 50 14 (.force 48 15 (.force 51 49 (.force 3 35 (.force 18 33 (.force 17 16 (.fork 34 0 2))))))),
    (0x1000000009000, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 0 63 (.force 47 32 (.force 35 43 (.force 3 51 (.force 2 1 (.fork 34 18 46))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280200_200020082008000 : Winning 28 0x2004280200 0x200020082008000 :=
  nodePacked 38 0 false
    [(0x6d0f7d0f79077d47, .force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.fork 53 5 54))))),
    (0x8000800008, .force 50 14 (.force 55 4 (.force 53 5 (.force 54 52 (.force 58 62 (.force 63 48 (.fork 42 0 10))))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 0 63 (.force 47 32 (.force 35 43 (.force 3 51 (.force 2 1 (.fork 34 18 46)))))))))))))),
    (0x1000001000500000, .force 5 53 (.force 1 13 (.force 4 55 (.force 6 7 (.force 3 12 (.force 14 50 (.fork 2 0 10))))))),
    (0x60000000000000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 6 5 (.force 14 50 (.force 10 2 (.force 8 11 (.fork 12 0 3)))))))))]
    [4, 7, 47, 52, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_11444000080000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_11444000010000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_111444000000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_11444080000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_11444010000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_1011444000000000,
     True.intro⟩

public theorem win_2004280200_200060002000100 : Winning 28 0x2004280200 0x200060002000100 :=
  nodePacked 59 0 false
    [(0x8001000000008001, .force 31 16 (.force 23 27 (.force 5 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x7576705e71567cfe, .force 31 16 (.force 27 23 (.force 15 48 (.force 63 47 (.fork 51 39 55))))),
    (0x88808188810000, .force 15 48 (.force 5 53 (.force 1 13 (.force 0 10 (.force 3 2 (.force 7 11 (.fork 6 4 12)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800012_c0004000700000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800012_80004000700040,
     True.intro⟩

public theorem win_2004280200_200070002000000 : Winning 28 0x2004280200 0x200070002000000 :=
  nodePacked 43 0 false
    [(0x88810001, .force 15 48 (.force 5 53 (.force 13 1 (.force 14 12 (.force 38 50 (.force 36 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))))))),
    (0x75fe70de71567cf6, .force 31 16 (.force 23 27 (.force 15 48 (.fork 63 3 47)))),
    (0x8001800100008008, .force 31 16 (.force 23 27 (.force 5 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800042_c0004000700000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800042_40004000700010,
     True.intro⟩

public theorem win_2004280200_2000e0002000000 : Winning 28 0x2004280200 0x2000e0002000000 :=
  nodePacked 40 0 false
    [(0x8001000000008001, .force 5 53 (.force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x65fe50de09007cfe, .force 16 31 (.force 18 17 (.force 22 30 (.force 48 15 (.force 0 32 (.fork 20 23 60)))))),
    (0x1000a001f0970000, .force 5 53 (.force 1 13 (.force 15 48 (.force 0 10 (.force 3 2 (.force 7 11 (.fork 6 4 12))))))),
    (0x400000, .force 5 53 (.force 13 1 (.force 15 48 (.force 12 14 (.force 10 0 (.force 3 6 (.fork 11 7 8)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200040_40444000400004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2414200040_4040444000400000,
     True.intro⟩

public theorem win_2004280200_201020082000000 : Winning 28 0x2004280200 0x201020082000000 :=
  nodePacked 38 0 false
    [(0xed4efd0f7907fd07, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))),
    (0x1000000000000048, .force 39 36 (.force 55 4 (.force 7 23 (.force 53 5 (.fork 52 22 54))))),
    (0x10, .force 5 53 (.force 14 50 (.force 13 1 (.force 12 15 (.force 6 3 (.force 2 10 (.force 22 54 (.force 62 42 (.fork 30 18 46))))))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 0 63 (.force 47 32 (.force 35 43 (.force 3 51 (.force 2 1 (.fork 34 18 46)))))))))))))),
    (0x400080, .force 5 53 (.force 4 55 (.force 39 36 (.force 14 50 (.force 13 1 (.force 12 15 (.force 3 6 (.force 0 8 (.force 51 35 (.force 34 17 (.fork 42 46 63))))))))))),
    (0x80009000900000, .force 5 53 (.force 14 50 (.force 13 1 (.force 12 15 (.force 6 3 (.force 7 4 (.fork 22 52 54))))))),
    (0x10000000000000, .force 5 53 (.force 39 36 (.force 14 50 (.force 13 1 (.force 12 15 (.force 6 3 (.fork 4 7 55))))))),
    (0x20000000000000, .force 36 39 (.force 14 50 (.force 4 55 (.force 52 20 (.force 7 22 (.force 6 5 (.force 3 12 (.force 11 15 (.fork 10 2 8)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280200_202020002010000 : Winning 28 0x2004280200 0x202020002010000 :=
  nodePacked 22 0 false
    [(0xfd0dfd0ff906fd4f, .force 53 5 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54))))),
    (0xc000d000900010, .force 7 52 (.force 15 48 (.force 11 3 (.force 10 8 (.fork 5 0 53))))),
    (0x100000000000a0, .force 15 48 (.force 30 18 (.force 60 45 (.force 23 20 (.force 31 27 (.force 28 29 (.force 63 47 (.force 3 43 (.fork 12 6 44)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004680200_222020002010000,
     True.intro⟩

public theorem win_2004280200_220020082000000 : Winning 28 0x2004280200 0x220020082000000 :=
  nodePacked 38 0 false
    [(0x59d0fd0770d70db7, .force 15 48 (.force 39 36 (.force 51 27 (.force 3 35 (.force 14 50 (.fork 12 6 13)))))),
    (0x9809000008, .force 4 55 (.force 14 50 (.force 15 48 (.force 12 13 (.force 0 8 (.force 10 5 (.fork 42 58 63))))))),
    (0x4000000006040, .force 39 36 (.force 55 4 (.force 7 23 (.force 15 48 (.force 3 11 (.fork 51 27 35)))))),
    (0x1000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 6 5 (.force 14 50 (.force 10 2 (.force 11 8 (.fork 15 3 48))))))))),
    (0x8409000000008000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 6 5 (.force 14 50 (.force 10 2 (.force 8 11 (.fork 12 0 3)))))))))]
    [49, 61] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_10444040004000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_4010444040000000,
     True.intro⟩

public theorem win_2004280200_222020002000000 : Winning 28 0x2004280200 0x222020002000000 :=
  nodePacked 61 0 false
    [(0x88018d0100000101, .force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 55 39 (.force 30 18 (.force 4 38 (.force 5 6 (.force 13 1 (.fork 29 28 45)))))))))),
    (0xcc70de79067472, .force 16 31 (.force 48 15 (.force 0 32 (.force 63 42 (.force 60 62 (.force 52 56 (.force 22 7 (.fork 20 23 40)))))))),
    (0x5510000000d0088c, .force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.force 5 10 (.force 13 1 (.force 29 45 (.fork 12 14 46)))))))),
    (0x8000, .force 16 31 (.force 18 17 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 6 5 (.force 12 3 (.force 0 8 (.force 32 48 (.fork 42 47 63))))))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2016800002_2000001710000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2016800002_1712000,
     True.intro⟩

public theorem win_2004280200_248020002000000 : Winning 28 0x2004280200 0x248020002000000 :=
  nodePacked 60 0 false
    [(0xedb0dd9f39906dff, .force 16 31 (.force 15 48 (.force 30 45 (.fork 18 17 22)))),
    (0x1000000008000, .force 5 53 (.force 1 13 (.force 16 31 (.force 18 17 (.force 22 30 (.force 20 23 (.force 0 40 (.force 2 3 (.fork 42 62 63))))))))),
    (0x80010000, .force 5 53 (.force 15 48 (.force 0 10 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))),
    (0x6200040460000, .force 53 5 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 63 42 58)))))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000402008018_800040000201101,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000402008018_8800040000001101,
     True.intro⟩

public theorem win_2004280200_600020002010000 : Winning 28 0x2004280200 0x600020002010000 :=
  nodePacked 38 0 false
    [(0x1098fd9ff9d60ddd, .force 5 53 (.force 14 50 (.force 13 1 (.fork 15 12 48)))),
    (0xe04700000000f002, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))),
    (0x20000000000020, .force 50 14 (.force 36 39 (.force 48 15 (.force 12 24 (.force 3 6 (.fork 51 35 49))))))]
    [56, 59] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_e44000000080,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_744000000080,
     True.intro⟩

public theorem win_2004280200_600020082000000 : Winning 28 0x2004280200 0x600020082000000 :=
  nodePacked 38 0 false
    [(0x1098fd9f79d70ddd, .force 5 53 (.force 14 50 (.force 13 1 (.fork 15 12 48)))),
    (0xe04700000000f002, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))),
    (0x20000000000020, .force 48 15 (.force 36 39 (.force 12 24 (.force 3 6 (.force 51 35 (.fork 50 14 49))))))]
    [56, 59] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_10e44000000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_10744000000000,
     True.intro⟩

public theorem win_2004280200_700020002000000 : Winning 28 0x2004280200 0x700020002000000 :=
  nodePacked 59 0 false
    [(0x8001, .force 31 16 (.force 23 27 (.force 5 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x60667d5e71567dfe, .force 31 16 (.force 27 23 (.force 15 48 (.force 63 47 (.fork 51 39 55))))),
    (0x88008008800000, .force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.fork 5 10 53))))),
    (0x1010800100000000, .force 5 53 (.force 31 16 (.force 27 23 (.force 11 43 (.force 10 8 (.fork 15 0 48)))))),
    (0x1000000000000, .force 53 5 (.force 16 31 (.force 18 17 (.force 22 30 (.force 52 7 (.force 55 54 (.force 51 63 (.force 20 23 (.fork 4 36 38))))))))),
    (0x8000000000000000, .force 31 16 (.force 27 23 (.force 53 5 (.force 15 48 (.force 51 39 (.force 11 43 (.fork 3 7 35)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800012_12001000700000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800012_10001000702000,
     True.intro⟩

public theorem win_2004280200_a00060002000000 : Winning 28 0x2004280200 0xa00060002000000 :=
  nodePacked 8 0 false
    [(0x1000000008001, .force 5 53 (.force 31 16 (.force 23 27 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xf0def0dff1d770de, .force 10 11 (.force 15 48 (.fork 5 0 53))),
    (0x20000008000c20, .force 16 31 (.force 18 17 (.force 48 15 (.force 0 32 (.force 12 4 (.fork 3 6 33))))))]
    [40, 43, 56, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_a00070002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_a000e0002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_b00060002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280300_e00060002000000,
     True.intro⟩

public theorem win_2004280200_e00020002000000 : Winning 28 0x2004280200 0xe00020002000000 :=
  nodePacked 56 0 false
    [(0xe0eef9df09907c7f, .force 16 31 (.force 18 17 (.force 22 30 (.force 52 7 (.fork 48 15 60))))),
    (0x1010000070460080, .force 5 53 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x1000000008000, .force 53 5 (.force 16 31 (.force 18 17 (.force 22 30 (.force 52 7 (.force 20 23 (.force 4 36 (.fork 55 38 54)))))))),
    (0x80010000, .force 48 15 (.force 52 60 (.force 22 7 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6012800002_81710000,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6012800002_5710000,
     True.intro⟩

public theorem win_2004280200_1240020002000000 : Winning 28 0x2004280200 0x1240020002000000 :=
  nodePacked 51 0 false
    [(0xedb6fd5f71167df7, .force 31 16 (.force 27 23 (.fork 15 39 48))),
    (0x1008088c18000, .force 3 35 (.force 5 53 (.force 1 13 (.force 2 0 (.force 6 12 (.force 14 10 (.force 38 50 (.fork 4 7 55))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006800003_1000010000700008,
     True.intro⟩

public theorem win_2004280200_2200020002010000 : Winning 28 0x2004280200 0x2200020002010000 :=
  nodePacked 38 0 false
    [(0xf00010100f003, .force 53 5 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54))))),
    (0xddd0fd8ef8d60ddc, .force 15 48 (.force 14 50 (.force 13 12 (.fork 5 1 53)))),
    (0x1000000020, .force 4 55 (.force 15 48 (.force 14 50 (.force 12 13 (.force 3 6 (.force 11 7 (.fork 8 0 10)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_4000444040000080,
     True.intro⟩

public theorem win_2004280200_2220020002000000 : Winning 28 0x2004280200 0x2220020002000000 :=
  nodePacked 49 0 false
    [(0x80010001, .force 48 15 (.force 51 50 (.force 3 35 (.force 18 33 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 63 43 59))))))))),
    (0x5dd07dda79d07dfe, .force 16 31 (.force 17 18 (.force 48 15 (.force 0 32 (.fork 51 34 50))))),
    (0x8001800100008000, .force 16 31 (.force 18 17 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 6 5 (.force 12 3 (.force 8 0 (.force 10 11 (.force 2 14 (.fork 42 58 62))))))))))))),
    (0xc000400060000, .force 31 16 (.force 23 27 (.force 15 48 (.force 63 47 (.force 3 43 (.force 22 20 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280200_8200020002010000 : Winning 28 0x2004280200 0x8200020002010000 :=
  nodePacked 38 0 false
    [(0x7d0ff50ff906fd47, .force 39 36 (.force 55 4 (.force 7 23 (.force 53 5 (.fork 52 22 54))))),
    (0x60080000400008, .force 39 36 (.force 55 4 (.force 23 7 (.force 27 31 (.fork 15 48 51))))),
    (0x900090009000b0, .force 50 14 (.force 48 15 (.force 51 49 (.force 3 35 (.force 18 33 (.force 22 30 (.fork 6 12 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280200_8200020082000000 : Winning 28 0x2004280200 0x8200020082000000 :=
  nodePacked 38 0 false
    [(0x59d87d9f79d70ddd, .force 5 53 (.force 14 50 (.force 13 1 (.fork 15 12 48)))),
    (0x2407000000007002, .force 39 36 (.force 55 4 (.force 7 23 (.force 53 5 (.fork 52 22 54))))),
    (0x800000000020, .force 15 48 (.force 39 36 (.force 51 27 (.force 3 35 (.force 14 50 (.fork 12 6 13)))))),
    (0x20000000000000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 6 5 (.force 3 12 (.fork 15 11 48)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406400010_1011444000000000,
     True.intro⟩

public theorem win_2004288000_1004002400001 : Winning 28 0x2004288000 0x1004002400001 :=
  nodePacked 51 1 false
    [(0xffb6ff1e71167fbe, .force 27 39 (.fork 31 16 23)),
    (0x8108800000, .force 16 31 (.force 3 35 (.force 11 7 (.force 17 18 (.force 41 56 (.force 33 45 (.fork 1 49 61))))))),
    (0x80000000, .force 3 35 (.force 11 7 (.force 53 5 (.force 41 56 (.force 61 1 (.force 45 33 (.force 60 30 (.fork 57 49 54))))))))]
    [6, 16, 54] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004408011_1001444000200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004408011_1011044000200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004408011_1001044400200000,
     True.intro⟩

public theorem win_20042c0000_44080400004 : Winning 28 0x20042c0000 0x44080400004 :=
  nodePacked 62 0 false
    [(0xfbc19997b907731, .force 48 15 (.force 17 16 (.force 33 3 (.force 1 49 (.fork 41 45 61))))),
    (0x2000220200000002, .force 17 16 (.force 25 29 (.force 27 24 (.force 15 48 (.force 51 39 (.force 5 53 (.fork 0 10 34))))))),
    (0x9001800000008888, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))),
    (0x2000000030000, .force 53 5 (.force 48 15 (.force 63 58 (.force 61 60 (.force 33 3 (.fork 41 1 45))))))]
    [6, 34, 46, 54] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_200c280100_a00060002010000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_200c280100_8000e0002010000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_200c280100_800070002010000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_200c280100_800060002010200,
     True.intro⟩

public theorem win_20042c0000_44080400040 : Winning 28 0x20042c0000 0x44080400040 :=
  nodePacked 54 0 false
    [(0xfbc19997b906531, .force 17 16 (.force 48 15 (.force 33 3 (.force 1 49 (.fork 41 45 61))))),
    (0x3002a20000031a02, .force 53 5 (.force 55 52 (.force 48 15 (.force 63 58 (.force 3 33 (.fork 51 35 59)))))),
    (0x8001000000008008, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))),
    (0x200000080, .force 5 53 (.force 17 16 (.force 25 29 (.force 27 24 (.force 15 48 (.force 0 10 (.fork 51 34 39)))))))]
    [2, 34, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800022_2004000700010,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800022_2004000700040,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800022_42004000700000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006800022_82004000700000,
     True.intro⟩

public theorem win_20042c0000_44480400000 : Winning 28 0x20042c0000 0x44480400000 :=
  nodePacked 46 0 false
    [(0x420000022001421, .force 48 15 (.force 33 3 (.force 17 16 (.force 1 49 (.fork 41 45 61))))),
    (0x3b9ebb9b59906b9a, .force 17 16 (.force 53 5 (.force 48 15 (.force 63 58 (.fork 29 12 25))))),
    (0x8001000000008000, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))),
    (0x30000, .force 53 5 (.force 48 15 (.force 63 58 (.force 12 29 (.force 24 36 (.force 25 27 (.force 49 13 (.force 51 50 (.fork 3 33 35)))))))))]
    [2, 6, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2454200000_4000444000410000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2454200000_40444000410000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2454200000_444000410040,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2454200000_444000410004,
     True.intro⟩

public theorem win_20042c0000_444080400000 : Winning 28 0x20042c0000 0x444080400000 :=
  nodePacked 34 0 false
    [(0x20000002031421, .force 48 15 (.force 3 33 (.force 51 35 (.fork 50 2 49)))),
    (0xbf96bb9b79906b9a, .force 17 16 (.force 0 51 (.force 5 53 (.fork 15 10 48)))),
    (0x4009000000008000, .force 2 50 (.force 17 16 (.force 53 5 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))))]
    [2, 6, 54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400230_210020002200002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400230_210020002220000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004400230_210020022200000,
     True.intro⟩

end TicTacToe.Qubic
