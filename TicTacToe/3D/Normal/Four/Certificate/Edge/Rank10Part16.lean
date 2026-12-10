module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_107c020800300_800048110000104d : Winning 23 0x107c020800300 0x800048110000104d :=
  nodePacked 1 4 false
    [(0x5ffe902edf5f8890, .force 61 21 (.fork 13 5 45)),
    (0x2000200000206020, .force 10 11 (.fork 25 57 59))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c020800302_800048110000144d,
     True.intro⟩

public theorem win_107c028800100_880048110000100b : Winning 23 0x107c028800100 0x880048110000100b :=
  nodePacked 2 4 false
    [(0x40100000007088b0, .force 24 56 (.force 26 25 (.force 14 50 (.fork 10 6 58)))),
    (0x376eb02ed70f6400, .force 55 7 (.force 21 4 (.fork 22 20 62))),
    (0x80000000000000, .force 51 15 (.force 50 49 (.force 56 24 (.fork 26 11 14))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800104_880048110000104b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800104_880048110000120b,
     True.intro⟩

public theorem win_107c028800100_880048110000100d : Winning 23 0x107c028800100 0x880048110000100d :=
  nodePacked 1 4 false
    [(0x2000000000200090, .force 24 56 (.force 26 25 (.fork 15 37 51))),
    (0x577eb02ed75f6420, .force 55 7 (.fork 21 4 61)),
    (0x8800, .force 21 61 (.fork 55 4 7)),
    (0x80000000000000, .force 51 15 (.force 21 61 (.force 17 25 (.fork 49 33 50))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800102_880048110000104d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800102_880048110000120d,
     True.intro⟩

public theorem win_107c028800100_8800481100001049 : Winning 23 0x107c028800100 0x8800481100001049 :=
  nodePacked 9 1 false
    [(0x7076b02ed07fecb0, .force 24 56 (.fork 25 26 57)),
    (0x8000005000000, .force 55 7 (.force 25 57 (.fork 21 4 17))),
    (0x680000002000000, .force 51 15 (.force 56 24 (.fork 11 10 26))),
    (0x100000000000000, .force 10 11 (.force 26 58 (.force 57 25 (.fork 15 37 51))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800300_880048110000104b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800300_880048110000104d,
     True.intro⟩

public theorem win_107c028800100_8800481100001209 : Winning 23 0x107c028800100 0x8800481100001209 :=
  nodePacked 6 1 false
    [(0x40000000708890, .force 24 56 (.force 26 25 (.force 14 50 (.fork 10 2 58)))),
    (0x773eb02ed70f6420, .force 55 7 (.force 22 54 (.fork 21 4 20))),
    (0x80000000000000, .force 51 15 (.force 50 49 (.force 56 24 (.fork 26 11 14))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800140_880048110000120b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_107c028800140_880048110000120d,
     True.intro⟩

public theorem win_1080058120109_1000100074d0800 : Winning 23 0x1080058120109 0x1000100074d0800 :=
  nodePacked 41 1 false
    [(0x400e040600200006, .force 31 29 (.force 12 4 (.force 60 44 (.force 15 45 (.fork 63 23 47))))),
    (0xbef0f0f92080f6f0, .force 1 2 (.force 49 33 (.fork 51 34 50)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a0058120109_1000100874d0800,
     True.intro⟩

public theorem win_1080058120109_1000100874d0000 : Winning 23 0x1080058120109 0x1000100874d0000 :=
  nodePacked 21 1 false
    [(0x7efef0ff2000f6f6, .fork 63 23 42),
    (0x8000060000800000, .force 11 59 (.force 12 4 (.fork 9 6 10)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080058320109_1000100874d0800,
     True.intro⟩

public theorem win_1080058320009_100874d0100 : Winning 23 0x1080058320009 0x100874d0100 :=
  nodePacked 56 1 false
    [(0x70fef0ff2000f0f6, .force 59 11 (.force 58 57 (.fork 63 23 42))),
    (0x8600020000000600, .force 60 52 (.force 15 45 (.fork 11 7 59))),
    (0x800000000000800, .force 42 63 (.force 1 2 (.force 49 33 (.fork 51 34 50)))),
    (0x800000, .force 59 11 (.force 58 57 (.fork 63 42 53))),
    (0x40000000000, .force 59 11 (.force 58 57 (.fork 63 23 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1080058320009_1000100874d0000 : Winning 23 0x1080058320009 0x1000100874d0000 :=
  nodePacked 8 1 false
    [(0x7efef0ff2000f6f6, .fork 63 23 42),
    (0x8000060000800000, .force 11 59 (.force 12 4 (.fork 9 6 10)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080058320109_1000100874d0800,
     True.intro⟩

public theorem win_1082082300824_802080800080808b : Winning 23 0x1082082300824 0x802080800080808b :=
  nodePacked 55 4 false
    [(0x775e775f704e7750, .force 27 59 (.fork 26 16 24)),
    (0x800000005010000, .force 49 13 (.force 51 50 (.fork 38 4 12)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2020527088010_d000208071101,
     True.intro⟩

public theorem win_1082082300824_80a080000080808b : Winning 23 0x1082082300824 0x80a080000080808b :=
  nodePacked 39 4 false
    [(0x7700770f7d4f0750, .force 38 36 (.force 49 13 (.fork 51 12 50))),
    (0xe005000007000, .force 59 27 (.force 16 26 (.force 28 24 (.fork 29 17 30))))]
    [52, 54, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108a082300824_80b080000080808b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108a082300824_80e080000080808b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108a082300824_88a080000080808b,
     True.intro⟩

public theorem win_10840c4402840_804000002084d208 : Winning 23 0x10840c4402840 0x804000002084d208 :=
  nodePacked 46 0 false
    [(0x7ebeb0bb1b3b05b7, .force 41 56 (.fork 42 34 40)),
    (0x100070400000000, .force 27 59 (.force 25 24 (.force 28 19 (.force 37 49 (.force 7 52 (.force 4 5 (.fork 21 16 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1084982600800_8000842004808488 : Winning 23 0x1084982600800 0x8000842004808488 :=
  nodePacked 58 0 false
    [(0x7b7e731609157356, .force 29 17 (.fork 28 19 30)),
    (0x700a0020, .force 0 16 (.force 12 51 (.fork 4 8 55))),
    (0x8000000000, .force 55 4 (.force 29 17 (.fork 28 19 30)))]
    [0, 55] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_202850260c004_d007004031001,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_202850260c004_d0070040b0001,
     True.intro⟩

public theorem win_1084982600800_8080842004808088 : Winning 23 0x1084982600800 0x8080842004808088 :=
  nodePacked 39 0 false
    [(0x737e731601157377, .force 59 27 (.force 28 19 (.fork 29 17 30))),
    (0x780a0000, .force 44 41 (.force 36 40 (.fork 12 24 51))),
    (0x800000000000000, .force 51 12 (.force 29 17 (.fork 28 19 30)))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108c982600800_8080842004808488,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108c982600800_8480842004808088,
     True.intro⟩

public theorem win_1084982600800_8400842004808088 : Winning 23 0x1084982600800 0x8400842004808088 :=
  nodePacked 10 0 false
    [(0x7b7e731609157377, .force 28 19 (.fork 29 17 30)),
    (0x80700a0000, .force 55 4 (.force 41 44 (.fork 9 8 57)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1084982600c00_8480842004808088,
     True.intro⟩

public theorem win_108808024100b_800880020d008014 : Winning 23 0x108808024100b 0x800880020d008014 :=
  nodePacked 25 5 false
    [(0x7776777c50d06fe0, .force 17 29 (.fork 16 19 32)),
    (0x1200b0000, .force 41 61 (.fork 9 6 57))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108808224100b_808880020d008014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108808224100b_880880020d008014,
     True.intro⟩

public theorem win_108808024100b_808880020c008014 : Winning 23 0x108808024100b 0x808880020c008014 :=
  nodePacked 59 5 false
    [(0x776707d708b6fe0, .force 41 61 (.force 60 22 (.fork 40 20 42))),
    (0x7000070000500000, .force 9 6 (.force 5 13 (.force 37 53 (.fork 36 24 38)))),
    (0x2000000, .force 24 36 (.force 41 61 (.force 60 22 (.fork 40 20 42))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_2062092140208_201080144e12000,
     True.intro⟩

public theorem win_108808024100b_880880020c008014 : Winning 23 0x108808024100b 0x880880020c008014 :=
  nodePacked 55 5 false
    [(0x776707d708b6fe0, .force 41 61 (.force 60 22 (.fork 40 20 42))),
    (0x7000070000500000, .force 9 6 (.force 5 13 (.force 37 53 (.fork 36 24 38)))),
    (0x2000000, .force 24 36 (.force 41 61 (.force 60 22 (.fork 40 20 42))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_2062092840208_201080144712000,
     True.intro⟩

public theorem win_10a001e100104_110011000100120b : Winning 23 0x10a001e100104 0x110011000100120b :=
  nodePacked 6 4 false
    [(0xe6fee0eee0efc490, .fork 59 11 42),
    (0x800040000000800, .force 14 10 (.force 38 50 (.fork 22 19 54)))]
    [5, 13, 32, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011000100122b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011000100320b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011010100120b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a001e100144_110011100100120b,
     True.intro⟩

public theorem win_10a001e100104_110011010100100b : Winning 23 0x10a001e100104 0x110011010100100b :=
  nodePacked 36 4 false
    [(0xe4b6e0eee0efe4f0, .force 9 57 (.fork 59 11 42)),
    (0xa48040000000800, .force 19 22 (.force 31 23 (.force 21 16 (.fork 29 17 30))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a101e100104_110011010100120b,
     True.intro⟩

public theorem win_10a001e100104_110011100100100b : Winning 23 0x10a001e100104 0x110011100100100b :=
  nodePacked 32 4 false
    [(0xe4b6e0eee0efe4f0, .force 9 57 (.fork 59 11 42)),
    (0xa48040000000800, .force 19 22 (.force 31 23 (.force 21 16 (.fork 29 17 30))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a011e100104_110011100100120b,
     True.intro⟩

public theorem win_10a6020700004_800044100080101b : Winning 23 0x10a6020700004 0x800044100080101b :=
  nodePacked 8 5 false
    [(0x4400000400c420, .force 45 33 (.force 13 61 (.fork 25 17 49))),
    (0x7fbab18fdb0f2a80, .force 6 54 (.force 14 10 (.fork 26 15 50)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a6020700104_800044100080105b,
     True.intro⟩

public theorem win_10a6020700004_800044100080104b : Winning 23 0x10a6020700004 0x800044100080104b :=
  nodePacked 9 4 false
    [(0x7dfeb18fdd0deca0, .fork 25 17 57),
    (0x200000002020100, .force 4 55 (.force 26 15 (.force 18 30 (.fork 50 14 34))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10a6020700204_800044100080105b,
     True.intro⟩

public theorem win_10c4426204000_8004420041029400 : Winning 23 0x10c4426204000 0x8004420041029400 :=
  nodePacked 60 0 false
    [(0x6642300b008c2a0e, .force 52 56 (.force 4 55 (.force 36 20 (.force 37 39 (.force 7 22 (.fork 5 6 53)))))),
    (0x80002010000080, .force 56 52 (.force 59 8 (.force 57 58 (.force 54 51 (.force 22 6 (.force 20 23 (.force 0 40 (.fork 16 31 32)))))))),
    (0x10000110000, .force 59 8 (.force 56 52 (.force 57 58 (.force 54 51 (.force 6 22 (.force 4 55 (.force 5 7 (.force 37 53 (.force 49 13 (.force 47 32 (.fork 39 35 36))))))))))),
    (0x808001008000000, .force 55 4 (.force 52 56 (.force 54 53 (.force 22 6 (.force 23 20 (.fork 7 37 39)))))),
    (0x20808000000000, .force 31 16 (.force 52 56 (.force 4 55 (.force 20 36 (.force 22 23 (.force 7 37 (.fork 6 5 54)))))))]
    [0, 4, 5, 6, 8, 22, 31, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_8029408200422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_829408200422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_429408200422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_229408200422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_a9408200422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_29428200422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_29408300422001,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_29408200422801,
     transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046422308008_29408200422081,
     True.intro⟩

public theorem win_1144a80401800_9100e22004008000 : Winning 23 0x1144a80401800 0x9100e22004008000 :=
  nodePacked 30 0 false
    [(0xefe08803abf67ff, .force 32 34 (.fork 36 24 40)),
    (0x2000011501000000, .force 62 2 (.force 6 54 (.fork 3 9 18)))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1144ac0401800_d100e22004008000,
     True.intro⟩

public theorem win_11c4280401800_9100e22004008000 : Winning 23 0x11c4280401800 0x9100e22004008000 :=
  nodePacked 30 0 false
    [(0xebe019d3bbb65b7, .force 3 18 (.fork 6 9 54)),
    (0x2040000000040248, .force 62 2 (.force 59 27 (.fork 25 8 51)))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11c42c0401800_d100e22004008000,
     True.intro⟩

public theorem win_2000306284024_100000007224b : Winning 23 0x2000306284024 0x100000007224b :=
  nodePacked 12 4 false
    [(0xfff0ffb8f9d08d90, .fork 38 50 51),
    (0x400000000, .force 51 38 (.force 27 24 (.force 23 31 (.fork 22 20 28)))),
    (0xc004000000000, .force 34 35 (.force 22 28 (.force 37 53 (.fork 42 47 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000306284024_100040007220b : Winning 23 0x2000306284024 0x100040007220b :=
  nodePacked 51 4 false
    [(0x4000008990, .force 37 53 (.force 42 47 (.fork 10 6 58))),
    (0x440, .force 12 38 (.force 27 24 (.force 23 31 (.fork 22 20 28)))),
    (0x1000, .force 6 10 (.force 4 7 (.fork 38 50 55))),
    (0xfff0ffb8f9d00000, .force 6 10 (.force 4 7 (.fork 38 12 50))),
    (0x4000000000000, .force 6 10 (.force 4 7 (.fork 38 12 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000416c20009_d0000011d1004 : Winning 23 0x2000416c20009 0xd0000011d1004 :=
  nodePacked 36 1 false
    [(0x7ff0f3ebc800eff2, .force 21 29 (.fork 63 42 43)),
    (0x80000c0020200000, .force 37 13 (.force 39 38 (.fork 7 52 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000416c20009_d0010011d0004 : Winning 23 0x2000416c20009 0xd0010011d0004 :=
  nodePacked 12 1 false
    [(0xefe0edebe820efe2, .fork 60 41 44),
    (0x1010120000000000, .force 4 8 (.force 21 29 (.fork 63 42 43)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000416c21009_d0010011d0014,
     True.intro⟩

public theorem win_2000502849108_90008882b0001 : Winning 23 0x2000502849108 0x90008882b0001 :=
  nodePacked 26 1 false
    [(0x7ff4fbd271500ef6, .fork 13 14 37),
    (0x42000006000, .force 63 43 (.force 11 7 (.fork 9 6 10)))]
    [63] (by decide +kernel)
    ⟨moveForcesPacked 42 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20164004c9081_1019121b00010008),
     True.intro⟩

public theorem win_2000502849108_900088c0b0001 : Winning 23 0x2000502849108 0x900088c0b0001 :=
  nodePacked 21 1 false
    [(0xfff4ffd271500ef6, .fork 13 14 37),
    (0x2000006000, .force 9 6 (.fork 11 7 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000502849300_90000882b2001 : Winning 23 0x2000502849300 0x90000882b2001 :=
  nodePacked 26 1 false
    [(0x7ff4fbfa71504036, .force 3 6 (.fork 11 7 10)),
    (0xcc8, .force 35 33 (.force 2 50 (.force 22 30 (.fork 42 59 62))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000506849300_90400882b2001,
     moveForcesPacked 42 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20164004c90a0_1019121b00002008),
     True.intro⟩

public theorem win_2000502849300_900008c0b2001 : Winning 23 0x2000502849300 0x900008c0b2001 :=
  nodePacked 21 1 false
    [(0xfff4fffa71504036, .force 3 6 (.fork 11 7 10)),
    (0xcc8, .force 35 33 (.force 2 50 (.force 22 20 (.fork 42 59 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000502a49100_900088c0b0001 : Winning 23 0x2000502a49100 0x900088c0b0001 :=
  nodePacked 3 1 false
    [(0xfff4ffd271500ef6, .fork 13 14 37),
    (0x2000006000, .force 9 6 (.fork 11 7 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000506849100_90008882b0001 : Winning 23 0x2000506849100 0x90008882b0001 :=
  nodePacked 3 1 false
    [(0x7ff4fbd271500ef6, .fork 13 14 37),
    (0x42000006000, .force 63 43 (.force 11 7 (.fork 9 6 10)))]
    [63] (by decide +kernel)
    ⟨moveForcesPacked 42 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20164004c9081_1019121b00010008),
     True.intro⟩

public theorem win_2000506849100_90400882b0001 : Winning 23 0x2000506849100 0x90400882b0001 :=
  nodePacked 63 1 false
    [(0x7ff4fbd071500efe, .force 35 33 (.fork 13 14 37)),
    (0x2a00006000, .force 3 43 (.force 11 7 (.fork 9 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200100060921c_e0028020e2 : Winning 23 0x200100060921c 0xe0028020e2 :=
  nodePacked 55 0 false
    [(0xc000040000000101, .force 48 24 (.force 50 51 (.fork 18 33 34))),
    (0x3f7dfb0ffd1f4c00, .force 0 8 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002882610401_4090400040e2008 : Winning 23 0x2002882610401 0x4090400040e2008 :=
  nodePacked 33 1 false
    [(0x7bd4fbd579905bd6, .fork 5 15 53),
    (0x20, .force 20 23 (.force 28 24 (.force 30 29 (.force 45 41 (.fork 60 15 40))))),
    (0x8000000000008000, .force 53 5 (.force 41 45 (.fork 57 9 61)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002a82610401_4290400040e2008,
     True.intro⟩

public theorem win_2022048611001_1011200017108000 : Winning 23 0x2022048611001 0x1011200017108000 :=
  nodePacked 56 1 false
    [(0x2000001000000002, .force 4 8 (.force 5 53 (.force 6 7 (.fork 38 54 55)))),
    (0xccccddcfa08e6fcc, .force 53 5 (.fork 61 1 57)),
    (0x220000000000020, .force 1 61 (.force 2 3 (.fork 42 62 63)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_3068400089041_8017b02002008,
     True.intro⟩

public theorem win_202810260c004_d007004011001 : Winning 23 0x202810260c004 0xd007004011001 :=
  nodePacked 24 1 false
    [(0xa000400220000002, .force 42 62 (.force 40 43 (.fork 8 56 59))),
    (0x5ff0bd0cd89c2ee8, .force 17 29 (.fork 1 33 61))]
    [4, 8, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c004_d007004011011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c004_d007004011101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c004_d007004031001,
     True.intro⟩

public theorem win_202810260c004_d007004030001 : Winning 23 0x202810260c004 0xd007004030001 :=
  nodePacked 34 1 false
    [(0x2220000001000202, .force 12 13 (.force 60 3 (.fork 28 19 44))),
    (0xddd0fd0af8902df8, .force 57 9 (.fork 61 1 53)),
    (0x40000, .force 19 28 (.force 57 9 (.fork 61 1 53)))]
    [12, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850260c004_d007004031001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850260c004_d0070040b0001,
     True.intro⟩

public theorem win_204a001625000_d00440e008004 : Winning 23 0x204a001625000 0xd00440e008004 :=
  nodePacked 18 0 false
    [(0xff60fb1bf0092f7b, .force 23 20 (.fork 7 52 55)),
    (0x90000000900080, .force 1 33 (.force 53 5 (.fork 61 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060014001889_10000200248a206 : Winning 23 0x2060014001889 0x10000200248a206 :=
  nodePacked 5 4 false
    [(0x150, .force 40 43 (.fork 60 20 44)),
    (0xfefdf9dfe9b74400, .fork 4 6 8)]
    [] (by decide +kernel)
    True.intro

public theorem win_2060014001889_10000200248a224 : Winning 23 0x2060014001889 0x10000200248a224 :=
  nodePacked 1 4 false
    [(0x5efdf9dfe9974550, .fork 21 61 63),
    (0xa000000000000000, .force 40 43 (.fork 60 20 44))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001400188b_10000200268a224,
     True.intro⟩

public theorem win_20620c0180401_100000020467000a : Winning 23 0x20620c0180401 0x100000020467000a :=
  nodePacked 48 2 false
    [(0xe5b4f9dd3980d0f4, .force 25 13 (.force 9 57 (.fork 8 11 59))),
    (0xa48000002002b00, .force 29 28 (.force 47 32 (.fork 15 5 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620c0180401_1001000204670002 : Winning 23 0x20620c0180401 0x1001000204670002 :=
  nodePacked 3 2 false
    [(0xe4ecf9dd3980d0d4, .force 25 13 (.force 8 59 (.fork 9 11 57))),
    (0xa00000002002b20, .force 29 28 (.force 43 40 (.fork 23 27 63)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620c0180409_1011000204670002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620c0180409_1101000204670002,
     True.intro⟩

public theorem win_2140012604808_110d024804080000 : Winning 23 0x2140012604808 0x110d024804080000 :=
  nodePacked 52 0 false
    [(0xeca0e997e9979777, .fork 37 7 13),
    (0x2080, .force 23 20 (.fork 63 0 43)),
    (0x2000000000, .force 15 7 (.force 23 20 (.fork 63 0 43)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_3160004284880_111000205240b000,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_3160004284880_111020201240b000,
     True.intro⟩

public theorem win_214001260c008_d026804080800 : Winning 23 0x214001260c008 0xd026804080800 :=
  nodePacked 56 0 false
    [(0xeef0c905e99707f7, .fork 12 13 60),
    (0x1000000000003000, .force 23 20 (.fork 63 0 43))]
    [33, 36, 39, 45] (by decide +kernel)
    ⟨transportedSparse sym50 (by decide +kernel) (by decide +kernel) win_9014020c28201_90005e0400001048,
     transportedSparse sym50 (by decide +kernel) (by decide +kernel) win_9014020c28201_b0004e0400001048,
     transportedSparse sym50 (by decide +kernel) (by decide +kernel) win_9014020c28201_d0004e0400001048,
     transportedSparse sym50 (by decide +kernel) (by decide +kernel) win_9014020c28201_90004e0410001048,
     True.intro⟩

public theorem win_214001260c008_d026a04080000 : Winning 23 0x214001260c008 0xd026a04080000 :=
  nodePacked 45 0 false
    [(0xeef0c900a99727f7, .fork 60 12 30),
    (0x1100000040001000, .force 11 7 (.force 0 63 (.fork 2 1 62)))]
    [11, 32, 34, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234001260c008_d026a04080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234001260c008_d026b04080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234001260c008_d026e04080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234001260c008_d027a04080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_234001260c008_d02ea04080000,
     True.intro⟩

public theorem win_214001260c008_d027804080000 : Winning 23 0x214001260c008 0xd027804080000 :=
  nodePacked 39 0 false
    [(0xeef0c905e99707f7, .fork 12 13 60),
    (0x1100000000002000, .force 11 7 (.force 23 20 (.fork 63 0 43)))]
    [11, 12, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214801260c008_d027804080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214801260c008_d027804081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214801260c008_d027a04080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214801260c008_d227804080000,
     True.intro⟩

public theorem win_214001260c008_d02e804080000 : Winning 23 0x214001260c008 0xd02e804080000 :=
  nodePacked 36 0 false
    [(0xeef04105e99707f7, .fork 12 13 60),
    (0x1100000000003000, .force 11 7 (.force 23 20 (.fork 63 0 43)))]
    [11, 33, 43, 45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214101260c008_d02e804080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214101260c008_d02ea04080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214101260c008_d0ae804080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214101260c008_d22e804080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214101260c008_d82e804080000,
     True.intro⟩

public theorem win_214001260c008_d226804080000 : Winning 23 0x214001260c008 0xd226804080000 :=
  nodePacked 33 0 false
    [(0xfef0c905c99537f5, .fork 17 1 29),
    (0x100000020020002, .force 11 7 (.fork 12 13 60))]
    [11, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214021260c008_d226804080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214021260c008_d227804080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214021260c008_d22e804080000,
     True.intro⟩

public theorem win_3028024601020_200020700200200b : Winning 23 0x3028024601020 0x200020700200200b :=
  nodePacked 2 4 false
    [(0xdffcdd0f099acfd0, .force 30 18 (.fork 31 16 28)),
    (0xd0050000, .force 42 62 (.force 58 10 (.fork 63 46 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3028024601020_200020700200200d : Winning 23 0x3028024601020 0x200020700200200d :=
  nodePacked 1 4 false
    [(0xdffcdd0f099acfd0, .force 31 16 (.fork 30 18 28)),
    (0xd0050000, .force 23 20 (.force 55 7 (.force 63 46 (.fork 51 50 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3228004601020_200000702200200b : Winning 23 0x3228004601020 0x200000702200200b :=
  nodePacked 2 4 false
    [(0xdff0dd0b099bcfd0, .force 18 30 (.fork 50 34 51)),
    (0x40040000, .force 31 16 (.force 51 50 (.force 27 15 (.fork 23 19 20)))),
    (0xc000490000000, .force 30 18 (.force 56 11 (.fork 60 15 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3228004601020_200000702200200d : Winning 23 0x3228004601020 0x200000702200200d :=
  nodePacked 1 4 false
    [(0xdffcdd0d0990cfd0, .force 16 31 (.force 17 33 (.fork 18 19 30))),
    (0x2900b0000, .force 51 50 (.force 15 27 (.fork 30 18 60))),
    (0x40040000, .force 20 23 (.force 56 11 (.force 60 52 (.force 16 31 (.fork 28 24 44)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
