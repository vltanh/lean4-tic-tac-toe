module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3_4000000002000000 : Winning 31 0x3 0x4000000002000000 :=
  nodePacked 21 2 false
    [(0xffff0ffed87fff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10010080000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000002400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000040002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_5000000002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c000000002000000,
     True.intro⟩

public theorem win_3_4000000020000000 : Winning 31 0x3 0x4000000020000000 :=
  nodePacked 21 2 false
    [(0xfffd1ffdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 13, 20, 22, 41, 42, 43, 45, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000200020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_5000000020000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_6000000020000004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c000000020000000,
     True.intro⟩

public theorem win_3_6000000000000000 : Winning 31 0x3 0x6000000000000000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 20, 22, 23, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 42, 43, 44, 56, 45, 57, 46, 58, 47, 59, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000000800,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_6000000000001004),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20000b_6000000000001004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000001000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000001000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000008000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000008000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_6000000020000004),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20000b_6000000020000004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000010000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000020000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000040000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000080000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000100000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000200000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000200000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000400000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000800000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_6000800000000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_401040000000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_e000000000000000,
     True.intro⟩

public theorem win_3_8000000000200000 : Winning 31 0x3 0x8000000000200000 :=
  nodePacked 25 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_20040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_42000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1802000000800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_10040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_41000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000800001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_80040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_48000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208088_1000000000400801),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000041,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_44000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000020001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002000000820),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_2040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40200000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1202000000800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_1040000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002200000800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000080001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002002000800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40800000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000040001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000005,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_4040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40400000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40020000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_2000040000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002000000804),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40010000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1006000000800),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1042000000800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_140000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40080000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000008001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000040000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002000040800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40040000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000004001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_401002000000800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_440000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002000001800),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000201,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_200040000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208088_1002000000801),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40001000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000101,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_100040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_50000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40008000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000801,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_800040000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_c0000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40004000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_40000000401,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_400040000000001,
     True.intro⟩

public theorem win_3_a000000000000000 : Winning 31 0x3 0xa000000000000000 :=
  nodePacked 60 2 false
    []
    [2, 3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 20, 21, 22, 23, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 42, 43, 44, 56, 45, 57, 46, 58, 47, 59, 62] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000180000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8001000080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080000002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080000002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080020000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080020000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000280000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000280000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8002000080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8002000080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080000004,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080000004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080040000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080040000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000480000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000480000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8004000080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8004000080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080000008,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080000008,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080080000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080080000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000880000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000880000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8008000080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8008000080000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200020_20040000010400),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080200000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200020_21040000000400),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8020000080000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200020_20040000080400),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200020_20040000080400),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080400000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080400000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000004080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000004080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8040000080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8040000080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080000080,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080000080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080800000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080800000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000008080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000008080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8080000080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8080000080000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200020_20040080000400),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200020_20040000008400),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200020_8020040000000400),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8400000080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000080000800,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000080000800,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000000088000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000000088000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000080080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8000080080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8800000080000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_18001_8800000080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_18001_8000800080000000,
     True.intro⟩

public theorem win_21_10004 : Winning 31 0x21 0x10004 :=
  nodePacked 21 1 false
    []
    [1, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20200000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220100000,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200421_18900),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20100000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20900000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20180000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20800000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20500000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20140000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020100000,
     True.intro⟩

public theorem win_21_10008 : Winning 31 0x21 0x10008 :=
  nodePacked 21 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_202000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_202100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2101000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010100000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_2000101004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_102000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2900000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_802000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_802100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2500000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2140000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_402000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_402100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002100000,
     True.intro⟩

public theorem win_21_10040 : Winning 31 0x21 0x10040 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_122000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2200000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_112000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_103000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2100000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_902000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_182000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2800000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_502000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_142000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_106000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000040100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2400000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000102000,
     True.intro⟩

public theorem win_21_10080 : Winning 31 0x21 0x10080 :=
  nodePacked 12 1 false
    [(0xfffffffffffe4000, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 2, 3, 4, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_13000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_16000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_12080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1a000,
     True.intro⟩

public theorem win_21_10400 : Winning 31 0x21 0x10400 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 11, 14, 15, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000001100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000101000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000500000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000004100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000104000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000100000,
     True.intro⟩

public theorem win_21_10800 : Winning 31 0x21 0x10800 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xfffffffffffe2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_15000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_16000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1c000,
     True.intro⟩

public theorem win_21_18000 : Winning 31 0x21 0x18000 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 10, 11, 14, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20001100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000101000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000500000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20004100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000104000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000100000,
     True.intro⟩

public theorem win_21_90000 : Winning 31 0x21 0x90000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffffff04100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_91000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_98000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_b0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d0000,
     True.intro⟩

public theorem win_21_410000 : Winning 31 0x21 0x410000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x10002000004080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffefffdfffbe2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2010002,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2d_2010202),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2018000,
     True.intro⟩

public theorem win_21_810000 : Winning 31 0x21 0x810000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100100,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100300,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200100100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_102100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_101100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100100100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_101100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_900100,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_180104),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100180,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100900,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800100100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_500100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100140,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100500,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400100100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_104100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000100100,
     True.intro⟩

