module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6006200004_40e0080001000 : Winning 27 0x6006200004 0x40e0080001000 :=
  nodePacked 40 0 false
    [(0x1000000808401, .force 4 55 (.force 5 53 (.force 7 6 (.force 52 22 (.fork 36 20 39))))),
    (0xff0af01f795f2b0a, .force 4 55 (.force 5 53 (.force 6 7 (.force 10 14 (.fork 15 0 48))))),
    (0xd0008000004090, .force 5 53 (.force 15 48 (.force 0 10 (.force 1 3 (.fork 13 9 49))))),
    (0x20000000000060, .force 4 55 (.force 13 49 (.force 24 27 (.force 36 39 (.force 52 20 (.force 56 8 (.fork 48 15 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200004_4270200000000 : Winning 27 0x6006200004 0x4270200000000 :=
  nodePacked 43 0 false
    [(0xfff2d00df0df6ffb, .force 24 27 (.force 12 51 (.fork 48 15 36))),
    (0x8000009001000, .force 31 16 (.force 39 36 (.force 47 35 (.fork 15 48 63)))),
    (0x1009000008000, .force 27 24 (.force 55 4 (.force 59 11 (.fork 51 12 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200004_42e0200000000 : Winning 27 0x6006200004 0x42e0200000000 :=
  nodePacked 40 0 false
    [(0xfff2d00df0df6ffb, .force 27 24 (.force 39 36 (.fork 15 48 51))),
    (0x8000009001000, .force 16 31 (.force 36 39 (.force 32 44 (.fork 48 0 15)))),
    (0x1009000008000, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200004_4870100000000 : Winning 27 0x6006200004 0x4870100000000 :=
  nodePacked 43 0 false
    [(0xfff2700ef0df6ffb, .force 36 39 (.force 12 51 (.fork 48 15 24))),
    (0x8000009001000, .force 36 39 (.force 5 53 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x1008000008000, .force 27 24 (.force 55 4 (.force 59 11 (.fork 51 12 63))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006400002_21e8800000000,
     True.intro⟩

public theorem win_6006200004_48e0100000000 : Winning 27 0x6006200004 0x48e0100000000 :=
  nodePacked 40 0 false
    [(0xfff2700ef0df6ffb, .force 39 36 (.force 27 24 (.fork 15 48 51))),
    (0x8000009001000, .force 4 55 (.force 5 53 (.force 6 7 (.force 10 14 (.fork 15 0 48))))),
    (0x1001000008000, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006200004_48e8100000000,
     True.intro⟩

public theorem win_6006200004_c070080000000 : Winning 27 0x6006200004 0xc070080000000 :=
  nodePacked 43 0 false
    [(0x6700f00f798fff03, .force 5 53 (.force 4 55 (.force 7 6 (.force 52 22 (.fork 36 20 39))))),
    (0x1001000000000008, .force 49 13 (.force 5 53 (.force 4 55 (.force 7 6 (.force 17 29 (.force 36 39 (.fork 52 20 22))))))),
    (0x8d00090001000d0, .force 15 48 (.force 49 13 (.force 5 53 (.force 0 10 (.force 1 3 (.fork 17 29 33)))))),
    (0x8020000000400020, .force 15 48 (.force 49 13 (.force 17 29 (.force 1 33 (.force 3 0 (.force 11 7 (.fork 27 24 59))))))),
    (0x2000000000000, .force 48 15 (.force 5 53 (.force 4 55 (.force 7 6 (.force 17 29 (.force 52 22 (.fork 36 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200004_c0e0080000000 : Winning 27 0x6006200004 0xc0e0080000000 :=
  nodePacked 40 0 false
    [(0xa900f00f791fff0b, .force 39 36 (.force 53 5 (.force 55 4 (.force 52 54 (.fork 7 22 23))))),
    (0x46f0000000000070, .force 17 29 (.force 48 15 (.force 49 13 (.force 1 33 (.force 0 3 (.force 32 16 (.fork 36 39 44))))))),
    (0x9000000080, .force 4 55 (.force 5 53 (.force 15 48 (.force 49 13 (.force 0 10 (.force 1 3 (.fork 17 29 33))))))),
    (0x1001000000400000, .force 49 13 (.force 4 55 (.force 5 53 (.force 6 7 (.force 10 14 (.force 0 15 (.force 12 8 (.fork 3 1 9)))))))),
    (0x2000000800000, .force 48 15 (.force 4 55 (.force 5 53 (.force 7 6 (.force 17 29 (.force 52 22 (.fork 36 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200020_421040020000400 : Winning 27 0x6006200020 0x421040020000400 :=
  nodePacked 63 0 false
    [(0x7b4efb0fd90ffb0f, .force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22)))),
    (0x90009000d000d0, .force 12 51 (.force 31 16 (.force 15 47 (.fork 13 14 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200020_8021040020000400 : Winning 27 0x6006200020 0x8021040020000400 :=
  nodePacked 58 0 false
    [(0x80000000880001, .force 13 49 (.force 9 1 (.force 57 41 (.force 59 56 (.force 50 14 (.force 54 62 (.fork 51 12 60))))))),
    (0x7b4ebb0e5046eb4e, .force 31 16 (.force 55 4 (.force 39 36 (.force 23 7 (.fork 27 19 24))))),
    (0x10409189110090, .force 12 51 (.force 13 49 (.force 50 14 (.force 9 1 (.force 6 3 (.fork 54 22 62))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6246400000_1220000041048,
     True.intro⟩

public theorem win_6006200200_220200400048 : Winning 27 0x6006200200 0x220200400048 :=
  nodePacked 60 0 false
    [(0xefdcdd9df99bdd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000042022, .force 48 15 (.force 24 27 (.fork 12 36 51)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24002648000_100220d001000,
     True.intro⟩

public theorem win_6006200200_2120810001000 : Winning 27 0x6006200200 0x2120810001000 :=
  nodePacked 60 0 false
    [(0x1f0000000004131, .force 16 31 (.force 15 48 (.force 17 29 (.force 30 45 (.fork 18 19 22))))),
    (0xee0ced97e9df0cce, .force 55 4 (.force 48 15 (.force 52 56 (.fork 53 5 54)))),
    (0x100000000a000, .force 4 55 (.force 36 39 (.force 52 20 (.force 5 53 (.fork 7 6 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200200_1000220200400040 : Winning 27 0x6006200200 0x1000220200400040 :=
  nodePacked 3 0 false
    [(0xefdddd9db99f5d95, .force 5 53 (.fork 13 1 49)),
    (0x22000040002022, .force 15 48 (.force 27 24 (.fork 39 36 51)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006200208_1000220200408040,
     True.intro⟩

public theorem win_6006200200_1002120800001000 : Winning 27 0x6006200200 0x1002120800001000 :=
  nodePacked 28 0 false
    [(0xeffded97099cedf7, .force 31 16 (.fork 29 17 30)),
    (0xe0030000, .force 4 55 (.force 5 53 (.force 7 6 (.fork 22 19 52))))]
    [3, 22] (by decide +kernel)
    ⟨moveForcesPacked 22 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6016600200_1002120800081008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6016200200_1002120800401000,
     True.intro⟩

public theorem win_6006200400_40001409004 : Winning 27 0x6006200400 0x40001409004 :=
  nodePacked 62 0 false
    [(0xbffabb8b08982bfb, .force 14 50 (.force 30 46 (.force 29 17 (.fork 31 16 28)))),
    (0x4000000004000, .force 13 49 (.force 29 17 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x14004f0070000, .force 36 39 (.force 53 5 (.force 55 4 (.force 54 52 (.fork 50 14 58)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2600a410000_8000084200248,
     True.intro⟩

public theorem win_6006200400_41001009004 : Winning 27 0x6006200400 0x41001009004 :=
  nodePacked 48 0 false
    [(0x9ddcd98fd89d4991, .force 13 49 (.force 5 53 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x222022000000026a, .force 17 29 (.force 16 31 (.force 0 32 (.force 51 34 (.fork 50 14 49))))),
    (0x2000000022000, .force 14 50 (.force 55 4 (.force 53 5 (.force 52 54 (.force 58 63 (.force 56 60 (.force 41 11 (.fork 57 9 59)))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 11 8 (.fork 41 56 57)))))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6206408000_9028008200002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6206408000_2009028008000002,
     True.intro⟩

public theorem win_6006200400_41001049000 : Winning 27 0x6006200400 0x41001049000 :=
  nodePacked 48 0 false
    [(0xff0afb8bf8db2b0b, .force 14 50 (.force 5 53 (.force 4 55 (.fork 6 2 7)))),
    (0xd40004000040d4, .force 13 49 (.force 29 17 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x20000000000020, .force 17 29 (.force 16 31 (.force 0 32 (.force 51 34 (.fork 50 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200400_41001409000 : Winning 27 0x6006200400 0x41001409000 :=
  nodePacked 48 0 false
    [(0xbf0afb8ff89f2b0b, .force 14 50 (.force 5 53 (.force 4 55 (.fork 6 2 7)))),
    (0xd40000000040d0, .force 13 49 (.force 29 17 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x20000000000020, .force 17 29 (.force 16 31 (.force 0 32 (.force 51 34 (.fork 50 14 49)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6206408000_9028008200002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6206408000_2009028008200000,
     True.intro⟩

public theorem win_6006200400_8040001408004 : Winning 27 0x6006200400 0x8040001408004 :=
  nodePacked 62 0 false
    [(0xbb03fb1ff09f0bcb, .force 50 14 (.force 54 58 (.force 53 5 (.fork 55 4 52)))),
    (0x4f0000008002030, .force 39 36 (.force 14 50 (.force 30 46 (.force 29 17 (.fork 31 16 28))))),
    (0x5000, .force 29 17 (.force 13 49 (.force 61 45 (.force 5 53 (.fork 1 9 41))))),
    (0x4000000000000, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41)))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2600a410000_1048000084200200,
     True.intro⟩

public theorem win_6006200400_8048001408000 : Winning 27 0x6006200400 0x8048001408000 :=
  nodePacked 27 0 false
    [(0x3700fb1ff01f3b0b, .force 5 53 (.force 4 55 (.force 14 50 (.fork 6 2 7)))),
    (0x88d50000008000d0, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x4000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2000000000000, .force 5 53 (.force 4 55 (.force 17 29 (.force 31 16 (.force 6 7 (.force 23 19 (.fork 14 2 50))))))),
    (0x20000000000000, .force 4 55 (.force 13 49 (.force 16 31 (.force 29 17 (.force 61 45 (.force 1 41 (.force 9 5 (.force 8 11 (.force 0 12 (.force 14 50 (.force 48 32 (.fork 2 3 6))))))))))))]
    [2, 5, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6007400200_1021008201002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6007400200_1021008201040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6007400200_2001021008201000,
     True.intro⟩

public theorem win_6006200400_40041001009000 : Winning 27 0x6006200400 0x40041001009000 :=
  nodePacked 48 0 false
    [(0xbb0afb8bf89b2b0b, .force 14 50 (.force 6 2 (.force 5 53 (.fork 4 7 55)))),
    (0x44940004004440d4, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x20000000000020, .force 17 29 (.force 16 31 (.force 0 32 (.force 51 34 (.fork 50 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200400_4000040001009004 : Winning 27 0x6006200400 0x4000040001009004 :=
  nodePacked 22 0 false
    [(0xbf67fb0ff00f0b6b, .force 36 39 (.force 4 55 (.fork 20 23 52))),
    (0x98008008802090, .force 14 50 (.force 19 28 (.force 18 30 (.fork 17 16 29)))),
    (0x104000, .force 13 49 (.force 7 52 (.force 5 53 (.fork 6 4 54))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006600200_2000028008009002,
     True.intro⟩

public theorem win_6006200400_4000040001409000 : Winning 27 0x6006200400 0x4000040001409000 :=
  nodePacked 2 0 false
    [(0xbffafb8ff89f2bbb, .fork 14 6 50),
    (0x4000000004040, .force 13 49 (.force 5 53 (.force 9 1 (.force 11 8 (.fork 41 56 57))))),
    (0x1000000000000, .force 36 39 (.fork 14 6 50))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006200404_4000041001409000,
     True.intro⟩

public theorem win_6006200400_4008040001408000 : Winning 27 0x6006200400 0x4008040001408000 :=
  nodePacked 2 0 false
    [(0xbff2fb0ff89f2bbb, .force 39 36 (.fork 14 6 50)),
    (0x4040, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x5001000001000, .force 4 55 (.force 5 53 (.fork 6 7 14)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006200404_4008048001408000,
     True.intro⟩

public theorem win_6006300000_1040400007 : Winning 27 0x6006300000 0x1040400007 :=
  nodePacked 3 4 false
    [(0xbffffb8f208efff0, .force 24 27 (.fork 16 28 31)),
    (0x99010000, .force 12 51 (.force 14 50 (.fork 13 15 49)))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300008_41040400007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300008_4000001040400007,
     True.intro⟩

public theorem win_6006300000_104040000b : Winning 27 0x6006300000 0x104040000b :=
  nodePacked 2 4 false
    [(0xeffffd8f208efff0, .force 24 27 (.fork 16 28 31)),
    (0x99010000, .force 13 49 (.force 14 50 (.fork 12 15 51)))]
    [41, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300004_2104040000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300004_100000104040000b,
     True.intro⟩

public theorem win_6012800002_5710000 : Winning 27 0x6012800002 0x5710000 :=
  nodePacked 31 0 false
    [(0xfff6ff0f20006ffd, .force 27 19 (.force 51 12 (.fork 39 15 36))),
    (0x90090080a9000, .force 13 49 (.force 9 5 (.force 41 57 (.force 45 33 (.fork 29 30 61))))),
    (0x40000, .force 30 29 (.force 12 51 (.force 13 49 (.force 15 14 (.fork 60 44 45)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092800002_45710000,
     True.intro⟩

public theorem win_6012800002_81710000 : Winning 27 0x6012800002 0x81710000 :=
  nodePacked 26 0 false
    [(0xfff0ff9f680e0ffd, .force 12 51 (.force 13 49 (.fork 14 15 50))),
    (0x1000, .force 49 13 (.force 33 17 (.force 41 45 (.force 35 44 (.force 32 34 (.force 47 42 (.fork 39 36 43))))))),
    (0x7000000006000, .force 12 51 (.force 36 39 (.force 44 60 (.force 41 35 (.force 45 33 (.force 47 46 (.fork 32 40 42))))))),
    (0x8000000008000, .force 39 36 (.force 49 13 (.force 33 17 (.force 41 45 (.force 35 44 (.force 47 43 (.fork 32 34 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014020004_22780000 : Winning 27 0x6014020004 0x22780000 :=
  nodePacked 23 0 false
    [(0x6000400046001, .force 39 36 (.force 55 7 (.force 15 48 (.force 51 27 (.force 63 59 (.force 47 31 (.fork 43 3 35))))))),
    (0xfff0ff9bc9010ffa, .force 48 15 (.force 50 14 (.force 34 18 (.fork 51 0 49)))),
    (0x9000000009000, .force 39 36 (.force 14 50 (.force 10 6 (.force 42 58 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014020004_22e80000 : Winning 27 0x6014020004 0x22e80000 :=
  nodePacked 20 0 false
    [(0xfffeff0f40046ffb, .force 24 16 (.force 48 15 (.fork 36 12 39))),
    (0x9001011000, .force 50 14 (.force 34 18 (.force 51 0 (.fork 48 15 49)))),
    (0x1000000008000, .force 50 14 (.force 34 18 (.force 42 46 (.force 32 47 (.force 33 35 (.force 1 49 (.fork 0 3 51)))))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014120004_2ae80000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014120004_a2e80000,
     True.intro⟩

public theorem win_6014200200_200020002018010 : Winning 27 0x6014200200 0x200020002018010 :=
  nodePacked 42 0 false
    [(0x8040000020001001, .force 14 50 (.force 46 34 (.force 62 30 (.force 10 58 (.fork 2 6 22))))),
    (0x39bbb99b09da2dea, .force 14 50 (.force 46 34 (.force 30 62 (.force 29 31 (.fork 63 0 12))))),
    (0x4404000080044004, .force 46 34 (.force 63 0 (.force 12 29 (.force 44 60 (.fork 47 32 45))))),
    (0x400440000000, .force 36 39 (.force 0 63 (.force 14 50 (.force 10 58 (.force 2 6 (.force 1 3 (.fork 5 13 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_200020002018020 : Winning 27 0x6014200200 0x200020002018020 :=
  nodePacked 10 0 false
    [(0x8080000000001999, .force 14 50 (.force 42 58 (.force 46 34 (.force 62 30 (.fork 2 6 22))))),
    (0x707ff99fe9de6046, .force 4 55 (.force 8 11 (.force 42 58 (.fork 0 12 63)))),
    (0xd00040000000000, .force 4 55 (.force 8 11 (.force 12 0 (.force 14 50 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_200020002018080 : Winning 27 0x6014200200 0x200020002018080 :=
  nodePacked 3 0 false
    [(0x1, .force 4 55 (.force 6 12 (.force 14 50 (.force 22 54 (.force 30 18 (.force 62 46 (.fork 2 10 42))))))),
    (0xfd0ffd9fe99e0c06, .force 6 12 (.force 54 22 (.force 55 4 (.fork 53 5 52)))),
    (0xd0000000400110, .force 6 12 (.force 5 53 (.force 1 13 (.force 14 50 (.fork 2 0 10))))),
    (0x20000000002020, .force 39 36 (.force 14 50 (.force 6 12 (.force 2 10 (.force 0 1 (.force 42 63 (.fork 22 54 62))))))),
    (0x40, .force 4 55 (.force 5 53 (.force 1 13 (.force 0 2 (.force 8 12 (.force 14 50 (.force 10 11 (.fork 42 58 63)))))))),
    (0x1000, .force 4 55 (.force 5 53 (.force 1 13 (.force 14 50 (.force 2 0 (.force 10 6 (.force 42 58 (.force 46 34 (.fork 62 22 30))))))))),
    (0x4000, .force 4 55 (.force 5 53 (.force 1 13 (.force 12 6 (.fork 0 2 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_200060002010100 : Winning 27 0x6014200200 0x200060002010100 :=
  nodePacked 59 0 false
    [(0x8088000000000011, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48)))),
    (0x7570f09fe9de2cee, .force 50 14 (.force 55 4 (.force 51 63 (.fork 48 15 49)))),
    (0x700000000d000, .force 36 39 (.force 4 55 (.force 52 20 (.force 7 22 (.fork 5 6 53)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_26014800004_40000027a0000,
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_26014800004_4000022780000,
     True.intro⟩

public theorem win_6014200200_200070002010000 : Winning 27 0x6014200200 0x200070002010000 :=
  nodePacked 43 0 false
    [(0xd5d8f09fe9de0cdd, .force 5 53 (.force 14 50 (.force 13 1 (.fork 15 12 48)))),
    (0x200700000000f002, .force 39 36 (.force 55 4 (.force 7 23 (.force 53 5 (.fork 52 22 54))))),
    (0x20000000000020, .force 4 55 (.force 36 39 (.force 48 15 (.force 12 24 (.force 52 20 (.fork 60 44 56))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16082400400_4000e0004080800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16082400400_5000e0004080000,
     True.intro⟩

public theorem win_6014200200_2000b0002010000 : Winning 27 0x6014200200 0x2000b0002010000 :=
  nodePacked 42 0 false
    [(0x8400000000000401, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48)))),
    (0x79def09fe9de79de, .force 53 5 (.force 58 10 (.fork 63 0 48))),
    (0x21000000008020, .force 4 55 (.force 10 58 (.force 8 11 (.fork 0 12 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_2000e0002010000 : Winning 27 0x6014200200 0x2000e0002010000 :=
  nodePacked 40 0 false
    [(0xd5d8f09fe9de0cdd, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48)))),
    (0x2026000000006022, .force 36 39 (.force 44 32 (.force 48 15 (.fork 12 24 60)))),
    (0x1000000009000, .force 53 5 (.force 55 4 (.force 52 54 (.force 39 36 (.fork 7 22 23)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14206200004_42e2100000000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14206200004_4ae2000000000,
     True.intro⟩

public theorem win_6014200200_201020002010001 : Winning 27 0x6014200200 0x201020002010001 :=
  nodePacked 32 1 false
    [(0xfd0efd0ee80e684e, .force 39 36 (.force 53 5 (.force 55 4 (.force 7 23 (.fork 52 22 54))))),
    (0xd0000001d00590, .force 5 53 (.force 13 1 (.force 14 50 (.force 12 15 (.force 36 39 (.fork 44 40 60)))))),
    (0x20009000009020, .force 4 55 (.force 14 50 (.force 42 47 (.force 46 34 (.force 62 30 (.force 2 22 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_201020002010020 : Winning 27 0x6014200200 0x201020002010020 :=
  nodePacked 42 0 false
    [(0x88a0000000001911, .force 32 47 (.force 50 14 (.force 34 46 (.force 2 18 (.force 62 22 (.fork 58 10 54)))))),
    (0x705ef99ee9dee0ce, .force 4 55 (.force 10 58 (.force 8 11 (.fork 0 12 63)))),
    (0x400000000000400, .force 4 55 (.force 36 39 (.force 20 52 (.force 32 47 (.force 40 44 (.fork 0 60 63)))))),
    (0x100000100000000, .force 0 63 (.force 4 55 (.force 8 12 (.fork 10 11 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_201020102010000 : Winning 27 0x6014200200 0x201020102010000 :=
  nodePacked 0 1 false
    [(0x59dcf99ee9de79de, .force 5 53 (.force 10 15 (.fork 42 58 63))),
    (0x20000000008420, .force 4 55 (.force 36 39 (.force 12 8 (.force 60 44 (.fork 20 40 52))))),
    (0xa402040000000000, .force 4 55 (.force 8 12 (.force 10 11 (.fork 5 15 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_210020002018000 : Winning 27 0x6014200200 0x210020002018000 :=
  nodePacked 42 0 false
    [(0x8000000080001001, .force 4 55 (.force 14 50 (.force 10 58 (.force 6 2 (.fork 5 7 53))))),
    (0x704e799f69de6066, .force 0 63 (.force 10 58 (.force 8 11 (.fork 4 12 55)))),
    (0x9a1800000000d98, .force 14 50 (.force 46 34 (.force 30 62 (.force 29 31 (.fork 63 0 12))))),
    (0x400000000000000, .force 4 55 (.force 0 63 (.force 12 8 (.force 6 3 (.fork 5 7 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_222020002010000 : Winning 27 0x6014200200 0x222020002010000 :=
  nodePacked 61 0 false
    [(0xd000540420000001, .force 36 39 (.force 48 15 (.force 12 24 (.force 4 55 (.force 52 20 (.force 6 3 (.fork 22 7 54))))))),
    (0xdd4a90bc0de6dfe, .force 36 39 (.force 48 15 (.force 12 24 (.force 60 44 (.force 63 62 (.force 46 29 (.fork 42 0 34))))))),
    (0x1000, .force 36 39 (.force 14 50 (.force 4 55 (.force 52 20 (.force 7 22 (.force 6 5 (.force 10 2 (.force 11 8 (.fork 15 3 48))))))))),
    (0x9000009008000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 6 5 (.force 12 3 (.force 60 44 (.force 63 62 (.fork 0 8 42)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14006200804_8040e0008020000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14006200804_8040e0028000000,
     True.intro⟩

public theorem win_6014200200_280020002018000 : Winning 27 0x6014200200 0x280020002018000 :=
  nodePacked 12 0 false
    [(0xe066ec0fe00e6c6f, .force 36 39 (.force 48 24 (.force 60 44 (.force 52 56 (.force 20 4 (.fork 22 7 23)))))),
    (0x410000000000110, .force 3 6 (.force 36 39 (.force 44 60 (.force 32 40 (.force 42 47 (.force 46 34 (.fork 63 0 29))))))),
    (0x1909119009d00080, .force 3 6 (.force 5 53 (.force 1 13 (.force 0 2 (.force 8 4 (.force 10 11 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_700020002010000 : Winning 27 0x6014200200 0x700020002010000 :=
  nodePacked 59 0 false
    [(0x7070fd9fe9de3def, .force 50 14 (.force 55 4 (.force 51 63 (.fork 48 15 49)))),
    (0x88000000000010, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48)))),
    (0x800700000000c000, .force 53 5 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_700020082000000 : Winning 27 0x6014200200 0x700020082000000 :=
  nodePacked 59 0 false
    [(0x70707d9f69df3def, .force 50 14 (.force 55 4 (.force 51 63 (.fork 48 15 49)))),
    (0x88800000000010, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48)))),
    (0x800700000000c000, .force 53 5 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014200200_a00020002010100 : Winning 27 0x6014200200 0xa00020002010100 :=
  nodePacked 42 0 false
    [(0x8000000000000401, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48)))),
    (0x71def99fe9de78de, .force 58 10 (.force 53 5 (.fork 63 0 48))),
    (0x21000000008020, .force 14 50 (.force 46 34 (.force 30 62 (.force 29 31 (.fork 63 0 12)))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_16006200004_48e8100000000,
     True.intro⟩

public theorem win_6014200200_a00060002010000 : Winning 27 0x6014200200 0xa00060002010000 :=
  nodePacked 8 0 false
    [(0x1, .force 5 53 (.force 10 11 (.force 13 1 (.force 14 50 (.fork 15 12 48))))),
    (0x2026000008006c22, .force 4 55 (.force 12 0 (.force 3 6 (.force 36 39 (.force 52 20 (.force 60 44 (.fork 48 15 24))))))),
    (0xd0d9f09fe1de00dc, .force 5 53 (.force 10 11 (.force 13 1 (.force 14 50 (.fork 15 0 12))))),
    (0x1000, .force 5 53 (.force 10 11 (.force 13 1 (.force 14 50 (.fork 15 0 48))))),
    (0x8000, .force 4 55 (.force 12 0 (.force 3 6 (.force 36 39 (.force 52 20 (.force 60 44 (.fork 48 24 56)))))))]
    [40, 43, 56, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014200300_a00070002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014200300_a000e0002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014200300_b00060002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014200300_e00060002010000,
     True.intro⟩

public theorem win_6014200200_b00020002010000 : Winning 27 0x6014200200 0xb00020002010000 :=
  nodePacked 58 0 false
    [(0x70def99fe9de7cdf, .force 48 15 (.fork 53 5 63)),
    (0x8021000000008120, .force 42 10 (.force 34 46 (.force 50 14 (.force 62 54 (.fork 2 18 22)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1600c200004_8000e0002004800,
     True.intro⟩

public theorem win_6014200200_e00020002010000 : Winning 27 0x6014200200 0xe00020002010000 :=
  nodePacked 56 0 false
    [(0xe0eee90fe8de6cff, .force 48 15 (.force 60 52 (.force 12 44 (.fork 36 24 39)))),
    (0x1000000009000, .force 53 5 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54))))),
    (0x1010109001000000, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14806200004_48e8100000000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14806200004_48ea000000000,
     True.intro⟩

public theorem win_6014200200_e00020082000000 : Winning 27 0x6014200200 0xe00020082000000 :=
  nodePacked 56 0 false
    [(0x60ee690f68df6cff, .force 48 15 (.force 60 52 (.force 12 44 (.fork 36 24 39)))),
    (0x8001000000009000, .force 53 5 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54))))),
    (0x1010909001000000, .force 14 50 (.force 5 53 (.force 13 1 (.fork 15 12 48))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14806200004_8e8100004000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14806200004_8ea000004000,
     True.intro⟩

public theorem win_6014200200_2220020002010000 : Winning 27 0x6014200200 0x2220020002010000 :=
  nodePacked 49 0 false
    [(0xddd0fd9fe9de3dff, .force 48 15 (.fork 50 14 51)),
    (0x4000000004000, .force 48 15 (.force 4 55 (.force 36 39 (.force 52 20 (.force 12 24 (.fork 60 44 56)))))),
    (0x9000000008000, .force 36 39 (.force 4 55 (.force 52 20 (.force 14 50 (.force 7 22 (.force 6 5 (.force 10 2 (.force 8 11 (.fork 12 0 3)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014220000_40402480004 : Winning 27 0x6014220000 0x40402480004 :=
  nodePacked 62 0 false
    [(0xb30bfb9be995ba8b, .force 50 14 (.force 55 4 (.force 54 58 (.fork 53 5 52)))),
    (0x4f0000000004470, .force 48 15 (.force 16 31 (.force 24 20 (.fork 36 12 39))))]
    [8, 50, 59] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_6024280004_4800440012400000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_6024280004_4000440012404000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_6024280004_4000440012400100,
     True.intro⟩

public theorem win_6014220000_40402480100 : Winning 27 0x6014220000 0x40402480100 :=
  nodePacked 59 0 false
    [(0x84a8000000000431, .force 16 31 (.force 24 20 (.force 36 39 (.fork 48 12 15)))),
    (0x3356fb9be9957aca, .force 53 5 (.force 48 15 (.force 63 58 (.fork 55 4 51)))),
    (0x1000000008000, .force 36 39 (.force 16 31 (.force 4 55 (.fork 20 24 52))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_6024280100_4800440012400000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_6024280100_800440012400004,
     True.intro⟩

public theorem win_6014220000_800040402480000 : Winning 27 0x6014220000 0x800040402480000 :=
  nodePacked 8 0 false
    [(0xb7fefb0b60046efb, .force 16 31 (.force 24 20 (.force 36 39 (.fork 48 12 15)))),
    (0x1000000009000, .force 16 31 (.force 20 24 (.force 36 39 (.fork 4 52 55)))),
    (0x9089910000, .force 5 53 (.force 15 48 (.force 0 10 (.fork 4 12 55))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220100_800040402480004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220100_4800040402480000,
     True.intro⟩

public theorem win_6014220000_4000040402480000 : Winning 27 0x6014220000 0x4000040402480000 :=
  nodePacked 2 0 false
    [(0x46500000000c461, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0xb39afb9be9953a9a, .force 5 53 (.force 14 50 (.force 10 6 (.fork 15 0 48))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220004_4000040402480100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014220004_4800040402480000,
     True.intro⟩

public theorem win_6014800004_1714000 : Winning 27 0x6014800004 0x1714000 :=
  nodePacked 41 0 false
    [(0xeeeeed97ea0e07fb, .force 56 11 (.force 44 35 (.force 60 12 (.fork 48 15 52)))),
    (0x111000000009800, .force 36 39 (.force 45 33 (.force 44 35 (.force 47 46 (.fork 32 40 42))))),
    (0x1000100800002000, .force 11 56 (.force 39 36 (.force 7 55 (.fork 15 3 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014800004_27a0000 : Winning 27 0x6014800004 0x27a0000 :=
  nodePacked 29 0 false
    [(0xbbbbbb9b0900bbbb, .force 14 50 (.force 10 6 (.force 30 31 (.force 42 58 (.fork 46 34 62))))),
    (0x4444440400004440, .force 15 48 (.force 39 36 (.force 7 55 (.force 3 11 (.force 31 30 (.fork 63 43 47)))))),
    (0xc0000000, .force 14 50 (.force 6 10 (.force 15 48 (.force 12 13 (.force 63 46 (.fork 3 9 43))))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6034800004_27b0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6034800004_27e0000,
     True.intro⟩

public theorem win_6014800004_22780000 : Winning 27 0x6014800004 0x22780000 :=
  nodePacked 17 0 false
    [(0x6000400046001, .force 39 36 (.force 55 7 (.force 15 48 (.force 51 27 (.force 63 59 (.force 47 31 (.fork 43 3 35))))))),
    (0xfff0ff9bc9010ffa, .force 48 15 (.force 50 14 (.force 34 18 (.fork 51 0 49)))),
    (0x9000000009000, .force 39 36 (.force 14 50 (.force 10 6 (.force 42 58 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014800004_4000001710000 : Winning 27 0x6014800004 0x4000001710000 :=
  nodePacked 12 0 false
    [(0x2000100006001, .force 39 36 (.force 51 25 (.fork 15 27 48))),
    (0xfff0ff9ee80e0ffa, .force 15 48 (.force 13 14 (.fork 25 49 51))),
    (0x9000002008000, .force 36 39 (.force 44 60 (.force 41 35 (.force 45 33 (.force 47 46 (.fork 32 40 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6022048000_8000044402001 : Winning 27 0x6022048000 0x8000044402001 :=
  nodePacked 41 1 false
    [(0xed30dd0898184566, .force 39 36 (.force 9 57 (.force 33 45 (.force 3 48 (.force 7 11 (.force 55 23 (.fork 21 4 17))))))),
    (0x200200000008, .force 35 44 (.force 39 36 (.force 47 43 (.force 63 31 (.force 9 57 (.force 46 12 (.fork 42 32 34))))))),
    (0x12c6000100810a90, .force 33 45 (.force 36 39 (.force 48 3 (.force 12 24 (.force 63 46 (.force 53 58 (.fork 21 5 17))))))),
    (0x1000401001000, .force 17 21 (.force 9 57 (.force 45 33 (.force 36 39 (.force 44 35 (.force 32 40 (.fork 47 42 46))))))),
    (0x9000200000, .force 35 44 (.force 9 57 (.force 33 45 (.force 3 48 (.force 11 7 (.force 8 10 (.force 42 59 (.fork 34 32 46))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_1400a600008_10e0001081000,
     True.intro⟩

public theorem win_6024080004_12720000 : Winning 27 0x6024080004 0x12720000 :=
  nodePacked 23 0 false
    [(0xfff6ff0f40047ffb, .force 15 48 (.force 27 31 (.fork 39 36 51))),
    (0x8000088008000, .force 36 39 (.force 50 14 (.force 34 18 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))),
    (0x1009000000000, .force 14 50 (.force 10 6 (.force 31 27 (.force 42 58 (.force 46 34 (.force 47 32 (.fork 63 12 15)))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024880004_12730000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024880004_13720000,
     True.intro⟩

public theorem win_6024080004_12e20000 : Winning 27 0x6024080004 0x12e20000 :=
  nodePacked 20 0 false
    [(0xfff0ff91c9010ff1, .force 48 15 (.force 50 14 (.force 18 34 (.force 51 49 (.fork 3 33 35))))),
    (0x6000e0004600a, .force 36 39 (.force 4 52 (.force 48 15 (.force 12 24 (.force 0 8 (.force 32 16 (.fork 40 44 60))))))),
    (0x9000000009000, .force 36 39 (.force 50 14 (.force 34 18 (.force 42 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200001_8000000082008420 : Winning 27 0x6024200001 0x8000000082008420 :=
  nodePacked 47 1 false
    [(0x20003b9000800002, .force 32 42 (.force 50 14 (.force 48 16 (.force 51 49 (.force 34 17 (.force 33 35 (.fork 18 2 3))))))),
    (0x5fff4404595f5bd4, .force 39 36 (.force 35 43 (.force 41 44 (.force 45 33 (.fork 61 1 13))))),
    (0xb00002008, .force 4 55 (.force 36 39 (.force 20 52 (.force 60 40 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200001_8021000102000020 : Winning 27 0x6024200001 0x8021000102000020 :=
  nodePacked 58 1 false
    [(0x3b0abb9ad99bbb9a, .force 42 10 (.force 50 14 (.force 62 54 (.force 34 46 (.fork 2 18 22))))),
    (0x40d4440400004444, .force 31 16 (.force 30 28 (.force 22 18 (.force 20 23 (.force 60 40 (.force 45 15 (.fork 41 3 33))))))),
    (0x440000, .force 36 39 (.force 4 55 (.force 12 8 (.force 31 16 (.force 28 30 (.force 60 44 (.fork 20 40 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200001_8401000102000020 : Winning 27 0x6024200001 0x8401000102000020 :=
  nodePacked 53 1 false
    [(0x3b0aee0ed81fef0e, .force 55 4 (.force 52 54 (.force 39 36 (.fork 7 22 23)))),
    (0x90119000801090, .force 14 50 (.force 31 16 (.force 30 28 (.force 62 46 (.force 22 18 (.force 6 54 (.fork 2 10 42))))))),
    (0x4044000001400040, .force 36 39 (.force 4 55 (.force 12 8 (.force 20 52 (.force 31 16 (.force 28 30 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
