module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1429_1002000208040 : Winning 28 0x1429 0x1002000208040 :=
  nodePacked 26 1 false
    [(0x2006, .force 42 58 (.force 8 4 (.force 11 9 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))),
    (0x80004000000010, .force 1 2 (.force 9 13 (.force 11 8 (.force 42 58 (.force 41 56 (.force 40 43 (.fork 60 20 22))))))),
    (0xff7eff9ffbdf4080, .force 1 2 (.force 8 4 (.fork 9 11 13))),
    (0xb00, .force 2 1 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 34 38 (.fork 18 30 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_40000200160 : Winning 28 0x1489 0x40000200160 :=
  nodePacked 37 1 false
    [(0xe6eed9dfb99b6216, .force 15 11 (.force 22 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x1000004008800, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))),
    (0x1110220040440000, .force 15 11 (.force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.fork 48 24 26))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_6004004220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_4002004004220,
     True.intro⟩

public theorem win_1489_40000200860 : Winning 28 0x1489 0x40000200860 :=
  nodePacked 48 1 false
    [(0xa000e840e0006, .force 36 24 (.force 4 8 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xffd4fbd07bd0e310, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 36 24 (.force 33 18 (.force 4 8 (.force 1 2 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51))))))))),
    (0x100000000, .force 2 1 (.force 8 4 (.force 18 33 (.force 34 50 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_8000000081088001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_8000800081080001,
     True.intro⟩

public theorem win_1489_40000208060 : Winning 28 0x1489 0x40000208060 :=
  nodePacked 48 1 false
    [(0xee4e7a8eeece6a06, .force 8 4 (.force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1190815011100110, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 36 24 (.force 33 18 (.force 4 8 (.force 1 2 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51))))))))),
    (0x100000000, .force 2 1 (.force 8 4 (.force 18 33 (.force 34 50 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_8000000084088001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_8000800084080001,
     True.intro⟩

public theorem win_1489_40100000160 : Winning 28 0x1489 0x40100000160 :=
  nodePacked 37 1 false
    [(0xe7eed9dcf9bb6216, .force 15 11 (.force 22 52 (.force 41 60 (.force 48 26 (.fork 33 18 45))))),
    (0x1000004008800, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))),
    (0x1010220200440000, .force 15 11 (.force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.fork 48 24 26))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_4084004220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_4000084004220,
     True.intro⟩

public theorem win_1489_40100000860 : Winning 28 0x1489 0x40100000860 :=
  nodePacked 37 1 false
    [(0xe080008000b00116, .force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 13 49 (.force 15 14 (.force 30 45 (.fork 26 18 48)))))))),
    (0xe6ef90eff0fe200, .force 1 2 (.force 22 52 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 39 (.fork 4 8 38))))))),
    (0x5000000000, .force 1 2 (.force 4 8 (.force 22 52 (.force 41 60 (.force 33 45 (.force 61 21 (.force 49 17 (.force 25 13 (.fork 57 9 53))))))))),
    (0x1100020000000000, .force 52 22 (.force 4 8 (.force 36 20 (.force 38 39 (.force 25 51 (.force 13 49 (.force 15 14 (.fork 48 24 26)))))))),
    (0x1000000000000, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_20084000224,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_2000000084000224,
     True.intro⟩

public theorem win_1489_40100008060 : Winning 28 0x1489 0x40100008060 :=
  nodePacked 37 1 false
    [(0xeca6d986ada76006, .force 8 4 (.force 9 11 (.force 22 52 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))),
    (0x101200040100110, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))),
    (0x248001810080a00, .force 1 2 (.force 4 8 (.force 22 52 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 55 38 39))))))),
    (0x2000000, .force 1 2 (.force 22 52 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 39 (.fork 4 8 38))))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 9 11 (.force 22 52 (.force 41 60 (.force 25 57 (.force 49 13 (.fork 33 17 45)))))))),
    (0x1000020000000000, .force 2 1 (.force 4 8 (.force 52 22 (.force 36 20 (.force 48 24 (.force 18 33 (.force 34 50 (.force 38 39 (.fork 51 17 25)))))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_20084000221,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_2000000084000221,
     True.intro⟩

public theorem win_1489_42000000860 : Winning 28 0x1489 0x42000000860 :=
  nodePacked 21 1 false
    [(0x6000000000000006, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x80000000000110, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))),
    (0xf7f790eff0fe200, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 8 38)))))),
    (0x9000009000900000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x4000000000, .force 1 2 (.force 4 8 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))))),
    (0x20000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))))]
    [22, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_42000400860,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_42100000860,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_842000000860,
     True.intro⟩

public theorem win_1489_42000008060 : Winning 28 0x1489 0x42000008060 :=
  nodePacked 21 1 false
    [(0x6000000000000006, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x80000000000110, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))))),
    (0x97766996f9976a00, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x800100802080000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 8 38)))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 9 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46))))))))),
    (0x20000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x8000000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [22, 26, 32, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_42000408060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_42004008060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_42100008060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_842000008060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_1042000008060,
     True.intro⟩

public theorem win_1489_42000200060 : Winning 28 0x1489 0x42000200060 :=
  nodePacked 53 1 false
    [(0xff5f7b9effdf6006, .force 8 4 (.fork 11 9 15)),
    (0x80004000000000, .force 11 15 (.fork 8 4 9))]
    [4, 8, 9, 11, 15, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_80010000000b0001,
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_186720000_1000038818001)),
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_186620000_1000030098001),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_8001000040090001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_8001000004090001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_8021000000090001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_8401000000090001,
     True.intro⟩

