module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208003_5000000040004000 : Winning 29 0x208003 0x5000000040004000 :=
  nodePacked 46 2 false
    [(0x20000000000044, .force 10 5 (.force 42 63 (.force 61 41 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))),
    (0x2fde3bde3b9e3b98, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x2000400420, .force 2 3 (.force 41 61 (.force 63 42 (.force 12 29 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 47 31 45)))))))),
    (0x8001840184010000, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_5000400000004000 : Winning 29 0x208003 0x5000400000004000 :=
  nodePacked 30 2 false
    [(0x4, .force 10 5 (.force 42 63 (.force 61 41 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x40004400008, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2100020000003ff0, .force 63 42 (.force 31 47 (.force 26 16 (.force 22 18 (.force 23 20 (.fork 3 2 43)))))),
    (0x8effb9ffbb9f0000, .force 61 41 (.force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_5000400040000000 : Winning 29 0x208003 0x5000400040000000 :=
  nodePacked 14 2 false
    [(0xfffbfffbfdf09dc, .force 5 10 (.fork 13 9 12)),
    (0x2000000000000420, .force 63 42 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 31 16 47)))))),
    (0x8000000000003200, .force 61 41 (.force 10 5 (.fork 2 3 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000000000020028 : Winning 29 0x208003 0x8000000000020028 :=
  nodePacked 12 2 false
    [(0x7772f79e7b5c0ec4, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x10, .force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.fork 48 32 37))))))))),
    (0x100, .force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 28 44 (.force 24 16 (.force 23 22 (.force 36 48 (.force 4 52 (.force 38 55 (.force 37 39 (.fork 25 49 51))))))))))))),
    (0x5000184016000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.fork 45 30 33))))))))),
    (0x888006000000000, .force 4 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000000020101020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000400000101020,
     True.intro⟩

public theorem win_208003_8000000000020408 : Winning 29 0x208003 0x8000000000020408 :=
  nodePacked 12 2 false
    [(0x7772f79e7b5c00e4, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x880000180010910, .force 13 14 (.force 9 5 (.force 41 61 (.force 25 57 (.force 51 38 (.force 27 39 (.force 26 24 (.fork 37 48 49)))))))),
    (0x8006000000200, .force 8 4 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))),
    (0x5000004006000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.fork 45 30 33)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000000020101400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000400000101400,
     True.intro⟩

public theorem win_208003_8000000000820008 : Winning 29 0x208003 0x8000000000820008 :=
  nodePacked 43 2 false
    [(0xbdfd0ddbb4d7bd4, .force 5 10 (.force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.fork 37 33 53)))))),
    (0x20000000000020, .force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.force 37 33 (.force 48 26 (.force 56 52 (.force 24 8 (.force 36 12 (.fork 32 16 44)))))))))),
    (0x400, .force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.force 37 33 (.force 5 53 (.force 13 9 (.force 12 14 (.force 8 4 (.force 24 56 (.fork 48 26 36))))))))))),
    (0x5000270240100000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004000000, .force 41 61 (.force 40 42 (.force 60 20 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x2000000000, .force 10 5 (.force 41 61 (.force 42 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x2000000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 25 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000000030001000 : Winning 29 0x208003 0x8000000030001000 :=
  nodePacked 46 2 false
    [(0x40280c, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 32 16 (.fork 47 42 44))))))),
    (0xeee8dde0b9e4770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x6110220100010080, .force 5 10 (.force 13 9 (.force 3 2 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x1002004000000, .force 10 5 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 34 (.force 44 35 (.fork 45 30 47)))))))))]
    [30, 31, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_10000000e0008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_10000000d0008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_10008000c0008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_90000000c0008,
     True.intro⟩

public theorem win_208003_8000000060001000 : Winning 29 0x208003 0x8000000060001000 :=
  nodePacked 46 2 false
    [(0x5110000104410084, .force 5 10 (.force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x2808, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 41 61 (.force 45 33 (.fork 47 42 44))))))),
    (0xeee9dde0b9e4770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x2000000000, .force 10 5 (.force 3 2 (.force 11 7 (.force 8 9 (.force 41 61 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))))),
    (0x2000220000000000, .force 5 10 (.force 13 9 (.force 3 2 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 34 38 (.fork 33 18 35))))))))),
    (0x1000000000000, .force 10 5 (.force 3 2 (.force 11 7 (.force 8 9 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 56 24 26))))))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_10000000e0008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_20400c001_1000000070008,
     True.intro⟩

