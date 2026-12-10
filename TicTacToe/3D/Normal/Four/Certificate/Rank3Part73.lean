module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200028_40000000201 : Winning 30 0x200028 0x40000000201 :=
  nodePacked 41 1 false
    [(0xee0eb81bff0ffd06, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0x1d101c4009000d0, .force 37 53 (.force 45 33 (.force 61 1 (.force 29 13 (.force 60 22 (.force 30 15 (.force 28 31 (.force 12 44 (.fork 63 46 62))))))))),
    (0x400000, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.force 48 18 (.force 51 50 (.force 19 35 (.force 26 15 (.force 31 16 (.force 27 23 (.fork 25 13 24))))))))))),
    (0x1000400000000000, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000018,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002000000810,
     True.intro⟩

public theorem win_200028_40000000401 : Winning 30 0x200028 0x40000000401 :=
  nodePacked 41 1 false
    [(0x2202200202022b02, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xd9ddd9ddf9ddd0d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1011002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_111002000000000,
     True.intro⟩

public theorem win_200028_40000000801 : Winning 30 0x200028 0x40000000801 :=
  nodePacked 41 1 false
    [(0x200a200222022202, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xdfd5d9d9ddddd5d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x20002400000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000002001 : Winning 30 0x200028 0x40000002001 :=
  nodePacked 4 1 false
    [(0xff0ffb0fff8fdf06, .force 7 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 24 12 (.force 56 60 (.force 40 8 (.force 44 32 (.force 41 35 (.fork 33 18 45))))))))))))),
    (0xc000d000100000, .force 7 6 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 24 12 (.force 56 60 (.force 40 8 (.force 44 32 (.force 41 35 (.fork 33 18 45))))))))))))),
    (0x2000000000, .force 6 7 (.force 12 9 (.force 38 55 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))),
    (0x30000000000000, .force 6 7 (.force 12 9 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_40000002081,
     True.intro⟩

public theorem win_200028_40000004001 : Winning 30 0x200028 0x40000004001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9ddfddd9dd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000008001 : Winning 30 0x200028 0x40000008001 :=
  nodePacked 41 1 false
    [(0x2802000202022302, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xd7ddd9ddfddd5cd4, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 12 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x200000000000, .force 61 1 (.force 60 22 (.force 53 37 (.force 57 49 (.force 25 9 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000020001 : Winning 30 0x200028 0x40000020001 :=
  nodePacked 41 1 false
    [(0xeec6d9d9bb9077d6, .force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.force 56 11 (.fork 60 22 52)))))),
    (0x1310022440d0800, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x200000008000, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0x400000, .force 37 53 (.force 45 33 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 35 44 (.force 39 36 (.force 51 19 (.force 15 27 (.force 60 30 (.fork 57 25 54))))))))))))),
    (0x1000000000000000, .force 37 53 (.force 33 45 (.force 1 61 (.force 48 18 (.force 15 26 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_3002000002000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1002002002000,
     True.intro⟩

public theorem win_200028_40000040001 : Winning 30 0x200028 0x40000040001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9ddfdd9ddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000080001 : Winning 30 0x200028 0x40000080001 :=
  nodePacked 22 1 false
    [(0xff0fbb1bff07ff06, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xd040c4008000d0, .force 41 60 (.force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x100000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))),
    (0x20002000000000, .force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40000800001 : Winning 30 0x200028 0x40000800001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xddddd9ddfd5dddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))),
    (0x200000000000, .force 22 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 1 61 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40001000001 : Winning 30 0x200028 0x40001000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9ddfcddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40004000001 : Winning 30 0x200028 0x40004000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xd9ddd9ddf9ddd9d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1011002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1101002000000000,
     True.intro⟩

public theorem win_200028_40004001000 : Winning 30 0x200028 0x40004001000 :=
  nodePacked 41 0 false
    [(0xdbddd9ddd9ddc9d5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2002200222022202, .force 22 60 (.force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x2000000000, .force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.force 0 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 28 19 (.force 31 30 (.fork 15 10 47)))))))))))]
    [10, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1011004000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1001004000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1101004000000000,
     True.intro⟩

public theorem win_200028_40008000001 : Winning 30 0x200028 0x40008000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9ddf5ddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40010000001 : Winning 30 0x200028 0x40010000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9ddedddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40020000001 : Winning 30 0x200028 0x40020000001 :=
  nodePacked 15 1 false
    [(0xff0ffb0fdf8f7706, .force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))),
    (0xd000d0001008d0, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))),
    (0x400000, .force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))))),
    (0x20000000000000, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_42020000001,
     True.intro⟩

public theorem win_200028_40040000001 : Winning 30 0x200028 0x40040000001 :=
  nodePacked 41 1 false
    [(0x2802000202022302, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xd7ddd9ddbddddcd4, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x200000000000, .force 61 1 (.force 60 22 (.force 53 37 (.force 57 49 (.force 25 9 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40080000001 : Winning 30 0x200028 0x40080000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9dd7dddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40200000001 : Winning 30 0x200028 0x40200000001 :=
  nodePacked 22 1 false
    [(0xff0fbb19ff0fff06, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x40c400900050, .force 60 41 (.force 37 53 (.force 7 52 (.force 15 11 (.force 30 45 (.fork 26 18 48)))))),
    (0xc0000000000080, .force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.force 51 38 (.fork 19 28 35))))))),
    (0x30002000000000, .force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_40400000001 : Winning 30 0x200028 0x40400000001 :=
  nodePacked 41 1 false
    [(0x2202000002002202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xddd59999fdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x200000000000, .force 22 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 1 61 (.fork 9 12 13))))))]
    [17, 38, 46, 51] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_3002000002000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_b002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_7002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_3002002000000,
     True.intro⟩

