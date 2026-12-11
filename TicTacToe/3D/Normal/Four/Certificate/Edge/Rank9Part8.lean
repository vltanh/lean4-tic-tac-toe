module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5020899001_1b720010 : Winning 24 0x5020899001 0x1b720010 :=
  nodePacked 26 1 false
    [(0xfffbffafc0040fee, .fork 14 13 50),
    (0x4000000006000, .fork 37 39 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_5020899001_1b720040 : Winning 24 0x5020899001 0x1b720040 :=
  nodePacked 26 1 false
    [(0xfffbffafc0040fbe, .fork 14 13 50),
    (0x4000000006000, .fork 48 32 37)]
    [] (by decide +kernel)
    True.intro

public theorem win_502c602001_801000008210d010 : Winning 24 0x502c602001 0x801000008210d010 :=
  nodePacked 47 1 false
    [(0x2a000000002, .force 18 30 (.force 45 61 (.force 46 44 (.force 34 42 (.force 50 2 (.force 51 17 (.force 48 49 (.force 33 3 (.fork 32 16 35))))))))),
    (0x4fef4507118f0fec, .force 61 45 (.force 41 1 (.force 39 37 (.fork 35 43 44)))),
    (0x3000380840000000, .force 37 39 (.force 5 53 (.force 1 9 (.force 42 32 (.fork 2 3 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5034620001_8021400003111000 : Winning 24 0x5034620001 0x8021400003111000 :=
  nodePacked 58 1 false
    [(0x7bdebfaf0888effe, .fork 30 18 31),
    (0xc0040000, .force 54 6 (.fork 50 14 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_5034620001_8401400003111000 : Winning 24 0x5034620001 0x8401400003111000 :=
  nodePacked 53 1 false
    [(0x7bdebf0fc88cefde, .fork 37 5 39),
    (0xa000000020, .fork 30 18 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_5046202204_1000081045448 : Winning 24 0x5046202204 0x1000081045448 :=
  nodePacked 33 0 false
    [(0xfffcff0d38db89b3, .fork 37 39 49),
    (0x200a000000000, .force 41 57 (.fork 1 5 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_5046202600_100008100504e : Winning 24 0x5046202600 0x100008100504e :=
  nodePacked 0 4 false
    [(0xfffcff0d38db89b0, .fork 37 39 49),
    (0x200a200000000, .force 18 22 (.fork 42 58 63))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5046202601_100008104504e,
     True.intro⟩

public theorem win_5046202600_100008104504c : Winning 24 0x5046202600 0x100008104504c :=
  nodePacked 33 0 false
    [(0x200a000000001, .force 1 5 (.fork 41 57 61)),
    (0xfff8ff0938db89b0, .fork 37 39 49)]
    [1, 34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202600_100008104504e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202600_100048104504c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202600_500008104504c,
     True.intro⟩

public theorem win_504860a001_b002007001010 : Winning 24 0x504860a001 0xb002007001010 :=
  nodePacked 50 1 false
    [(0xeff0de8fb00f4fee, .force 20 23 (.fork 60 40 45)),
    (0x1000210000900000, .force 42 63 (.force 46 34 (.fork 62 2 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504860a008_b002007001040 : Winning 24 0x504860a008 0xb002007001040 :=
  nodePacked 50 0 false
    [(0xeff0dd8fb09f4fb7, .fork 60 41 45),
    (0x1000220000000000, .force 20 23 (.fork 4 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204438008_9088d40000001 : Winning 24 0x5204438008 0x9088d40000001 :=
  nodePacked 47 1 false
    [(0x3ff237203b9c3ff6, .force 50 14 (.fork 31 21 63)),
    (0xc004400080204000, .force 49 1 (.force 11 7 (.fork 41 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204438008_9808d40000001 : Winning 24 0x5204438008 0x9808d40000001 :=
  nodePacked 43 1 false
    [(0x1182020000800882, .force 50 14 (.force 21 31 (.force 19 18 (.fork 25 28 29)))),
    (0xee747100bb3c7774, .force 49 1 (.force 11 7 (.fork 41 56 60)))]
    [37, 42] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_16121449000_10010080d4110001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_16121449000_10010080d0310001,
     True.intro⟩

public theorem win_5204603200_7222012000008 : Winning 24 0x5204603200 0x7222012000008 :=
  nodePacked 51 0 false
    [(0xff60dd8de90fcde7, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 6 54 (.force 14 15 (.force 30 18 (.force 62 46 (.fork 2 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204604088_84022000849040 : Winning 24 0x5204604088 0x84022000849040 :=
  nodePacked 34 0 false
    [(0x8000000000000007, .force 31 16 (.force 46 42 (.force 30 62 (.force 28 29 (.force 19 25 (.fork 35 32 51)))))),
    (0x3b3bb989db1b2f30, .force 42 46 (.force 2 62 (.fork 0 1 63))),
    (0x4440440020000000, .force 16 31 (.force 32 35 (.force 0 48 (.force 1 2 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5204604108_4222000001071 : Winning 24 0x5204604108 0x4222000001071 :=
  nodePacked 7 1 false
    [(0xfffadd8dbb9b2a06, .fork 18 30 48),
    (0x1000040040400, .force 15 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604188_4222000009071,
     True.intro⟩

public theorem win_5204604108_42220000010d1 : Winning 24 0x5204604108 0x42220000010d1 :=
  nodePacked 5 1 false
    [(0xfffadd8dbb9bae06, .fork 18 30 48),
    (0x40000, .force 23 20 (.force 31 16 (.force 19 27 (.force 51 35 (.force 63 43 (.force 59 55 (.fork 25 28 42))))))),
    (0x40000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 48))))),
    (0x1000000000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_520460800c_222000005451 : Winning 24 0x520460800c 0x222000005451 :=
  nodePacked 8 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040020, .force 7 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_520460810c_2220000054d1,
     True.intro⟩

public theorem win_5204608108_222000005055 : Winning 24 0x5204608108 0x222000005055 :=
  nodePacked 10 1 false
    [(0xffffdd8dfb9f2002, .fork 11 7 9),
    (0x20, .force 7 11 (.fork 18 30 48)),
    (0xa00, .fork 18 30 48)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608508_2220000050d5,
     True.intro⟩

public theorem win_5204608108_2220000050d1 : Winning 24 0x5204608108 0x2220000050d1 :=
  nodePacked 5 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040000, .force 23 20 (.force 63 43 (.fork 31 16 47)))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608128_2220000050d5,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608128_2220000054d1,
     True.intro⟩

public theorem win_5204608108_222000005451 : Winning 24 0x5204608108 0x222000005451 :=
  nodePacked 2 1 false
    [(0xfffedd8dbb9b2a02, .fork 18 30 48),
    (0x1000040040020, .force 7 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_520460810c_2220000054d1,
     True.intro⟩

public theorem win_5204608408_222000005055 : Winning 24 0x5204608408 0x222000005055 :=
  nodePacked 8 1 false
    [(0xffffdd8dfb9f2002, .fork 11 7 9),
    (0x20, .force 7 11 (.fork 18 30 48)),
    (0xa00, .fork 18 30 48)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608508_2220000050d5,
     True.intro⟩

public theorem win_5206c20200_8001080021041048 : Winning 24 0x5206c20200 0x8001080021041048 :=
  nodePacked 46 0 false
    [(0x79de950dd839edb7, .force 41 57 (.fork 37 39 45)),
    (0x20022a000000000, .force 14 50 (.force 62 30 (.fork 42 2 34)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_5624c020020_1208208400108401,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_5624c020020_1048208400108401,
     True.intro⟩

public theorem win_5206c20200_8021080001041048 : Winning 24 0x5206c20200 0x8021080001041048 :=
  nodePacked 58 0 false
    [(0x7bdeb7add809edb7, .fork 21 20 29),
    (0x300000, .force 37 39 (.fork 49 1 13)),
    (0x400000000000, .force 29 21 (.force 37 39 (.fork 49 1 13)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_3a040620440_1048200408108021,
     True.intro⟩

public theorem win_5206c20200_8401080001041048 : Winning 24 0x5206c20200 0x8401080001041048 :=
  nodePacked 53 0 false
    [(0x7bdeb7add809edb7, .fork 21 20 29),
    (0x300000, .force 37 39 (.fork 49 1 13)),
    (0x400000000000, .force 29 21 (.force 49 1 (.fork 57 41 61)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6225c00220_8021481000041048,
     True.intro⟩

public theorem win_521c600200_1002003141048 : Winning 24 0x521c600200 0x1002003141048 :=
  nodePacked 1 0 false
    [(0xdffedd8d008acd05, .force 13 5 (.force 61 41 (.force 29 45 (.fork 31 16 30)))),
    (0x2000e00100b0, .force 41 61 (.force 11 56 (.force 43 59 (.force 44 35 (.fork 40 32 42))))),
    (0x2000, .force 49 17 (.force 41 61 (.force 44 35 (.force 11 56 (.force 40 32 (.fork 43 42 59)))))),
    (0x20000000000, .force 4 55 (.force 13 5 (.force 14 50 (.force 31 16 (.force 30 29 (.force 46 62 (.force 34 42 (.force 17 49 (.force 51 0 (.force 32 35 (.force 15 39 (.force 47 63 (.fork 44 40 45)))))))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_521c600202_2001002003141048,
     True.intro⟩

public theorem win_521c600200_1008003141048 : Winning 24 0x521c600200 0x1008003141048 :=
  nodePacked 41 0 false
    [(0xdfdedd0dc08bcd95, .force 1 61 (.force 37 45 (.fork 5 13 53))),
    (0x2020202020002022, .force 11 56 (.force 43 59 (.force 44 35 (.fork 40 32 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5246202200_100008104504c : Winning 24 0x5246202200 0x100008104504c :=
  nodePacked 10 0 false
    [(0x200a000000001, .force 1 5 (.fork 41 57 61)),
    (0xfff8ff0938db89b0, .fork 37 39 49)]
    [1, 34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202600_100008104504e,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202600_100048104504c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5246202600_500008104504c,
     True.intro⟩

public theorem win_5246202200_1000081045448 : Winning 24 0x5246202200 0x1000081045448 :=
  nodePacked 2 0 false
    [(0xfffcff0d38db89b3, .fork 37 39 49),
    (0x200a000000000, .force 41 57 (.fork 1 5 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_5400689004_800820402008b : Winning 24 0x5400689004 0x800820402008b :=
  nodePacked 49 4 false
    [(0xbf71bb29fb116f70, .force 18 50 (.fork 42 46 62)),
    (0x40000, .force 48 24 (.fork 42 46 62)),
    (0x4000440000800000, .force 55 4 (.force 6 54 (.fork 14 10 13))),
    (0x84000000000000, .force 23 20 (.fork 42 46 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_5400689004_a00800402008b : Winning 24 0x5400689004 0xa00800402008b :=
  nodePacked 33 4 false
    [(0xaff0ba29fb056f70, .force 23 20 (.fork 42 46 62)),
    (0x1000010000900000, .force 55 4 (.fork 42 46 62)),
    (0x4001440000000000, .force 50 18 (.force 6 54 (.fork 14 10 13))),
    (0x4000000000000, .force 48 24 (.fork 42 46 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_5401e88000_800801012008b : Winning 24 0x5401e88000 0x800801012008b :=
  nodePacked 2 4 false
    [(0xaff5ba29ee057f70, .fork 42 46 62),
    (0x4000440000000000, .force 18 50 (.force 26 30 (.fork 31 16 27)))]
    [33, 40, 49, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_800821012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_801801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_a00801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88004_100800801012008b,
     True.intro⟩

public theorem win_5401e88000_800801012008d : Winning 24 0x5401e88000 0x800801012008d :=
  nodePacked 1 4 false
    [(0xeff6fe0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x100208c011000, .force 41 61 (.force 42 46 (.force 40 43 (.fork 44 32 35))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88002_801801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5401e88002_100800801012008d,
     True.intro⟩

public theorem win_5401e88000_8018010120089 : Winning 24 0x5401e88000 0x8018010120089 :=
  nodePacked 60 1 false
    [(0xeff7de2b20017f70, .force 27 31 (.force 30 45 (.fork 26 18 25))),
    (0x2000ce040000, .force 6 54 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 12 13 48)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1014110280809_500060c84110000,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1014110280809_100060c84110400,
     True.intro⟩

public theorem win_5401e88000_1008008010120089 : Winning 24 0x5401e88000 0x1008008010120089 :=
  nodePacked 40 1 false
    [(0xedb6ee0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x208c001000, .force 44 32 (.force 42 46 (.fork 41 35 43))),
    (0x201000000010000, .force 54 6 (.force 42 46 (.force 41 43 (.fork 44 32 35)))),
    (0x100000000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [1, 2, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88000_100800801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88000_100800801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88000_1048008010120089,
     True.intro⟩

public theorem win_5404601480_8002008028071 : Winning 24 0x5404601480 0x8002008028071 :=
  nodePacked 39 1 false
    [(0xfbf7bb0bf39d6b0e, .fork 42 46 58),
    (0x400440000000000, .fork 23 20 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_5404601480_800a000028071 : Winning 24 0x5404601480 0x800a000028071 :=
  nodePacked 27 1 false
    [(0xfbf7bb0bf39d6b0e, .fork 42 46 58),
    (0x400440000000000, .fork 24 25 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_5504428008_d0080000d0401 : Winning 24 0x5504428008 0xd0080000d0401 :=
  nodePacked 49 1 false
    [(0xa00000002, .force 11 7 (.fork 41 56 60)),
    (0xfff0ff20fbb07bf4, .fork 33 1 35)]
    [] (by decide +kernel)
    True.intro

public theorem win_5606c00200_8001480001041048 : Winning 24 0x5606c00200 0x8001480001041048 :=
  nodePacked 29 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320000, .force 41 57 (.fork 37 39 45))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5626c00200_8021480001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5626c00200_8401480001041048,
     True.intro⟩

public theorem win_5606c00200_8021080001041048 : Winning 24 0x5606c00200 0x8021080001041048 :=
  nodePacked 58 0 false
    [(0x7bdeb3a9d83be9b7, .fork 42 10 46),
    (0x40000000400, .force 41 57 (.fork 35 32 44)),
    (0x20000000, .force 46 42 (.force 41 57 (.fork 35 32 44)))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_3a040620440_1048200408108021,
     True.intro⟩

public theorem win_5606c00200_8401080001041048 : Winning 24 0x5606c00200 0x8401080001041048 :=
  nodePacked 53 0 false
    [(0x70dea5a0d83bedb7, .force 41 57 (.fork 35 32 44)),
    (0x20000000, .force 46 42 (.force 21 20 (.fork 37 5 39))),
    (0xb00120900000000, .force 21 20 (.fork 37 5 39))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6225c00600_8401481000041048,
     True.intro⟩

public theorem win_5626400200_8001400001841048 : Winning 24 0x5626400200 0x8001400001841048 :=
  nodePacked 43 0 false
    [(0x79de9509d83bedb7, .force 41 57 (.fork 37 39 45)),
    (0x20022a000000000, .force 28 19 (.force 31 30 (.fork 21 16 17)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a646200400_1048200008128021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1a646200400_1208200008128021,
     True.intro⟩

public theorem win_5626400200_8001480001041048 : Winning 24 0x5626400200 0x8001480001041048 :=
  nodePacked 23 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320000, .force 41 57 (.fork 37 39 45))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5626c00200_8021480001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5626c00200_8401480001041048,
     True.intro⟩

public theorem win_5626400200_8021400001041048 : Winning 24 0x5626400200 0x8021400001041048 :=
  nodePacked 58 0 false
    [(0x79de9509d83bedb7, .force 37 39 (.fork 41 45 57)),
    (0x20022a000000000, .force 28 19 (.force 31 30 (.fork 21 16 17)))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_5624c020020_1048208400108401,
     transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_5624c020020_1208208400108401,
     True.intro⟩

public theorem win_5626400200_8401400001041048 : Winning 24 0x5626400200 0x8401400001041048 :=
  nodePacked 53 0 false
    [(0x7bdeb709d819ed97, .force 37 39 (.fork 21 5 17)),
    (0xa000220020, .force 35 32 (.fork 41 44 57))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26423840040_8021481200001208,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26423840040_8401481200001208,
     True.intro⟩

public theorem win_5626c00000_8001480001041048 : Winning 24 0x5626c00000 0x8001480001041048 :=
  nodePacked 9 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320000, .force 41 57 (.fork 37 39 45))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5626c00200_8021480001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5626c00200_8401480001041048,
     True.intro⟩

public theorem win_5626c00000_8021480001041008 : Winning 24 0x5626c00000 0x8021480001041008 :=
  nodePacked 58 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320200, .force 6 54 (.force 14 50 (.fork 10 2 42)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1544a600020_1048208000128401,
     True.intro⟩

public theorem win_5626c00000_8401480001041008 : Winning 24 0x5626c00000 0x8401480001041008 :=
  nodePacked 53 0 false
    [(0x7bdeb7a9d809edb7, .fork 21 17 20),
    (0x320200, .force 6 54 (.force 37 39 (.force 41 45 (.fork 35 32 44))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1544a600400_1048208000128021,
     True.intro⟩

public theorem win_5804438008_d008740000001 : Winning 24 0x5804438008 0xd008740000001 :=
  nodePacked 49 1 false
    [(0xeff0ed20bbb87ff2, .fork 41 44 60),
    (0x1000120000000004, .force 18 19 (.force 21 31 (.force 4 55 (.fork 20 23 52))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100200a2041c1_2000000100be28,
     True.intro⟩

public theorem win_5806460200_d000041081048 : Winning 24 0x5806460200 0xd000041081048 :=
  nodePacked 49 0 false
    [(0xfff0ff07b8b1cdb7, .fork 37 13 39),
    (0xa000002000, .fork 41 44 57)]
    [] (by decide +kernel)
    True.intro

public theorem win_5910620100_10002010d1011 : Winning 24 0x5910620100 0x10002010d1011 :=
  nodePacked 3 1 false
    [(0xfffeeca4ee90eee6, .fork 44 40 41),
    (0x130000000000, .force 37 39 (.force 42 47 (.fork 25 29 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5910640100_10004010b1011 : Winning 24 0x5910640100 0x10004010b1011 :=
  nodePacked 51 1 false
    [(0xfff6eca2ee90eeee, .fork 44 40 41),
    (0x130000000000, .force 39 37 (.force 15 27 (.force 47 43 (.force 31 63 (.fork 30 26 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600023d002_1000102002079 : Winning 24 0x600023d002 0x1000102002079 :=
  nodePacked 7 2 false
    [(0xfffaff9c79d80f04, .fork 26 31 50),
    (0x84040000, .force 33 49 (.fork 41 45 61)),
    (0x4000200000000, .force 18 19 (.force 22 52 (.fork 26 30 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600023d002_10001020020b9 : Winning 24 0x600023d002 0x10001020020b9 :=
  nodePacked 6 2 false
    [(0xfff0ff9c79dc0f04, .force 33 49 (.fork 26 31 50)),
    (0xc000084000000, .force 41 61 (.fork 33 45 49)),
    (0x2000200000000, .force 18 19 (.fork 26 31 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_600024810d_40044c00452 : Winning 24 0x600024810d 0x40044c00452 :=
  nodePacked 58 5 false
    [(0x8023000200000020, .force 7 11 (.force 34 50 (.force 39 36 (.fork 51 17 27)))),
    (0x20080, .force 5 53 (.force 33 48 (.force 34 50 (.force 35 32 (.fork 41 44 45))))),
    (0x7bdcfb9dbb197a00, .force 48 33 (.fork 53 5 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600024810d_400c4400452 : Winning 24 0x600024810d 0x400c4400452 :=
  nodePacked 58 5 false
    [(0x8023000200000020, .force 7 11 (.force 34 50 (.force 39 36 (.fork 51 17 27)))),
    (0x20080, .force 5 53 (.force 33 48 (.force 41 45 (.force 35 44 (.fork 34 32 50))))),
    (0x7bdcfb9d0b997a00, .force 48 33 (.fork 53 5 63))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1026018001501_4404150007000010,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1026018001501_444150007000010,
     True.intro⟩

public theorem win_600024810d_400d4400052 : Winning 24 0x600024810d 0x400d4400052 :=
  nodePacked 29 5 false
    [(0x20000000000020, .force 7 11 (.force 34 50 (.fork 17 25 51))),
    (0xfbdffb9f09937a80, .fork 5 10 53),
    (0x80000, .force 25 17 (.fork 5 10 53)),
    (0x400000000000000, .force 10 5 (.force 7 11 (.force 34 50 (.fork 17 25 51))))]
    [10, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602024810d_400d4400452,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602024810d_400d6400052,
     True.intro⟩

public theorem win_600024810d_400e4400052 : Winning 24 0x600024810d 0x400e4400052 :=
  nodePacked 28 5 false
    [(0x20000000000020, .force 7 11 (.force 34 50 (.force 51 17 (.fork 39 27 36)))),
    (0xfbdffb9f0b9b7a80, .fork 5 10 53),
    (0x400000000000000, .force 10 5 (.force 7 11 (.force 34 50 (.force 51 17 (.fork 39 27 36)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601024810d_400e4400452,
     True.intro⟩

public theorem win_600026d002_1000202002079 : Winning 24 0x600026d002 0x1000202002079 :=
  nodePacked 7 2 false
    [(0xfff0ff9c79d00f04, .force 26 50 (.fork 16 19 31)),
    (0xc000084080000, .force 39 36 (.force 23 55 (.fork 22 20 52))),
    (0x2000100000000, .force 16 19 (.fork 26 31 50))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600026d082_1000202012079,
     True.intro⟩

public theorem win_600026d002_10002020020b9 : Winning 24 0x600026d002 0x10002020020b9 :=
  nodePacked 6 2 false
    [(0x4000500000404, .force 16 19 (.force 22 54 (.fork 26 30 31))),
    (0xfffaff98f9d80b00, .force 2 10 (.fork 50 26 34)),
    (0x4000000, .force 22 54 (.force 2 10 (.force 42 62 (.fork 34 46 50))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600026d042_10002020120b9,
     True.intro⟩

public theorem win_600026d002_1000202012039 : Winning 24 0x600026d002 0x1000202012039 :=
  nodePacked 32 2 false
    [(0x4c4040d000004, .force 36 39 (.force 44 40 (.fork 41 35 61))),
    (0xfffa3b98f0d80f00, .force 42 47 (.force 50 26 (.fork 34 2 46)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_610026d002_1000202012079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_610026d002_10002020120b9,
     True.intro⟩

public theorem win_6000622824_22200002000808b : Winning 24 0x6000622824 0x22200002000808b :=
  nodePacked 61 4 false
    [(0x8d01bb9bdb991310, .force 6 54 (.force 14 10 (.force 42 62 (.force 50 26 (.fork 34 18 46))))),
    (0x10dc000004044440, .force 39 36 (.force 42 62 (.force 47 32 (.force 35 43 (.force 46 34 (.fork 44 41 45)))))),
    (0x440400000000, .force 6 54 (.force 14 10 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x4000000000000000, .force 6 54 (.force 14 10 (.force 50 26 (.force 34 18 (.force 42 46 (.force 36 39 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000622824_202200002000808b : Winning 24 0x6000622824 0x202200002000808b :=
  nodePacked 57 4 false
    [(0x1998fb9b9b990510, .force 62 42 (.force 54 6 (.force 50 58 (.force 26 14 (.fork 18 30 34))))),
    (0x444000044044040, .force 39 36 (.force 23 20 (.force 42 62 (.force 47 32 (.force 35 43 (.force 46 34 (.fork 44 41 45))))))),
    (0x8000040400001200, .force 6 54 (.force 14 10 (.force 26 50 (.force 18 30 (.fork 16 19 31))))),
    (0x4001000000000000, .force 6 54 (.force 10 14 (.force 9 8 (.force 41 25 (.force 26 56 (.force 16 31 (.fork 18 19 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6000629204_100000201203b : Winning 24 0x6000629204 0x100000201203b :=
  nodePacked 32 6 false
    [(0x40000000000040, .force 7 52 (.fork 42 47 62)),
    (0xbfbe7b9cfd984d80, .force 6 54 (.fork 42 47 62)),
    (0x4000840000000000, .force 36 39 (.force 44 40 (.force 60 28 (.force 45 30 (.fork 41 33 35)))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6100629204_100000205203b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6100629204_100020201203b,
     True.intro⟩

public theorem win_6000629204_100000204203b : Winning 24 0x6000629204 0x100000204203b :=
  nodePacked 33 6 false
    [(0x444000000000040, .force 7 52 (.force 42 62 (.force 32 47 (.fork 34 35 46)))),
    (0xbbba3b90fd984d80, .force 6 54 (.force 42 62 (.force 32 47 (.fork 34 35 46)))),
    (0x4000c40c00000000, .force 39 36 (.force 45 41 (.force 51 27 (.force 60 30 (.fork 54 6 57)))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6200629204_100000205203b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6200629204_100010204203b,
     True.intro⟩

end TicTacToe.Qubic