public theorem win_208003_8000080000020008 : Winning 29 0x208003 0x8000080000020008 :=
  nodePacked 23 2 false
    [(0x4fded4ddbb097bd4, .force 20 22 (.force 41 61 (.force 60 40 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x400, .force 20 22 (.force 41 61 (.force 60 40 (.force 45 30 (.force 37 33 (.force 5 53 (.force 13 9 (.force 12 14 (.force 28 44 (.force 16 24 (.fork 26 31 48))))))))))),
    (0x3000230044040000, .force 22 20 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x500000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x21002200000000, .force 5 10 (.force 13 9 (.force 20 22 (.force 60 40 (.force 45 30 (.fork 61 29 41))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50100c_1000010000040041,
     True.intro⟩

public theorem win_208003_8000100010001000 : Winning 29 0x208003 0x8000100010001000 :=
  nodePacked 60 2 false
    [(0x40000c, .force 5 10 (.force 41 61 (.force 45 30 (.fork 37 33 53)))),
    (0x4fffadffcf9f6ff0, .force 41 61 (.fork 3 2 22)),
    (0x2000020000000000, .force 5 10 (.force 9 13 (.force 37 53 (.force 20 40 (.force 48 26 (.force 22 23 (.fork 52 7 56)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_20020220002,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_2000020020220000,
     True.intro⟩

public theorem win_208003_8000400010001000 : Winning 29 0x208003 0x8000400010001000 :=
  nodePacked 29 2 false
    [(0x4fff8dffcfdf49dc, .force 5 10 (.force 61 41 (.fork 13 9 45))),
    (0x2000220000002620, .force 3 2 (.force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 31 23 (.fork 16 18 26)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1000010100010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1001010000010001,
     True.intro⟩

public theorem win_208003_8000400040001000 : Winning 29 0x208003 0x8000400040001000 :=
  nodePacked 29 2 false
    [(0x1fff9dff9fdf09dc, .force 5 10 (.force 61 41 (.fork 13 9 45))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2000220000000000, .force 5 10 (.force 25 17 (.force 37 53 (.fork 13 9 49))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1000010001000101,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1100010001000001,
     True.intro⟩

public theorem win_208003_9000000010001000 : Winning 29 0x208003 0x9000000010001000 :=
  nodePacked 44 2 false
    [(0x4ddd8dddcd9d4094, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x202200202422b48, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 40 36 (.force 42 47 (.fork 41 43 61))))))),
    (0x20000000000, .force 5 10 (.force 3 2 (.force 37 53 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 9 25))))))),
    (0x20000000000000, .force 5 10 (.force 13 9 (.force 3 2 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 48 26 (.force 32 16 (.force 36 40 (.force 38 39 (.force 4 55 (.fork 7 6 11)))))))))))))]
    [5, 10, 29, 37, 46, 61] (by decide +kernel)
    ⟨moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2400608420_20444004000081)),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1001000000010201,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1001000000110001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_200208b001_b000800204008)),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1001010000010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1011000000010001,
     True.intro⟩

public theorem win_208003_a000000002000004 : Winning 29 0x208003 0xa000000002000004 :=
  nodePacked 60 3 false
    [(0x10000900008, .force 5 10 (.force 9 13 (.force 45 30 (.force 37 53 (.force 33 41 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))),
    (0x49dcdcddbd0f3b90, .force 5 10 (.force 45 30 (.force 37 53 (.force 41 33 (.force 20 40 (.fork 22 3 23)))))),
    (0x622020200004460, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0x400000, .force 5 10 (.force 9 13 (.force 45 30 (.force 37 53 (.force 41 33 (.force 40 20 (.force 42 43 (.force 32 47 (.fork 48 16 26))))))))),
    (0x1202040000000, .force 5 10 (.force 20 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208009_1000008010001000 : Winning 29 0x208009 0x1000008010001000 :=
  nodePacked 44 1 false
    [(0x6bde63576bde6bd6, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420082800000420, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0x8001840084010000, .force 5 10 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208009_1000108000001000 : Winning 29 0x208009 0x1000108000001000 :=
  nodePacked 28 1 false
    [(0x6bde6b5eebde6bd6, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 25 (.fork 31 27 47))))),
    (0x8000840000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 7 11 (.force 37 53 (.force 22 52 (.force 25 19 (.fork 41 57 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_2000500400 : Winning 29 0x208021 0x2000500400 :=
  nodePacked 7 1 false
    [(0x10001000002a0a, .force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))),
    (0x1050, .force 3 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0xffefffcfff8f4100, .force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13))))]
    [2] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008023_1220000200c00),
     True.intro⟩

public theorem win_208021_6000000402 : Winning 29 0x208021 0x6000000402 :=
  nodePacked 60 2 false
    [(0x6400c40432007004, .force 20 40 (.force 30 45 (.force 22 23 (.force 41 3 (.force 26 18 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))))),
    (0xbfd0b0b099f0bd8, .force 45 30 (.force 63 42 (.force 47 31 (.force 61 62 (.force 29 13 (.fork 46 12 44)))))),
    (0x2100000400000, .force 63 42 (.force 62 61 (.force 30 45 (.force 46 14 (.force 29 12 (.fork 31 28 47)))))),
    (0x84000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 42 63 (.force 62 2 (.force 14 46 (.force 12 13 (.force 8 4 (.force 25 59 (.fork 28 19 44)))))))))),
    (0x200040000000, .force 20 40 (.force 23 22 (.force 63 42 (.force 47 31 (.force 43 3 (.force 39 35 (.force 51 27 (.fork 55 7 59)))))))),
    (0x8000000000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 16 31 (.force 48 32 (.force 56 52 (.fork 41 3 11))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400088_8010000080008040,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400088_8010800000008040,
     True.intro⟩

public theorem win_208021_6002000000400 : Winning 29 0x208021 0x6002000000400 :=
  nodePacked 51 1 false
    [(0x7771bb9bddd94bca, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x404420061014, .force 39 27 (.force 63 42 (.force 47 31 (.force 43 35 (.force 23 3 (.fork 55 7 59)))))),
    (0x40000000000, .force 17 34 (.force 27 39 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 26 24 (.fork 31 16 47)))))))),
    (0x8880000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_10008009008000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_18000009008000,
     True.intro⟩

public theorem win_208021_8002000000402 : Winning 29 0x208021 0x8002000000402 :=
  nodePacked 60 2 false
    [(0x6ff758dd3b007bdc, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 31 16 (.fork 63 42 47)))))),
    (0x302009f0000, .force 63 42 (.force 61 62 (.force 47 31 (.force 45 30 (.force 46 44 (.fork 29 12 13)))))),
    (0x400000, .force 63 42 (.force 62 61 (.force 30 45 (.force 46 14 (.force 29 12 (.fork 31 28 47)))))),
    (0x2000c4000000, .force 40 20 (.force 42 63 (.force 41 43 (.force 3 22 (.force 7 11 (.force 4 6 (.force 8 12 (.force 56 24 (.force 48 52 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 25 29 59))))))))))))),
    (0x840000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 41 3 (.force 26 18 (.force 16 31 (.force 56 11 (.fork 48 32 52)))))))),
    (0x8000000000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 16 31 (.force 48 32 (.force 56 52 (.fork 41 3 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_20000000000488 : Winning 29 0x208021 0x20000000000488 :=
  nodePacked 51 1 false
    [(0x77d7bbbbdddd6a46, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444000001110, .force 17 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x422020000, .force 39 27 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 38 36 (.fork 55 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_20000000001408 : Winning 29 0x208021 0x20000000001408 :=
  nodePacked 26 1 false
    [(0x7fdf7bff7bde6996, .force 31 16 (.fork 63 42 47)),
    (0x8000840000000000, .force 16 31 (.fork 48 32 37))]
    [6, 9, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401048_40000000008221,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2401048_40000000008221,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401048_40000000088201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401048_40000010008201,
     True.intro⟩

public theorem win_208021_20000000400408 : Winning 29 0x208021 0x20000000400408 :=
  nodePacked 51 1 false
    [(0x6797b9bbdd9d6a86, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800044000000150, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x40400420021000, .force 39 27 (.force 63 42 (.force 55 59 (.force 7 23 (.fork 4 6 38))))),
    (0x2000000, .force 63 42 (.force 31 47 (.force 27 39 (.force 19 23 (.force 17 34 (.fork 16 18 26))))))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_8010000000200801,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_10040000200801,
     True.intro⟩

public theorem win_208021_20000000800480 : Winning 29 0x208021 0x20000000800480 :=
  nodePacked 51 1 false
    [(0x7757bb3bdd5d6b4e, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8800000000000010, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 1 9 (.fork 49 33 37)))))),
    (0x400420021000, .force 39 27 (.force 63 42 (.force 31 47 (.force 55 59 (.force 26 16 (.force 37 48 (.fork 38 4 36))))))),
    (0x2000000, .force 39 27 (.force 34 17 (.force 42 63 (.force 38 46 (.force 37 36 (.force 32 47 (.fork 48 16 26))))))),
    (0x4000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 39 (.force 55 59 (.force 25 24 (.fork 17 29 34))))))),
    (0x80040000000000, .force 39 27 (.force 17 34 (.force 25 29 (.force 38 12 (.force 37 36 (.force 49 13 (.fork 48 26 50)))))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_10000000002822,
     True.intro⟩

public theorem win_208021_20000200000408 : Winning 29 0x208021 0x20000200000408 :=
  nodePacked 48 1 false
    [(0xffdedddc7bde7bd6, .force 26 37 (.fork 16 31 32)),
    (0x220080000000, .force 32 16 (.force 42 63 (.fork 37 26 47))),
    (0x100000000, .force 26 37 (.force 31 16 (.fork 63 42 47))),
    (0x2000000000, .force 16 32 (.force 31 26 (.fork 63 42 47)))]
    [16, 26] (by decide +kernel)
    ⟨moveForcesPacked 37 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))),
     moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))),
     True.intro⟩