public theorem win_200028_40800000001 : Winning 30 0x200028 0x40800000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9d5fdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_41000000001 : Winning 30 0x200028 0x41000000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd9cdfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_42000000001 : Winning 30 0x200028 0x42000000001 :=
  nodePacked 38 1 false
    [(0x2000020000002002, .force 4 55 (.force 6 7 (.force 22 54 (.force 23 20 (.force 12 9 (.force 25 51 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))),
    (0xcf2d591edd1f0d04, .force 4 55 (.force 6 7 (.force 9 12 (.force 1 13 (.force 41 61 (.fork 22 54 60)))))),
    (0x220002200c000, .force 4 55 (.force 6 7 (.force 22 54 (.force 41 60 (.force 1 61 (.fork 9 12 13))))))]
    [4, 6, 7, 9, 12, 22, 23, 32, 39, 47, 52, 54, 55, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408040,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408020,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1080000000408000,
     moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2010e8_1000004000408210)),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408001,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000040408000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_100000000040a000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000200000408000,
     moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2010e8_1000000000408610)),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_201088_1000000000408200,
     moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2010c8_1000040000408200),
     True.intro⟩

public theorem win_200028_44000000001 : Winning 30 0x200028 0x44000000001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xdddd9999fdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x200200000000, .force 22 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 1 61 (.fork 9 12 13)))))),
    (0x2000000000, .force 1 61 (.force 22 60 (.force 20 23 (.force 9 13 (.force 25 57 (.force 29 17 (.force 28 19 (.force 16 24 (.fork 31 26 30)))))))))]
    [34, 46, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_b002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_d002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_9002000000800,
     True.intro⟩

public theorem win_200028_44004000000 : Winning 30 0x200028 0x44004000000 :=
  nodePacked 22 0 false
    [(0x1d19999f09d88d5, .force 37 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0x3302, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.force 15 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))),
    (0xfa02220209020000, .force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 1 13 (.force 0 2 (.fork 15 10 11))))))),
    (0x28002002000000, .force 41 60 (.force 1 61 (.force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))))]
    [10, 14, 34, 46, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1011000000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001001000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000010001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001100000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001000001001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1101000000001000,
     True.intro⟩

public theorem win_200028_48000000001 : Winning 30 0x200028 0x48000000001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xddddd95dfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))),
    (0x200000000000, .force 22 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 1 61 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_50000000001 : Winning 30 0x200028 0x50000000001 :=
  nodePacked 41 1 false
    [(0x2202000002122202, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0xcdddd8ddfdcdddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x200000000000, .force 37 53 (.force 1 61 (.force 22 60 (.force 20 23 (.force 7 52 (.force 6 4 (.fork 9 12 13)))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1042100000000,
     True.intro⟩

public theorem win_200028_80004001000 : Winning 30 0x200028 0x80004001000 :=
  nodePacked 22 0 false
    [(0xff0ff71ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x900000, .force 41 60 (.force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_84004000000 : Winning 30 0x200028 0x84004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbf0bffb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000070000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_84004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4084004000000,
     True.intro⟩

public theorem win_200028_c0000000001 : Winning 30 0x200028 0xc0000000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddd1ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_100004001000 : Winning 30 0x200028 0x100004001000 :=
  nodePacked 0 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0xfffe0ffab8befd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d0040540000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100014001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000100004001000,
     True.intro⟩

public theorem win_200028_104004000000 : Winning 30 0x200028 0x104004000000 :=
  nodePacked 41 0 false
    [(0xd0000d0000500005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 15 11 (.force 23 20 (.force 63 43 (.fork 0 10 42))))))),
    (0xffbe0bffb8fbfd0, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1048000400000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1208000400000000,
     True.intro⟩

public theorem win_200028_140000000001 : Winning 30 0x200028 0x140000000001 :=
  nodePacked 41 1 false
    [(0x2802200202022302, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xd7ddc9ddfddddcd4, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_200004001000 : Winning 30 0x200028 0x200004001000 :=
  nodePacked 22 0 false
    [(0xff4fdf0ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000f0000000d0, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_204004000000 : Winning 30 0x200028 0x204004000000 :=
  nodePacked 0 1 false
    [(0x2000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffbd8bffb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000070000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_204004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4204004000000,
     True.intro⟩

public theorem win_200028_400004001000 : Winning 30 0x200028 0x400004001000 :=
  nodePacked 63 0 false
    [(0x7000070000000103, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xfffb0fffb0feec4, .force 43 23 (.force 42 0 (.force 41 40 (.force 61 1 (.fork 60 22 62))))),
    (0x80000d00010, .force 53 37 (.force 0 42 (.force 10 15 (.force 48 58 (.force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_404004000000 : Winning 30 0x200028 0x404004000000 :=
  nodePacked 22 0 false
    [(0x90000900005, .force 41 60 (.force 37 53 (.force 7 52 (.force 1 61 (.force 9 13 (.fork 6 4 12)))))),
    (0xffbb0bbfb0fbfd2, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x20000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.fork 7 11 52))))))),
    (0xf000000000000000, .force 37 53 (.force 7 52 (.force 6 4 (.force 15 11 (.force 12 9 (.force 10 0 (.fork 14 2 13)))))))]
    [14, 34, 42, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1101000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1100010001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1001100000001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_1100001001000,
     True.intro⟩

public theorem win_200028_440000000001 : Winning 30 0x200028 0x440000000001 :=
  nodePacked 41 1 false
    [(0x2802000002022302, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xd7dd9999fddddcd4, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x20002200000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))),
    (0x200000000000, .force 22 60 (.force 37 53 (.force 7 52 (.force 6 4 (.force 1 61 (.fork 9 12 13))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_7002000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_d002000000000,
     True.intro⟩

public theorem win_200028_800004001000 : Winning 30 0x200028 0x800004001000 :=
  nodePacked 22 0 false
    [(0xff0f7f1ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_804004000000 : Winning 30 0x200028 0x804004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffb71bffb0fbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_804004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4804004000000,
     True.intro⟩

public theorem win_200028_1000004001000 : Winning 30 0x200028 0x1000004001000 :=
  nodePacked 15 0 false
    [(0xfe02fd0ff80f2707, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))),
    (0xc00c002904050, .force 7 11 (.force 0 10 (.force 2 1 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0xe0002000000880, .force 0 10 (.force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))),
    (0x110020000400000, .force 0 10 (.force 1 2 (.force 11 7 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 27 39 (.force 43 59 (.fork 63 23 42)))))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1000005001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1001004001000,
     True.intro⟩

public theorem win_200028_1004004000000 : Winning 30 0x200028 0x1004004000000 :=
  nodePacked 15 0 false
    [(0x403, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xfffaffbefbde0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14))))),
    (0x100013bd0, .force 0 10 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_1004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_5004004000000,
     True.intro⟩

public theorem win_200028_1040000000001 : Winning 30 0x200028 0x1040000000001 :=
  nodePacked 41 1 false
    [(0x2000000000002202, .force 37 53 (.force 45 33 (.force 60 22 (.force 15 30 (.force 7 11 (.force 4 6 (.force 38 55 (.force 35 44 (.force 39 36 (.fork 51 19 27)))))))))),
    (0x59dcd9dcfddcddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x622002202020000, .force 22 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55)))))),
    (0x8000200000000000, .force 53 37 (.force 60 22 (.force 61 1 (.force 57 49 (.force 51 54 (.force 35 19 (.force 25 9 (.fork 38 12 44))))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1222000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1022200000000,
     True.intro⟩

public theorem win_200028_2000004001000 : Winning 30 0x200028 0x2000004001000 :=
  nodePacked 22 0 false
    [(0xdd0dff1ffb0fef07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x22f000e0000000d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_2004004000000 : Winning 30 0x200028 0x2004004000000 :=
  nodePacked 15 0 false
    [(0x443, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xfff9ffbdfbdd0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 13 1 (.fork 12 6 14))))),
    (0x200023b90, .force 0 10 (.force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_2004004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_6004004000000,
     True.intro⟩

public theorem win_200028_2040000000001 : Winning 30 0x200028 0x2040000000001 :=
  nodePacked 4 1 false
    [(0xdd0dfb0fff8fff06, .force 7 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 24 12 (.force 56 60 (.force 40 8 (.force 44 32 (.force 41 35 (.fork 33 18 45))))))))))))),
    (0xc000c000100000, .force 7 6 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 24 12 (.force 56 60 (.force 40 8 (.force 44 32 (.force 41 35 (.fork 33 18 45))))))))))))),
    (0x3000000000, .force 38 55 (.force 6 7 (.force 22 54 (.force 41 60 (.force 1 61 (.fork 9 12 13)))))),
    (0x30000000000000, .force 6 7 (.force 12 9 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))))),
    (0x2200000000000000, .force 7 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200038_2040000000081,
     True.intro⟩

public theorem win_200028_4000004001000 : Winning 30 0x200028 0x4000004001000 :=
  nodePacked 15 0 false
    [(0xfe0bfd0ffb8f2707, .force 7 11 (.force 4 6 (.force 38 55 (.force 37 53 (.force 36 39 (.fork 52 20 22)))))),
    (0x1b000b0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000100000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x40000000400000, .force 0 10 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4000004005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_4004004001000,
     True.intro⟩

public theorem win_200028_4004004000000 : Winning 30 0x200028 0x4004004000000 :=
  nodePacked 14 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004010000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004100000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020005000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020014000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004020000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020006000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020024000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004040000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020044000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020004800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_10002000c000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020084000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020104000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100021004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100030004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100120004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020204000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100022004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100220004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020404000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_100701000_842002800000),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100060004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100420004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100020804000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100028004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_1000a0004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_100820004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_101020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_110020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_1100020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_102020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_120020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_300020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_2100020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_104020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_140020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_500020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_4100020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_108020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_180020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_900020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201820_8100020004000000,
     True.intro⟩

public theorem win_200028_4040000000001 : Winning 30 0x200028 0x4040000000001 :=
  nodePacked 41 1 false
    [(0x2202200202022202, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddd9d9ddfdddddd4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000401 : Winning 30 0x200028 0x8000000000401 :=
  nodePacked 41 1 false
    [(0x2002200200002b02, .force 22 60 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddd5ddd9fdddd0d4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0x220002000000000, .force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_10002002002000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_12002002000000,
     True.intro⟩

public theorem win_200028_8000000000402 : Winning 30 0x200028 0x8000000000402 :=
  nodePacked 22 0 false
    [(0xf0000f0000000005, .force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xff7f0ffff0ffbd0, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000404 : Winning 30 0x200028 0x8000000000404 :=
  nodePacked 6 0 false
    [(0x4737dd3fdf1f0901, .force 4 7 (.force 38 55 (.force 9 12 (.force 1 13 (.force 41 61 (.fork 22 54 60)))))),
    (0x2000004020007202, .force 7 4 (.force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 11 26))))))),
    (0x90, .force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 20 23 (.force 25 57 (.force 54 38 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))))))))),
    (0x220000408000, .force 4 7 (.force 12 9 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 63 58 (.fork 0 8 42))))))))),
    (0x88c0008000800000, .force 7 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))),
    (0x1000000000000000, .force 7 4 (.force 9 12 (.force 1 13 (.force 15 11 (.force 37 53 (.force 22 52 (.force 41 61 (.force 48 26 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000410 : Winning 30 0x200028 0x8000000000410 :=
  nodePacked 41 0 false
    [(0xd0000d0000c00005, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0xff7f0ffff1ffbc0, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000440 : Winning 30 0x200028 0x8000000000440 :=
  nodePacked 22 0 false
    [(0xe0000d0000900001, .force 60 41 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30)))))),
    (0xff7f0ffff0fbb92, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x1000020000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 15 11 (.force 63 43 (.force 47 31 (.fork 42 0 32)))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_10000002100010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200089_10001002000010,
     True.intro⟩

public theorem win_200028_8000000000480 : Winning 30 0x200028 0x8000000000480 :=
  nodePacked 41 0 false
    [(0x92400d0000d00005, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000000000002, .force 37 53 (.force 33 45 (.force 48 18 (.force 60 22 (.force 26 15 (.fork 56 11 52)))))),
    (0x4db7f0ffff0ffb50, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000500 : Winning 30 0x200028 0x8000000000500 :=
  nodePacked 9 0 false
    [(0x4737dd3fdd1f0805, .force 1 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x2002, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.force 23 20 (.force 63 43 (.force 42 0 (.fork 62 2 61))))))))),
    (0x88000c00200d0d0, .force 1 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))),
    (0x400000, .force 1 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.fork 0 2 42))))))),
    (0x8040000000800000, .force 1 13 (.force 0 2 (.force 6 12 (.force 7 4 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))),
    (0x2000220020000000, .force 1 13 (.force 0 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x1000000000000000, .force 1 13 (.force 0 2 (.force 6 12 (.force 4 7 (.force 37 53 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000600 : Winning 30 0x200028 0x8000000000600 :=
  nodePacked 0 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x777f8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000e00,
     True.intro⟩

public theorem win_200028_8000000000c00 : Winning 30 0x200028 0x8000000000c00 :=
  nodePacked 9 0 false
    [(0x4737dd3fdd1f0105, .force 6 12 (.force 1 13 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x2002, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))))))),
    (0x400200d0d0, .force 1 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))),
    (0x400000, .force 1 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.fork 0 2 42))))))),
    (0x88c0008000800000, .force 37 53 (.force 1 13 (.force 6 12 (.force 7 4 (.force 41 61 (.fork 22 52 60)))))),
    (0x2000220020000000, .force 1 13 (.force 0 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x1000000000000000, .force 1 13 (.force 0 2 (.force 6 12 (.force 4 7 (.force 37 53 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000001002 : Winning 30 0x200028 0x8000000001002 :=
  nodePacked 15 0 false
    [(0x8401840104010401, .force 7 11 (.force 4 6 (.force 37 53 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0x7bd67b9ef9de6bd4, .force 37 53 (.force 0 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000000, .force 0 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8000002001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208028_8004000001002,
     True.intro⟩

public theorem win_200028_8000000001004 : Winning 30 0x200028 0x8000000001004 :=
  nodePacked 41 0 false
    [(0xddd5dd9dfdddcdd1, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000020002, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 22 52 60)))))),
    (0x222202200002200, .force 61 1 (.force 60 22 (.force 63 62 (.force 42 0 (.fork 43 23 40)))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_20004002001000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_28004002000000,
     True.intro⟩

public theorem win_200028_8000000001010 : Winning 30 0x200028 0x8000000001010 :=
  nodePacked 0 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1bffd0fefc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001010,
     True.intro⟩

public theorem win_200028_8000000001040 : Winning 30 0x200028 0x8000000001040 :=
  nodePacked 0 1 false
    [(0x5000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2777b8bfdd0fef90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8880440020000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001040,
     True.intro⟩

public theorem win_200028_8000000001080 : Winning 30 0x200028 0x8000000001080 :=
  nodePacked 0 1 false
    [(0x7bd67b9ef9de6b56, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001080,
     True.intro⟩

public theorem win_200028_8000000001100 : Winning 30 0x200028 0x8000000001100 :=
  nodePacked 0 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0bffd8feed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001100,
     True.intro⟩

end TicTacToe.Qubic