public theorem win_21_4010000 : Winning 31 0x21 0x4010000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffff7bde0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 21, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84010000,
     True.intro⟩

public theorem win_21_8010000 : Winning 31 0x21 0x8010000 :=
  nodePacked 12 1 false
    [(0xfffffffff7fe0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40018000,
     True.intro⟩

public theorem win_21_100000004 : Winning 31 0x21 0x100000004 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bde3b9a, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [6, 10, 14, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20900000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20c00000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020800000,
     True.intro⟩

public theorem win_21_100000008 : Winning 31 0x21 0x100000008 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bde7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2900000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200008),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000002800004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2c00000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002800000,
     True.intro⟩

public theorem win_21_100000040 : Winning 31 0x21 0x100000040 :=
  nodePacked 21 1 false
    [(0x7fde7bde7bde3b9a, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [2, 10, 14, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_902000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_802008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c02000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_802004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000802000,
     True.intro⟩

public theorem win_21_100000080 : Winning 31 0x21 0x100000080 :=
  nodePacked 21 1 false
    [(0x7fde7bde7bde7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_900200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000800200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000800200,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200002),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800204),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000800200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c00200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000800200,
     True.intro⟩

public theorem win_21_100000400 : Winning 31 0x21 0x100000400 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 11, 14, 15, 16, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000002800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000802000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000001800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000801000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000801000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800100,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1040080000400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000008800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800800,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_a000000000800004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000c00000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000040800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000004800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000800000,
     True.intro⟩

public theorem win_21_100000800 : Winning 31 0x21 0x100000800 :=
  nodePacked 21 1 false
    [(0x7fde7bde7bde70de, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [8, 9, 10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200020800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000802000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000200000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_210000800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200004),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000200000800004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000c00000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000800004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_240000800000,
     True.intro⟩

public theorem win_21_100008000 : Winning 31 0x21 0x100008000 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 10, 11, 14, 16, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20020800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20002800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000802000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000802000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20001800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000801000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000801000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800100,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_1000020000800004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20008800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200001),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000808000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800800,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000020000800004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000c00000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20040800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20004800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000804000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000800000,
     True.intro⟩

public theorem win_21_100010000 : Winning 31 0x21 0x100010000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffefffe4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100018000,
     True.intro⟩

public theorem win_21_100080000 : Winning 31 0x21 0x100080000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffffffefff72800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100080002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100080004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100080010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100080040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100080200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100088000,
     True.intro⟩

public theorem win_21_100400000 : Winning 31 0x21 0x100400000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x10002000004080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffefffdeffbf2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102008000,
     True.intro⟩

public theorem win_21_100800000 : Winning 31 0x21 0x100800000 :=
  nodePacked 21 1 false
    [(0x7fde7bde7b5e7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_900100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c00100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000800100,
     True.intro⟩

public theorem win_21_104000000 : Winning 31 0x21 0x104000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffefbff0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104008000,
     True.intro⟩

public theorem win_21_108000000 : Winning 31 0x21 0x108000000 :=
  nodePacked 12 1 false
    [(0xfffffffef7ff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_140008000,
     True.intro⟩

public theorem win_21_200010000 : Winning 31 0x21 0x200010000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffdfffe4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200018000,
     True.intro⟩

public theorem win_21_300000000 : Winning 31 0x21 0x300000000 :=
  nodePacked 21 1 false
    [(0x7bde7bd07bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 34, 35, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_900080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000800080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000800080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80880000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8880000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080a00000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800084),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000800080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c00080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800084,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000800080,
     True.intro⟩

public theorem win_21_400000004 : Winning 31 0x21 0x400000004 :=
  nodePacked 21 1 false
    [(0x7fda7bdafbda3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 18, 26, 37, 42, 47, 48, 50, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_b0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000000a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400a0000000,
     True.intro⟩

public theorem win_21_400000008 : Winning 31 0x21 0x400000008 :=
  nodePacked 21 1 false
    [(0x7bde7bdafbde7bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82400000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1004100000800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40082000000,
     True.intro⟩

public theorem win_21_400000040 : Winning 31 0x21 0x400000040 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbde3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80402000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080002000,
     True.intro⟩

public theorem win_21_400000080 : Winning 31 0x21 0x400000080 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbde7b5e, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80400200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080000200,
     True.intro⟩

public theorem win_21_400000100 : Winning 31 0x21 0x400000100 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0xa00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040080000000,
     True.intro⟩

public theorem win_21_400000200 : Winning 31 0x21 0x400000200 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x900, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040080000000,
     True.intro⟩

public theorem win_21_400000400 : Winning 31 0x21 0x400000400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3000000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000008,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_100000a000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000880000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000084000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000480000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040080000000,
     True.intro⟩

public theorem win_21_400000800 : Winning 31 0x21 0x400000800 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xfffffffbffff2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000005000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000006000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000c000,
     True.intro⟩

public theorem win_21_400001000 : Winning 31 0x21 0x400001000 :=
  nodePacked 21 1 false
    [(0x7bde7bdafbde6bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000002080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000002080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42080000000,
     True.intro⟩

public theorem win_21_400002000 : Winning 31 0x21 0x400002000 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbde5bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40280000000,
     True.intro⟩

public theorem win_21_400004000 : Winning 31 0x21 0x400004000 :=
  nodePacked 21 1 false
    [(0x7bde7bda7bde3bde, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000200080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000200080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240080000000,
     True.intro⟩

public theorem win_21_400008000 : Winning 31 0x21 0x400008000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80220000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80120000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80820000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20880000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20084000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80420000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20480000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60080000000,
     True.intro⟩

public theorem win_21_400010000 : Winning 31 0x21 0x400010000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffffffbfffe2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400018000,
     True.intro⟩

public theorem win_21_400080000 : Winning 31 0x21 0x400080000 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbd67bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40081000000,
     True.intro⟩

public theorem win_21_400400000 : Winning 31 0x21 0x400400000 :=
  nodePacked 21 1 false
    [(0x7bde7bdafb9e7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80401000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080001000,
     True.intro⟩

public theorem win_21_400800000 : Winning 31 0x21 0x400800000 :=
  nodePacked 21 1 false
    [(0x7bde7bdafb5e7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80400100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080000100,
     True.intro⟩

public theorem win_21_402000000 : Winning 31 0x21 0x402000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdb79de7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1001000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8001000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040080000000,
     True.intro⟩

public theorem win_21_404000000 : Winning 31 0x21 0x404000000 :=
  nodePacked 12 1 false
    [(0xfffffffbfbff0004, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_10004008004),
     True.intro⟩

public theorem win_21_408000000 : Winning 31 0x21 0x408000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdaf3de7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80120000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80100000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1080100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80100000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80180000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80100000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80100000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80140000000000,
     True.intro⟩

public theorem win_21_410000000 : Winning 31 0x21 0x410000000 :=
  nodePacked 21 1 false
    [(0x7fde7bdaebde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000001080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000001080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41080000000,
     True.intro⟩

public theorem win_21_420000000 : Winning 31 0x21 0x420000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdadbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40180000000,
     True.intro⟩

public theorem win_21_440000000 : Winning 31 0x21 0x440000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdabbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000100080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000100080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140080000000,
     True.intro⟩

public theorem win_21_480000000 : Winning 31 0x21 0x480000000 :=
  nodePacked 21 1 false
    [(0x7fde7bda7bde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50080000000,
     True.intro⟩

public theorem win_21_500000000 : Winning 31 0x21 0x500000000 :=
  nodePacked 21 1 false
    [(0x7bde7bd07bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 33, 35, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080800000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80880000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000088200000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080800000,
     True.intro⟩

public theorem win_21_600000000 : Winning 31 0x21 0x600000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd0fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 35, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80180000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80880000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88080000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000008a00000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80480000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080080000,
     True.intro⟩

public theorem win_21_800000004 : Winning 31 0x21 0x800000004 :=
  nodePacked 21 1 false
    [(0x7fde7bd6fbde3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40028000000,
     True.intro⟩

public theorem win_21_800000008 : Winning 31 0x21 0x800000008 :=
  nodePacked 21 1 false
    [(0x7bd67bd6fbd67bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 19, 26, 37, 42, 47, 48, 51, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_b000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000a000000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_1000800000408),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000220800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000a000000,
     True.intro⟩

public theorem win_21_800000040 : Winning 31 0x21 0x800000040 :=
  nodePacked 21 1 false
    [(0x7fde7bd6fbde3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8402000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008002000,
     True.intro⟩

public theorem win_21_800000080 : Winning 31 0x21 0x800000080 :=
  nodePacked 21 1 false
    [(0x7fde7bd77bde7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8400200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008000200,
     True.intro⟩

public theorem win_21_800000100 : Winning 31 0x21 0x800000100 :=
  nodePacked 21 1 false
    [(0x7fde7bd6fbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0xa00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000008020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8020000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000008020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8020400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_48020000000,
     True.intro⟩

public theorem win_21_800000200 : Winning 31 0x21 0x800000200 :=
  nodePacked 21 1 false
    [(0x7fde7bd6fbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x900, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000008000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000002008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000008000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000402000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_48000002000,
     True.intro⟩

public theorem win_21_800000400 : Winning 31 0x21 0x800000400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000208000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000018000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000009000004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3000000008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000108000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000808000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000808000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000c000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000408000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000408000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040008000000,
     True.intro⟩

end TicTacToe.Qubic