public theorem win_208021_20004000000402 : Winning 29 0x208021 0x20004000000402 :=
  nodePacked 60 2 false
    [(0xefdede9e33027bdc, .force 20 40 (.force 22 23 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0x1012108dd0000, .force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.fork 61 13 62)))))),
    (0x4000000, .force 45 30 (.force 20 40 (.force 22 23 (.force 41 3 (.force 37 33 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))))),
    (0x2000c0000000, .force 20 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 4 6 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_20004000000408 : Winning 29 0x208021 0x20004000000408 :=
  nodePacked 1 2 false
    [(0xddfc9b70d9f4094, .force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62))))),
    (0x22003b40, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x72003208d0400000, .force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 49 33 37))))))),
    (0x40000000000, .force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 26 48 (.force 31 16 (.fork 63 46 47))))))))),
    (0x8000000000000000, .force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.force 37 49 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 59 (.fork 12 4 14))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_8004000080000400 : Winning 29 0x208021 0x8004000080000400 :=
  nodePacked 12 1 false
    [(0x80000800b9a, .force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))),
    (0x7ffbf7ff7f5f0004, .force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))),
    (0x6040, .force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_8008000000000402 : Winning 29 0x208021 0x8008000000000402 :=
  nodePacked 60 2 false
    [(0x6756d6dfbb0b7bd4, .force 30 45 (.force 20 40 (.force 22 23 (.force 26 18 (.fork 37 48 53))))),
    (0x200000400008, .force 20 40 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 52 56 (.fork 36 4 12))))))),
    (0x4040000, .force 45 30 (.force 37 53 (.force 20 40 (.force 22 23 (.fork 41 3 33))))),
    (0x90000900000, .force 45 30 (.force 37 53 (.force 41 33 (.force 48 26 (.force 52 56 (.fork 22 3 7)))))),
    (0x21000040000000, .force 20 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 52 37 (.fork 4 6 36)))))),
    (0x2000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 16 31 (.force 48 32 (.force 56 52 (.fork 41 3 11))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400088_100e0000000040,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400088_10070000000040,
     True.intro⟩

public theorem win_208021_8020000000000402 : Winning 29 0x208021 0x8020000000000402 :=
  nodePacked 48 2 false
    [(0x7fdeffde7bde7bdc, .force 16 32 (.fork 26 31 37))]
    [16, 26, 31, 32, 37] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004210001_40180020020,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004210001_40180028000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004210001_40180020400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004210001_20040180020000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004210001_1040180020000,
     True.intro⟩

public theorem win_208021_8020000000000408 : Winning 29 0x208021 0x8020000000000408 :=
  nodePacked 48 1 false
    [(0x7fdef7de7b5e7bd6, .force 16 32 (.fork 26 31 37))]
    [16, 23, 26, 31, 32, 37, 43] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210001_40180400020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210001_40180400004,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210001_40180408000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210001_40180400400,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210001_20040180400000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210001_1040180400000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004210001_800040182000000,
     True.intro⟩

public theorem win_208028_4441000 : Winning 29 0x208028 0x4441000 :=
  nodePacked 30 0 false
    [(0x2400040000000407, .force 7 11 (.force 4 6 (.force 53 37 (.force 55 38 (.force 54 52 (.force 39 23 (.force 51 27 (.fork 60 45 57)))))))),
    (0xcbdfc9ddab9b6bd0, .force 0 10 (.force 45 60 (.force 37 53 (.force 41 33 (.fork 1 2 61))))),
    (0x1000100010000000, .force 0 10 (.force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0x20002200000000, .force 45 60 (.force 0 10 (.force 1 2 (.force 61 41 (.fork 13 9 29))))),
    (0x220000000000, .force 0 10 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 31 28 (.fork 63 42 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_7001000 : Winning 29 0x208028 0x7001000 :=
  nodePacked 27 0 false
    [(0x8c000c0000800501, .force 7 11 (.force 37 53 (.force 4 6 (.force 39 51 (.fork 38 36 55))))),
    (0x73f6f3aff05f6256, .force 11 7 (.force 43 59 (.force 0 10 (.fork 63 23 42)))),
    (0x4000000880, .force 51 39 (.force 19 35 (.force 23 31 (.force 0 10 (.fork 63 42 43)))))]
    [36, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501401_421040004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501401_8401040004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501401_401040004008000,
     True.intro⟩

public theorem win_208028_d001000 : Winning 29 0x208028 0xd001000 :=
  nodePacked 25 0 false
    [(0x2200000000002607, .force 37 53 (.force 29 17 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 22 20 52))))))),
    (0xdddcffcff0df49d0, .force 37 53 (.force 13 49 (.force 1 9 (.fork 0 2 10)))),
    (0x22002000000000, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8000802180000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8000842080000000,
     True.intro⟩

public theorem win_208028_e001000 : Winning 29 0x208028 0xe001000 :=
  nodePacked 24 0 false
    [(0xf607f51ff00f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x9f008a0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000900000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.fork 60 20 30)))))))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_20044400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1000000044400008,
     True.intro⟩

