module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004400400_40000208020 : Winning 29 0x2004400400 0x40000208020 :=
  nodePacked 38 0 false
    [(0x7fbbfb9ffb9f3b9a, .force 14 50 (.fork 6 2 54))]
    [0, 2, 6, 14, 50, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_1005002001000,
     moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c600080_1000c002088000),
     moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c600080_1000c002808000),
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_1005002010000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_1005082000000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_1005002800000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_9005002000000,
     True.intro⟩

public theorem win_2004400400_40000240020 : Winning 29 0x2004400400 0x40000240020 :=
  nodePacked 38 0 false
    [(0x7fbbfb9ffb9bbb9a, .force 6 54 (.fork 14 2 50)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5042001000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_8005042000000,
     True.intro⟩

public theorem win_2004400400_40040200020 : Winning 29 0x2004400400 0x40040200020 :=
  nodePacked 38 0 false
    [(0x7fbbfb9fbb9fbb9a, .force 14 50 (.fork 6 2 54)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5002041000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_8005002040000,
     True.intro⟩

public theorem win_2004400400_40100000028 : Winning 29 0x2004400400 0x40100000028 :=
  nodePacked 38 0 false
    [(0xffbbfb9efbbfbb93, .force 14 50 (.fork 6 2 54)),
    (0x40000000000044, .force 36 39 (.force 48 15 (.force 12 24 (.force 50 14 (.fork 51 25 49))))),
    (0x4000000004000, .force 36 39 (.force 52 7 (.force 4 20 (.force 55 21 (.fork 54 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_401000000a0 : Winning 29 0x2004400400 0x401000000a0 :=
  nodePacked 6 0 false
    [(0xffbbfb9efbbfbb1b, .force 14 2 (.fork 38 50 54)),
    (0x44004000004004, .force 18 30 (.force 48 15 (.force 3 33 (.force 12 9 (.force 24 36 (.force 25 27 (.force 13 49 (.force 28 19 (.fork 60 41 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_40100008020 : Winning 29 0x2004400400 0x40100008020 :=
  nodePacked 23 0 false
    [(0x10000fa2f0001, .force 7 52 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 6 2 54))))),
    (0xfffefbde01007bde, .force 21 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004c00400_40100108020,
     True.intro⟩

public theorem win_2004400400_40100040020 : Winning 29 0x2004400400 0x40100040020 :=
  nodePacked 38 0 false
    [(0xffbbfb9efbbbbb9b, .force 6 54 (.fork 14 2 50)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_40140000020 : Winning 29 0x2004400400 0x40140000020 :=
  nodePacked 38 0 false
    [(0xffbbfb9ebbbfbb9b, .force 14 50 (.fork 6 2 54)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_60000200020 : Winning 29 0x2004400400 0x60000200020 :=
  nodePacked 25 0 false
    [(0x4c005001005044, .force 15 48 (.force 28 19 (.force 30 18 (.force 29 31 (.force 45 60 (.fork 13 49 61)))))),
    (0x5fb0f08ff89f0b98, .force 13 49 (.force 15 48 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x3000000002000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x8000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 6 2 54))))))))]
    [0, 1, 40, 43, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_44000200021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_44000200030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_44400200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400400_e0000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_80044000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_8000044000200020,
     True.intro⟩

public theorem win_2004400400_60100000020 : Winning 29 0x2004400400 0x60100000020 :=
  nodePacked 36 0 false
    [(0xffbbf00efbbfbb9b, .force 38 39 (.force 14 50 (.fork 6 2 54))),
    (0x40000000000044, .force 38 39 (.force 50 14 (.force 48 15 (.force 51 49 (.fork 12 24 25))))),
    (0x400c000004000, .force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 8 0 (.force 18 30 (.force 9 11 (.fork 3 6 33))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005400020_21002002200,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005400020_200021002002000,
     True.intro⟩

public theorem win_2004400400_840000000028 : Winning 29 0x2004400400 0x840000000028 :=
  nodePacked 38 0 false
    [(0xffbb7b9ffbbfbb93, .force 14 50 (.fork 6 2 54)),
    (0x40000000000044, .force 14 50 (.force 15 48 (.force 12 13 (.force 39 36 (.fork 51 25 27))))),
    (0x4000000004000, .force 36 39 (.force 52 7 (.force 4 20 (.force 55 21 (.fork 54 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_8400000000a0 : Winning 29 0x2004400400 0x8400000000a0 :=
  nodePacked 6 0 false
    [(0xffbb7b9ffbbfbb1b, .force 14 2 (.fork 38 50 54)),
    (0x44004000004004, .force 18 30 (.force 48 15 (.force 3 33 (.force 12 9 (.force 24 36 (.force 25 27 (.force 13 49 (.force 28 19 (.fork 60 41 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_840000008020 : Winning 29 0x2004400400 0x840000008020 :=
  nodePacked 38 0 false
    [(0x7fbb7b9f7bbf3b9b, .force 14 50 (.fork 6 2 54)),
    (0x4000000004004, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53)))))]
    [6, 31, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_3001002100000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_7001002000000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_3001002800000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_b001002000000,
     True.intro⟩

public theorem win_2004400400_840000040020 : Winning 29 0x2004400400 0x840000040020 :=
  nodePacked 38 0 false
    [(0xffbb7b9ffbbbbb9b, .force 6 54 (.fork 14 2 50)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_840040000020 : Winning 29 0x2004400400 0x840040000020 :=
  nodePacked 38 0 false
    [(0xffbb7b9fbbbfbb9b, .force 14 50 (.fork 6 2 54)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 60 56 (.force 28 44 (.fork 25 19 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_860000000020 : Winning 29 0x2004400400 0x860000000020 :=
  nodePacked 39 0 false
    [(0xffbb700ffbbfbb9b, .force 38 36 (.force 6 54 (.fork 14 2 50))),
    (0x5000004044, .force 7 52 (.force 23 55 (.force 15 48 (.force 3 11 (.force 27 51 (.force 19 31 (.fork 25 24 28))))))),
    (0x44000000000000, .force 7 52 (.force 55 23 (.force 15 48 (.force 51 27 (.force 3 11 (.force 19 35 (.force 38 36 (.fork 25 12 28))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c400020_200028002002000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c400020_28002002200,
     True.intro⟩

public theorem win_2004400400_1040000200020 : Winning 29 0x2004400400 0x1040000200020 :=
  nodePacked 38 0 false
    [(0x7fbafb9ffb9fbb9a, .force 6 54 (.fork 14 2 50))]
    [0, 2, 6, 14, 50, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5002009000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5012008000,
     moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_200c600080_1100c002800000),
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5002018000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5082008000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_5002808000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_8005002008000,
     True.intro⟩

public theorem win_2004400400_1040100000020 : Winning 29 0x2004400400 0x1040100000020 :=
  nodePacked 38 0 false
    [(0xffbafb9efbbebb9a, .force 6 54 (.fork 14 2 50)),
    (0x4000000004004, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53)))))]
    [0, 6, 16, 54] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_100200b000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_100210a000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_100200e000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005600000_100280a000,
     True.intro⟩

public theorem win_2004400400_1840000000020 : Winning 29 0x2004400400 0x1840000000020 :=
  nodePacked 11 0 false
    [(0x6eee79df7bbf7357, .force 7 52 (.force 3 15 (.fork 41 56 60))),
    (0x1000000000000008, .force 9 8 (.force 18 30 (.force 41 56 (.force 52 7 (.force 25 57 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))))))),
    (0x10000000000080, .force 9 8 (.force 18 30 (.force 41 56 (.force 60 3 (.force 25 57 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))))))),
    (0x8000000080008000, .force 9 8 (.force 41 56 (.force 3 60 (.force 52 7 (.force 6 12 (.force 14 2 (.fork 38 50 54))))))),
    (0x20000000000, .force 7 52 (.force 3 15 (.force 9 8 (.force 6 12 (.force 14 2 (.fork 38 50 54))))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400c00_101840000000020,
     True.intro⟩

public theorem win_2004400400_1000040000200020 : Winning 29 0x2004400400 0x1000040000200020 :=
  nodePacked 25 0 false
    [(0x208048000202, .force 13 49 (.force 15 48 (.force 14 12 (.force 6 2 (.fork 38 50 54))))),
    (0x6ff0db0fb09f49dc, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0x8004001009000, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 45 61 (.force 41 33 (.force 11 56 (.fork 9 8 57)))))))),
    (0x6001000002000, .force 7 52 (.force 30 18 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.fork 15 48 51)))))))]
    [0, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_8040000200021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_9040000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400400_8008040000200020,
     True.intro⟩

public theorem win_2004400400_1000040100000020 : Winning 29 0x2004400400 0x1000040100000020 :=
  nodePacked 38 0 false
    [(0xefbbfb9efbbfbb9b, .force 14 50 (.fork 6 2 54)),
    (0x4000000004004, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53))))),
    (0x40000000000040, .force 36 39 (.force 48 15 (.force 12 24 (.force 50 14 (.fork 51 25 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_1000840000000020 : Winning 29 0x2004400400 0x1000840000000020 :=
  nodePacked 38 0 false
    [(0xefbb7b9ffbbfbb9b, .force 14 50 (.fork 6 2 54)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 48 15 (.force 12 24 (.force 0 8 (.force 16 32 (.fork 21 31 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004400400_8000040000200020 : Winning 29 0x2004400400 0x8000040000200020 :=
  nodePacked 0 1 false
    [(0x6bced9ddbb9b7356, .force 30 18 (.force 7 52 (.force 15 48 (.force 60 45 (.fork 3 11 41))))),
    (0x10020000000888, .force 48 15 (.force 16 32 (.force 18 30 (.force 19 17 (.force 25 28 (.force 24 27 (.force 12 36 (.force 49 13 (.fork 51 38 50))))))))),
    (0x420200240040000, .force 48 15 (.force 16 32 (.force 52 7 (.force 60 56 (.force 20 40 (.force 24 28 (.fork 36 4 12)))))))]
    [15, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400401_8000040000208020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400401_8001040000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400401_9000040000200020,
     True.intro⟩

end TicTacToe.Qubic
