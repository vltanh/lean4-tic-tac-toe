module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5006604008_700200000b080 : Winning 25 0x5006604008 0x700200000b080 :=
  nodePacked 51 0 false
    [(0xfff0ff87e9970f77, .fork 19 28 35),
    (0x810080000, .force 4 55 (.fork 20 23 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_50068000a4_b0002000700010 : Winning 25 0x50068000a4 0xb0002000700010 :=
  nodePacked 54 0 false
    [(0xff06ff8ff00fef4b, .force 24 27 (.fork 12 48 51)),
    (0x9000009001000, .force 50 14 (.force 34 18 (.force 42 46 (.fork 58 10 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50068000c4_14002000700030 : Winning 25 0x50068000c4 0x14002000700030 :=
  nodePacked 53 0 false
    [(0xffc2ff8ff00fef0b, .force 24 27 (.fork 12 48 51)),
    (0x9000000001000, .force 24 27 (.force 10 14 (.force 42 58 (.force 34 46 (.force 8 59 (.force 11 9 (.fork 56 40 41))))))),
    (0x9000000, .force 12 51 (.force 14 10 (.force 15 13 (.fork 3 9 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50068000c4_34002000700010 : Winning 25 0x50068000c4 0x34002000700010 :=
  nodePacked 5 0 false
    [(0xff02ff8ff00fef0b, .force 24 27 (.fork 12 48 51)),
    (0x8000009001000, .force 10 14 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 15 0 3))))),
    (0x41000000000000, .force 55 39 (.force 10 14 (.force 0 15 (.force 3 1 (.fork 12 9 51)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50068000e4_b4002000700010,
     True.intro⟩

public theorem win_5008291001_17548000 : Winning 25 0x5008291001 0x17548000 :=
  nodePacked 30 1 false
    [(0xff7fff0fa0826eee, .force 37 39 (.fork 4 8 55)),
    (0x80000000000110, .force 42 63 (.force 37 39 (.fork 32 47 48))),
    (0xa000000000, .force 48 32 (.fork 4 8 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008601480_8008000028071 : Winning 25 0x5008601480 0x8008000028071 :=
  nodePacked 34 1 false
    [(0xfbf6bb2bf09d6b0e, .force 42 46 (.force 26 58 (.fork 24 25 48))),
    (0x1000007000000, .force 37 52 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 44 40 41))))),
    (0x400440000000000, .force 20 23 (.force 24 48 (.force 26 25 (.fork 16 28 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008601480_8008000828031 : Winning 25 0x5008601480 0x8008000828031 :=
  nodePacked 34 1 false
    [(0xbfb7bb2bb71d2b0a, .force 42 46 (.force 2 62 (.fork 6 14 54))),
    (0x4040440040004044, .force 48 24 (.force 52 37 (.force 60 56 (.force 44 28 (.fork 41 3 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008601480_8008400008071 : Winning 25 0x5008601480 0x8008400008071 :=
  nodePacked 17 1 false
    [(0xfff6ff2bd09d6b0e, .force 25 29 (.fork 24 26 48)),
    (0x1000005000000, .force 25 29 (.force 19 28 (.fork 23 20 31))),
    (0x2000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 30 31))))),
    (0x20000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 25 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008601480_8008400808031 : Winning 25 0x5008601480 0x8008400808031 :=
  nodePacked 17 1 false
    [(0xfff6ff2bd01d6b4e, .force 25 29 (.fork 24 26 48)),
    (0x1000027000000, .force 37 52 (.force 6 54 (.force 2 14 (.force 42 62 (.force 32 47 (.force 44 40 (.force 3 9 (.fork 41 35 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008608028_1002007003040 : Winning 25 0x5008608028 0x1002007003040 :=
  nodePacked 49 0 false
    [(0xff6cff8ff00f4f87, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 51 39 (.force 35 19 (.fork 41 44 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008608028_3002007001040 : Winning 25 0x5008608028 0x3002007001040 :=
  nodePacked 13 0 false
    [(0xff60ff8ff00f4f87, .force 4 55 (.fork 20 23 52)),
    (0x94000000900010, .force 51 39 (.force 1 9 (.fork 41 60 61)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500860a028_b002007001040,
     True.intro⟩

public theorem win_5008621020_8018400108011 : Winning 25 0x5008621020 0x8018400108011 :=
  nodePacked 60 1 false
    [(0xefb7fc2bf78d6d86, .force 6 54 (.fork 3 9 41)),
    (0x40020000000248, .force 28 44 (.fork 25 19 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008621020_1008008400108011 : Winning 25 0x5008621020 0x1008008400108011 :=
  nodePacked 40 1 false
    [(0x69969e0b848c6fce, .force 29 25 (.force 63 46 (.force 48 24 (.fork 53 37 58)))),
    (0x32010000, .force 24 48 (.force 32 44 (.force 37 53 (.force 7 52 (.force 56 8 (.force 42 47 (.force 43 41 (.force 54 6 (.force 59 11 (.force 62 2 (.fork 58 50 57))))))))))),
    (0x8621402001000000, .force 54 6 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 23 26)))))]
    [30, 45, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15008621020_1008008440108011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15008621020_1008208400108011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15008621020_1048008400108011,
     True.intro⟩

public theorem win_5008621080_8008400808031 : Winning 25 0x5008621080 0x8008400808031 :=
  nodePacked 10 1 false
    [(0xfff6ff2bd01d6b4e, .force 25 29 (.fork 24 26 48)),
    (0x1000027000000, .force 37 52 (.force 6 54 (.force 2 14 (.force 42 62 (.force 32 47 (.force 44 40 (.force 3 9 (.fork 41 35 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008621080_8008400808411 : Winning 25 0x5008621080 0x8008400808411 :=
  nodePacked 5 1 false
    [(0xffc7ff0bf71d6b4e, .fork 37 52 53),
    (0x30002000000000, .force 25 29 (.fork 24 26 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008621400_8008400008071 : Winning 25 0x5008621400 0x8008400008071 :=
  nodePacked 7 1 false
    [(0xfff6ff2bd09d6b0e, .force 25 29 (.fork 24 26 48)),
    (0x1000005000000, .force 25 29 (.force 19 28 (.fork 23 20 31))),
    (0x2000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 30 31))))),
    (0x20000000, .force 20 23 (.force 24 48 (.force 16 28 (.force 18 19 (.fork 26 25 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500a608008_8001002025801000 : Winning 25 0x500a608008 0x8001002025801000 :=
  nodePacked 46 0 false
    [(0x6bd6af0700066ff7, .force 19 28 (.fork 51 35 39)),
    (0x10081088d0190000, .force 42 34 (.force 59 8 (.fork 11 7 43)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26423000009_8021441200201000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26423000009_8401441200201000,
     True.intro⟩

public theorem win_500a608008_8021002005801000 : Winning 25 0x500a608008 0x8021002005801000 :=
  nodePacked 58 0 false
    [(0x6bd6ef07c0046ff7, .force 29 17 (.force 19 28 (.fork 51 35 39))),
    (0x10081088101b0000, .force 7 11 (.force 6 54 (.fork 4 5 55)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1028242600001_120820200c028000,
     True.intro⟩

public theorem win_500a608008_8401002005801000 : Winning 25 0x500a608008 0x8401002005801000 :=
  nodePacked 53 0 false
    [(0x7b0ebb8fd01f6ba7, .force 54 6 (.fork 55 4 52)),
    (0xd0400000000050, .force 29 17 (.force 19 28 (.fork 51 35 39)))]
    [10, 29, 42] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1004426c00001_80004d0000241008,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1004426c00001_80004c0000241048,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1004426c00001_80004e0000241008,
     True.intro⟩

public theorem win_500c601020_800a000028051 : Winning 25 0x500c601020 0x800a000028051 :=
  nodePacked 34 1 false
    [(0xfff6ff0bf09d6f8e, .fork 24 25 48),
    (0x1000003000000, .force 50 14 (.fork 18 2 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_500c601020_800a400008051 : Winning 25 0x500c601020 0x800a400008051 :=
  nodePacked 17 1 false
    [(0xfff7ff0bd09d6f8e, .fork 25 24 29),
    (0x23000000, .force 31 16 (.fork 23 19 20))]
    [] (by decide +kernel)
    True.intro

public theorem win_500e600008_800100200180d000 : Winning 25 0x500e600008 0x800100200180d000 :=
  nodePacked 13 0 false
    [(0x4bde5d8f101d0ff5, .force 29 17 (.force 61 45 (.fork 41 1 60))),
    (0x3000a20000000002, .force 31 16 (.force 28 19 (.fork 29 17 30))),
    (0x40020000, .force 19 28 (.force 35 51 (.fork 41 44 60)))]
    [29, 31, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500e602008_800100202180d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500e602008_800100208180d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500e602008_802100200180d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500e602008_840100200180d000,
     True.intro⟩

public theorem win_500e600008_8001002021809000 : Winning 25 0x500e600008 0x8001002021809000 :=
  nodePacked 46 0 false
    [(0x3bd03f8f101b2ff7, .force 14 50 (.fork 30 18 62)),
    (0x4004000040040000, .force 60 41 (.force 54 6 (.force 51 57 (.fork 19 28 35)))),
    (0xa800000000000, .force 31 16 (.force 30 18 (.fork 14 50 62)))]
    [14, 31, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08000_100802000812000d,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08000_10080200081a0009,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08000_1208020008120009,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50406e08000_1048020008120009,
     True.intro⟩

public theorem win_500e600008_8001002081809000 : Winning 25 0x500e600008 0x8001002081809000 :=
  nodePacked 47 0 false
    [(0xe000000000001, .force 28 19 (.force 41 60 (.force 35 44 (.force 43 39 (.fork 11 56 59))))),
    (0x63506d8340040ff6, .force 29 17 (.force 19 28 (.force 35 51 (.fork 41 44 60)))),
    (0x1880120c101b2000, .force 14 50 (.force 6 54 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [14, 29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08000_100802000818000d,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08000_10080200081a0009,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08000_1208020008180009,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_50806e08000_1048020008180009,
     True.intro⟩

public theorem win_500e600008_8021002001809000 : Winning 25 0x500e600008 0x8021002001809000 :=
  nodePacked 58 0 false
    [(0x7bde7f8f00100ff7, .force 29 17 (.force 28 19 (.fork 30 18 31))),
    (0x500f2000, .force 14 50 (.force 10 42 (.fork 6 2 54))),
    (0x800000000000, .force 31 16 (.force 28 19 (.fork 29 17 30)))]
    [14, 29, 31] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26422308000_9088250000020001,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26422308000_9208250000020001,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26422308000_b008250000020001,
     True.intro⟩

public theorem win_500e600008_8401002001809000 : Winning 25 0x500e600008 0x8401002001809000 :=
  nodePacked 53 0 false
    [(0x7bde7f8f00100ff7, .force 29 17 (.force 30 18 (.fork 31 16 28))),
    (0x500f2000, .force 14 50 (.force 54 6 (.fork 55 4 52))),
    (0x800000000000, .force 31 16 (.force 30 18 (.fork 29 17 28)))]
    [14, 29, 31] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_704a600001_100b208004108000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_704a600001_1049208004108000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_704a600001_1019208004108000,
     True.intro⟩

public theorem win_5014208041_1011100001005020 : Winning 25 0x5014208041 0x1011100001005020 :=
  nodePacked 56 1 false
    [(0x6eee6baf6ade2f9e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 39 37 (.force 55 4 (.force 7 23 (.fork 11 3 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014208041_1011100001005400 : Winning 25 0x5014208041 0x1011100001005400 :=
  nodePacked 56 1 false
    [(0x6eee6baf6ade2bbe, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 4 55 (.force 5 7 (.fork 37 39 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014208041_1101100001005020 : Winning 25 0x5014208041 0x1101100001005020 :=
  nodePacked 52 1 false
    [(0xee6eeeafeacf2e8e, .fork 4 20 55),
    (0x80000000100010, .force 37 39 (.fork 22 7 54))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002400405418_444445004000080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002400405418_4404445004000080,
     True.intro⟩

public theorem win_5014208041_1101100001005400 : Winning 25 0x5014208041 0x1101100001005400 :=
  nodePacked 52 1 false
    [(0xee6eeeafeacf2aae, .fork 4 20 55),
    (0x80000000100010, .force 31 16 (.fork 63 42 47))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002400405418_454445004000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002400405418_4414445004000000,
     True.intro⟩

public theorem win_5014600081_100200111d000 : Winning 25 0x5014600081 0x100200111d000 :=
  nodePacked 13 1 false
    [(0xff3eff8fea8e0f0e, .force 4 55 (.fork 6 5 54)),
    (0xc0000000000070, .force 30 18 (.force 29 31 (.fork 25 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5024600021_8021402000101010 : Winning 25 0x5024600021 0x8021402000101010 :=
  nodePacked 58 1 false
    [(0x7bdebb8fdb8f6bce, .fork 10 15 42),
    (0x40000008400, .force 31 16 (.fork 30 18 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_5024600021_8401402000101010 : Winning 25 0x5024600021 0x8401402000101010 :=
  nodePacked 53 1 false
    [(0x7bdebf8f0a8aefce, .force 31 16 (.fork 30 18 28)),
    (0x51050000, .force 6 54 (.force 10 15 (.fork 14 2 50))),
    (0x80000000, .force 18 30 (.force 17 25 (.force 34 51 (.fork 50 2 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5024600208_8021020003041000 : Winning 25 0x5024600208 0x8021020003041000 :=
  nodePacked 58 0 false
    [(0x3b9afdafd89badb7, .force 54 6 (.fork 50 14 62)),
    (0x4044000000004040, .force 20 23 (.fork 4 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5024600208_8401020003041000 : Winning 25 0x5024600208 0x8401020003041000 :=
  nodePacked 53 0 false
    [(0x7bdefd0fd89bedd7, .fork 37 5 39),
    (0xa000000020, .force 20 23 (.fork 4 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5046202040_1000081045208 : Winning 25 0x5046202040 0x1000081045208 :=
  nodePacked 33 0 false
    [(0xfffcff0d38db8db7, .fork 37 39 49),
    (0x200a000000000, .force 22 54 (.force 4 55 (.fork 20 23 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5046202200_100008100504c : Winning 25 0x5046202200 0x100008100504c :=
  nodePacked 10 0 false
    [(0x200a000000001, .force 1 5 (.fork 41 57 61)),
    (0xfffcff0d38db89b0, .fork 37 39 49),
    (0x200000000, .force 18 22 (.fork 37 39 49))]
    [1, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202600_100008100504e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202600_100008104504c,
     True.intro⟩

public theorem win_5046202200_1000081005448 : Winning 25 0x5046202200 0x1000081005448 :=
  nodePacked 2 0 false
    [(0xfffcff0d38db89b3, .fork 37 39 49),
    (0x200a200000000, .force 18 22 (.force 1 5 (.fork 41 57 61)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202204_1000081045448,
     True.intro⟩

public theorem win_5046202200_1000081045048 : Winning 25 0x5046202200 0x1000081045048 :=
  nodePacked 33 0 false
    [(0xfffcff0d38db89b3, .fork 37 39 49),
    (0x200a000000000, .force 41 57 (.fork 1 5 61))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202200_100008104504c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202200_1000081045448,
     True.intro⟩

public theorem win_5048608001_1002007003010 : Winning 25 0x5048608001 0x1002007003010 :=
  nodePacked 49 1 false
    [(0xeffcde8fb00f4fee, .force 20 23 (.fork 60 40 45)),
    (0x1000210000900000, .force 51 39 (.force 34 17 (.fork 42 46 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5048608001_3002007001010 : Winning 25 0x5048608001 0x3002007001010 :=
  nodePacked 13 1 false
    [(0xeff0de8fb00f4fee, .force 20 23 (.fork 60 40 45)),
    (0x1004210000900000, .force 51 39 (.force 34 17 (.fork 42 46 63)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504860a001_b002007001010,
     True.intro⟩

public theorem win_5048608008_1002007003040 : Winning 25 0x5048608008 0x1002007003040 :=
  nodePacked 49 0 false
    [(0xeffcdd8fb09f4fb7, .fork 60 41 45),
    (0x1000220000000000, .force 20 23 (.fork 4 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5048608008_3002007001040 : Winning 25 0x5048608008 0x3002007001040 :=
  nodePacked 13 0 false
    [(0xeff0dd8fb09f4fb7, .fork 60 41 45),
    (0x1004220000000000, .force 51 39 (.force 4 55 (.fork 20 23 52)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504860a008_b002007001040,
     True.intro⟩

public theorem win_504a600001_100820a004108000 : Winning 25 0x504a600001 0x100820a004108000 :=
  nodePacked 48 1 false
    [(0xedb6dd0d01857ffe, .force 29 17 (.fork 28 19 31)),
    (0x2000000b00a0000, .force 54 6 (.force 4 55 (.fork 12 8 24)))]
    [33, 41, 54] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004426c00001_80004d0000241008,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004426c00001_80004e0000241008,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004426c00001_80004c0000241048,
     True.intro⟩

public theorem win_504a600001_1009208004108000 : Winning 25 0x504a600001 0x1009208004108000 :=
  nodePacked 37 1 false
    [(0xee00df0fb18f7f0e, .force 54 6 (.force 53 5 (.fork 52 7 55))),
    (0xa40000000000f0, .force 49 13 (.force 29 17 (.fork 28 19 31))),
    (0x100000000000000, .force 52 7 (.force 53 5 (.fork 54 6 55)))]
    [49, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_704a600001_100b208004108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_704a600001_1019208004108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_704a600001_1049208004108000,
     True.intro⟩

public theorem win_504a600001_1048208004108000 : Winning 25 0x504a600001 0x1048208004108000 :=
  nodePacked 57 1 false
    [(0xedb6df0f01857ffe, .force 29 17 (.fork 28 19 31)),
    (0x300a0000, .force 42 63 (.force 62 2 (.fork 46 14 34))),
    (0x80000000, .force 4 55 (.force 8 12 (.fork 42 59 63)))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004426c00200_80004c0000241048,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1004426c00200_8000480000241049,
     True.intro⟩

public theorem win_504a600001_1048218000108000 : Winning 25 0x504a600001 0x1048218000108000 :=
  nodePacked 57 1 false
    [(0xedb7de2fb08b7ffe, .fork 26 18 24),
    (0x5040000, .force 29 17 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_50a8441000_172b0000 : Winning 25 0x50a8441000 0x172b0000 :=
  nodePacked 20 0 false
    [(0x7ff70f0f40806fff, .force 63 46 (.force 15 47 (.fork 39 37 51))),
    (0x8008f0a000008000, .force 6 54 (.force 3 9 (.force 48 33 (.force 52 4 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5104428008_d008440010001 : Winning 25 0x5104428008 0xd008440010001 :=
  nodePacked 49 1 false
    [(0xeff0ec22bba87ff2, .force 44 40 (.fork 41 35 60)),
    (0x110800100000, .force 11 7 (.fork 41 56 60)),
    (0x1000020000000000, .force 40 44 (.force 7 11 (.force 52 37 (.force 4 20 (.fork 6 5 54)))))]
    [2, 18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100200a204841_2000000100b28a,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100200a204841_2000000100b2a8,
     True.intro⟩

public theorem win_5118201001_80002007118000 : Winning 25 0x5118201001 0x80002007118000 :=
  nodePacked 48 1 false
    [(0xef7cee8ee0ce4ffe, .fork 44 40 60),
    (0x1000110000000000, .force 42 63 (.force 34 46 (.force 51 17 (.force 33 35 (.force 18 3 (.fork 50 2 49))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000856421000_12080210000d0008,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000856421000_10480210000d0008,
     True.intro⟩

public theorem win_5204601200_222012006008 : Winning 25 0x5204601200 0x222012006008 :=
  nodePacked 49 0 false
    [(0xdf6ddd8dc90f8de7, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 16 31 (.force 17 1 (.fork 18 19 30)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_260012c1040_1100076402000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_260012c1040_11000d6402000,
     True.intro⟩

public theorem win_5204601200_2222012004008 : Winning 25 0x5204601200 0x2222012004008 :=
  nodePacked 13 0 false
    [(0xff6ddd8de90f8de7, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 48 24 (.force 16 31 (.force 0 32 (.force 5 1 (.force 10 15 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204601200_4222012002008 : Winning 25 0x5204601200 0x4222012002008 :=
  nodePacked 49 0 false
    [(0xdf69dd8dc90fcde7, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 16 31 (.force 17 1 (.fork 18 19 30)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_260012c1040_1000876402000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_260012c1040_10008d6402000,
     True.intro⟩

public theorem win_5204601200_6222012000008 : Winning 25 0x5204601200 0x6222012000008 :=
  nodePacked 13 0 false
    [(0xff68dd8de80ecde7, .force 48 24 (.force 4 55 (.fork 20 23 52))),
    (0x90000001910010, .force 6 54 (.force 14 15 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204603200_7222012000008,
     True.intro⟩

public theorem win_5204604008_4222000001051 : Winning 25 0x5204604008 0x4222000001051 :=
  nodePacked 8 1 false
    [(0xfffadd8dbb9bae06, .fork 18 30 48),
    (0x40000, .force 23 20 (.force 31 16 (.force 19 27 (.force 51 35 (.force 63 43 (.force 59 55 (.fork 25 28 42))))))),
    (0x40000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 48))))),
    (0x1000000000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604108_4222000001071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604108_42220000010d1,
     True.intro⟩

public theorem win_5204608008_222000005045 : Winning 25 0x5204608008 0x222000005045 :=
  nodePacked 10 1 false
    [(0xfffedd8dbb9b2aa2, .fork 18 30 48),
    (0x1000040040100, .force 4 55 (.fork 20 23 52))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608408_222000005055,
     True.intro⟩

public theorem win_5204608008_222000005051 : Winning 25 0x5204608008 0x222000005051 :=
  nodePacked 8 1 false
    [(0xfffedd8dbb9b2222, .force 7 11 (.fork 18 30 48)),
    (0x1000040040800, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [2, 7, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608108_222000005055,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608108_2220000050d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608108_222000005451,
     True.intro⟩

public theorem win_5204608008_222000005441 : Winning 25 0x5204608008 0x222000005441 :=
  nodePacked 2 1 false
    [(0xfffedd8dbb9b2aa2, .fork 18 30 48),
    (0x1000040040100, .force 4 55 (.fork 20 23 52))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_520460800c_222000005451,
     True.intro⟩

public theorem win_5206420200_8001000001841048 : Winning 25 0x5206420200 0x8001000001841048 :=
  nodePacked 43 0 false
    [(0x7b5cb70dd839cd35, .force 37 39 (.fork 49 1 13)),
    (0x8240a000002082, .force 29 21 (.force 41 57 (.force 44 35 (.fork 40 32 42))))]
    [29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_6225400600_8401401000041048,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_6225400600_8001481000041048,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_6225400600_8001401000841048,
     True.intro⟩

public theorem win_5206420200_8001000021041048 : Winning 25 0x5206420200 0x8001000021041048 :=
  nodePacked 46 0 false
    [(0x79de950dd839edb7, .force 41 57 (.fork 37 39 45)),
    (0x20022a000000000, .force 42 34 (.force 8 59 (.fork 10 11 58)))]
    [23, 43, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5626400200_8401400001041048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5626400200_8021400001041048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5626400200_8001480001041048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5626400200_8001400001841048,
     True.intro⟩

public theorem win_5206420200_8001080001041048 : Winning 25 0x5206420200 0x8001080001041048 :=
  nodePacked 23 0 false
    [(0x7bdeb7add809edb7, .fork 21 20 29),
    (0x300000, .force 41 57 (.fork 37 39 45)),
    (0x400000000000, .force 29 21 (.force 41 57 (.fork 37 39 45)))]
    [29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5206c20200_8001080021041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5206c20200_8021080001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5206c20200_8401080001041048,
     True.intro⟩

public theorem win_5206420200_8021000001041048 : Winning 25 0x5206420200 0x8021000001041048 :=
  nodePacked 58 0 false
    [(0x7bdcb70dd839cdb5, .force 37 39 (.fork 49 1 13)),
    (0x200a000002002, .force 42 10 (.force 57 41 (.fork 59 8 56))),
    (0x400000000000, .force 29 21 (.force 37 39 (.fork 49 1 13)))]
    [23, 29, 43] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5606c00200_8401080001041048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5606c00200_8001480001041048,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5606c00200_8021080001041048,
     True.intro⟩

public theorem win_5206420200_8401000001041048 : Winning 25 0x5206420200 0x8401000001041048 :=
  nodePacked 53 0 false
    [(0x7bdeb70dd819ed97, .force 37 39 (.fork 21 5 29)),
    (0xa000200020, .force 57 41 (.fork 49 1 61)),
    (0x400000000000, .force 29 21 (.force 37 39 (.fork 41 45 57)))]
    [23, 29, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6225400220_8001401000841048,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6225400220_8021401000041048,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6225400220_8001481000041048,
     True.intro⟩

public theorem win_5206c20000_8001080001041048 : Winning 25 0x5206c20000 0x8001080001041048 :=
  nodePacked 9 0 false
    [(0x7bdeb7add809edb7, .fork 21 20 29),
    (0x300000, .force 41 57 (.fork 37 39 45)),
    (0x400000000000, .force 29 21 (.force 41 57 (.fork 37 39 45)))]
    [29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5206c20200_8001080021041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5206c20200_8021080001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5206c20200_8401080001041048,
     True.intro⟩

end TicTacToe.Qubic