public theorem win_208028_44401000 : Winning 29 0x208028 0x44401000 :=
  nodePacked 18 0 false
    [(0x40000000401, .force 33 48 (.force 37 53 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))),
    (0x7fde3bdc9b9a6bd6, .force 0 10 (.force 42 63 (.force 37 53 (.force 48 33 (.fork 32 16 47))))),
    (0x8000c00120010000, .force 0 10 (.force 1 2 (.force 33 48 (.force 41 61 (.fork 37 45 53))))),
    (0x21002200000000, .force 7 11 (.force 4 6 (.force 38 55 (.force 0 10 (.force 2 1 (.force 34 50 (.fork 42 46 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_1005001000 : Winning 29 0x208028 0x1005001000 :=
  nodePacked 48 0 false
    [(0x840004c000000401, .force 7 11 (.force 37 53 (.force 22 52 (.force 33 18 (.fork 41 45 60))))),
    (0x7bdefb0ff0df6bd6, .force 53 37 (.force 0 10 (.fork 63 42 58))),
    (0x20002000000000, .force 0 10 (.force 16 32 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004200088_d004000004000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004200088_7004000004000,
     True.intro⟩

public theorem win_208028_2004000042 : Winning 29 0x208028 0x2004000042 :=
  nodePacked 63 0 false
    [(0x40000000401, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7ffffbdffbdf7b94, .fork 0 10 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_2004001001 : Winning 29 0x208028 0x2004001001 :=
  nodePacked 23 1 false
    [(0xfe7ffd1ffb5f6606, .force 7 11 (.force 4 6 (.fork 55 38 39))),
    (0x100024000000040, .force 11 7 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))),
    (0x80008000000080, .force 22 20 (.force 63 43 (.force 60 41 (.force 45 30 (.force 61 62 (.force 29 13 (.force 25 17 (.force 19 28 (.fork 31 27 47)))))))))]
    [4, 8, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501041_4002008088,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501041_4002008808,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501041_4002008108,
     True.intro⟩

public theorem win_208028_2004001004 : Winning 29 0x208028 0x2004001004 :=
  nodePacked 63 0 false
    [(0x40000000401, .force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))),
    (0x7ffffbdffbdf6bd2, .fork 0 10 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_2004001400 : Winning 29 0x208028 0x2004001400 :=
  nodePacked 22 0 false
    [(0xfa7ff90ffb0f6007, .force 7 11 (.force 23 20 (.force 55 39 (.fork 4 6 38)))),
    (0x100025000000350, .force 11 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39)))))),
    (0x80008000900880, .force 41 60 (.force 1 61 (.force 0 2 (.force 9 13 (.force 25 57 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 63 42 47)))))))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_24002008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_200004002008200,
     True.intro⟩

public theorem win_208028_4004005000 : Winning 29 0x208028 0x4004005000 :=
  nodePacked 50 0 false
    [(0x400040000000405, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xe000400060000002, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 0 10 (.fork 60 40 41)))))),
    (0xbf3b8bf990f2bd0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000030000d00000, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 48 33 (.force 32 16 (.fork 42 47 63)))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000200000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000000001,
     True.intro⟩

public theorem win_208028_4004006000 : Winning 29 0x208028 0x4004006000 :=
  nodePacked 50 0 false
    [(0x400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xbfbb8bfbb0f1bd0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0xc000410040900000, .force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.force 0 10 (.fork 1 2 61)))))),
    (0x3000020000400000, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 42 63 (.force 32 47 (.fork 48 16 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_4005004000 : Winning 29 0x208028 0x4005004000 :=
  nodePacked 50 0 false
    [(0x400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0x100020000003bd0, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 42 63 (.force 48 33 (.fork 32 16 47))))))),
    (0xfafbf9bff0df0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_20842000200000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_20842000000020,
     True.intro⟩

public theorem win_208028_4006001000 : Winning 29 0x208028 0x4006001000 :=
  nodePacked 51 0 false
    [(0x8c000c0000000501, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 39 27 55))))),
    (0x7373f30ff15f2256, .force 27 39 (.force 11 7 (.force 43 59 (.force 0 10 (.fork 63 23 42))))),
    (0x8000b000800880, .force 35 19 (.force 0 10 (.force 42 63 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))]
    [14, 27, 50] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1042104000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1042004000400,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1842004000000,
     True.intro⟩