public theorem win_1489_42100000060 : Winning 28 0x1489 0x42100000060 :=
  nodePacked 47 1 false
    [(0xffdf7bdeffdf6006, .force 8 4 (.fork 11 9 15)),
    (0x310, .force 15 11 (.force 63 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))]
    [11, 15, 21, 53] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1940a_84200224,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1940a_84200221,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1940a_2084200220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1940a_20000084200220,
     True.intro⟩

public theorem win_1489_44000000160 : Winning 28 0x1489 0x44000000160 :=
  nodePacked 22 1 false
    [(0xe7ea9999f9bb2216, .force 15 11 (.force 37 52 (.force 41 60 (.force 48 26 (.fork 33 18 45))))),
    (0x4000800, .force 1 2 (.force 37 52 (.force 41 60 (.force 21 61 (.force 23 20 (.force 33 45 (.force 17 49 (.force 63 43 (.fork 29 25 46))))))))),
    (0x400000000c000, .force 2 1 (.force 52 37 (.force 60 41 (.force 40 20 (.force 44 28 (.force 48 56 (.fork 32 16 36))))))),
    (0x11002200040000, .force 15 11 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47))))))),
    (0x20000000000, .force 2 1 (.force 15 11 (.force 13 14 (.force 37 52 (.force 26 48 (.force 25 49 (.force 19 28 (.force 27 24 (.fork 51 35 39))))))))),
    (0x1000200000000000, .force 1 2 (.force 15 11 (.force 37 52 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 14 25)))))))]
    [25, 34, 46, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_22004000860,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_22200000860,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_222000000860,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_100022000000860,
     True.intro⟩

public theorem win_1489_44000000860 : Winning 28 0x1489 0x44000000860 :=
  nodePacked 22 1 false
    [(0xee6ea883ea8ee206, .force 8 4 (.force 60 41 (.force 40 20 (.force 56 24 (.fork 52 37 48))))),
    (0x1000100110, .force 1 2 (.force 37 52 (.force 41 60 (.force 21 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x181110815010000, .force 4 8 (.force 41 60 (.force 52 37 (.force 1 2 (.force 21 61 (.fork 20 23 36)))))),
    (0x10000000200000, .force 1 2 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))))),
    (0x2000000000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_22200000160,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_222000000160,
     True.intro⟩

public theorem win_1489_44000008060 : Winning 28 0x1489 0x44000008060 :=
  nodePacked 22 1 false
    [(0xeefe208aeaae6a06, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x110, .force 52 37 (.force 60 41 (.force 40 20 (.force 48 56 (.force 32 16 (.fork 36 24 44)))))),
    (0x101990115010000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 20 23 (.fork 52 36 37)))))),
    (0x100000, .force 1 2 (.force 4 8 (.force 52 37 (.force 60 41 (.force 48 56 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x1000000000, .force 37 52 (.force 1 2 (.force 41 60 (.force 21 61 (.force 8 4 (.force 20 23 (.force 9 11 (.force 25 57 (.force 17 29 (.fork 33 45 49)))))))))),
    (0x2000000000, .force 2 1 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))))),
    (0x1000020000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_22200001060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_222000001060,
     True.intro⟩

public theorem win_1489_44000400060 : Winning 28 0x1489 0x44000400060 :=
  nodePacked 54 1 false
    [(0xbfbfbbbbffbf6002, .force 11 15 (.fork 8 4 9)),
    (0x4000000000000000, .force 2 1 (.force 11 15 (.fork 8 4 9)))]
    [2, 4, 8, 9, 11, 15, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_105680000_1000010050009,
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_106780000_9000011810001),
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_105680000_1000010810009,
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_106780000_9000090810001),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1056c0000_1000058010009),
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_105680000_1000012010009,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_105680000_100001001000d,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_105680000_100001001000b,
     True.intro⟩

