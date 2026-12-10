module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_201408_8000002000000060 : Winning 29 0x201408 0x8000002000000060 :=
  nodePacked 4 0 false
    [(0x107, .force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 50 14 49))))))))))),
    (0x777ed97fdd7ea80, .force 0 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x888000802080000, .force 0 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x7000120000000000, .force 38 55 (.force 0 8 (.force 2 1 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))]
    [38] (by decide +kernel)
    ⟨moveForcesPacked 0 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20140b_8000022000000224),
     True.intro⟩

public theorem win_201408_8000002000400020 : Winning 29 0x201408 0x8000002000400020 :=
  nodePacked 0 1 false
    [(0x7fefffdfff9fe006, .force 8 4 (.fork 9 6 11)),
    (0x910, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_80000020004000a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_8002002002000020,
     True.intro⟩

public theorem win_201408_8000002800000020 : Winning 29 0x201408 0x8000002800000020 :=
  nodePacked 22 0 false
    [(0x1000020000000001, .force 6 9 (.force 14 2 (.force 23 20 (.force 38 54 (.force 55 4 (.force 7 39 (.fork 15 11 13))))))),
    (0x2000000000006246, .force 20 23 (.force 60 41 (.force 0 40 (.force 4 8 (.force 28 44 (.force 38 55 (.fork 25 19 51))))))),
    (0x4ffffdd7ff9f8990, .force 6 9 (.force 2 14 (.force 1 0 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201408_8000006000000020 : Winning 29 0x201408 0x8000006000000020 :=
  nodePacked 22 0 false
    [(0x20000000001, .force 6 9 (.force 2 14 (.force 23 20 (.force 42 62 (.force 26 58 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))))))),
    (0x2004000004006006, .force 9 6 (.force 20 23 (.force 60 41 (.force 0 40 (.fork 8 4 11))))),
    (0x4ffbfd0ffb9f8990, .force 6 9 (.force 2 14 (.force 1 0 (.fork 41 60 61)))),
    (0x240, .force 20 23 (.force 60 41 (.force 0 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))),
    (0x1000000000000000, .force 9 6 (.force 8 11 (.force 4 0 (.force 20 23 (.force 36 52 (.force 24 48 (.force 56 40 (.force 16 28 (.force 26 31 (.force 30 18 (.force 58 42 (.force 57 59 (.fork 25 27 41)))))))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601408_8000007000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601408_800000e000000020,
     True.intro⟩

public theorem win_201408_8008002000000020 : Winning 29 0x201408 0x8008002000000020 :=
  nodePacked 22 0 false
    [(0x2000000400006247, .force 20 23 (.force 60 41 (.force 28 44 (.force 16 24 (.force 25 19 (.force 31 26 (.fork 29 17 30))))))),
    (0x4777fddbff9d8990, .force 6 9 (.force 2 14 (.force 1 0 (.fork 41 60 61)))),
    (0x20000020000, .force 6 9 (.force 14 2 (.force 23 20 (.force 38 54 (.force 55 4 (.force 7 39 (.fork 15 11 13))))))),
    (0x1000000000000000, .force 6 9 (.force 2 14 (.force 1 0 (.force 20 23 (.force 42 62 (.force 61 41 (.force 26 58 (.force 16 31 (.force 24 28 (.force 48 36 (.fork 18 30 33)))))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601408_8088002000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601408_8808002000000020,
     True.intro⟩

public theorem win_201820_100020004000001 : Winning 29 0x201820 0x100020004000001 :=
  nodePacked 15 1 false
    [(0x2, .force 37 53 (.force 13 14 (.force 25 49 (.force 38 51 (.force 4 55 (.fork 7 3 6)))))),
    (0xfefffdfffbdf0514, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0xc8, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0x6200, .force 7 3 (.force 4 6 (.force 38 55 (.force 37 53 (.force 36 39 (.fork 52 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000002 : Winning 29 0x201820 0x100020004000002 :=
  nodePacked 0 2 false
    [(0xfefffdfffbdf60cc, .force 8 4 (.fork 10 9 15)),
    (0x110, .force 37 53 (.force 15 10 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x8600, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000004 : Winning 29 0x201820 0x100020004000004 :=
  nodePacked 63 0 false
    [(0x40000000101, .force 29 46 (.force 37 53 (.force 25 17 (.force 13 49 (.force 15 14 (.force 3 7 (.fork 9 1 6))))))),
    (0x3afff0fffb9f60ca, .force 0 42 (.force 8 4 (.fork 10 9 15))),
    (0x4400090000408610, .force 29 46 (.force 25 17 (.force 51 38 (.force 59 55 (.fork 42 0 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000008 : Winning 29 0x201820 0x100020004000008 :=
  nodePacked 15 0 false
    [(0x10001000501, .force 37 53 (.force 13 14 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0x6206, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))),
    (0xeefffcfffa9f00d0, .force 10 0 (.force 9 8 (.fork 13 1 14)))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020004400008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_1100020004000008,
     True.intro⟩

public theorem win_201820_100020004000010 : Winning 29 0x201820 0x100020004000010 :=
  nodePacked 15 0 false
    [(0x7c9, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0xfefffdfffbdf6006, .force 3 7 (.force 9 6 (.fork 10 0 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000040 : Winning 29 0x201820 0x100020004000040 :=
  nodePacked 0 1 false
    [(0xfefffdfffbdf608e, .force 8 4 (.fork 10 9 15)),
    (0x110, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 15 10 14)))))),
    (0x8600, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000080 : Winning 29 0x201820 0x100020004000080 :=
  nodePacked 0 1 false
    [(0xfefffdfffbdf604e, .force 8 4 (.fork 10 9 15)),
    (0x110, .force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x8600, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000100 : Winning 29 0x201820 0x100020004000100 :=
  nodePacked 25 0 false
    [(0xdcddfcddf8dd0415, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x22220002000022ca, .force 17 29 (.force 51 38 (.force 0 34 (.force 15 10 (.force 27 39 (.force 59 43 (.fork 63 42 55))))))),
    (0x200002c000, .force 38 51 (.force 4 55 (.force 6 7 (.force 3 9 (.force 22 54 (.force 23 20 (.force 19 28 (.force 27 31 (.fork 43 59 63)))))))))]
    [24, 40] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2002002020002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2002202000002,
     True.intro⟩

public theorem win_201820_100020004000200 : Winning 29 0x201820 0x100020004000200 :=
  nodePacked 25 0 false
    [(0x8000440420020101, .force 37 53 (.force 13 49 (.force 15 14 (.force 7 3 (.force 4 6 (.fork 38 51 55)))))),
    (0x7e77b9bbd9dde4ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x88000000000010, .force 29 17 (.force 37 53 (.force 13 49 (.force 15 14 (.force 63 46 (.fork 0 10 42)))))),
    (0x4000000000, .force 29 17 (.force 63 46 (.force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004000400 : Winning 29 0x201820 0x100020004000400 :=
  nodePacked 25 0 false
    [(0x8088400420020111, .force 37 53 (.force 13 49 (.force 15 14 (.force 3 7 (.fork 9 1 6))))),
    (0x7a77b9bbd9dde2ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x4000000000, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14)))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2022002000200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_202002002000200,
     True.intro⟩

public theorem win_201820_100020004002000 : Winning 29 0x201820 0x100020004002000 :=
  nodePacked 3 0 false
    [(0x741, .force 37 53 (.force 7 15 (.force 22 52 (.force 23 20 (.force 55 39 (.force 63 43 (.force 51 59 (.fork 38 4 25)))))))),
    (0xfefffdfffbdf4016, .force 9 6 (.force 15 7 (.fork 10 0 8))),
    (0x8080, .force 9 6 (.force 8 10 (.force 0 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004004000 : Winning 29 0x201820 0x100020004004000 :=
  nodePacked 38 0 false
    [(0xfe4ffd0ffb0fa70f, .force 37 53 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0x80000000000010, .force 37 53 (.force 25 51 (.force 13 49 (.force 9 1 (.force 3 6 (.force 15 7 (.fork 10 0 8))))))),
    (0x3000b000d000c0, .force 25 51 (.force 29 17 (.force 63 46 (.force 4 55 (.fork 0 8 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004008000 : Winning 29 0x201820 0x100020004008000 :=
  nodePacked 0 1 false
    [(0x40000000000264e, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 1 9 (.force 3 2 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))))))),
    (0xfafef9dffbdf4080, .force 8 4 (.force 9 10 (.force 1 13 (.fork 3 2 6)))),
    (0x1040000000000, .force 37 53 (.force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.force 25 49 (.fork 38 51 55)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201821_100022004008000,
     True.intro⟩

public theorem win_201820_100020004010000 : Winning 29 0x201820 0x100020004010000 :=
  nodePacked 15 0 false
    [(0xfefffdfffbde0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004020000 : Winning 29 0x201820 0x100020004020000 :=
  nodePacked 15 0 false
    [(0xfefffdfffbdd0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004040000 : Winning 29 0x201820 0x100020004040000 :=
  nodePacked 15 0 false
    [(0xfefffdffbb9b0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020004440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020044040000,
     True.intro⟩

public theorem win_201820_100020004080000 : Winning 29 0x201820 0x100020004080000 :=
  nodePacked 15 0 false
    [(0xfefffdfffbd70515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004100000 : Winning 29 0x201820 0x100020004100000 :=
  nodePacked 15 0 false
    [(0xfefffdfffbcf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020004400000 : Winning 29 0x201820 0x100020004400000 :=
  nodePacked 15 0 false
    [(0x1000010001000501, .force 3 7 (.force 13 14 (.fork 9 1 6))),
    (0x6202, .force 0 10 (.force 4 8 (.fork 7 3 6))),
    (0xeefffcffba9b00d4, .force 10 0 (.force 9 8 (.fork 13 1 14)))]
    [3, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020004400008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020004440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020044400000,
     True.intro⟩

public theorem win_201820_100020004800000 : Winning 29 0x201820 0x100020004800000 :=
  nodePacked 15 0 false
    [(0x100010007c9, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0xfefffcfffa5f6016, .force 10 0 (.force 9 8 (.fork 3 6 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020005000000 : Winning 29 0x201820 0x100020005000000 :=
  nodePacked 25 0 false
    [(0x8088444420000011, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x7e77b8bbd8dde6ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x20000, .force 37 53 (.force 13 49 (.force 15 14 (.force 10 0 (.fork 9 1 8)))))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2002002020002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2002202020000,
     True.intro⟩

public theorem win_201820_100020006000000 : Winning 29 0x201820 0x100020006000000 :=
  nodePacked 9 0 false
    [(0xfefffdfff0df0515, .force 3 6 (.force 13 1 (.fork 15 7 14))),
    (0xe002, .force 6 3 (.force 4 7 (.fork 8 0 10))),
    (0xc8, .force 13 1 (.force 15 14 (.fork 10 0 8)))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a20_100020007000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201a20_10002000e000000,
     True.intro⟩

public theorem win_201820_10002000c000000 : Winning 29 0x201820 0x10002000c000000 :=
  nodePacked 25 0 false
    [(0x8888454421000101, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x7677b8bbd0dde6de, .force 29 17 (.force 63 46 (.force 42 0 (.force 59 8 (.fork 51 38 55))))),
    (0x20000, .force 37 53 (.force 13 49 (.force 15 14 (.force 10 0 (.fork 9 1 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020014000000 : Winning 29 0x201820 0x100020014000000 :=
  nodePacked 15 0 false
    [(0xfefffdffebdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020024000000 : Winning 29 0x201820 0x100020024000000 :=
  nodePacked 15 0 false
    [(0xfefffdffdbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020044000000 : Winning 29 0x201820 0x100020044000000 :=
  nodePacked 15 0 false
    [(0xfefffdffbb9b0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [18, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020044040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100020044400000,
     True.intro⟩

public theorem win_201820_100020084000000 : Winning 29 0x201820 0x100020084000000 :=
  nodePacked 15 0 false
    [(0xfefffdff7bdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020104000000 : Winning 29 0x201820 0x100020104000000 :=
  nodePacked 15 0 false
    [(0xfefffdfefbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020204000000 : Winning 29 0x201820 0x100020204000000 :=
  nodePacked 15 0 false
    [(0x210001006703, .force 37 53 (.force 7 3 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))),
    (0xfeffdcddfadf00dc, .force 10 0 (.force 9 8 (.fork 13 1 14)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100022204000000,
     True.intro⟩

public theorem win_201820_100020404000000 : Winning 29 0x201820 0x100020404000000 :=
  nodePacked 15 0 false
    [(0xfefffdfbfbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100020804000000 : Winning 29 0x201820 0x100020804000000 :=
  nodePacked 38 0 false
    [(0x400040000000709, .force 37 53 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0xfa7ff9b7fbdfe006, .force 4 55 (.force 8 0 (.force 9 10 (.fork 6 3 7)))),
    (0x800000000000d0, .force 37 53 (.force 25 51 (.force 13 49 (.force 15 14 (.force 10 0 (.fork 9 1 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100021004000000 : Winning 29 0x201820 0x100021004000000 :=
  nodePacked 15 0 false
    [(0xfefffdeffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100022004000000 : Winning 29 0x201820 0x100022004000000 :=
  nodePacked 15 0 false
    [(0xfeefddddfb9f0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x100000004062ca, .force 0 10 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100022204000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100222004000000,
     True.intro⟩

public theorem win_201820_100028004000000 : Winning 29 0x201820 0x100028004000000 :=
  nodePacked 15 0 false
    [(0x800000008007c9, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0xfe7ffd7ffb5f6016, .force 3 7 (.force 9 6 (.fork 10 0 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100030004000000 : Winning 29 0x201820 0x100030004000000 :=
  nodePacked 25 0 false
    [(0x8088404420000011, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x7e77b0bbd8dde6ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x20000, .force 37 53 (.force 13 49 (.force 15 14 (.force 3 7 (.fork 9 1 6)))))]
    [8, 24, 42, 43] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2002202000002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2002202020000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2022202000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2202202000000,
     True.intro⟩

public theorem win_201820_100060004000000 : Winning 29 0x201820 0x100060004000000 :=
  nodePacked 25 0 false
    [(0x1008101, .force 38 51 (.force 4 55 (.force 6 7 (.force 37 53 (.force 13 49 (.fork 9 1 3)))))),
    (0x7277f0bff8df6206, .force 38 51 (.force 4 55 (.force 0 8 (.force 7 6 (.fork 15 3 10))))),
    (0x88880040000000d8, .force 37 53 (.force 13 49 (.force 9 1 (.force 10 8 (.fork 15 0 14)))))]
    [10, 40, 43, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2022002000200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2022202000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2222002000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_202022002000000,
     True.intro⟩

public theorem win_201820_1000a0004000000 : Winning 29 0x201820 0x1000a0004000000 :=
  nodePacked 25 0 false
    [(0x8088404420000111, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x7e77b0bbd9dde6ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x20000, .force 37 53 (.force 13 49 (.force 15 14 (.force 3 7 (.fork 9 1 6)))))]
    [40, 42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2202202000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2222002000000,
     True.intro⟩

public theorem win_201820_100120004000000 : Winning 29 0x201820 0x100120004000000 :=
  nodePacked 38 0 false
    [(0x400040000000709, .force 37 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xfa7fe9bffbdfe006, .force 4 55 (.force 8 0 (.force 9 10 (.fork 6 3 7)))),
    (0x800000000000d0, .force 37 53 (.force 25 51 (.force 13 49 (.force 15 14 (.force 9 1 (.fork 10 0 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100220004000000 : Winning 29 0x201820 0x100220004000000 :=
  nodePacked 15 0 false
    [(0xfeffddddfbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x2000062ca, .force 37 53 (.force 0 10 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_100222004000000,
     True.intro⟩

public theorem win_201820_100420004000000 : Winning 29 0x201820 0x100420004000000 :=
  nodePacked 15 0 false
    [(0xfeffbdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_100820004000000 : Winning 29 0x201820 0x100820004000000 :=
  nodePacked 15 0 false
    [(0xfeff7dfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_101020004000000 : Winning 29 0x201820 0x101020004000000 :=
  nodePacked 15 0 false
    [(0xeeeefdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_111020004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_1101020004000000,
     True.intro⟩

public theorem win_201820_102020004000000 : Winning 29 0x201820 0x102020004000000 :=
  nodePacked 15 0 false
    [(0xfefdfdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_104020004000000 : Winning 29 0x201820 0x104020004000000 :=
  nodePacked 38 0 false
    [(0x10001008509, .force 37 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xfe7bfcbffadf6206, .force 4 55 (.force 7 6 (.force 0 8 (.fork 15 3 10)))),
    (0x800000000000d0, .force 37 53 (.force 36 39 (.force 25 51 (.force 13 49 (.force 48 24 (.force 15 14 (.force 9 1 (.fork 10 0 8))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_108020004000000 : Winning 29 0x201820 0x108020004000000 :=
  nodePacked 15 0 false
    [(0xfef7fdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_110020004000000 : Winning 29 0x201820 0x110020004000000 :=
  nodePacked 15 0 false
    [(0xeeeefddffb9f0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x20004062ca, .force 0 10 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))]
    [48, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_111020004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_1110020004000000,
     True.intro⟩

public theorem win_201820_120020004000000 : Winning 29 0x201820 0x120020004000000 :=
  nodePacked 15 0 false
    [(0xfedffdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_140020004000000 : Winning 29 0x201820 0x140020004000000 :=
  nodePacked 15 0 false
    [(0x7c9, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0xfebffdfffbdf6016, .force 3 7 (.force 10 0 (.fork 9 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_180020004000000 : Winning 29 0x201820 0x180020004000000 :=
  nodePacked 15 0 false
    [(0x100010007c9, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61)))))))),
    (0xfe7ffcfffadf6016, .force 10 0 (.force 9 8 (.fork 3 6 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_300020004000000 : Winning 29 0x201820 0x300020004000000 :=
  nodePacked 25 0 false
    [(0x8008000000000001, .force 29 17 (.force 37 53 (.force 13 49 (.force 61 45 (.force 15 14 (.force 3 7 (.fork 9 1 6))))))),
    (0x6037fd37f917e006, .force 38 51 (.force 4 55 (.force 6 7 (.force 9 3 (.fork 8 0 10))))),
    (0x10c000c800c807d8, .force 29 17 (.force 37 53 (.force 63 46 (.force 42 0 (.force 47 32 (.force 15 31 (.fork 13 14 49)))))))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_222002002000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2022002002000000,
     True.intro⟩

public theorem win_201820_500020004000000 : Winning 29 0x201820 0x500020004000000 :=
  nodePacked 25 0 false
    [(0x88404420000111, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x7077b9bbd9dde2ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x20000, .force 38 51 (.force 4 55 (.force 0 8 (.force 7 6 (.fork 15 3 10))))),
    (0x8000000000000000, .force 17 29 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 10 9 15)))))]
    [10, 42, 57, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_202002002000200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_202022002000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_222002002000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2202002002000000,
     True.intro⟩

public theorem win_201820_900020004000000 : Winning 29 0x201820 0x900020004000000 :=
  nodePacked 25 0 false
    [(0x8088444420000111, .force 37 53 (.force 13 49 (.force 9 1 (.force 3 6 (.fork 15 7 14))))),
    (0x7077b9bbd9dde6ce, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x20000, .force 37 53 (.force 13 49 (.force 15 14 (.force 3 7 (.fork 9 1 6)))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2022002002000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602041_2202002002000000,
     True.intro⟩

public theorem win_201820_1100020004000000 : Winning 29 0x201820 0x1100020004000000 :=
  nodePacked 15 0 false
    [(0xeeeefdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62c2, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [3, 48, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_1100020004000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_1101020004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209820_1110020004000000,
     True.intro⟩

public theorem win_201820_2100020004000000 : Winning 29 0x201820 0x2100020004000000 :=
  nodePacked 15 0 false
    [(0xdefffdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_4100020004000000 : Winning 29 0x201820 0x4100020004000000 :=
  nodePacked 15 0 false
    [(0xbefffdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201820_8100020004000000 : Winning 29 0x201820 0x8100020004000000 :=
  nodePacked 15 0 false
    [(0x7efffdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62ca, .force 0 10 (.force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_2002002000020 : Winning 29 0x202088 0x2002002000020 :=
  nodePacked 63 0 false
    [(0x3220070000500007, .force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47))))),
    (0x4dddf0dffd0fdf50, .force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x80000800000, .force 15 11 (.force 12 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_2002002000040 : Winning 29 0x202088 0x2002002000040 :=
  nodePacked 0 1 false
    [(0xce26, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 55 39 (.force 38 4 (.force 35 44 (.fork 51 19 59)))))))),
    (0xfffdffdffddf1110, .force 1 2 (.force 15 11 (.fork 5 9 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_2002002000200 : Winning 29 0x202088 0x2002002000200 :=
  nodePacked 41 0 false
    [(0xcffddddd9d9d5075, .force 61 1 (.force 45 29 (.force 15 11 (.fork 60 22 30)))),
    (0x2000000000000002, .force 15 11 (.force 22 60 (.force 23 20 (.force 39 55 (.force 63 43 (.force 31 47 (.fork 27 19 51))))))),
    (0x200260028d00, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x1000000000400000, .force 61 1 (.force 29 45 (.force 15 11 (.force 12 14 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