public theorem win_208028_4006004000 : Winning 29 0x208028 0x4006004000 :=
  nodePacked 50 0 false
    [(0x400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0x100020000002bd0, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 42 63 (.force 32 47 (.fork 48 16 33))))))),
    (0xfaf3f9bff0df0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [12, 24, 27, 51] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000200000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_20842000200000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842000200020,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842000200001,
     True.intro⟩

public theorem win_208028_4007000000 : Winning 29 0x208028 0x4007000000 :=
  nodePacked 27 0 false
    [(0x20000000401, .force 11 7 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))),
    (0xfef3fdbff0df0002, .force 7 11 (.force 6 4 (.force 10 0 (.force 14 2 (.fork 12 9 13))))),
    (0x100000000003bd4, .force 51 39 (.force 19 35 (.force 23 31 (.force 0 10 (.fork 63 42 43)))))]
    [14, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501401_400042104000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501401_400842004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501401_400042004008000,
     True.intro⟩

public theorem win_208028_400c004000 : Winning 29 0x208028 0x400c004000 :=
  nodePacked 50 0 false
    [(0x405, .force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))),
    (0x20000000002, .force 11 7 (.force 37 53 (.force 0 10 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))))),
    (0x908080000003bd0, .force 53 37 (.force 0 10 (.force 2 1 (.force 18 34 (.force 48 33 (.fork 63 42 58)))))),
    (0xf6f3f5bff0df0000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [24, 25] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_20842000000020,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842000200020,
     True.intro⟩

public theorem win_208028_400d000000 : Winning 29 0x208028 0x400d000000 :=
  nodePacked 25 0 false
    [(0x405, .force 37 53 (.force 13 49 (.force 9 1 (.fork 12 6 14)))),
    (0x2222002000002202, .force 0 10 (.force 42 63 (.force 8 59 (.force 4 12 (.fork 7 6 11))))),
    (0xddd9ff9ff0df19d0, .force 37 53 (.force 13 49 (.force 1 9 (.fork 0 2 10))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8021800080000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8401800080000000,
     True.intro⟩

public theorem win_208028_400e000000 : Winning 29 0x208028 0x400e000000 :=
  nodePacked 24 0 false
    [(0x40000000401, .force 7 11 (.force 6 4 (.force 37 53 (.force 22 52 (.force 41 60 (.force 1 61 (.fork 9 12 13))))))),
    (0x2042, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 0 10 (.fork 63 42 43)))))),
    (0xf7f3fbbff0df0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14))))),
    (0x800000000000b90, .force 0 10 (.force 37 53 (.force 42 63 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [12, 14, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_20044400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_20044400800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_100020044400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1000020044400000,
     True.intro⟩

public theorem win_208028_5004004000 : Winning 29 0x208028 0x5004004000 :=
  nodePacked 50 0 false
    [(0x400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.force 48 18 (.force 51 49 (.force 39 27 (.fork 23 20 55))))))))),
    (0x110028000103bd0, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 42 63 (.force 48 33 (.fork 32 16 47))))))),
    (0xfaebf90ffbcf0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_400842004000000,
     True.intro⟩

public theorem win_208028_6004000001 : Winning 29 0x208028 0x6004000001 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 7 11 (.force 60 22 (.force 6 4 (.force 30 45 (.force 12 9 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))))),
    (0xdffbfd0ffbdf0404, .force 1 61 (.force 7 11 (.force 6 4 (.fork 9 12 13)))),
    (0x3310, .force 61 1 (.force 7 11 (.force 60 22 (.force 63 62 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51)))))))),
    (0x8c0, .force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.force 22 60 (.force 28 19 (.force 31 30 (.force 63 47 (.fork 23 20 43)))))))))]
    [14, 36, 39, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601018_8021004000000001,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601018_8001004100000001,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601018_8001004000010001,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601018_8401004000000001,
     True.intro⟩

public theorem win_208028_6004004000 : Winning 29 0x208028 0x6004004000 :=
  nodePacked 50 0 false
    [(0x4, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 10 42))))))))),
    (0x500000000003b90, .force 0 10 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000000040, .force 0 10 (.force 2 1 (.force 34 18 (.force 51 17 (.force 39 27 (.force 42 63 (.force 22 62 (.force 23 20 (.fork 7 11 55))))))))),
    (0x400, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))))),
    (0xfafbf90ffbdf0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13))))),
    (0x40000000000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 10)))))))))]
    [0, 1, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8842004000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842004080000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_400842004000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842004000400,
     True.intro⟩

public theorem win_208028_7004000000 : Winning 29 0x208028 0x7004000000 :=
  nodePacked 39 0 false
    [(0x50000000403743, .force 7 11 (.force 23 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0xffabff0ffb9f0014, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x880, .force 51 27 (.force 35 19 (.force 43 47 (.force 0 10 (.fork 63 23 42)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501021_20042100200000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501021_20842000200000,
     True.intro⟩

public theorem win_208028_c004004000 : Winning 29 0x208028 0xc004004000 :=
  nodePacked 50 0 false
    [(0x400040000000407, .force 37 53 (.force 7 11 (.force 22 52 (.force 20 23 (.force 41 60 (.force 33 45 (.force 48 18 (.force 49 51 (.force 25 13 (.force 6 4 (.fork 9 12 57))))))))))),
    (0x100021000003bd0, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 42 63 (.force 48 33 (.fork 32 16 47))))))),
    (0xfafbf90ffbdf0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842004000400,
     True.intro⟩

public theorem win_208028_e004000000 : Winning 29 0x208028 0xe004000000 :=
  nodePacked 36 0 false
    [(0x405, .force 7 11 (.force 4 6 (.force 20 52 (.force 22 23 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 28 19 (.force 24 16 (.force 48 12 (.force 33 18 (.fork 17 29 49))))))))))))),
    (0xfefbfd0ffbdf0102, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x100000000003a90, .force 0 10 (.force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))),
    (0x20000000040, .force 0 10 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.force 4 52 (.force 12 8 (.force 48 24 (.force 33 18 (.force 32 16 (.fork 40 44 60)))))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_8021000000010001,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_8401000000010001,
     True.intro⟩

public theorem win_208028_40004080400 : Winning 29 0x208028 0x40004080400 :=
  nodePacked 58 0 false
    [(0xfa0ff90ffb873003, .force 37 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))),
    (0x50000000504004, .force 53 37 (.force 63 48 (.force 23 43 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))),
    (0x100025000000250, .force 11 7 (.force 53 37 (.force 63 48 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x80008000000980, .force 53 37 (.force 63 48 (.force 23 43 (.force 22 20 (.force 47 31 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))))),
    (0x20002000000000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 39 (.force 59 51 (.fork 57 25 56)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_42004001000 : Winning 29 0x208028 0x42004001000 :=
  nodePacked 22 0 false
    [(0xf000100010000007, .force 7 11 (.force 4 6 (.force 23 20 (.fork 55 38 39)))),
    (0xbff69deeb9f6bd0, .force 41 60 (.force 1 61 (.fork 0 2 10))),
    (0x400020000000000, .force 10 0 (.force 11 7 (.force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39)))))))]
    [10, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_24002008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_24802008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_124002008000,
     True.intro⟩

public theorem win_208028_42020000001 : Winning 29 0x208028 0x42020000001 :=
  nodePacked 47 1 false
    [(0x77e7735707177756, .force 63 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0x818000808080000, .force 63 31 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 39 43))))),
    (0x400000, .force 63 31 (.force 7 11 (.force 23 43 (.force 4 6 (.fork 55 38 39))))),
    (0x88000800000, .force 31 63 (.force 7 11 (.force 6 4 (.force 26 16 (.force 12 9 (.force 14 13 (.force 38 50 (.force 25 51 (.force 22 54 (.force 30 18 (.fork 60 41 45))))))))))),
    (0x80000000d0000000, .force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 35 43 (.fork 51 19 27))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501003_1000020000240010,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501003_1000020000240100,
     True.intro⟩

