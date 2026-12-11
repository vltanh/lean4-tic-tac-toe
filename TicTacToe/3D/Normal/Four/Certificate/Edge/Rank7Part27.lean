module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3802608000_8021124000100000 : Winning 26 0x3802608000 0x8021124000100000 :=
  nodePacked 58 0 false
    [(0x6a06ed87e9877777, .force 7 52 (.force 3 11 (.fork 19 28 51))),
    (0x11d8000000000888, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 42 47 (.force 26 10 (.force 18 30 (.fork 19 16 28)))))))),
    (0x10080000, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 7 52 (.force 11 3 (.force 42 47 (.force 10 26 (.fork 8 9 59))))))))),
    (0x4000000, .force 19 28 (.force 7 52 (.fork 3 11 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3842600000_1000324010008000 : Winning 26 0x3842600000 0x1000324010008000 :=
  nodePacked 12 0 false
    [(0xeffe0d87a09b6fff, .force 26 18 (.fork 24 27 48)),
    (0x100000d040000, .force 20 23 (.fork 52 4 7))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3842601000_1000724010008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3842601000_1000b24010008000,
     True.intro⟩

public theorem win_3842600000_1000724000008000 : Winning 26 0x3842600000 0x1000724000008000 :=
  nodePacked 47 0 false
    [(0xefff09830d957fff, .force 28 19 (.fork 29 17 31)),
    (0x4a00a0000, .force 42 32 (.force 20 23 (.fork 52 4 7)))]
    [28, 42] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a10000_80008024e0001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a10000_80000064e0001,
     True.intro⟩

public theorem win_3842600000_1000b24000008000 : Winning 26 0x3842600000 0x1000b24000008000 :=
  nodePacked 46 0 false
    [(0x6fff0d870d957fff, .force 28 19 (.fork 29 17 31)),
    (0x200a0000, .force 20 23 (.fork 52 4 7))]
    [28, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a40000_80008024b0001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a40000_80001024b0001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_26410a40000_90000024b0001,
     True.intro⟩

public theorem win_5000621400_8000400008071 : Winning 26 0x5000621400 0x8000400008071 :=
  nodePacked 7 1 false
    [(0xffe7ff0bf79d6b0e, .fork 37 39 52),
    (0x10000008000000, .force 39 37 (.fork 23 20 55)),
    (0x2000000000, .force 20 23 (.force 25 29 (.force 28 19 (.fork 24 16 48))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5000621480_8008400008071,
     True.intro⟩

public theorem win_5000621400_8008400008031 : Winning 26 0x5000621400 0x8008400008031 :=
  nodePacked 27 1 false
    [(0xfff6ff2bd09d6b0e, .force 25 29 (.fork 24 26 48)),
    (0x1000027000080, .force 6 54 (.force 2 14 (.force 3 9 (.force 23 20 (.force 42 62 (.force 43 63 (.fork 41 40 60)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5008621400_8008400008071,
     True.intro⟩

public theorem win_5000c01402_4000020404d : Winning 26 0x5000c01402 0x4000020404d :=
  nodePacked 63 4 false
    [(0x8a080a1000088b0, .force 25 51 (.force 19 28 (.force 27 31 (.fork 24 26 48)))),
    (0x77577b0efd1f2300, .force 39 37 (.force 55 7 (.fork 51 25 59))),
    (0x8000002000000, .force 37 39 (.force 29 46 (.force 52 7 (.force 4 20 (.force 48 24 (.force 60 56 (.force 28 44 (.force 30 31 (.fork 15 26 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5000c01402_800000000020404d : Winning 26 0x5000c01402 0x800000000020404d :=
  nodePacked 42 4 false
    [(0x7bfefb0ffa1f2bb0, .force 37 39 (.force 26 58 (.fork 48 15 24))),
    (0xa000008000, .force 25 51 (.force 26 58 (.fork 24 27 48))),
    (0x401000005000000, .force 37 39 (.force 34 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5002604001_200200400b010 : Winning 26 0x5002604001 0x200200400b010 :=
  nodePacked 48 1 false
    [(0xeffcee8ef90e0fee, .force 20 23 (.force 32 16 (.fork 40 44 60))),
    (0x1000110100910000, .force 6 54 (.force 2 10 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5002604001_200200480b000 : Winning 26 0x5002604001 0x200200480b000 :=
  nodePacked 48 1 false
    [(0x3fbcfb8ff91f0bba, .force 6 54 (.force 2 10 (.fork 42 62 63))),
    (0xc040040000000444, .force 32 16 (.force 40 44 (.force 4 55 (.fork 20 52 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5002604008_200200400b080 : Winning 26 0x5002604008 0x200200400b080 :=
  nodePacked 48 0 false
    [(0xff6cff0ff90f0f67, .force 4 55 (.fork 20 23 52)),
    (0x90008000900010, .force 19 28 (.force 18 33 (.fork 17 16 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5002608001_b002005000010 : Winning 26 0x5002608001 0xb002005000010 :=
  nodePacked 50 1 false
    [(0x3b90fb8ff89f7f0a, .force 54 6 (.force 62 58 (.fork 42 2 63))),
    (0xc4600400000000e4, .force 20 23 (.force 29 17 (.force 28 19 (.force 60 40 (.fork 30 31 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5002608001_d002005000010 : Winning 26 0x5002608001 0xd002005000010 :=
  nodePacked 49 1 false
    [(0x29b0fb8ff89f3b8a, .force 6 54 (.force 10 5 (.force 2 14 (.fork 42 62 63)))),
    (0x1000000000000004, .force 29 17 (.force 28 19 (.force 31 30 (.fork 63 42 47)))),
    (0xc640040000004460, .force 17 29 (.force 1 33 (.force 3 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004208041_1001000011005020 : Winning 26 0x5004208041 0x1001000011005020 :=
  nodePacked 44 1 false
    [(0xec26efafea0e2f8e, .force 22 54 (.force 20 23 (.fork 4 52 55))),
    (0x2c8000000d00010, .force 16 31 (.force 32 40 (.force 37 39 (.fork 42 47 63))))]
    [16, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a04208201_90000000d0828,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a04208201_b0000000c0828,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a04208201_d0000000c0828,
     True.intro⟩

public theorem win_5004208041_1001000011005400 : Winning 26 0x5004208041 0x1001000011005400 :=
  nodePacked 44 1 false
    [(0xec26efafea0e2bae, .force 22 54 (.force 20 23 (.fork 4 52 55))),
    (0x2c8000000d00010, .force 16 31 (.force 32 40 (.force 37 39 (.fork 42 47 63))))]
    [16, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a04208201_90000000d0c08,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a04208201_b0000000c0c08,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a04208201_d0000000c0c08,
     True.intro⟩

public theorem win_5004208041_1001100001005020 : Winning 26 0x5004208041 0x1001100001005020 :=
  nodePacked 28 1 false
    [(0x6eee6baf6ade2f9e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 22 54 (.force 20 23 (.fork 4 52 55)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5014208041_1011100001005020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5014208041_1101100001005020,
     True.intro⟩

public theorem win_5004208041_1001100001005400 : Winning 26 0x5004208041 0x1001100001005400 :=
  nodePacked 28 1 false
    [(0x6eee6baf6ade2bbe, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 4 55 (.force 5 7 (.fork 37 39 53)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5014208041_1011100001005400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5014208041_1101100001005400,
     True.intro⟩

public theorem win_5004208041_1011000001005020 : Winning 26 0x5004208041 0x1011000001005020 :=
  nodePacked 56 1 false
    [(0x6eee6baf6ade2f9e, .force 63 42 (.fork 31 16 47)),
    (0x8000840080010000, .force 39 37 (.force 55 4 (.force 23 7 (.fork 22 20 54))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1004004301820_100001848d,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1004004301820_100001848b,
     True.intro⟩

public theorem win_5004208041_1011000001005400 : Winning 26 0x5004208041 0x1011000001005400 :=
  nodePacked 56 1 false
    [(0x6eee6baf6ade2bbe, .force 63 42 (.fork 31 16 47)),
    (0x8000840080010000, .force 4 55 (.force 5 7 (.fork 37 39 53)))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1004004301820_101848d,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1004004301820_101848b,
     True.intro⟩

public theorem win_5004208041_1101000001005020 : Winning 26 0x5004208041 0x1101000001005020 :=
  nodePacked 52 1 false
    [(0xee6eeeafeacf2e8e, .fork 4 20 55),
    (0x80000000100010, .force 63 42 (.fork 31 16 47))]
    [8, 28, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_444045004000080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_404045404000080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_4404045004000080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_404445004000080,
     True.intro⟩

public theorem win_5004208041_1101000001005400 : Winning 26 0x5004208041 0x1101000001005400 :=
  nodePacked 52 1 false
    [(0xee6eeeafeacf2aae, .fork 4 20 55),
    (0x80000000100010, .force 37 39 (.fork 22 7 54))]
    [8, 28, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_454045004000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_414045404000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_4414045004000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002000405418_414445004000000,
     True.intro⟩

public theorem win_500420a004_800000122b : Winning 26 0x500420a004 0x800000122b :=
  nodePacked 6 4 false
    [(0xfffbff2ffbdf0880, .fork 14 10 50),
    (0x4000000004500, .force 4 55 (.force 20 52 (.fork 22 23 54)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500420a044_800000123b,
     True.intro⟩

public theorem win_5004281004_4000040012500100 : Winning 26 0x5004281004 0x4000040012500100 :=
  nodePacked 59 0 false
    [(0xb7fbfbab0980aefb, .force 16 31 (.force 18 17 (.fork 50 14 34))),
    (0x40004e0074000, .force 24 48 (.force 55 4 (.force 51 63 (.force 3 35 (.force 39 37 (.force 7 23 (.fork 15 11 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004281004_4800040012500000 : Winning 26 0x5004281004 0x4800040012500000 :=
  nodePacked 8 0 false
    [(0x81000001000011, .force 16 31 (.force 18 17 (.fork 50 14 34))),
    (0xb77efbafe887eeea, .force 24 48 (.fork 4 0 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004281100_800040012500004 : Winning 26 0x5004281100 0x800040012500004 :=
  nodePacked 62 0 false
    [(0x80000000000011, .force 37 39 (.fork 48 15 24)),
    (0xb77efbafe887eeea, .force 24 48 (.fork 4 0 55)),
    (0x1000001000000, .force 16 31 (.fork 4 0 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004281100_4800040012500000 : Winning 26 0x5004281100 0x4800040012500000 :=
  nodePacked 2 0 false
    [(0x81000001000011, .force 16 31 (.force 18 17 (.fork 50 14 34))),
    (0xb77efbafe887eeea, .force 24 48 (.fork 4 0 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004408108_2000005055 : Winning 26 0x5004408108 0x2000005055 :=
  nodePacked 10 1 false
    [(0xffffff8ffbbf2002, .fork 11 7 9),
    (0x20, .force 7 11 (.force 60 41 (.fork 30 18 45))),
    (0xa00, .force 60 41 (.fork 30 18 45))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004408508_20000050d5,
     True.intro⟩

public theorem win_5004408108_20000050d1 : Winning 26 0x5004408108 0x20000050d1 :=
  nodePacked 5 1 false
    [(0xefffdd8fbbbb2a02, .force 30 18 (.fork 60 41 45)),
    (0x200040040000, .force 41 60 (.force 44 35 (.force 56 11 (.fork 40 24 32))))]
    [2, 10, 41, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004408128_20000050d5,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004408128_20000054d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004408128_220000050d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004408128_10000020000050d1,
     True.intro⟩

public theorem win_5004408108_2000005451 : Winning 26 0x5004408108 0x2000005451 :=
  nodePacked 2 1 false
    [(0xefffdd8fbbbb2a02, .force 30 18 (.fork 60 41 45)),
    (0x1000020000000020, .force 7 11 (.force 18 30 (.force 34 50 (.fork 42 46 62)))),
    (0x200040040000, .force 41 60 (.fork 11 7 56))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500440810c_20000054d1,
     True.intro⟩

public theorem win_5004408108_22000005051 : Winning 26 0x5004408108 0x22000005051 :=
  nodePacked 21 1 false
    [(0x7ffe518c7b0e2a02, .force 31 16 (.force 63 47 (.fork 23 20 43))),
    (0x18c0100000020, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 31 16 19))))),
    (0x80010000, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63)))))),
    (0x8000000000900000, .force 7 11 (.force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.force 27 39 (.fork 25 24 28)))))))]
    [2, 7, 10, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_22000005055,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_220000050d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_22000005451,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_22200005051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_222000005051,
     True.intro⟩

public theorem win_5004409008_800800b880000 : Winning 26 0x5004409008 0x800800b880000 :=
  nodePacked 31 0 false
    [(0xff73ff2f70370f77, .fork 14 13 50),
    (0x84000000006000, .force 7 11 (.fork 6 9 54))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5084409008_800800b880080,
     True.intro⟩

public theorem win_5004409008_800808b080000 : Winning 26 0x5004409008 0x800808b080000 :=
  nodePacked 23 0 false
    [(0xfff3ff2f70370ff7, .fork 14 13 50),
    (0x4000000006000, .fork 6 9 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_5004412008_7002002000005 : Winning 26 0x5004412008 0x7002002000005 :=
  nodePacked 51 1 false
    [(0xfff0ff87b9b0dff2, .force 18 30 (.fork 19 17 35)),
    (0x8400a0000, .force 54 6 (.fork 60 41 57))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1008002245001_800000d518000,
     True.intro⟩

public theorem win_5004428008_9008440010001 : Winning 26 0x5004428008 0x9008440010001 :=
  nodePacked 32 1 false
    [(0xee70fd2abb3c7776, .force 11 7 (.fork 41 56 60)),
    (0x182000000800880, .force 50 14 (.force 44 40 (.fork 41 35 60))),
    (0x1000020000000000, .force 7 11 (.force 40 44 (.force 52 37 (.force 4 20 (.fork 6 5 54)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5104428008_d008440010001,
     True.intro⟩

public theorem win_5004428008_9008540000001 : Winning 26 0x5004428008 0x9008540000001 :=
  nodePacked 16 1 false
    [(0xfff0ff2009907ff2, .force 19 18 (.force 21 31 (.fork 25 28 29))),
    (0x20000b22c0004, .force 50 14 (.force 11 7 (.fork 41 56 60)))]
    [33, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004438008_9008740000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004438008_9008d40000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004438008_d008540000001,
     True.intro⟩

public theorem win_5004428008_d008440000001 : Winning 26 0x5004428008 0xd008440000001 :=
  nodePacked 49 1 false
    [(0xee70fd2abb387772, .force 11 7 (.fork 41 56 60)),
    (0x80000000000880, .force 6 54 (.force 1 33 (.force 9 12 (.force 13 5 (.force 25 37 (.fork 41 57 60)))))),
    (0x1100020000800000, .force 7 11 (.force 54 6 (.force 52 37 (.force 55 53 (.fork 4 20 21)))))]
    [2, 16, 18, 32] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002008285001_117502000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002008285001_117442000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002008285001_117412000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002008285001_157402000,
     True.intro⟩

public theorem win_5004601200_22012006008 : Winning 26 0x5004601200 0x22012006008 :=
  nodePacked 49 0 false
    [(0xff6ddd8de90f8de7, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 16 31 (.force 48 24 (.force 0 32 (.force 6 54 (.force 51 50 (.force 17 34 (.fork 18 19 30)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26001281040_1100016442000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26001281040_1100056402000,
     True.intro⟩

public theorem win_5004601200_22212004008 : Winning 26 0x5004601200 0x22212004008 :=
  nodePacked 45 0 false
    [(0xff6cdd8de80e8de7, .force 48 24 (.force 4 55 (.fork 20 23 52))),
    (0x90000000900010, .force 30 18 (.force 48 24 (.force 16 31 (.force 15 60 (.force 0 32 (.force 10 5 (.fork 42 58 63))))))),
    (0x1000001010000, .force 18 30 (.force 4 55 (.fork 20 23 52)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14004620201_1200060002000114,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_14004620201_1a00060002000014,
     True.intro⟩

public theorem win_5004601200_222012004008 : Winning 26 0x5004601200 0x222012004008 :=
  nodePacked 33 0 false
    [(0xff6ddd8de90f8de7, .force 4 55 (.fork 20 23 52)),
    (0x10, .force 16 31 (.force 48 24 (.force 0 32 (.force 42 63 (.force 34 46 (.force 17 51 (.fork 18 19 30))))))),
    (0x10000000900000, .force 16 31 (.force 48 24 (.force 0 32 (.fork 4 8 55)))),
    (0x80000000000000, .force 16 31 (.force 20 23 (.force 48 24 (.force 0 32 (.fork 4 8 52)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204601200_222012006008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204601200_2222012004008,
     True.intro⟩

public theorem win_5004601200_2022012004008 : Winning 26 0x5004601200 0x2022012004008 :=
  nodePacked 13 0 false
    [(0xff6ddd8de90f8de7, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 5 1 (.force 16 31 (.force 30 18 (.force 48 24 (.force 0 32 (.force 10 15 (.fork 42 58 63)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004603200_2022212004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004603200_2222012004008,
     True.intro⟩

public theorem win_5004604008_4022000001051 : Winning 26 0x5004604008 0x4022000001051 :=
  nodePacked 8 1 false
    [(0xfffbdd8d2000ae06, .force 20 23 (.force 16 31 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x42060000, .force 31 16 (.force 23 20 (.force 63 43 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51))))))),
    (0x100000, .force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.force 23 27 (.force 62 46 (.force 63 43 (.force 15 47 (.fork 60 45 61))))))))),
    (0x8800000, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.force 24 20 (.force 33 48 (.force 40 56 (.force 32 44 (.fork 35 34 51))))))))),
    (0x1000000, .force 23 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))]
    [5, 7, 16, 19, 28, 31, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4022000001071,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_40220000010d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4022000011051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4022000081051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4022010001051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4022080001051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4022200001051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004604108_4222000001051,
     True.intro⟩

public theorem win_5004604008_4022200001041 : Winning 26 0x5004604008 0x4022200001041 :=
  nodePacked 45 1 false
    [(0xff6bdd8dfb0fafa6, .force 4 55 (.fork 20 23 52)),
    (0x90000000900000, .force 30 18 (.force 46 62 (.force 47 44 (.force 31 16 (.fork 15 60 63)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348002_2000000044401031,
     True.intro⟩

public theorem win_5004604008_4222000001041 : Winning 26 0x5004604008 0x4222000001041 :=
  nodePacked 33 1 false
    [(0xfffadd8dbb9baea6, .fork 18 30 48),
    (0x1000040040100, .force 4 55 (.fork 20 23 52))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204604008_4222000001051,
     True.intro⟩

public theorem win_5004608002_100000800010008d : Winning 26 0x5004608002 0x100000800010008d :=
  nodePacked 40 4 false
    [(0xf7fec26fb0f7f70, .force 41 61 (.fork 44 32 35)),
    (0xe000120900800000, .force 55 4 (.force 14 50 (.force 12 13 (.fork 48 24 37))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15004608002_108000800010008d,
     True.intro⟩

public theorem win_5004608008_22000005045 : Winning 26 0x5004608008 0x22000005045 :=
  nodePacked 10 1 false
    [(0xff6fdd8dfb0f2ba2, .force 4 55 (.fork 20 23 52)),
    (0x90000000900000, .force 16 31 (.force 18 30 (.force 19 17 (.force 33 48 (.force 35 51 (.force 34 32 (.fork 42 46 58)))))))]
    [4, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608408_22000005055,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608408_22200005045,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608408_222000005045,
     True.intro⟩

public theorem win_5004608008_22000005051 : Winning 26 0x5004608008 0x22000005051 :=
  nodePacked 8 1 false
    [(0x7ffe518c7b0e2a02, .force 31 16 (.force 63 47 (.fork 23 20 43))),
    (0x18c0100000020, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 31 16 19))))),
    (0x80010000, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63)))))),
    (0x8000000000900000, .force 7 11 (.force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.force 27 39 (.fork 25 24 28)))))))]
    [2, 7, 10, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_22000005055,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_220000050d1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_22000005451,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_22200005051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004608108_222000005051,
     True.intro⟩

public theorem win_5004608008_22000005441 : Winning 26 0x5004608008 0x22000005441 :=
  nodePacked 2 1 false
    [(0xff6fdd8dfb0f2ba2, .force 4 55 (.fork 20 23 52)),
    (0x90000000900000, .force 18 30 (.force 34 50 (.fork 42 46 62)))]
    [4, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460800c_22000005451,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460800c_22200005441,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500460800c_222000005441,
     True.intro⟩

public theorem win_5004608008_22200005041 : Winning 26 0x5004608008 0x22200005041 :=
  nodePacked 45 1 false
    [(0xefffdd8dbb9b2aa2, .fork 30 18 60),
    (0x1000000040040100, .force 4 55 (.fork 20 23 52))]
    [2, 4, 10] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348008_44403023,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348008_44401033,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26000348008_44401223,
     True.intro⟩

public theorem win_5004608008_222000005041 : Winning 26 0x5004608008 0x222000005041 :=
  nodePacked 33 1 false
    [(0xfffedd8dbb9b2aa2, .fork 18 30 48),
    (0x1000040040100, .force 4 55 (.fork 20 23 52))]
    [2, 4, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608008_222000005045,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608008_222000005051,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5204608008_222000005441,
     True.intro⟩

public theorem win_5004c01008_800808b080000 : Winning 26 0x5004c01008 0x800808b080000 :=
  nodePacked 15 0 false
    [(0xfff3ff2f70370ff7, .fork 14 13 50),
    (0x4000000006000, .fork 6 9 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_5006408010_22200005101 : Winning 26 0x5006408010 0x22200005101 :=
  nodePacked 45 1 false
    [(0xefffdd8db9bb2eee, .fork 30 18 60),
    (0x1000000040040000, .force 20 52 (.fork 21 23 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006408010_222000005101 : Winning 26 0x5006408010 0x222000005101 :=
  nodePacked 33 1 false
    [(0xff6fdd8df90f2eee, .force 20 52 (.fork 21 23 55)),
    (0x90000000b00000, .force 6 54 (.force 18 30 (.force 3 48 (.fork 7 5 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006408100_22200005011 : Winning 26 0x5006408100 0x22200005011 :=
  nodePacked 45 1 false
    [(0xefffdd8db9bb2eee, .fork 30 18 60),
    (0x1000000040040000, .force 24 27 (.force 40 56 (.force 44 32 (.force 46 47 (.fork 42 34 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006408100_222000005011 : Winning 26 0x5006408100 0x222000005011 :=
  nodePacked 33 1 false
    [(0xe6ff0880e0bf2eee, .force 24 27 (.force 40 56 (.force 32 44 (.force 34 35 (.fork 42 46 59))))),
    (0x1000d10d19000000, .force 42 59 (.force 10 58 (.force 11 9 (.force 3 7 (.fork 18 30 48))))),
    (0x900040000000000, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006420008_8001000221041000 : Winning 26 0x5006420008 0x8001000221041000 :=
  nodePacked 46 0 false
    [(0x6350ada508a0eff7, .force 19 28 (.force 35 51 (.fork 41 44 60))),
    (0x188a1200d0190000, .force 54 6 (.force 42 34 (.force 58 10 (.fork 62 2 50)))),
    (0x4000800000000, .force 34 42 (.force 54 6 (.force 60 41 (.fork 51 0 57))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_26423000008_8401401200041000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_26423000008_8021401200041000,
     True.intro⟩

public theorem win_5006420008_8021000201041000 : Winning 26 0x5006420008 0x8021000201041000 :=
  nodePacked 58 0 false
    [(0xdeadadc8b9e5f7, .force 41 60 (.force 56 11 (.fork 57 9 59))),
    (0x7b00520010000a00, .force 29 21 (.force 6 54 (.force 14 50 (.fork 10 2 42))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_6204c01400_8401080000040248,
     True.intro⟩

public theorem win_5006420008_8401000201041000 : Winning 26 0x5006420008 0x8401000201041000 :=
  nodePacked 53 0 false
    [(0x7bdebf0dd899efd7, .force 37 39 (.fork 21 5 29)),
    (0xa000200020, .force 19 28 (.force 35 51 (.fork 41 44 60))),
    (0x400000000000, .force 29 21 (.force 37 39 (.force 54 6 (.fork 52 7 55))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6025400028_8021401000001240,
     True.intro⟩

public theorem win_5006508000_1002001205020 : Winning 26 0x5006508000 0x1002001205020 :=
  nodePacked 53 0 false
    [(0xd00000000001d1, .force 28 19 (.force 30 18 (.force 60 45 (.force 31 29 (.force 63 47 (.force 61 62 (.force 57 49 (.fork 41 3 9)))))))),
    (0xff0eff8ff88f2e0e, .force 52 4 (.fork 54 6 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006508000_1002001205040 : Winning 26 0x5006508000 0x1002001205040 :=
  nodePacked 3 0 false
    [(0xefdedd8fb88b2b93, .force 30 18 (.fork 60 41 45)),
    (0x220040040000, .force 4 52 (.force 11 7 (.force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))),
    (0x1000000000000000, .force 11 7 (.force 28 19 (.force 30 18 (.force 31 29 (.force 63 47 (.force 43 23 (.force 59 27 (.force 42 8 (.fork 41 40 56)))))))))]
    [2, 5, 10, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508008_1002001205044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508008_1002001205060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508008_1002001205440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508008_21002001205040,
     True.intro⟩

public theorem win_5006508000_1002041205000 : Winning 26 0x5006508000 0x1002041205000 :=
  nodePacked 5 0 false
    [(0xbfaebf8fb88f2f0f, .force 6 54 (.fork 4 7 52)),
    (0x90, .force 0 10 (.force 19 28 (.force 60 40 (.force 3 41 (.force 51 35 (.fork 54 6 57)))))),
    (0x50000000000040, .force 10 0 (.force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.fork 41 56 60))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_1402041205000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_4001002041205000,
     True.intro⟩

public theorem win_5006508000_21002001205000 : Winning 26 0x5006508000 0x21002001205000 :=
  nodePacked 5 0 false
    [(0x7b0eff8ff88f2f0f, .force 6 54 (.fork 4 7 52)),
    (0xd00000000000d0, .force 30 18 (.force 60 45 (.fork 0 10 40)))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_421002001205000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_8021002001205000,
     True.intro⟩

public theorem win_5006508000_41002001205000 : Winning 26 0x5006508000 0x41002001205000 :=
  nodePacked 5 0 false
    [(0x210040040001, .force 4 52 (.force 7 6 (.force 19 28 (.force 3 11 (.force 35 51 (.fork 41 44 60)))))),
    (0xefbedc8db88b2bd6, .force 30 18 (.force 60 45 (.fork 0 10 40))),
    (0x20200000008, .force 0 10 (.force 60 40 (.fork 30 18 45))),
    (0x1000000000000000, .force 10 0 (.force 42 58 (.force 8 59 (.force 11 9 (.force 4 52 (.force 56 41 (.fork 7 3 6)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_41002001205400,
     True.intro⟩

public theorem win_5006508000_1001002001205000 : Winning 26 0x5006508000 0x1001002001205000 :=
  nodePacked 5 0 false
    [(0xeca6ef8fe88f2f0f, .force 6 54 (.fork 4 7 52)),
    (0x48000000000040, .force 10 0 (.force 28 19 (.force 30 18 (.force 31 29 (.force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.force 63 47 (.force 43 23 (.fork 41 40 56))))))))))),
    (0x80, .force 10 0 (.force 54 6 (.force 28 19 (.force 30 18 (.force 29 31 (.force 42 58 (.force 52 4 (.force 8 59 (.force 53 55 (.force 9 11 (.force 13 1 (.force 61 45 (.fork 57 41 49))))))))))))),
    (0x200100000000000, .force 28 19 (.force 30 18 (.force 31 29 (.force 52 4 (.force 54 6 (.force 55 53 (.force 63 47 (.force 59 51 (.force 42 8 (.force 0 10 (.force 2 62 (.force 3 1 (.force 11 7 (.fork 43 23 27))))))))))))))]
    [4, 28, 52, 56] (by decide +kernel)
    ⟨moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508021_1001002001205410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_1001002011205000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006508020_1011002001205000,
     moveForcesPacked 52 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100608aa40008_800a808204488000)),
     True.intro⟩

public theorem win_5006600001_800042100001110 : Winning 26 0x5006600001 0x800042100001110 :=
  nodePacked 47 1 false
    [(0xf7ff7b8e6006eeee, .force 20 23 (.force 28 19 (.fork 24 16 27))),
    (0x99990000, .force 17 29 (.force 34 51 (.force 50 14 (.fork 18 2 30))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