public theorem win_1489_44400000060 : Winning 28 0x1489 0x44400000060 :=
  nodePacked 46 1 false
    [(0xffbfbbbbffbf6006, .force 11 15 (.fork 8 4 9)),
    (0x310, .force 29 63 (.force 15 11 (.force 13 14 (.force 45 61 (.force 60 30 (.fork 44 28 47))))))]
    [11, 15, 22, 54] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29281_22200860,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29281_22200068,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29281_2022200060,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29281_20000022200060,
     True.intro⟩

public theorem win_1489_444000000060 : Winning 28 0x1489 0x444000000060 :=
  nodePacked 34 1 false
    [(0xffbfbbbbffbf6006, .force 11 15 (.fork 8 4 9)),
    (0x8b10, .force 1 2 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_21829_20022200600,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_21829_200000022200600,
     True.intro⟩

public theorem win_1489_840100000060 : Winning 28 0x1489 0x840100000060 :=
  nodePacked 37 1 false
    [(0xffff7bdeffff6006, .force 8 4 (.fork 11 9 15)),
    (0x8b10, .force 1 2 (.force 22 52 (.force 41 60 (.force 45 33 (.force 61 21 (.force 13 29 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_842000000060 : Winning 28 0x1489 0x842000000060 :=
  nodePacked 32 1 false
    [(0xffdf7bdeffdf6006, .force 8 4 (.fork 11 9 15)),
    (0x8b10, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11829_40084200600,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11829_400000084200600,
     True.intro⟩

public theorem win_1489_1000000200160 : Winning 28 0x1489 0x1000000200160 :=
  nodePacked 37 1 false
    [(0xeee0eddfed970216, .force 15 11 (.force 13 14 (.force 25 49 (.force 22 52 (.force 28 19 (.fork 60 41 44)))))),
    (0x100000000008800, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))),
    (0xe100012086000, .force 15 11 (.force 22 52 (.force 60 41 (.force 30 45 (.force 26 18 (.force 42 58 (.fork 2 1 62))))))),
    (0x1010020000400000, .force 15 11 (.force 13 14 (.force 1 2 (.force 49 25 (.force 17 33 (.force 51 34 (.force 39 27 (.force 38 36 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_1000000200860 : Winning 28 0x1489 0x1000000200860 :=
  nodePacked 37 1 false
    [(0x4, .force 22 52 (.force 60 41 (.force 20 40 (.force 28 44 (.force 16 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))),
    (0x68800c1008100310, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38)))))))),
    (0x8004802082000, .force 4 8 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62)))))))),
    (0x8666f187e587c000, .force 2 1 (.force 8 4 (.force 22 52 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))),
    (0x10000000, .force 2 1 (.force 8 4 (.force 22 52 (.force 42 62 (.force 25 59 (.force 13 49 (.force 14 15 (.force 26 58 (.fork 38 50 51)))))))))]
    [1, 22, 41, 52, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_80000020000002a4,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_8000022000000224,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20948a_8000002000400a24),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_a000002000000224,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_c000002000000224,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_9000002000000224,
     True.intro⟩

public theorem win_1489_1000000208060 : Winning 28 0x1489 0x1000000208060 :=
  nodePacked 26 1 false
    [(0x7056f01ff0df6006, .force 8 4 (.force 42 58 (.force 25 59 (.force 24 27 (.force 56 40 (.fork 11 9 41)))))),
    (0x800000008000110, .force 2 1 (.force 42 58 (.force 22 62 (.force 30 18 (.force 41 60 (.force 43 40 (.force 37 52 (.force 56 11 (.force 47 32 (.force 39 35 (.fork 23 55 63))))))))))),
    (0xb0001000a00, .force 8 4 (.force 42 58 (.force 25 59 (.force 38 51 (.force 50 14 (.force 34 46 (.fork 2 1 18))))))),
    (0x28800c002000000, .force 2 1 (.force 42 58 (.force 22 62 (.force 41 60 (.force 40 43 (.force 56 11 (.fork 8 4 24))))))),
    (0x40000000000, .force 8 4 (.force 11 9 (.force 41 56 (.force 60 22 (.force 20 40 (.force 44 28 (.force 38 35 (.force 25 51 (.force 27 24 (.force 43 59 (.force 63 23 (.force 1 2 (.force 62 61 (.force 46 29 (.fork 14 30 50))))))))))))))),
    (0x100000000000000, .force 8 4 (.force 9 11 (.force 42 58 (.force 25 59 (.force 57 41 (.force 38 51 (.force 34 46 (.force 50 14 (.fork 2 1 18))))))))),
    (0x8400000000000000, .force 8 4 (.force 11 9 (.force 41 56 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 27 24 (.fork 59 42 43)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20902c_8000040004000441,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20902c_8400000004000441,
     True.intro⟩

public theorem win_1489_1002000200060 : Winning 28 0x1489 0x1002000200060 :=
  nodePacked 53 1 false
    [(0xff5eff9ffbdf6006, .force 8 4 (.fork 11 9 15))]
    [4, 8, 9, 11, 15, 26, 38, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_186620000_10400200d0001),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_1002020090001,
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_186620000_1040030090001),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_1002040090001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_182640000_1002004090001,
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_186740000_1002040898001)),
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_186620000_1040020090009),
     moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_186620000_1040220090001),
     True.intro⟩

public theorem win_1489_10002000408040 : Winning 28 0x1489 0x10002000408040 :=
  nodePacked 38 1 false
    [(0x77467717f11f6a06, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x88a0888008a00130, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x802000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 26 58 (.fork 50 14 18))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209281_10022000400028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209281_1010002000400028,
     True.intro⟩

public theorem win_1489_10002004408000 : Winning 28 0x1489 0x10002004408000 :=
  nodePacked 48 1 false
    [(0xffeeffdfbbbb6806, .force 6 9 (.fork 4 5 8)),
    (0x40000370, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_b008004008000,
     True.intro⟩

public theorem win_1489_10042000400004 : Winning 28 0x1489 0x10042000400004 :=
  nodePacked 62 1 false
    [(0xbfef7bdeffbf6352, .fork 15 5 11),
    (0x20, .force 9 6 (.fork 11 8 15)),
    (0x8800, .force 6 9 (.fork 4 5 8))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_205680000_1001000041048,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_205680000_1001000041208,
     True.intro⟩

public theorem win_1489_11002000408000 : Winning 28 0x1489 0x11002000408000 :=
  nodePacked 26 1 false
    [(0x4246, .force 42 58 (.force 63 21 (.force 23 43 (.force 55 39 (.force 8 4 (.fork 59 25 51)))))),
    (0xeeeeffdffbbf2930, .force 6 9 (.fork 2 1 14))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20902c_e000040000400001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20902c_d000040000400001,
     True.intro⟩

public theorem win_1489_20040000200060 : Winning 28 0x1489 0x20040000200060 :=
  nodePacked 37 1 false
    [(0xffdffbdfffdf6006, .force 11 15 (.fork 8 4 9)),
    (0x8b10, .force 1 2 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 33 17 (.force 18 48 (.force 26 30 (.force 24 27 (.fork 20 16 40)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_20042000000060 : Winning 28 0x1489 0x20042000000060 :=
  nodePacked 21 1 false
    [(0xffdf7bdeffdf6006, .force 8 4 (.fork 11 9 15)),
    (0x8b10, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 51 38 59)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_20042100000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_20842000000060,
     True.intro⟩

public theorem win_1489_21000000200060 : Winning 28 0x1489 0x21000000200060 :=
  nodePacked 37 1 false
    [(0x7bdeffdfffdf6006, .force 11 15 (.fork 8 4 9)),
    (0x310, .force 15 11 (.force 13 14 (.force 25 49 (.force 22 52 (.force 28 19 (.fork 60 41 44)))))),
    (0x8800, .force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_8420002000000220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20940a_8021002000000220,
     True.intro⟩

public theorem win_1489_40044000000060 : Winning 28 0x1489 0x40044000000060 :=
  nodePacked 22 1 false
    [(0xffbfbbbbffbf6006, .force 11 15 (.fork 8 4 9)),
    (0x110, .force 15 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x8a00, .force 4 8 (.force 52 37 (.force 60 41 (.fork 20 36 40))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_20022200000060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208219_20222000000060,
     True.intro⟩

public theorem win_1489_4010002000400004 : Winning 28 0x1489 0x4010002000400004 :=
  nodePacked 42 1 false
    [(0xbfeffbdfffbf6352, .fork 15 5 11),
    (0x8820, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_900b_1020000000284 : Winning 28 0x900b 0x1020000000284 :=
  nodePacked 25 4 false
    [(0xffe0cd01f9bd0930, .force 13 14 (.force 49 37 (.force 51 38 (.fork 17 33 34)))),
    (0x8000000000040, .force 8 4 (.force 5 10 (.force 14 13 (.force 42 59 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))))),
    (0x1630ba04426400, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x4400000000, .force 8 4 (.force 13 14 (.force 37 49 (.force 42 59 (.force 47 32 (.fork 63 21 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_900b_1020000000a04 : Winning 28 0x900b 0x1020000000a04 :=
  nodePacked 25 4 false
    [(0xfef0a991f9f900b0, .force 13 14 (.force 51 38 (.force 17 34 (.fork 49 33 37)))),
    (0x6102a00066440, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x440000000100, .force 10 5 (.force 13 14 (.force 49 37 (.force 51 38 (.fork 17 33 34))))),
    (0x4400000000, .force 8 4 (.force 13 14 (.force 10 5 (.force 37 49 (.force 42 59 (.force 47 32 (.fork 63 21 31))))))),
    (0x8000000000000, .force 8 4 (.force 13 14 (.force 10 5 (.force 42 59 (.force 63 21 (.force 47 31 (.fork 37 32 49)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_209089_8002002002820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_209089_a002000002820,
     True.intro⟩

public theorem win_9029_280412 : Winning 28 0x9029 0x280412 :=
  nodePacked 41 2 false
    [(0xee7efd9dbb936344, .force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33))))),
    (0x101002244040880, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x1000000000400000, .force 11 7 (.force 9 6 (.force 14 13 (.force 26 56 (.force 38 50 (.fork 25 51 57))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_4104004210,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_4004100004210,
     True.intro⟩

public theorem win_9029_600412 : Winning 28 0x9029 0x600412 :=
  nodePacked 38 2 false
    [(0xdff0fd8ff00f0bc4, .force 14 13 (.force 26 50 (.force 25 51 (.force 24 27 (.fork 48 36 37))))),
    (0x7001005006000, .force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x2000000, .force 14 13 (.force 6 9 (.force 11 7 (.force 26 50 (.force 37 48 (.force 39 36 (.force 41 56 (.force 35 44 (.fork 51 19 27))))))))),
    (0x2008000000, .force 14 13 (.force 9 6 (.force 26 50 (.force 25 51 (.force 41 57 (.fork 11 7 56)))))),
    (0x8000000000000, .force 14 13 (.force 6 9 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.force 60 28 (.force 45 30 (.fork 37 33 48)))))))))]
    [20, 23, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_7000004210,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_e000004210,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_6004004210,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_4006000004210,
     True.intro⟩

public theorem win_9029_a00412 : Winning 28 0x9029 0xa00412 :=
  nodePacked 38 2 false
    [(0xdff2fd8ff00f0bc4, .force 14 13 (.force 26 50 (.force 25 51 (.force 48 37 (.fork 24 27 36))))),
    (0x500300d006000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x8000002000000, .force 14 13 (.force 6 9 (.force 11 7 (.force 26 50 (.force 41 56 (.fork 22 54 60))))))]
    [20, 22, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_d000004210,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_e000004210,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_c004004210,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209049_400c000004210,
     True.intro⟩

public theorem win_9029_200200412 : Winning 28 0x9029 0x200200412 :=
  nodePacked 41 2 false
    [(0xed75edb0ed056984, .force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))),
    (0x208000002000240, .force 11 7 (.force 26 56 (.force 14 13 (.force 38 50 (.force 44 35 (.fork 60 22 28)))))),
    (0x1000100d10d80000, .force 11 7 (.force 9 6 (.force 14 13 (.force 26 56 (.force 38 50 (.fork 25 51 57))))))]
    [17, 38, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_5000104210,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_4004104210,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_10004000104210,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_4004000104210,
     True.intro⟩

public theorem win_9029_1002000002480 : Winning 28 0x9029 0x1002000002480 :=
  nodePacked 22 1 false
    [(0xc1100d0000a00006, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x2eecf0dffd1f4b50, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x1000020000000000, .force 2 1 (.force 6 9 (.force 8 4 (.force 42 62 (.force 25 59 (.fork 38 51 54))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_209049_8004004004210,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_209049_c004000004210,
     True.intro⟩

public theorem win_9029_8000000200412 : Winning 28 0x9029 0x8000000200412 :=
  nodePacked 41 2 false
    [(0xec36fd9dbb9b6344, .force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33))))),
    (0x301002004000880, .force 9 6 (.force 14 13 (.force 60 22 (.force 28 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))),
    (0x240440000, .force 11 7 (.force 9 6 (.force 25 57 (.force 26 56 (.force 24 27 (.fork 48 36 37)))))),
    (0x1040000000000000, .force 11 7 (.force 9 6 (.force 14 13 (.force 26 56 (.force 48 37 (.force 24 36 (.fork 25 27 57)))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_1004004004210,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_209049_5004000004210,
     True.intro⟩

public theorem win_9029_8004002000440 : Winning 28 0x9029 0x8004002000440 :=
  nodePacked 22 1 false
    [(0xc000040000200006, .force 14 13 (.force 41 60 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x3fc7fb9ffd9f6010, .force 2 1 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63))))),
    (0x30002000000b80, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11029_4084200010 : Winning 28 0x11029 0x4084200010 :=
  nodePacked 55 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 48 32 (.force 18 33 (.force 39 23 (.force 51 27 (.fork 19 17 35))))))),
    (0x2240, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0xff7bffbf7bde8d80, .force 1 2 (.fork 9 6 13))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680040_1000001041208,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680040_1001000041208,
     True.intro⟩

public theorem win_11029_40084200400 : Winning 28 0x11029 0x40084200400 :=
  nodePacked 58 1 false
    [(0x88ef88ef08cee006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2)),
    (0x40, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11029_800084208000 : Winning 28 0x11029 0x800084208000 :=
  nodePacked 63 1 false
    [(0xcee0ccf08ce2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2)),
    (0x40, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))]
    [37, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_24004640080_1202240008008),
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086400400_20040000208021,
     True.intro⟩

public theorem win_11029_1000084208000 : Winning 28 0x11029 0x1000084208000 :=
  nodePacked 37 1 false
    [(0xcee0ccf08ce0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x200, .force 4 8 (.force 7 6 (.force 52 22 (.force 20 36 (.force 60 40 (.fork 28 24 44)))))),
    (0x40, .force 1 2 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 19 18 35))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001409_1842080008000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104001409_8001842000008000,
     True.intro⟩

public theorem win_11029_80000084200010 : Winning 28 0x11029 0x80000084200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0xff7fffbf7bdecd80, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_11029_400000084200400 : Winning 28 0x11029 0x400000084200400 :=
  nodePacked 42 1 false
    [(0x88ef88ef08cee006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6)),
    (0x40, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x200, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11029_8000000084208000 : Winning 28 0x11029 0x8000000084208000 :=
  nodePacked 47 1 false
    [(0xcee0ccf08ce2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6)),
    (0x2000000040, .force 48 32 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x200, .force 48 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180001409_8001842000008000,
     True.intro⟩

public theorem win_1800b_1048000000200004 : Winning 28 0x1800b 0x1048000000200004 :=
  nodePacked 57 4 false
    [(0x5cf0, .force 48 32 (.force 33 18 (.force 37 26 (.force 49 17 (.force 25 13 (.fork 41 9 45)))))),
    (0xedb7ffffffde0100, .force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12)))),
    (0x2200, .force 11 7 (.force 48 32 (.force 26 37 (.force 56 41 (.force 58 59 (.fork 10 5 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800b_1208000000200004 : Winning 28 0x1800b 0x1208000000200004 :=
  nodePacked 54 4 false
    [(0x1890, .force 5 10 (.force 48 32 (.force 37 26 (.force 33 18 (.force 49 17 (.fork 13 9 25)))))),
    (0x6660, .force 48 32 (.force 18 33 (.force 37 26 (.force 7 11 (.force 52 22 (.force 55 53 (.force 23 39 (.force 63 43 (.force 19 17 (.fork 31 27 47)))))))))),
    (0xedb7ffffffde0100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19009_8000000704000 : Winning 28 0x19009 0x8000000704000 :=
  nodePacked 23 1 false
    [(0xfff7ffffff0e2006, .force 7 11 (.force 6 9 (.fork 5 4 10))),
    (0xff0, .force 48 32 (.force 18 33 (.force 19 17 (.force 31 27 (.fork 63 43 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19009_8000000b04000 : Winning 28 0x19009 0x8000000b04000 :=
  nodePacked 22 1 false
    [(0xfff7ffffff0e2006, .force 7 11 (.force 6 9 (.fork 5 4 10))),
    (0xff0, .force 48 32 (.force 18 33 (.fork 26 30 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1020100000021 : Winning 28 0x1900a 0x1020100000021 :=
  nodePacked 51 2 false
    [(0x7356f17677566704, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0x8ca00c0080a000d0, .force 27 39 (.force 25 38 (.force 24 26 (.force 28 20 (.fork 19 22 35))))),
    (0x8808080800, .force 14 13 (.force 38 25 (.force 26 50 (.force 31 21 (.force 63 47 (.force 29 46 (.force 30 28 (.force 22 18 (.fork 6 9 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1020100000041 : Winning 28 0x1900a 0x1020100000041 :=
  nodePacked 63 2 false
    [(0xffe0dfe1ffe0fb4, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x7000700060006000, .force 11 7 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))),
    (0x80000000, .force 11 7 (.force 14 13 (.force 43 23 (.force 27 59 (.force 46 29 (.force 30 62 (.force 45 60 (.force 47 44 (.fork 39 35 51))))))))),
    (0x800000000000, .force 29 46 (.force 23 43 (.force 13 14 (.force 7 11 (.force 45 61 (.force 30 60 (.force 31 28 (.force 27 19 (.fork 39 51 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1020100000201 : Winning 28 0x1900a 0x1020100000201 :=
  nodePacked 63 2 false
    [(0xdfe0dfe1dfe0df4, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x7000700060006000, .force 11 7 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))),
    (0x80000000, .force 11 7 (.force 14 13 (.force 43 23 (.force 27 59 (.force 46 29 (.force 30 62 (.force 45 60 (.force 47 44 (.fork 39 35 51))))))))),
    (0x800000000000, .force 29 46 (.force 23 43 (.force 13 14 (.force 7 11 (.force 45 61 (.force 30 60 (.force 31 28 (.force 27 19 (.fork 39 51 55)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_200a600400_408040004080008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_200a600400_408040804080000,
     True.intro⟩

public theorem win_1900a_1020100002001 : Winning 28 0x1900a 0x1020100002001 :=
  nodePacked 63 2 false
    [(0x77767576777e4774, .force 11 7 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))),
    (0x880088008800080, .force 31 47 (.force 29 46 (.force 28 30 (.force 21 26 (.force 25 17 (.force 51 38 (.fork 19 22 35))))))),
    (0x8000000000800, .force 31 47 (.force 26 21 (.force 29 46 (.force 30 28 (.force 18 22 (.force 23 43 (.fork 19 17 27))))))),
    (0x80000000, .force 23 43 (.force 6 9 (.force 7 11 (.force 4 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x800000000, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x800000000000, .force 29 46 (.force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.force 31 19 (.force 26 21 (.force 24 25 (.fork 28 20 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1020100004001 : Winning 28 0x1900a 0x1020100004001 :=
  nodePacked 63 2 false
    [(0x77767576777e2774, .force 11 7 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))),
    (0x888088808800880, .force 29 46 (.force 9 6 (.force 31 47 (.force 26 21 (.force 30 28 (.force 45 60 (.fork 13 5 61))))))),
    (0x80000000, .force 23 43 (.force 6 9 (.force 7 11 (.force 4 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x800000000000, .force 29 46 (.force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.force 31 19 (.force 26 21 (.force 24 25 (.fork 28 20 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1000100400041 : Winning 28 0x1900c 0x1000100400041 :=
  nodePacked 63 1 false
    [(0xfbe0fbe1fbe0fb2, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x7000700060006000, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x80000000, .force 14 13 (.force 11 7 (.force 46 29 (.force 30 62 (.force 43 23 (.force 27 59 (.force 39 51 (.force 47 35 (.fork 45 44 60))))))))),
    (0x800000000000, .force 23 43 (.force 29 46 (.force 7 11 (.force 13 14 (.force 39 55 (.force 27 51 (.force 31 19 (.force 45 61 (.fork 30 28 60)))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002640400_408040004080008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002640400_400040804080008,
     True.intro⟩

public theorem win_1900c_1000100400201 : Winning 28 0x1900c 0x1000100400201 :=
  nodePacked 63 1 false
    [(0x7000700060006022, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0xffe0ffe1fbe0dd0, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x80000000, .force 14 13 (.force 11 7 (.force 46 29 (.force 30 62 (.force 43 23 (.force 27 59 (.force 39 51 (.force 47 35 (.fork 45 44 60))))))))),
    (0x800000000000, .force 23 43 (.force 29 46 (.force 7 11 (.force 13 14 (.force 39 55 (.force 27 51 (.force 31 19 (.force 45 61 (.fork 30 28 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1000100400401 : Winning 28 0x1900c 0x1000100400401 :=
  nodePacked 51 1 false
    [(0xfff0ff90d9900bf2, .force 19 35 (.force 18 17 (.force 14 13 (.force 38 25 (.fork 50 26 34))))),
    (0x6006026066000, .force 19 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0xe00280000, .force 27 39 (.force 25 38 (.force 26 24 (.force 14 13 (.force 11 7 (.force 41 56 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1000100402001 : Winning 28 0x1900c 0x1000100402001 :=
  nodePacked 63 1 false
    [(0x7770777a77344772, .force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x880, .force 31 47 (.force 26 21 (.force 23 43 (.force 27 19 (.force 24 25 (.force 28 20 (.fork 29 30 46))))))),
    (0x88e0884088a0000, .force 6 9 (.force 14 10 (.force 11 7 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))),
    (0x80000000, .force 6 9 (.force 14 10 (.force 11 7 (.force 46 29 (.force 30 62 (.force 43 23 (.force 27 59 (.force 39 51 (.force 47 35 (.fork 45 44 60)))))))))),
    (0x800000000000, .force 23 43 (.force 29 46 (.force 7 11 (.force 39 55 (.force 27 51 (.force 31 19 (.force 26 21 (.force 24 25 (.fork 28 20 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1000100404001 : Winning 28 0x1900c 0x1000100404001 :=
  nodePacked 63 1 false
    [(0x7770777a77342772, .force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x88e000400000880, .force 31 47 (.force 26 21 (.force 23 43 (.force 27 19 (.force 24 25 (.force 28 20 (.fork 29 30 46))))))),
    (0x800a0000, .force 23 43 (.force 6 9 (.force 7 11 (.force 4 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x88008800000, .force 31 47 (.force 29 46 (.force 30 28 (.force 21 26 (.force 25 17 (.force 6 9 (.force 7 11 (.force 4 5 (.fork 38 51 55))))))))),
    (0x800000000000, .force 23 43 (.force 29 46 (.force 7 11 (.force 39 55 (.force 27 51 (.force 31 19 (.force 26 21 (.force 24 25 (.fork 28 20 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19028_1000104000041 : Winning 28 0x19028 0x1000104000041 :=
  nodePacked 60 1 false
    [(0xffe8eee0bfe0f96, .force 14 13 (.force 28 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))),
    (0x60006000e0006000, .force 28 44 (.force 20 24 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0x8000111010000000, .force 13 14 (.force 9 1 (.force 41 22 (.force 25 57 (.force 37 49 (.fork 45 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19028_1002100000041 : Winning 28 0x19028 0x1002100000041 :=
  nodePacked 63 1 false
    [(0x77667756773e6716, .force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51))))),
    (0x898088808c00880, .force 47 31 (.force 14 13 (.force 46 29 (.force 30 62 (.fork 45 44 60))))),
    (0x80000000, .force 29 46 (.force 13 14 (.force 1 9 (.force 61 45 (.force 41 21 (.fork 60 22 62))))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2082600400_8420040004080000,
     True.intro⟩

end TicTacToe.Qubic
