module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2001619000_680002d : Winning 26 0x2001619000 0x680002d :=
  nodePacked 1 4 false
    [(0x910090000000d0, .force 41 61 (.force 28 20 (.force 60 44 (.fork 45 30 33)))),
    (0x7f6ef74fe80e6f00, .force 20 28 (.force 52 7 (.fork 36 4 48))),
    (0x10100000, .force 41 61 (.force 48 36 (.force 45 33 (.force 60 30 (.fork 52 7 56)))))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619002_8000680002d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619002_800000000680002d,
     True.intro⟩

public theorem win_2001619000_e00002b : Winning 26 0x2001619000 0xe00002b :=
  nodePacked 2 4 false
    [(0xffffffdfe00e4dd0, .fork 20 23 28),
    (0x10900200, .force 13 14 (.force 36 48 (.force 38 39 (.force 42 62 (.force 46 34 (.force 47 32 (.fork 63 29 31)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_e00202b,
     True.intro⟩

public theorem win_2001619000_e00002d : Winning 26 0x2001619000 0xe00002d :=
  nodePacked 1 4 false
    [(0xffffffdfe00e6fd0, .fork 20 23 28),
    (0x10900000, .force 41 61 (.force 45 33 (.force 48 36 (.force 60 30 (.fork 52 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001619000_8000600002b : Winning 26 0x2001619000 0x8000600002b :=
  nodePacked 2 4 false
    [(0x7ffff7dfe80e4dd0, .fork 20 23 28),
    (0x100200, .force 13 14 (.force 36 48 (.force 38 39 (.force 42 62 (.force 46 34 (.force 47 32 (.fork 63 29 31))))))),
    (0x8000000010000000, .force 23 20 (.force 7 52 (.force 39 55 (.fork 36 38 48))))]
    [13, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_8000600202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_8000680002b,
     True.intro⟩

public theorem win_2001619000_8000600002d : Winning 26 0x2001619000 0x8000600002d :=
  nodePacked 1 4 false
    [(0x7ffff7dfe80e6fd0, .fork 20 23 28),
    (0x100000, .force 41 61 (.force 45 33 (.force 48 36 (.force 60 30 (.fork 52 7 56))))),
    (0x8000000010000000, .force 23 20 (.force 7 52 (.force 39 55 (.fork 36 38 48))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619002_8000680002d,
     True.intro⟩

public theorem win_2001619000_80006800029 : Winning 26 0x2001619000 0x80006800029 :=
  nodePacked 63 1 false
    [(0x11001210140090, .force 14 13 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))),
    (0x7feef7cde80a6f40, .force 20 28 (.force 36 48 (.fork 52 4 7)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1006000204409_2000070100009002,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_1006000204409_20000e0100009002,
     True.intro⟩

public theorem win_2001619000_800000000600002b : Winning 26 0x2001619000 0x800000000600002b :=
  nodePacked 2 4 false
    [(0x7ffff7dfe80e4dd0, .fork 20 23 28),
    (0x200, .force 13 14 (.fork 20 23 28)),
    (0x10100000, .force 36 48 (.force 38 39 (.force 6 54 (.fork 14 10 13)))),
    (0x80000000000, .force 23 20 (.force 7 52 (.force 36 48 (.fork 39 38 55))))]
    [13, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_800000000600202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619004_800000000680002b,
     True.intro⟩

public theorem win_2001619000_800000000600002d : Winning 26 0x2001619000 0x800000000600002d :=
  nodePacked 1 4 false
    [(0x7ffff7dfe80e6fd0, .fork 20 23 28),
    (0x100000, .force 41 61 (.force 45 33 (.force 48 36 (.force 60 30 (.fork 52 7 56))))),
    (0x80010000000, .force 23 20 (.force 7 52 (.force 36 48 (.fork 39 38 55))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619002_800000000680002d,
     True.intro⟩

public theorem win_2001619000_8000000006800029 : Winning 26 0x2001619000 0x8000000006800029 :=
  nodePacked 43 1 false
    [(0x900000000000d0, .force 14 13 (.force 28 20 (.force 36 48 (.force 39 38 (.force 47 35 (.force 32 42 (.fork 44 40 60))))))),
    (0x7f6ef74fe80e6f00, .force 20 28 (.force 52 7 (.fork 36 4 48))),
    (0x10100000, .force 13 14 (.force 48 36 (.force 52 7 (.force 60 56 (.force 45 30 (.force 41 33 (.fork 61 1 29))))))),
    (0x1000000000, .force 13 14 (.force 52 7 (.force 28 20 (.force 60 44 (.force 45 30 (.force 41 33 (.fork 61 1 29))))))),
    (0x1008000000000, .force 7 52 (.force 13 14 (.force 28 20 (.force 60 44 (.force 45 30 (.force 61 29 (.fork 41 1 33)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14008689000_100000000610004d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14008689000_100000000610004b,
     True.intro⟩

public theorem win_2001718000_16800821 : Winning 26 0x2001718000 0x16800821 :=
  nodePacked 41 1 false
    [(0xefffdddda80e77d6, .force 45 33 (.fork 60 3 30)),
    (0x8, .force 45 33 (.force 52 7 (.force 60 30 (.force 48 56 (.fork 36 4 12))))),
    (0x200240000000, .force 52 7 (.force 60 3 (.force 48 56 (.fork 36 4 12)))),
    (0x1000000000000000, .force 61 1 (.force 45 33 (.force 13 29 (.force 12 14 (.force 36 48 (.fork 52 4 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208b001_b000800204008 : Winning 26 0x200208b001 0xb000800204008 :=
  nodePacked 50 1 false
    [(0xeee0ffd5ed930a06, .force 22 28 (.force 4 8 (.force 7 52 (.fork 5 6 10)))),
    (0x1100000000005f0, .force 28 22 (.force 60 44 (.force 20 40 (.force 30 45 (.force 31 29 (.force 24 16 (.fork 27 23 26))))))),
    (0x1000000010400000, .force 8 4 (.force 10 5 (.force 11 9 (.force 42 59 (.force 26 58 (.force 24 27 (.fork 56 40 41)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1007008241000_8047480001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1007008241000_8057400001,
     True.intro⟩

public theorem win_2002289008_1000220220402000 : Winning 26 0x2002289008 0x1000220220402000 :=
  nodePacked 61 0 false
    [(0xcff7dd95dd974ff7, .fork 51 35 38),
    (0x8004800000000, .force 5 53 (.force 6 9 (.fork 7 4 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024000d1_90024000000128 : Winning 26 0x20024000d1 0x90024000000128 :=
  nodePacked 26 1 false
    [(0xa401840100008402, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x5b0e6996f99e7a04, .force 48 15 (.force 32 16 (.force 42 47 (.force 63 21 (.fork 58 10 53))))),
    (0x210000, .force 18 30 (.force 48 15 (.force 49 13 (.force 50 51 (.force 2 34 (.force 42 62 (.fork 10 14 58)))))))]
    [35, 44, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064000d1_90024800000128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064000d1_90124000000128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064000d1_b0024000000128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064000d1_d0024000000128,
     True.intro⟩

public theorem win_20024000d1_90024000001028 : Winning 26 0x20024000d1 0x90024000001028 :=
  nodePacked 21 1 false
    [(0x6f0ead9609906f06, .force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 26 15 31))))),
    (0x8001000100008000, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29))))),
    (0x94090000, .force 13 49 (.force 20 23 (.force 29 17 (.force 60 40 (.force 61 45 (.fork 63 42 62)))))),
    (0x1000400060060000, .force 20 23 (.force 28 19 (.force 16 24 (.force 48 32 (.fork 26 15 31)))))]
    [35, 44, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000d1_90024800001028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000d1_90124000001028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000d1_b0024000001028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000d1_d0024000001028,
     True.intro⟩

public theorem win_20024000d1_90024800000028 : Winning 26 0x20024000d1 0x90024800000028 :=
  nodePacked 44 1 false
    [(0xef07ed97edb7ee06, .force 12 8 (.fork 28 19 60)),
    (0x10000000, .force 8 12 (.force 42 59 (.force 32 47 (.force 40 36 (.force 20 60 (.fork 21 23 63)))))),
    (0x1008000000000000, .force 19 28 (.force 8 12 (.force 42 59 (.force 63 21 (.force 32 47 (.force 48 16 (.force 26 15 (.fork 58 10 53))))))))]
    [8, 12, 19, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402203_2002124000001024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402203_2002124000001028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402203_2002124010001020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402203_2022124000001020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402203_2202124000001020,
     True.intro⟩

public theorem win_20024000d1_90124000000028 : Winning 26 0x20024000d1 0x90124000000028 :=
  nodePacked 35 1 false
    [(0x240000000000e402, .force 28 19 (.force 8 12 (.force 42 59 (.force 32 47 (.force 16 48 (.force 24 20 (.force 26 27 (.fork 21 31 63)))))))),
    (0x430e0996e99e0a04, .force 8 12 (.force 42 59 (.force 63 21 (.force 32 47 (.force 48 16 (.force 26 15 (.fork 58 10 53))))))),
    (0x1000000014010000, .force 12 8 (.force 13 49 (.force 14 15 (.force 2 10 (.force 42 62 (.force 32 47 (.force 34 33 (.force 17 51 (.fork 21 29 63))))))))),
    (0x8800a40100200000, .force 12 8 (.force 19 28 (.force 13 49 (.force 15 14 (.force 26 48 (.force 18 30 (.force 27 24 (.force 51 39 (.fork 17 16 34))))))))),
    (0x400000000000, .force 19 28 (.force 12 8 (.force 13 49 (.force 15 14 (.force 26 48 (.force 27 24 (.force 31 23 (.force 16 21 (.fork 18 17 30))))))))),
    (0x1000000000000, .force 49 13 (.force 8 12 (.force 42 59 (.force 2 62 (.force 32 47 (.force 34 33 (.force 18 50 (.force 26 30 (.fork 10 14 58)))))))))]
    [8, 12, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024d0801_100020194020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024d0801_101020094020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024d0801_1000200b4020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024d0801_1000200d4020008,
     True.intro⟩

public theorem win_20024000d1_b0024000000028 : Winning 26 0x20024000d1 0xb0024000000028 :=
  nodePacked 54 1 false
    [(0x30006996fdbece02, .force 8 12 (.force 42 59 (.force 32 47 (.force 48 16 (.force 62 2 (.force 50 58 (.fork 49 13 51))))))),
    (0x4206000000002004, .force 8 12 (.force 42 59 (.force 32 47 (.force 16 48 (.force 28 19 (.force 24 20 (.force 26 27 (.fork 21 31 63)))))))),
    (0x401000000010000, .force 8 12 (.force 42 59 (.force 63 21 (.force 28 19 (.force 62 2 (.force 13 49 (.force 47 32 (.force 31 15 (.force 29 30 (.fork 61 45 60)))))))))),
    (0x800840100000000, .force 19 28 (.force 12 8 (.force 13 49 (.force 15 14 (.force 26 48 (.force 18 30 (.force 16 17 (.force 27 24 (.fork 31 21 23))))))))),
    (0x108000000000000, .force 49 13 (.force 8 12 (.force 42 59 (.force 63 21 (.force 32 47 (.force 62 2 (.force 58 50 (.force 26 10 (.fork 48 15 16)))))))))]
    [8, 12, 35, 44, 63] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201b410001_4184981000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201b410001_1004084981000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201b410001_4084985000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201b410001_4004084981000,
     moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_10008022e1048_1008040720410200)),
     True.intro⟩

public theorem win_20024000d1_d0024000000028 : Winning 26 0x20024000d1 0xd0024000000028 :=
  nodePacked 53 1 false
    [(0x2000000000200002, .force 19 28 (.force 8 12 (.force 42 59 (.force 32 47 (.force 48 16 (.force 26 15 (.fork 58 10 63))))))),
    (0x530e6996fd9eee04, .force 8 12 (.force 42 59 (.force 63 21 (.force 32 47 (.fork 48 16 58))))),
    (0x401800100010000, .force 49 13 (.force 8 12 (.force 42 59 (.force 62 2 (.force 63 21 (.fork 61 57 60)))))),
    (0x8800040000000000, .force 19 28 (.force 12 8 (.force 13 49 (.force 15 14 (.force 26 48 (.force 18 30 (.force 16 17 (.force 27 24 (.fork 31 21 23)))))))))]
    [8, 12, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2013c10001_418c181000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2013c10001_100408c181000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2013c10001_408c185000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2013c10001_400408c181000,
     True.intro⟩

public theorem win_2002400c0a_2100020004210020 : Winning 26 0x2002400c0a 0x2100020004210020 :=
  nodePacked 31 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 42 59 (.fork 2 0 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400c0a_2100020084200020 : Winning 26 0x2002400c0a 0x2100020084200020 :=
  nodePacked 16 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 2 0 (.fork 42 59 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002401068_40000010008701 : Winning 26 0x2002401068 0x40000010008701 :=
  nodePacked 11 1 false
    [(0xffafffdfedbf6006, .fork 7 4 52),
    (0x10000000000090, .force 13 49 (.force 41 60 (.force 45 33 (.force 61 29 (.fork 21 1 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002401068_40000010008e01 : Winning 26 0x2002401068 0x40000010008e01 :=
  nodePacked 8 1 false
    [(0xffafffdfedbf6006, .fork 7 4 52),
    (0x10000000000090, .force 13 49 (.force 41 60 (.force 45 33 (.force 29 61 (.fork 21 17 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024010b0_10000004218048 : Winning 26 0x20024010b0 0x10000004218048 :=
  nodePacked 31 0 false
    [(0xff67ff0f60066f07, .force 19 28 (.force 23 27 (.force 38 51 (.fork 39 36 55)))),
    (0x8000010080000, .force 8 0 (.force 13 49 (.force 42 59 (.force 2 62 (.force 9 1 (.force 32 47 (.force 41 57 (.force 40 43 (.force 36 44 (.fork 24 48 56)))))))))),
    (0x8000d009900000, .force 0 8 (.force 13 49 (.force 9 1 (.force 28 19 (.force 29 30 (.force 41 57 (.fork 45 33 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024010b0_10000084208048 : Winning 26 0x20024010b0 0x10000084208048 :=
  nodePacked 16 0 false
    [(0x1000100000101, .force 13 49 (.force 28 19 (.force 20 24 (.force 51 38 (.force 60 44 (.force 57 54 (.fork 9 1 41))))))),
    (0x7fe07f9e799e4e06, .force 49 13 (.force 0 8 (.force 48 32 (.fork 51 38 50)))),
    (0xe004000002000, .force 0 8 (.force 48 32 (.force 24 36 (.fork 28 19 20))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20024110b0_10800084208048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20024110b0_8010000084208048,
     True.intro⟩

public theorem win_20024010b0_8010004000808048 : Winning 26 0x20024010b0 0x8010004000808048 :=
  nodePacked 43 0 false
    [(0xa00050200000105, .force 13 49 (.force 1 9 (.force 21 53 (.force 61 41 (.fork 29 17 45))))),
    (0x2000000002202, .force 28 19 (.force 60 44 (.force 21 53 (.force 29 17 (.force 31 30 (.force 16 26 (.force 20 24 (.fork 0 8 40)))))))),
    (0x55cd709d7d3d4c00, .force 13 49 (.force 9 1 (.force 41 57 (.force 42 40 (.fork 8 0 59))))),
    (0x2020000000020000, .force 13 49 (.force 8 0 (.force 42 59 (.force 41 40 (.fork 9 1 57))))),
    (0x20000000000, .force 13 49 (.force 21 53 (.force 29 17 (.force 8 0 (.force 59 42 (.force 11 27 (.fork 9 1 10)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2482c88000_800001c02000b,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2482c88000_800001c02000d,
     True.intro⟩

public theorem win_20024010b0_8010004080008048 : Winning 26 0x20024010b0 0x8010004080008048 :=
  nodePacked 47 0 false
    [(0x800040100000101, .force 13 49 (.force 21 53 (.force 29 17 (.force 1 9 (.fork 61 41 45))))),
    (0x77ef739e7d3f6e06, .force 42 32 (.fork 8 0 59))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082c88004_800001c02000b,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082c88004_800041c00000b,
     True.intro⟩

public theorem win_20024010b0_8010084000008048 : Winning 26 0x20024010b0 0x8010084000008048 :=
  nodePacked 23 0 false
    [(0x7fcf779f7d0f6f07, .fork 21 20 53),
    (0x100000, .force 13 49 (.force 1 9 (.force 21 53 (.force 29 17 (.fork 61 41 45))))),
    (0x200000, .force 8 0 (.force 42 59 (.force 13 49 (.force 19 28 (.force 27 31 (.force 47 32 (.force 26 24 (.force 10 58 (.fork 9 1 11))))))))),
    (0x20000000000000, .force 13 49 (.force 1 9 (.force 21 20 (.force 29 17 (.fork 61 41 45)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c010b0_8010084080008048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c010b0_8010884000008048,
     True.intro⟩

public theorem win_20024010b0_8010804000008048 : Winning 26 0x20024010b0 0x8010804000008048 :=
  nodePacked 31 0 false
    [(0x7fc7771f65076f07, .force 19 28 (.force 23 27 (.fork 21 20 53))),
    (0x8008018180000, .force 13 49 (.force 1 9 (.force 21 53 (.force 29 17 (.fork 61 41 45))))),
    (0x200000, .force 0 8 (.force 28 19 (.force 30 29 (.force 26 18 (.force 24 27 (.force 48 36 (.fork 16 20 32))))))),
    (0x20000000000000, .force 0 8 (.force 28 19 (.force 30 29 (.force 26 18 (.force 24 27 (.force 48 36 (.fork 16 20 21)))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20824010b0_8010804000808048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20824010b0_8010884000008048,
     True.intro⟩

public theorem win_2002401448_4000001000a221 : Winning 26 0x2002401448 0x4000001000a221 :=
  nodePacked 1 2 false
    [(0xeea6fd0be0bd4114, .force 38 51 (.force 60 41 (.force 52 7 (.force 48 56 (.fork 36 24 39))))),
    (0x11100d00d000880, .force 41 60 (.force 21 61 (.force 29 17 (.force 63 46 (.fork 23 20 43))))),
    (0x8000400020000, .force 2 14 (.force 42 62 (.force 52 7 (.force 58 26 (.force 59 8 (.force 56 57 (.fork 60 41 48))))))),
    (0x1000020000000000, .force 2 14 (.force 7 52 (.force 42 62 (.force 32 47 (.force 51 38 (.force 35 19 (.force 33 34 (.force 48 18 (.fork 49 17 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002401803_1110020004002008 : Winning 26 0x2002401803 0x1110020004002008 :=
  nodePacked 48 2 false
    [(0xeca6fd07f8b7c7f4, .force 38 51 (.fork 36 24 39)),
    (0x24800d801080000, .force 32 16 (.force 42 47 (.fork 8 4 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408019_1048004000201040 : Winning 26 0x2002408019 0x1048004000201040 :=
  nodePacked 57 1 false
    [(0xeda7ef9fed9f6726, .fork 7 11 52),
    (0x10100000000880, .force 28 19 (.force 5 10 (.force 13 49 (.fork 1 2 9))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000806301008_1000124010400041,
     True.intro⟩

public theorem win_2002408049_900d008001000 : Winning 26 0x2002408049 0x900d008001000 :=
  nodePacked 24 1 false
    [(0xffe0ff0ff4bf6736, .fork 7 11 52),
    (0x14000000000880, .force 49 13 (.force 2 1 (.fork 10 5 14)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002449201_1011220240000008,
     True.intro⟩

public theorem win_2002408052_2080024800200200 : Winning 26 0x2002408052 0x2080024800200200 :=
  nodePacked 44 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 12 14 (.fork 28 19 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408052_2080124000200200 : Winning 26 0x2002408052 0x2080124000200200 :=
  nodePacked 35 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 49 13 (.force 51 3 (.fork 48 26 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240840c_1011040004000042 : Winning 26 0x200240840c 0x1011040004000042 :=
  nodePacked 56 0 false
    [(0xeee6eb07e1b76bb1, .force 19 28 (.force 51 35 (.force 39 27 (.fork 38 12 36)))),
    (0x8004000001000, .force 5 0 (.force 21 53 (.force 20 23 (.force 11 7 (.force 8 9 (.force 24 40 (.fork 28 16 19))))))),
    (0x109818080000, .force 13 49 (.force 12 14 (.force 11 7 (.force 8 9 (.fork 0 4 5)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200241040a_2000020084200820 : Winning 26 0x200241040a 0x2000020084200820 :=
  nodePacked 56 0 false
    [(0x1011000100000085, .force 49 13 (.force 17 33 (.fork 19 18 28))),
    (0xceeefdde799ef350, .force 0 2 (.force 48 32 (.fork 52 7 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200241040a_2100020084200020 : Winning 26 0x200241040a 0x2100020084200020 :=
  nodePacked 11 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 2 0 (.fork 42 59 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410c08_100020084200022 : Winning 26 0x2002410c08 0x100020084200022 :=
  nodePacked 61 0 false
    [(0xdeedfddd799c5355, .force 13 49 (.fork 7 15 52)),
    (0x1200020002a080, .force 9 8 (.force 19 28 (.force 51 35 (.fork 12 6 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410c08_2100020084200020 : Winning 26 0x2002410c08 0x2100020084200020 :=
  nodePacked 1 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 2 0 (.fork 42 59 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002411801_111020014008000 : Winning 26 0x2002411801 0x111020014008000 :=
  nodePacked 60 1 false
    [(0x66eef0dfe90e66ee, .force 8 4 (.force 20 40 (.force 21 23 (.fork 42 59 63)))),
    (0x110, .force 51 38 (.force 17 34 (.force 21 29 (.fork 20 23 40)))),
    (0x88000d0000b00000, .force 38 51 (.force 6 54 (.force 9 3 (.fork 8 4 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002441201_1001220240000008 : Winning 26 0x2002441201 0x1001220240000008 :=
  nodePacked 15 1 false
    [(0xeeecddddbdbb0df6, .fork 13 14 49),
    (0x102000000006000, .force 52 7 (.force 8 4 (.fork 10 5 11)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002449201_1011220240000008,
     True.intro⟩

public theorem win_2002441201_1011220200000008 : Winning 26 0x2002441201 0x1011220200000008 :=
  nodePacked 56 1 false
    [(0xeee6cd91adb06df6, .force 19 28 (.force 51 38 (.fork 17 16 34))),
    (0x8000, .force 30 26 (.force 19 28 (.force 17 16 (.fork 51 34 38)))),
    (0x8104c100b0000, .force 8 4 (.force 24 40 (.fork 26 27 30)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2203401801_1200044048088,
     True.intro⟩

public theorem win_2002441900_1001220240000008 : Winning 26 0x2002441900 0x1001220240000008 :=
  nodePacked 15 0 false
    [(0xeeecddddbdbb06f7, .fork 13 14 49),
    (0x102000000006000, .force 52 7 (.force 10 9 (.fork 0 4 5)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002449900_1011220240000008,
     True.intro⟩

public theorem win_2002441900_1011220200000008 : Winning 26 0x2002441900 0x1011220200000008 :=
  nodePacked 56 0 false
    [(0x8001, .force 30 26 (.force 42 59 (.force 2 62 (.force 34 50 (.fork 38 46 51))))),
    (0xeeeed0ddb0ab66f6, .force 24 40 (.fork 26 27 30)),
    (0xd000d100000, .force 13 49 (.force 15 14 (.force 10 9 (.fork 0 4 5))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1008008c03008_e007002004000,
     True.intro⟩

public theorem win_2002448201_1011220200000008 : Winning 26 0x2002448201 0x1011220200000008 :=
  nodePacked 56 1 false
    [(0x2000000002422, .force 19 28 (.force 17 16 (.force 51 34 (.force 27 39 (.fork 26 24 30))))),
    (0xeeecddddfdbb59d4, .force 5 10 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002480409_70110000024 : Winning 26 0x2002480409 0x70110000024 :=
  nodePacked 43 1 false
    [(0x7f676046ed37fb52, .force 35 51 (.force 7 52 (.force 39 47 (.fork 23 55 63)))),
    (0x8010000000800080, .force 51 35 (.force 49 13 (.force 48 50 (.force 26 15 (.fork 18 30 33))))),
    (0x88808800000000, .force 7 52 (.force 11 15 (.force 27 59 (.fork 23 31 63))))]
    [36, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004210209_e8880000042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004210209_8e0880000042,
     True.intro⟩

public theorem win_2002480409_e0110000024 : Winning 26 0x2002480409 0xe0110000024 :=
  nodePacked 40 1 false
    [(0xeff7e0d20d05ebd2, .force 20 60 (.force 21 23 (.force 17 29 (.fork 51 34 35)))),
    (0x8000800001000, .force 52 7 (.force 60 20 (.force 48 56 (.force 26 15 (.fork 18 30 33))))),
    (0x10001004e0b20000, .force 13 49 (.force 7 52 (.force 15 11 (.force 12 14 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024c0801_8100020014010008 : Winning 26 0x20024c0801 0x8100020014010008 :=
  nodePacked 21 1 false
    [(0x40381008000a702, .force 52 7 (.force 53 5 (.force 55 54 (.force 4 38 (.fork 20 23 36))))),
    (0x7adc74df680250d4, .force 5 53 (.force 10 15 (.force 9 8 (.fork 13 1 49)))),
    (0x20000000000020, .force 52 7 (.force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.fork 20 23 36))))))]
    [20, 23, 24, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026c0801_8100020014110008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026c0801_8100020014810008,
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20027c0801_8100020015810008),
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002ec0801_81000a0014110008),
     True.intro⟩

public theorem win_20024c0801_8100020014020008 : Winning 26 0x20024c0801 0x8100020014020008 :=
  nodePacked 23 1 false
    [(0x6a4efd0fe800f706, .force 7 52 (.force 21 20 (.force 5 53 (.force 55 39 (.fork 4 6 38))))),
    (0x109000d0000000d0, .force 21 20 (.force 5 53 (.force 10 15 (.force 9 8 (.fork 13 1 49))))),
    (0x400000000210020, .force 7 52 (.force 39 55 (.force 38 36 (.force 51 12 (.fork 27 15 31))))),
    (0x21000000100000, .force 27 31 (.force 49 13 (.force 59 43 (.force 42 8 (.force 2 62 (.force 34 50 (.force 38 46 (.force 39 36 (.fork 7 52 55))))))))),
    (0x1000000, .force 27 31 (.force 7 52 (.force 39 55 (.force 38 36 (.fork 51 12 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024c0801_8100020014800008 : Winning 26 0x20024c0801 0x8100020014800008 :=
  nodePacked 43 1 false
    [(0x76fe70dee030f6f6, .force 16 17 (.force 59 27 (.force 42 8 (.fork 32 47 48)))),
    (0x800040008000100, .force 7 52 (.force 17 16 (.force 21 29 (.force 5 53 (.force 6 4 (.force 51 34 (.fork 38 12 54))))))),
    (0x1810101030000, .force 13 49 (.force 59 27 (.force 8 42 (.force 10 9 (.force 12 4 (.fork 15 5 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024c0801_81000a0014000008 : Winning 26 0x20024c0801 0x81000a0014000008 :=
  nodePacked 23 1 false
    [(0x7efff0dfc800f7f6, .force 17 16 (.fork 21 20 29)),
    (0x230000, .force 7 52 (.force 39 55 (.force 38 36 (.force 51 12 (.fork 27 15 31))))),
    (0x21100000, .force 7 52 (.force 39 55 (.force 49 13 (.force 16 17 (.force 48 32 (.force 51 50 (.fork 38 12 36)))))))]
    [40, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002cc0801_81000b0014000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002cc0801_81000e0014000008,
     True.intro⟩

public theorem win_2002600029_1020040040108002 : Winning 26 0x2002600029 0x1020040040108002 :=
  nodePacked 45 2 false
    [(0xcfdddbdd9d8d5fd4, .force 29 17 (.fork 13 49 61)),
    (0x2002000220022000, .force 7 52 (.force 4 6 (.force 12 8 (.fork 38 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600029_1020240000108002 : Winning 26 0x2002600029 0x1020240000108002 :=
  nodePacked 30 2 false
    [(0xefdfdbdf0d857fd4, .force 28 19 (.fork 29 17 31)),
    (0xb00a0000, .force 7 52 (.force 4 6 (.force 12 8 (.fork 38 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600032_2000400000088d : Winning 26 0x2002600032 0x2000400000088d :=
  nodePacked 15 6 false
    [(0xffddff9ffd9f5540, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600032_2000400000808d : Winning 26 0x2002600032 0x2000400000808d :=
  nodePacked 11 6 false
    [(0xffddff9ffd9f5540, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600034_2000400000088b : Winning 26 0x2002600034 0x2000400000088b :=
  nodePacked 15 6 false
    [(0xffdeff9d09907740, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48)))),
    (0x2f00f0000, .force 20 23 (.force 36 52 (.force 48 26 (.force 12 24 (.fork 13 14 49))))),
    (0x1000004000000, .force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600034_2000400000808b : Winning 26 0x2002600034 0x2000400000808b :=
  nodePacked 11 6 false
    [(0xb7dff39f65077640, .force 42 62 (.force 59 8 (.force 19 28 (.force 27 43 (.fork 23 20 31))))),
    (0x48000c0008000100, .force 29 17 (.force 28 19 (.force 31 30 (.force 16 26 (.fork 20 23 24))))),
    (0x90980000, .force 42 62 (.force 8 59 (.force 9 10 (.force 41 57 (.force 49 13 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600038_28004000021101 : Winning 26 0x2002600038 0x28004000021101 :=
  nodePacked 34 1 false
    [(0xffc7ff9bfd9dee06, .fork 7 6 52),
    (0x100000000000c0, .force 13 49 (.force 1 9 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600091_70005000108000 : Winning 26 0x2002600091 0x70005000108000 :=
  nodePacked 55 1 false
    [(0x730e7b8f7d8f6e6e, .force 42 63 (.fork 8 12 59)),
    (0x8c01840080001100, .force 5 6 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600091_b0005000108000 : Winning 26 0x2002600091 0xb0005000108000 :=
  nodePacked 54 1 false
    [(0x73067b8f7d8f6e6e, .force 42 63 (.fork 8 12 59)),
    (0x8c09840080001100, .force 5 6 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026000a8_70004020008001 : Winning 26 0x20026000a8 0x70004020008001 :=
  nodePacked 55 1 false
    [(0xff0fff1fdd0f7f56, .fork 23 20 39),
    (0x8000900000, .force 13 49 (.force 1 9 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026000a8_b0004020008001 : Winning 26 0x20026000a8 0xb0004020008001 :=
  nodePacked 54 1 false
    [(0xed07ed970d977f56, .force 19 28 (.force 51 35 (.fork 60 41 57))),
    (0x10081208d0080000, .force 13 49 (.force 9 1 (.fork 6 4 12))),
    (0x200000000000000, .force 6 4 (.force 12 9 (.force 28 19 (.fork 60 41 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20026000c1_11004000048028 : Winning 26 0x20026000c1 0x11004000048028 :=
  nodePacked 33 1 false
    [(0x2002, .force 17 29 (.force 34 51 (.force 42 63 (.fork 32 35 47)))),
    (0xeeecff9ddd995f14, .force 17 29 (.fork 49 1 13)),
    (0x2000020020000, .force 20 23 (.force 41 45 (.force 60 40 (.force 61 1 (.fork 63 42 62)))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20026c0201_8100014021048,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20026c0201_1008000014021048,
     True.intro⟩

public theorem win_20026000c1_11004200008028 : Winning 26 0x20026000c1 0x11004200008028 :=
  nodePacked 18 1 false
    [(0xeeeeff9dcd907f16, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 26 30 (.force 42 63 (.force 2 62 (.fork 10 14 58))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026400c1_111004200008028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026400c1_1011004200008028,
     True.intro⟩

end TicTacToe.Qubic
