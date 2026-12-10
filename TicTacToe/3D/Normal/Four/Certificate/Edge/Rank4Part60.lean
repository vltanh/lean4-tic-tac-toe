module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004220000_20000012000001 : Winning 29 0x2004220000 0x20000012000001 :=
  nodePacked 41 1 false
    [(0x2002200200000002, .force 11 56 (.force 15 48 (.force 16 31 (.force 3 7 (.force 18 19 (.fork 22 30 60)))))),
    (0xdfdddddde995fffc, .force 33 45 (.fork 1 49 61))]
    [19, 22] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_2008000001200002,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_2008020001200000,
     True.intro⟩

public theorem win_2004220000_20000020000801 : Winning 29 0x2004220000 0x20000020000801 :=
  nodePacked 25 1 false
    [(0xffdfffdf0080f7fe, .force 16 31 (.force 19 18 (.force 28 22 (.fork 24 20 27)))),
    (0xd05d0000, .force 48 15 (.force 49 13 (.force 51 50 (.force 12 38 (.fork 24 27 36))))),
    (0x9000000, .force 16 31 (.force 48 15 (.force 49 13 (.force 33 1 (.fork 18 3 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_20000082000001 : Winning 29 0x2004220000 0x20000082000001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 11 56 (.force 15 48 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0xdfdddddd79ddfffc, .force 33 45 (.fork 1 49 61)),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.force 27 59 (.force 39 51 (.force 35 47 (.fork 38 36 44)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_21000002000001 : Winning 29 0x2004220000 0x21000002000001 :=
  nodePacked 38 1 false
    [(0x7b4eff0e0100ff6e, .force 36 39 (.force 16 31 (.force 18 19 (.force 22 30 (.force 52 7 (.fork 20 4 23)))))),
    (0x90009000100090, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))),
    (0x138000000, .force 16 31 (.force 39 36 (.force 55 4 (.force 23 7 (.force 18 19 (.fork 22 20 30))))))]
    [16, 18, 19, 22, 23, 30, 31, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4040008088,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064020c0_12004040008028)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4040008018,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4040208008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4040108008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_20004040008008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_10004040008008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_204040008008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1000004040008008,
     True.intro⟩

public theorem win_2004220000_40000402010000 : Winning 29 0x2004220000 0x40000402010000 :=
  nodePacked 41 0 false
    [(0xdfbdddd9f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_70000000000001 : Winning 29 0x2004220000 0x70000000000001 :=
  nodePacked 55 1 false
    [(0xff0fffdf0080fffe, .force 25 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0xd95d0000, .force 48 15 (.force 25 29 (.force 49 13 (.force 51 50 (.fork 38 4 12))))),
    (0x22000000, .force 48 15 (.force 16 31 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_b0000000000001 : Winning 29 0x2004220000 0xb0000000000001 :=
  nodePacked 54 1 false
    [(0xff0fffdf4080fffe, .force 16 31 (.force 19 18 (.force 25 29 (.force 28 22 (.fork 24 20 27))))),
    (0x880d0000, .force 48 15 (.force 25 29 (.force 49 13 (.force 51 50 (.force 57 60 (.force 41 9 (.fork 33 1 45))))))),
    (0x33500000, .force 48 15 (.force 16 31 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_e0000000000001 : Winning 29 0x2004220000 0xe0000000000001 :=
  nodePacked 52 1 false
    [(0xff0fffdf3310ff7e, .force 16 31 (.force 18 19 (.fork 22 7 30))),
    (0x40000080, .force 16 31 (.force 19 18 (.force 25 29 (.force 28 22 (.fork 24 20 27))))),
    (0x88cd0000, .force 48 15 (.force 56 60 (.force 41 11 (.force 1 61 (.fork 33 45 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100000002000021 : Winning 29 0x2004220000 0x100000002000021 :=
  nodePacked 38 1 false
    [(0xee0eff0f08406b4e, .force 16 31 (.force 19 18 (.force 4 55 (.force 36 39 (.force 20 52 (.force 24 28 (.fork 48 12 15))))))),
    (0x10b1009001101090, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 22 30 (.force 62 42 (.fork 54 6 58))))))),
    (0x400000708c0400, .force 15 48 (.force 50 14 (.force 39 36 (.force 55 4 (.force 51 27 (.force 63 59 (.fork 31 16 47))))))),
    (0x10000, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 15 48 (.force 32 47 (.force 3 11 (.force 51 27 (.force 46 34 (.force 60 57 (.force 45 30 (.force 41 33 (.fork 35 19 44))))))))))))))))),
    (0x80000000, .force 39 36 (.force 55 4 (.force 7 23 (.force 15 48 (.force 11 3 (.force 27 51 (.force 43 59 (.force 35 47 (.force 41 44 (.force 1 61 (.fork 33 45 49)))))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1804000040008,
     True.intro⟩

public theorem win_2004220000_100000002040001 : Winning 29 0x2004220000 0x100000002040001 :=
  nodePacked 38 1 false
    [(0xfe0fff0ff989ff0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x90001000100090, .force 16 31 (.force 50 14 (.force 48 15 (.force 49 51 (.force 1 33 (.force 61 41 (.fork 53 5 57))))))),
    (0x20, .force 16 31 (.force 50 14 (.force 4 55 (.force 36 39 (.force 20 52 (.force 24 28 (.fork 48 12 15))))))),
    (0x60000000400040, .force 16 31 (.force 48 15 (.force 4 55 (.force 36 39 (.force 24 12 (.fork 20 28 52)))))),
    (0x8000000000, .force 16 31 (.force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100000002080001 : Winning 29 0x2004220000 0x100000002080001 :=
  nodePacked 22 1 false
    [(0xeeeedddcb9907776, .force 7 52 (.force 30 18 (.force 15 48 (.force 60 45 (.fork 3 11 41))))),
    (0x1001220340058808, .force 52 7 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x10000000000080, .force 18 30 (.force 48 15 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100000002400001 : Winning 29 0x2004220000 0x100000002400001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 33 45 (.force 48 15 (.force 16 31 (.fork 18 3 19)))),
    (0xdefddddde995fffc, .force 33 45 (.fork 1 49 61)),
    (0x200200000000, .force 15 48 (.force 1 61 (.force 5 53 (.force 13 9 (.force 14 12 (.force 38 50 (.force 36 39 (.force 44 35 (.force 31 16 (.force 32 40 (.fork 47 42 63)))))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_18020000200002,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_2018020000200000,
     True.intro⟩

public theorem win_2004220000_100000002800001 : Winning 29 0x2004220000 0x100000002800001 :=
  nodePacked 38 1 false
    [(0xfe0fff0ff90dff0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xf00010005000d0, .force 16 31 (.force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.fork 18 3 19)))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 15 48 (.force 51 27 (.force 63 59 (.fork 31 16 47))))))),
    (0x8000000000, .force 16 31 (.force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_10000000a000001 : Winning 29 0x2004220000 0x10000000a000001 :=
  nodePacked 22 1 false
    [(0xfeffffdf3190fffe, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100000012000001 : Winning 29 0x2004220000 0x100000012000001 :=
  nodePacked 22 1 false
    [(0xfeffffdf0990fffe, .force 18 30 (.fork 16 19 31)),
    (0xe00d0000, .force 52 7 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100000082000001 : Winning 29 0x2004220000 0x100000082000001 :=
  nodePacked 22 1 false
    [(0xeeeedddc39987776, .force 7 52 (.force 30 18 (.force 15 48 (.force 60 45 (.fork 3 11 41))))),
    (0x1001220340058808, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x10000000000080, .force 18 30 (.force 48 15 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100000402010000 : Winning 29 0x2004220000 0x100000402010000 :=
  nodePacked 22 0 false
    [(0xfe0fff0bf90cff4f, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))),
    (0xf000d000900030, .force 18 30 (.force 48 15 (.force 33 3 (.force 1 49 (.fork 41 45 61))))),
    (0x80, .force 5 53 (.force 20 23 (.force 15 48 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_200000402000200 : Winning 29 0x2004220000 0x200000402000200 :=
  nodePacked 41 0 false
    [(0xddfdddd9f9ddfdfd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_200020002000001 : Winning 29 0x2004220000 0x200020002000001 :=
  nodePacked 9 1 false
    [(0x800180020000f00a, .force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38)))))))),
    (0x5ddc7ddd61100dd4, .force 5 53 (.force 1 13 (.force 16 31 (.force 18 19 (.force 48 15 (.fork 33 3 49)))))),
    (0x2022000000000020, .force 16 31 (.force 15 48 (.force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.force 55 39 (.force 3 11 (.force 6 12 (.fork 38 4 54)))))))))),
    (0x988c0000, .force 5 53 (.force 13 1 (.force 15 48 (.force 14 12 (.force 38 50 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))))))),
    (0x400000, .force 5 53 (.force 13 1 (.force 15 48 (.force 12 14 (.force 3 6 (.force 7 11 (.force 16 31 (.force 19 18 (.force 51 35 (.force 39 27 (.force 38 36 (.fork 55 4 23))))))))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220200_200020002010001,
     True.intro⟩

public theorem win_2004220000_400000002010008 : Winning 29 0x2004220000 0x400000002010008 :=
  nodePacked 38 0 false
    [(0xbb0bff0ff91cff07, .force 53 5 (.force 39 36 (.force 55 4 (.force 52 54 (.fork 7 22 23))))),
    (0x40d4000000c000d0, .force 39 36 (.force 15 48 (.force 51 27 (.force 0 34 (.fork 5 10 53))))),
    (0x20009000000020, .force 50 14 (.force 48 15 (.force 51 49 (.force 0 34 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_400000082000008 : Winning 29 0x2004220000 0x400000082000008 :=
  nodePacked 38 0 false
    [(0xbb0bff0f791dff07, .force 53 5 (.force 39 36 (.force 55 4 (.force 52 54 (.fork 7 22 23))))),
    (0x40d40000004000d0, .force 39 36 (.force 15 48 (.force 51 27 (.force 0 34 (.fork 5 10 53))))),
    (0x20009000800020, .force 50 14 (.force 48 15 (.force 51 49 (.force 0 34 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_400000402010000 : Winning 29 0x2004220000 0x400000402010000 :=
  nodePacked 41 0 false
    [(0xdbfdddd9f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 48 15 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 18 22))))),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 1 61 (.force 0 2 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_400000482000000 : Winning 29 0x2004220000 0x400000482000000 :=
  nodePacked 41 0 false
    [(0xdbfdddd979ddfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 48 15 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 18 22))))),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 1 61 (.force 0 2 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_700000000000001 : Winning 29 0x2004220000 0x700000000000001 :=
  nodePacked 59 1 false
    [(0xf0ffffdf4080fffe, .force 16 31 (.force 19 18 (.force 25 29 (.force 28 22 (.fork 24 20 27))))),
    (0x905d0000, .force 25 29 (.force 27 24 (.force 11 43 (.force 5 53 (.force 8 42 (.force 9 10 (.fork 13 1 49))))))),
    (0x23000000, .force 5 53 (.force 48 15 (.force 16 31 (.force 18 19 (.force 33 3 (.force 41 45 (.fork 1 49 61))))))),
    (0x8000000, .force 31 16 (.force 25 29 (.force 49 13 (.force 48 15 (.force 51 50 (.force 55 63 (.fork 38 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_800000002000108 : Winning 29 0x2004220000 0x800000002000108 :=
  nodePacked 42 0 false
    [(0x8421000000008e21, .force 16 31 (.force 18 19 (.force 22 30 (.force 2 62 (.force 50 34 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 14))))))))),
    (0x73defbdff9dd70d6, .force 58 10 (.force 53 5 (.fork 48 15 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_800040002000008 : Winning 29 0x2004220000 0x800040002000008 :=
  nodePacked 8 0 false
    [(0x8401000000008801, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x60ee7ace68cc6666, .force 48 15 (.force 16 31 (.force 0 32 (.force 12 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))),
    (0x1110811091101090, .force 5 53 (.force 15 48 (.force 10 0 (.force 9 11 (.force 1 13 (.force 41 61 (.fork 33 45 49))))))),
    (0x200000100010000, .force 5 53 (.force 15 48 (.force 0 10 (.force 51 34 (.force 39 27 (.force 38 36 (.fork 4 12 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_b00000000000001 : Winning 29 0x2004220000 0xb00000000000001 :=
  nodePacked 58 1 false
    [(0x70deffdffbdd7bde, .force 53 5 (.fork 48 15 63)),
    (0x8021000000008420, .force 16 31 (.force 19 18 (.force 25 29 (.force 28 22 (.fork 24 20 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_e00000000000001 : Winning 29 0x2004220000 0xe00000000000001 :=
  nodePacked 56 1 false
    [(0x2002220200000802, .force 25 29 (.force 16 31 (.force 19 18 (.force 28 22 (.fork 24 20 27))))),
    (0xd0fdd5ddf3ddf7fc, .force 41 11 (.force 33 45 (.fork 1 49 61))),
    (0x80008000000, .force 25 29 (.force 49 13 (.force 1 33 (.fork 41 11 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1000000000102001 : Winning 29 0x2004220000 0x1000000000102001 :=
  nodePacked 40 1 false
    [(0x800a020ac0cd44aa, .force 25 29 (.force 24 27 (.force 8 56 (.force 42 59 (.force 32 47 (.force 36 44 (.fork 48 12 15))))))),
    (0x4ff45cd533000354, .force 16 31 (.force 48 15 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61)))))),
    (0x800, .force 16 31 (.force 48 15 (.force 25 29 (.force 24 27 (.force 12 36 (.force 51 38 (.force 49 50 (.force 33 1 (.fork 18 3 19))))))))),
    (0x1000, .force 25 29 (.force 16 31 (.force 53 5 (.force 24 27 (.force 8 56 (.force 42 59 (.force 47 32 (.force 43 41 (.force 39 35 (.force 38 36 (.force 14 50 (.force 55 4 (.force 52 54 (.fork 7 22 23)))))))))))))),
    (0x8000, .force 25 29 (.force 24 27 (.force 8 56 (.force 42 59 (.force 16 31 (.force 5 53 (.force 47 32 (.force 43 41 (.force 39 35 (.force 38 36 (.force 12 51 (.force 34 46 (.force 50 14 (.fork 18 2 19)))))))))))))),
    (0x800000000000, .force 16 31 (.force 25 29 (.force 24 27 (.force 56 8 (.force 15 48 (.force 11 41 (.force 7 3 (.force 22 52 (.fork 18 19 30)))))))))]
    [27, 45, 48, 61] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c00200_20000000011048,
     moveForcesPacked 15 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2404318000_9008080020081)),
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c00280_10000000019048),
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c00200_10011048,
     True.intro⟩

public theorem win_2004220000_1000010000002001 : Winning 29 0x2004220000 0x1000010000002001 :=
  nodePacked 20 1 false
    [(0xcfffdedf40ccdffe, .force 25 29 (.force 24 27 (.fork 16 28 31))),
    (0x20002000bb010000, .force 22 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1002000000100001 : Winning 29 0x2004220000 0x1002000000100001 :=
  nodePacked 40 1 false
    [(0xe0ec02cec0cd66fe, .force 25 29 (.force 24 27 (.force 8 56 (.force 42 59 (.force 32 47 (.force 36 44 (.fork 48 12 15))))))),
    (0x100000000000900, .force 16 31 (.force 48 15 (.force 5 53 (.force 25 29 (.force 24 27 (.force 12 36 (.force 19 18 (.force 51 38 (.force 3 35 (.force 9 6 (.force 1 13 (.fork 41 57 61)))))))))))),
    (0x1000001000, .force 25 29 (.force 16 31 (.force 48 15 (.force 18 19 (.force 33 3 (.force 41 45 (.force 30 22 (.force 42 43 (.force 8 59 (.fork 24 27 56)))))))))),
    (0x8000, .force 16 31 (.force 5 53 (.force 25 29 (.force 24 27 (.force 8 56 (.force 42 59 (.force 47 32 (.force 43 41 (.force 39 35 (.force 38 36 (.force 34 46 (.force 50 14 (.fork 18 2 19))))))))))))),
    (0x21000000, .force 16 31 (.force 48 15 (.force 5 53 (.force 18 19 (.force 33 3 (.force 41 45 (.force 30 22 (.force 42 43 (.force 10 58 (.force 11 56 (.force 9 8 (.fork 1 13 61)))))))))))),
    (0x10400010000000, .force 48 15 (.force 25 29 (.force 24 27 (.force 8 56 (.force 42 59 (.force 32 47 (.fork 36 12 44))))))),
    (0xe00bc0100000000, .force 16 31 (.force 25 29 (.force 24 27 (.force 56 8 (.force 15 48 (.force 11 41 (.force 7 3 (.force 22 52 (.fork 18 19 30)))))))))]
    [25, 27, 48] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c00200_80201048,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c00200_20000080001048,
     moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 56 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004e02220_2000008010904a))),
     True.intro⟩

public theorem win_2004220000_1002000020000001 : Winning 29 0x2004220000 0x1002000020000001 :=
  nodePacked 38 1 false
    [(0xcd0dfe0fdb8dff0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x22e00000004000f0, .force 39 36 (.force 15 48 (.force 51 27 (.force 14 50 (.fork 12 13 25))))),
    (0x10009000000000, .force 16 31 (.force 18 19 (.force 50 14 (.force 48 15 (.force 33 3 (.force 41 45 (.force 30 22 (.force 35 44 (.fork 34 2 32)))))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_8040000000804008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_8040080000004008,
     True.intro⟩

public theorem win_2004220000_1002010000000001 : Winning 29 0x2004220000 0x1002010000000001 :=
  nodePacked 20 1 false
    [(0xeffdfedf40ccfffe, .force 25 29 (.force 24 27 (.fork 16 28 31))),
    (0xbb010000, .force 22 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1020000000100001 : Winning 29 0x2004220000 0x1020000000100001 :=
  nodePacked 40 1 false
    [(0x2000220200000912, .force 15 48 (.force 25 29 (.force 27 24 (.force 51 39 (.force 12 38 (.fork 13 14 49)))))),
    (0xcedddcddd0cdc6ec, .force 25 29 (.force 49 13 (.force 1 33 (.force 24 27 (.force 56 8 (.fork 41 11 61)))))),
    (0x100000023003000, .force 16 31 (.force 48 15 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61)))))),
    (0x8000000, .force 16 31 (.force 48 15 (.force 25 29 (.force 49 13 (.force 33 1 (.fork 18 3 19)))))),
    (0x2000000000000, .force 25 29 (.force 24 27 (.force 8 56 (.force 42 59 (.force 32 47 (.force 36 44 (.fork 48 12 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1020010000000001 : Winning 29 0x2004220000 0x1020010000000001 :=
  nodePacked 20 1 false
    [(0xefdffedf40ccfffe, .force 25 29 (.force 24 27 (.fork 16 28 31))),
    (0x80010000, .force 25 29 (.force 24 27 (.force 49 13 (.force 48 15 (.force 51 50 (.fork 12 36 38)))))),
    (0x3b000000, .force 22 23 (.force 18 30 (.fork 16 19 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000002010001 : Winning 29 0x2004220000 0x2000000002010001 :=
  nodePacked 38 1 false
    [(0xcf4efe0ee804ff0e, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))),
    (0xa0000000000010, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 3 18 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 15 48 (.force 32 47 (.force 51 27 (.force 11 3 (.force 41 56 (.force 35 44 (.fork 34 33 46))))))))))))))),
    (0x1010019111d800c0, .force 48 15 (.force 50 14 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4000004000008088,
     True.intro⟩

public theorem win_2004220000_2000000002040001 : Winning 29 0x2004220000 0x2000000002040001 :=
  nodePacked 38 1 false
    [(0xdd0dff0ff989ff0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xa0000000000010, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 39 36 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43))))))))),
    (0x202000000000020, .force 16 31 (.force 50 14 (.force 4 55 (.force 36 39 (.force 20 52 (.force 24 28 (.fork 48 12 15))))))),
    (0x500090005000c0, .force 16 31 (.force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000002080001 : Winning 29 0x2004220000 0x2000000002080001 :=
  nodePacked 22 1 false
    [(0xceeedddeb9907776, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x1101220140058808, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x10000000000080, .force 18 30 (.force 48 15 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000002400001 : Winning 29 0x2004220000 0x2000000002400001 :=
  nodePacked 38 1 false
    [(0x800e80020800642e, .force 16 31 (.force 19 18 (.force 4 55 (.force 36 39 (.force 20 52 (.force 24 28 (.fork 48 12 15))))))),
    (0x5ff07f1d61900bd0, .force 16 31 (.force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.fork 18 3 19)))))),
    (0x9000, .force 5 53 (.force 4 55 (.force 6 7 (.force 39 36 (.force 14 50 (.force 10 2 (.force 42 58 (.force 47 32 (.force 35 43 (.force 44 41 (.fork 46 34 45))))))))))),
    (0x80050000, .force 50 14 (.force 48 15 (.force 51 49 (.force 39 36 (.force 55 4 (.force 63 59 (.fork 53 5 58))))))),
    (0x8000000000, .force 16 31 (.force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58))))))),
    (0x1000000000000, .force 16 31 (.force 50 14 (.force 4 55 (.force 36 39 (.force 20 52 (.force 18 19 (.force 28 24 (.force 34 2 (.force 53 5 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 44 40 41)))))))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4000004000200018,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4080004000200008,
     True.intro⟩

public theorem win_2004220000_2000000002800001 : Winning 29 0x2004220000 0x2000000002800001 :=
  nodePacked 22 1 false
    [(0xdfffffdf3910fffe, .force 18 30 (.fork 16 19 31)),
    (0x80090000, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x40040000, .force 7 52 (.force 5 53 (.force 6 4 (.force 15 48 (.force 3 11 (.force 12 9 (.force 14 13 (.fork 38 50 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_200000000a000001 : Winning 29 0x2004220000 0x200000000a000001 :=
  nodePacked 22 1 false
    [(0xdfffffdf3190fffe, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000012000001 : Winning 29 0x2004220000 0x2000000012000001 :=
  nodePacked 22 1 false
    [(0xdfffffdf0990fffe, .force 18 30 (.fork 16 19 31)),
    (0xe00d0000, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000022000001 : Winning 29 0x2004220000 0x2000000022000001 :=
  nodePacked 22 1 false
    [(0xdfffdfdf0990dffe, .force 18 30 (.fork 16 19 31)),
    (0xd00d0000, .force 5 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_4044004000000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_4440004000000008,
     True.intro⟩

public theorem win_2004220000_2000000042000001 : Winning 29 0x2004220000 0x2000000042000001 :=
  nodePacked 22 1 false
    [(0xdf07ff0fb90def4e, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0xe800d000901010, .force 48 15 (.force 52 7 (.force 60 56 (.force 3 41 (.force 18 33 (.fork 16 19 31)))))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 36 38 (.force 31 16 (.force 27 19 (.fork 15 48 51))))))),
    (0x10000000000080, .force 16 31 (.force 18 19 (.force 23 20 (.force 48 15 (.force 3 33 (.force 63 43 (.fork 53 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000082000001 : Winning 29 0x2004220000 0x2000000082000001 :=
  nodePacked 22 1 false
    [(0xceeeddde39987776, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x1101220140058808, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x10000000000080, .force 18 30 (.force 48 15 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2010000020000001 : Winning 29 0x2004220000 0x2010000020000001 :=
  nodePacked 13 1 false
    [(0x2000200000002, .force 16 31 (.force 18 19 (.force 15 48 (.force 14 12 (.force 50 38 (.force 2 34 (.force 10 6 (.force 42 58 (.fork 22 30 62))))))))),
    (0xdfcdffddd9dddddc, .force 49 25 (.force 1 33 (.fork 5 9 53))),
    (0x20000000000220, .force 49 25 (.force 16 31 (.force 33 1 (.force 18 19 (.fork 48 3 15))))),
    (0x2000000, .force 5 53 (.force 1 9 (.force 16 31 (.force 18 19 (.force 48 15 (.fork 33 3 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_4000000402010000 : Winning 29 0x2004220000 0x4000000402010000 :=
  nodePacked 41 0 false
    [(0x9ffdddd9f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_8020000002000001 : Winning 29 0x2004220000 0x8020000002000001 :=
  nodePacked 38 1 false
    [(0x7b4e7f0f39006e0e, .force 39 36 (.force 55 4 (.force 23 7 (.force 16 31 (.force 18 19 (.fork 22 20 30)))))),
    (0x900090001011b0, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))),
    (0x400000000400040, .force 48 15 (.force 50 14 (.force 49 51 (.force 33 1 (.force 18 3 (.force 2 34 (.fork 16 19 31))))))),
    (0x890000, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 3 18 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))),
    (0x800040040000, .force 39 36 (.force 55 4 (.force 23 7 (.force 31 16 (.force 27 19 (.fork 15 48 51)))))),
    (0x80000000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 6 5 (.force 14 50 (.force 10 2 (.force 42 58 (.force 48 15 (.force 47 32 (.force 24 12 (.force 56 60 (.force 40 8 (.fork 41 11 43))))))))))))))]
    [15, 48] (by decide +kernel)
    ⟨moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000c0_1011004040000008),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1000004040008008,
     True.intro⟩

public theorem win_2004240000_20200020002 : Winning 29 0x2004240000 0x20200020002 :=
  nodePacked 49 0 false
    [(0x8421840000008421, .force 16 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 25 13 19))))),
    (0x7bdc79dd7bd87bdc, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47))))),
    (0x80010000, .force 48 15 (.force 51 50 (.force 25 13 (.force 24 27 (.fork 12 36 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004240000_2020200000002 : Winning 29 0x2004240000 0x2020200000002 :=
  nodePacked 17 0 false
    [(0xfffdfddd7bd0fffd, .fork 16 19 31),
    (0x80090000, .force 5 53 (.force 15 48 (.force 0 10 (.force 25 29 (.force 51 34 (.fork 27 24 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004240000_2020200020000 : Winning 29 0x2004240000 0x2020200020000 :=
  nodePacked 1 0 false
    [(0x8401040180018401, .force 5 53 (.force 22 30 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))),
    (0x7bdcf9dc7bd87bdc, .force 53 5 (.force 16 31 (.force 48 15 (.force 63 58 (.fork 0 32 42))))),
    (0x20000000000020, .force 16 31 (.force 22 30 (.force 48 15 (.force 0 32 (.force 2 3 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280000_4000400041 : Winning 29 0x2004280000 0x4000400041 :=
  nodePacked 54 1 false
    [(0x220060002, .force 48 15 (.force 31 16 (.force 27 23 (.force 25 24 (.force 49 13 (.force 51 50 (.force 57 60 (.fork 53 5 61)))))))),
    (0xdd9dfd9d0990590c, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x8690, .force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))))),
    (0x20, .force 31 16 (.force 27 23 (.force 25 24 (.force 49 13 (.force 17 29 (.force 1 33 (.force 61 41 (.force 57 53 (.force 60 51 (.force 63 62 (.fork 15 47 48))))))))))),
    (0x12002000, .force 48 15 (.force 16 31 (.force 18 17 (.force 3 33 (.force 51 35 (.force 57 60 (.force 49 50 (.fork 53 5 61)))))))),
    (0x220020040000000, .force 48 15 (.force 31 16 (.force 27 23 (.force 25 24 (.force 49 13 (.force 51 50 (.force 17 29 (.force 33 1 (.fork 3 18 35))))))))),
    (0x2002000000000000, .force 53 5 (.force 55 52 (.force 16 31 (.force 17 18 (.force 25 29 (.force 27 24 (.force 15 48 (.force 51 39 (.force 59 63 (.force 11 43 (.fork 3 7 35)))))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_8200020082000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_8200020002010000,
     True.intro⟩

public theorem win_2004280000_4000400050 : Winning 29 0x2004280000 0x4000400050 :=
  nodePacked 54 0 false
    [(0x8001800100008001, .force 5 53 (.force 31 16 (.force 27 23 (.force 25 24 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))))),
    (0x7f9e7b9e7b967b8e, .force 5 53 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x20040000000400, .force 48 15 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 0 32 (.fork 51 34 50))))))),
    (0x10000, .force 15 48 (.force 5 53 (.force 0 10 (.force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 25 24 (.fork 17 29 34)))))))))]
    [5, 31] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_2220020002000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_2200020002010000,
     True.intro⟩

public theorem win_2004280000_40004000c0 : Winning 29 0x2004280000 0x40004000c0 :=
  nodePacked 54 0 false
    [(0x8001800100008001, .force 5 53 (.force 31 16 (.force 27 23 (.force 25 24 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))))),
    (0x7f9e7b9e7b967b1e, .force 5 53 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x20040000000400, .force 48 15 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 0 32 (.fork 51 34 50))))))),
    (0x10000, .force 15 48 (.force 5 53 (.force 0 10 (.force 63 42 (.force 31 47 (.force 27 23 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))))]
    [5, 31] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_222020002000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_202020002010000,
     True.intro⟩

public theorem win_2004280000_4000400140 : Winning 29 0x2004280000 0x4000400140 :=
  nodePacked 54 0 false
    [(0x8001840100008401, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x7f9e7b9e7b967a9e, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x20000000000020, .force 48 15 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 0 32 (.fork 51 34 50))))))),
    (0x80010000, .force 48 15 (.force 53 5 (.force 63 58 (.force 55 52 (.force 51 59 (.force 49 50 (.fork 57 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280000_4000400240 : Winning 29 0x2004280000 0x4000400240 :=
  nodePacked 54 0 false
    [(0x8001000000008001, .force 53 5 (.force 31 16 (.force 27 23 (.force 25 24 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))))),
    (0x7f9e7b9e7b966996, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x20000000000420, .force 48 15 (.force 16 31 (.force 17 18 (.force 25 29 (.force 0 32 (.force 51 34 (.fork 49 13 50))))))),
    (0x840180010000, .force 48 15 (.force 53 5 (.force 63 58 (.force 55 52 (.force 51 59 (.force 49 50 (.fork 57 60 61)))))))]
    [3, 12] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_248020002000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_1240020002000000,
     True.intro⟩

public theorem win_2004280000_4000400440 : Winning 29 0x2004280000 0x4000400440 :=
  nodePacked 54 0 false
    [(0x8400840100008091, .force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))))),
    (0x7b9e7b9e7b963b0a, .force 53 5 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 63 42 58))))),
    (0x20000000000020, .force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 48 15 (.force 0 32 (.fork 51 34 50))))))),
    (0x1000000000000, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))))]
    [2, 14, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_e00020002000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_700020002000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_600020082000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_600020002010000,
     True.intro⟩

public theorem win_2004280000_4000400840 : Winning 29 0x2004280000 0x4000400840 :=
  nodePacked 54 0 false
    [(0x8001840100008401, .force 53 5 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))))),
    (0x7f9e7b9e7b96739e, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x20000000000020, .force 48 15 (.force 16 31 (.force 17 18 (.force 25 29 (.force 49 13 (.force 0 32 (.fork 51 34 50))))))),
    (0x80010000, .force 48 15 (.force 53 5 (.force 63 58 (.force 55 52 (.force 51 59 (.force 49 50 (.fork 57 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004280000_4000410001 : Winning 29 0x2004280000 0x4000410001 :=
  nodePacked 41 1 false
    [(0x2, .force 48 15 (.force 56 11 (.force 60 52 (.force 33 45 (.force 3 18 (.force 51 35 (.force 49 50 (.force 25 13 (.fork 57 9 54))))))))),
    (0xdd9cdd9cf994dd9c, .force 5 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x20, .force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.force 57 53 (.force 56 11 (.force 58 59 (.force 42 10 (.force 15 48 (.force 32 47 (.force 60 30 (.force 62 63 (.fork 54 50 51))))))))))))),
    (0x202200302022200, .force 48 15 (.force 56 11 (.force 60 52 (.force 61 1 (.force 63 62 (.fork 53 5 58)))))),
    (0x2020000000000000, .force 33 45 (.force 48 15 (.force 3 18 (.force 51 35 (.force 49 50 (.force 17 1 (.fork 25 13 29)))))))]
    [6, 48, 54] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_a0e0000000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_b060000000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_a070000000000,
     True.intro⟩

public theorem win_2004280000_4000410004 : Winning 29 0x2004280000 0x4000410004 :=
  nodePacked 41 0 false
    [(0x9d9dd99df994dd99, .force 5 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2222200202022222, .force 11 56 (.force 15 48 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))]
    [6, 42, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_20e0800000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2064800000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2070800000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2160800000000,
     True.intro⟩

public theorem win_2004280000_4000410020 : Winning 29 0x2004280000 0x4000410020 :=
  nodePacked 41 0 false
    [(0x1, .force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.force 57 53 (.force 56 11 (.force 58 59 (.force 42 10 (.force 15 48 (.force 32 47 (.force 60 30 (.force 62 63 (.fork 54 50 51))))))))))))),
    (0x2006200640060406, .force 11 56 (.force 15 48 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0x8, .force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.force 53 57 (.force 48 15 (.force 63 58 (.force 60 62 (.fork 56 11 52))))))))),
    (0xcfb0dd91bb907b90, .force 48 15 (.force 33 45 (.force 3 18 (.force 51 35 (.force 49 50 (.fork 1 17 61)))))),
    (0x8000800000000, .force 56 11 (.force 48 15 (.force 61 1 (.force 60 52 (.force 63 62 (.force 58 53 (.fork 42 0 10))))))),
    (0x1000000000000000, .force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.force 53 57 (.force 48 15 (.force 51 50 (.force 3 35 (.force 63 58 (.force 43 23 (.fork 42 0 40)))))))))))]
    [6, 15, 48, 54] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_20e0008000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2060008008000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_3060008000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2070008000000,
     True.intro⟩

public theorem win_2004280000_4000410040 : Winning 29 0x2004280000 0x4000410040 :=
  nodePacked 54 0 false
    [(0x2000ff9ffb967b0e, .force 53 5 (.force 52 55 (.force 48 15 (.force 60 56 (.force 51 57 (.force 50 49 (.fork 58 62 63))))))),
    (0x1b96000000000090, .force 5 53 (.force 15 48 (.force 0 10 (.force 63 42 (.force 31 47 (.force 27 23 (.force 25 24 (.force 17 29 (.fork 51 34 39))))))))),
    (0xc408000000000000, .force 48 15 (.force 53 5 (.force 52 55 (.force 56 60 (.force 41 11 (.force 45 33 (.force 61 1 (.force 49 57 (.fork 13 25 29)))))))))]
    [0, 5, 10, 15, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_8200020082000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_220020082000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_600020082000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_201020082000000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_200020082008000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004280200_200020082000020,
     True.intro⟩

public theorem win_2004280000_4000410400 : Winning 29 0x2004280000 0x4000410400 :=
  nodePacked 41 0 false
    [(0xdf9ddd9dd994d99d, .force 33 45 (.force 1 61 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x2022200222022222, .force 11 56 (.force 15 48 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_20e8000000000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2078000000000,
     True.intro⟩

public theorem win_2004280000_4000418000 : Winning 29 0x2004280000 0x4000418000 :=
  nodePacked 41 0 false
    [(0xcf9ddd9d99945d9d, .force 33 45 (.force 1 61 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x1000000040000200, .force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.fork 53 5 57))))),
    (0x200020000, .force 1 61 (.force 5 53 (.force 9 13 (.force 57 25 (.force 56 11 (.force 58 59 (.force 42 10 (.force 43 40 (.force 47 32 (.force 35 39 (.force 0 63 (.fork 3 2 51)))))))))))),
    (0x200022000000, .force 53 5 (.force 61 1 (.force 57 49 (.force 56 11 (.force 58 59 (.force 63 48 (.fork 42 0 10))))))),
    (0x20000000000000, .force 11 56 (.force 33 45 (.force 1 61 (.force 49 17 (.force 13 25 (.force 9 5 (.force 10 8 (.force 42 58 (.force 63 0 (.force 32 47 (.force 35 34 (.force 51 3 (.force 59 55 (.fork 43 27 40))))))))))))))]
    [1, 5, 6, 13, 49, 54, 61] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2060000088000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2060008008000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_20e0000008000,
     moveForcesPacked 11 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400082_12060080008000),
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2060000018000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2070000008000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006400002_2060010008000,
     True.intro⟩

end TicTacToe.Qubic