public theorem win_208028_42080000001 : Winning 29 0x208028 0x42080000001 :=
  nodePacked 22 1 false
    [(0xff7f3b0a7f0f7706, .force 7 11 (.force 4 6 (.force 55 38 (.fork 23 20 39)))),
    (0x405400000050, .force 7 11 (.force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))))),
    (0x80008000800880, .force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))),
    (0x100000, .force 7 11 (.force 6 4 (.force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_24810000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601041_124010000008,
     True.intro⟩

public theorem win_208028_440020001000 : Winning 29 0x208028 0x440020001000 :=
  nodePacked 63 0 false
    [(0x7fde3b8b5ade6fd7, .force 37 53 (.force 26 48 (.fork 31 16 47))),
    (0x21803085010000, .force 7 11 (.force 23 43 (.force 4 6 (.fork 55 38 39))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501009_1220200040000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501009_1022200040000,
     True.intro⟩

public theorem win_208028_1000005001000 : Winning 29 0x208028 0x1000005001000 :=
  nodePacked 36 0 false
    [(0x7b0eff0ff0df6707, .force 37 53 (.force 38 39 (.force 4 55 (.fork 7 6 11)))),
    (0x900060000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000000000, .force 7 11 (.force 4 6 (.force 38 55 (.force 52 20 (.fork 37 22 53))))),
    (0x8460000000000000, .force 7 11 (.force 4 6 (.force 38 55 (.force 52 20 (.fork 37 22 39)))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_8000842000008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_8000842080000000,
     True.intro⟩

public theorem win_208028_1001004001000 : Winning 29 0x208028 0x1001004001000 :=
  nodePacked 24 0 false
    [(0x2400040000000407, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 37 53 (.force 63 43 (.fork 22 20 52))))))),
    (0xd010090040540090, .force 0 10 (.force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x22000004840, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60))))))))),
    (0xbeef0cfba8b2300, .force 11 7 (.force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_1004004004000 : Winning 29 0x208028 0x1004004004000 :=
  nodePacked 50 0 false
    [(0x3747, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0x100020000000890, .force 0 10 (.force 2 1 (.force 34 18 (.force 51 17 (.force 27 39 (.force 42 63 (.force 22 62 (.force 23 20 (.fork 19 31 35))))))))),
    (0xfafaf9bffbdf0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13))))),
    (0x400040000000000, .force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 0 2 10)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
