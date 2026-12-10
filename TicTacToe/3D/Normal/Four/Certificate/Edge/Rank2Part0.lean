module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3_104 : Winning 31 0x3 0x104 :=
  nodePacked 21 3 false
    []
    [3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_114,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_124,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_144,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_184,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000000800480),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_504,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_904,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000104,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100000204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100000404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100000804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_101000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_102000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_104000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_108000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000000104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100001004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100004004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100008004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_110000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_120000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_140000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_180000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_200100000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_400100000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_800100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000104,
     True.intro⟩

public theorem win_3_108 : Winning 31 0x3 0x108 :=
  nodePacked 21 2 false
    []
    [2, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_118,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_148,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_188,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_308,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_508,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_908,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000108,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100000208,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100000408,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100000808,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_101000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_102000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_104000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_108000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000000108,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100001008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100002008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100004008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100008008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_110000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_120000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_140000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_180000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_200100000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_400100000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_800100000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000108,
     True.intro⟩

public theorem win_3_110 : Winning 31 0x3 0x110 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8ffee0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_114,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_118,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000110,
     True.intro⟩

public theorem win_3_120 : Winning 31 0x3 0x120 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8ffed0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_124,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000120,
     True.intro⟩

public theorem win_3_140 : Winning 31 0x3 0x140 :=
  nodePacked 21 2 false
    [(0xffff0ffff0ffeb0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_144,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_148,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000140,
     True.intro⟩

public theorem win_3_180 : Winning 31 0x3 0x180 :=
  nodePacked 21 2 false
    [(0xffff0ffff8ffe70, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_184,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_188,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000180,
     True.intro⟩

public theorem win_3_300 : Winning 31 0x3 0x300 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8ff0f0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 10, 11, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000000800480),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_308,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400300,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000000404040),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000300,
     True.intro⟩

public theorem win_3_500 : Winning 31 0x3 0x500 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8fb0b0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x4040, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 9, 11, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_504,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_508,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_d00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000500,
     True.intro⟩

public theorem win_3_900 : Winning 31 0x3 0x900 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8ff0f0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 9, 10, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_904,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_908,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_d00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400900,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000000404004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000000900,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_808000800400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000000900,
     True.intro⟩

public theorem win_3_1100 : Winning 31 0x3 0x1100 :=
  nodePacked 41 2 false
    [(0xffff0ffff8feef0, .force 3 2 (.force 21 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 21, 22, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_8084,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_8081,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_80000008080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_20000008080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_40000008080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_408080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_108080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_8000000000008080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_2000000000008080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20000a_1000000000008080,
     True.intro⟩

public theorem win_3_2004 : Winning 31 0x3 0x2004 :=
  nodePacked 21 3 false
    []
    [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_802004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000002004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000000400810),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000002004,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_20000000008a00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000004004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000008004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000010000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000020000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000040000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2100000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2200000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2400000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2800000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002004,
     True.intro⟩

public theorem win_3_2008 : Winning 31 0x3 0x2008 :=
  nodePacked 21 2 false
    []
    [2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_802008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000004008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000008008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000010000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000020000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000040000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000080000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2100000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2200000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2400000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2800000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002008,
     True.intro⟩

public theorem win_3_2010 : Winning 31 0x3 0x2010 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fdfe0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002010,
     True.intro⟩

public theorem win_3_2020 : Winning 31 0x3 0x2020 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fdfd0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002020,
     True.intro⟩

public theorem win_3_2040 : Winning 31 0x3 0x2040 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0f9bb0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x4400, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002040,
     True.intro⟩

public theorem win_3_2080 : Winning 31 0x3 0x2080 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fdf70, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002080,
     True.intro⟩

public theorem win_3_2100 : Winning 31 0x3 0x2100 :=
  nodePacked 21 2 false
    [(0x4fffd0ffdf8fdef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002100,
     True.intro⟩

public theorem win_3_2200 : Winning 31 0x3 0x2200 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fddf0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002200,
     True.intro⟩

public theorem win_3_2400 : Winning 31 0x3 0x2400 :=
  nodePacked 21 2 false
    [(0xfffd0ffdf0fdbf0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002400,
     True.intro⟩

public theorem win_3_2800 : Winning 31 0x3 0x2800 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fd7f0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000002800,
     True.intro⟩

public theorem win_3_3000 : Winning 31 0x3 0x3000 :=
  nodePacked 21 2 false
    [(0xffff0ffff0f0ff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 14, 15, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_7000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_103000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_403000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000003000,
     True.intro⟩

public theorem win_3_4100 : Winning 31 0x3 0x4100 :=
  nodePacked 21 2 false
    [(0xffff0ffff0fbef0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_104100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_404100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000004100,
     True.intro⟩

public theorem win_3_6000 : Winning 31 0x3 0x6000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0f0bb0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x440, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 12, 15, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_7000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_e000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_106000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_406000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000006000,
     True.intro⟩

public theorem win_3_8100 : Winning 31 0x3 0x8100 :=
  nodePacked 21 2 false
    [(0xffff0ffff8f7ef0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_108100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_408100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000008100,
     True.intro⟩

public theorem win_3_a000 : Winning 31 0x3 0xa000 :=
  nodePacked 21 2 false
    [(0xffff0ffff0f0ff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 12, 14, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_e000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000a000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1040000400040),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000000000a000,
     True.intro⟩

public theorem win_3_10100 : Winning 31 0x3 0x10100 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8efef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_410100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000010100,
     True.intro⟩

public theorem win_3_12000 : Winning 31 0x3 0x12000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0edff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_112000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_412000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000012000,
     True.intro⟩

public theorem win_3_20100 : Winning 31 0x3 0x20100 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff8dfef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000020100,
     True.intro⟩

public theorem win_3_22000 : Winning 31 0x3 0x22000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0ddff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_122000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_422000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000022000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000022000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000022000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000022000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000022000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000022000,
     True.intro⟩

public theorem win_3_40100 : Winning 31 0x3 0x40100 :=
  nodePacked 21 2 false
    [(0xffff0ffff0bfef0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000040100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000040100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000040100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000040100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000040100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000040100,
     True.intro⟩

public theorem win_3_42000 : Winning 31 0x3 0x42000 :=
  nodePacked 21 2 false
    [(0x4ffbd1fbdf0bdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000400000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_142000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_442000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000042000,
     True.intro⟩

public theorem win_3_82000 : Winning 31 0x3 0x82000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf07dff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_182000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_482000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000082000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000082000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000082000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000082000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000082000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000082000,
     True.intro⟩

public theorem win_3_100100 : Winning 31 0x3 0x100100 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_101100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_104100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_108100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_110100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_140100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_180104),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_500100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_900100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1100100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_101100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_102100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_104100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_108100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000100100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100101000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100102000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100104000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100108000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_110100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_120100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_140100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_180100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_200100100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_400100100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_800100100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000100100,
     True.intro⟩

public theorem win_3_102000 : Winning 31 0x3 0x102000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_103000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_106000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_112000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_122000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_142000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_182000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_502000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_902000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000102000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000104000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000108000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000010100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000020100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000040100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000080100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2100000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2200000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2400000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2800000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000102000,
     True.intro⟩

public theorem win_3_200004 : Winning 31 0x3 0x200004 :=
  nodePacked 12 3 false
    []
    [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200120,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200300,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_202100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200140,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200500,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_204100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200180,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200900,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_208100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_210100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_300100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_220100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2200100,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1b_20200104),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_600100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_100200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_100000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000200100,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1b_20000200104),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_100000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1000000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4000000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8000000000200100,
     True.intro⟩

public theorem win_3_200008 : Winning 31 0x3 0x200008 :=
  nodePacked 12 2 false
    []
    [2, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_203000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_205000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_201800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_209000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_211000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_301000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_221000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_241000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_601000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_281000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a01000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_100201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_100000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000201000,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1b_20000201004),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_10000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_100000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1000000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2000000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_400000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4000000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8000000000201000,
     True.intro⟩

public theorem win_3_200010 : Winning 31 0x3 0x200010 :=
  nodePacked 51 2 false
    [(0xff74ffb1ffd0ffe0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))]
    [2, 3, 16, 17, 18, 19, 33, 34, 35, 38, 48, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_20800000004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_20800000001,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_20800000800,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20800000204),
     moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 50 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_18db_104000008724))))),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_20800000100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20800000024),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_20800000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_20800000010,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_24800000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20800008004),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_20800002004),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_120800000000,
     True.intro⟩

public theorem win_3_200020 : Winning 31 0x3 0x200020 :=
  nodePacked 48 2 false
    [(0xffd0ffd0ffd8ffd0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 37, 49, 51, 53] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_300100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_301000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_300002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_300020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_300200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_220104),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_300040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_300400,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_220804),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_700000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_222004),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_308000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_b00000,
     True.intro⟩

public theorem win_3_200040 : Winning 31 0x3 0x200040 :=
  nodePacked 48 2 false
    [(0xfff0fff0ffd8bbb0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 10, 14, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10001200000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000001200000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1208000,
     True.intro⟩

public theorem win_3_200100 : Winning 31 0x3 0x200100 :=
  nodePacked 48 2 false
    [(0xfff0fff0ffd8fef0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100200200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_100200104),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_100200204),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100208000,
     True.intro⟩

public theorem win_3_200200 : Winning 31 0x3 0x200200 :=
  nodePacked 48 2 false
    [(0xfff0fff0ffd8fdf0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000208000,
     True.intro⟩

public theorem win_3_200400 : Winning 31 0x3 0x200400 :=
  nodePacked 48 2 false
    [(0xfff0fff0ffd8bbb0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 6, 14, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10001200000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_4000400200004),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10000208000,
     True.intro⟩

public theorem win_3_200800 : Winning 31 0x3 0x200800 :=
  nodePacked 48 2 false
    [(0xfff0fff0ffd8f7f0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000208000,
     True.intro⟩

public theorem win_3_201000 : Winning 31 0x3 0x201000 :=
  nodePacked 51 2 false
    [(0xfff0fff1ffd0eff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000000000, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))]
    [2, 3, 16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000001,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000800,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8020000000204),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000400,
     moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104c_8000000400210),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000020,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_8020000000010,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8020000008004),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8020000002004),
     True.intro⟩

public theorem win_3_204000 : Winning 31 0x3 0x204000 :=
  nodePacked 48 2 false
    [(0xfff0fff0ffd8bbb0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 6, 10, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000001200000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_4000400200004),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100000000208000,
     True.intro⟩

public theorem win_3_208000 : Winning 31 0x3 0x208000 :=
  nodePacked 48 2 false
    [(0xfff4fff07bd07ff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x84080000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000000000200080,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1b_1000000000208004),
     True.intro⟩

public theorem win_3_300000 : Winning 31 0x3 0x300000 :=
  nodePacked 15 2 false
    [(0xffffffffff0f4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 22, 23] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_a0000000004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_a0000000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_101d_c00182)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_a0000000200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_a0000000404),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_a0000000100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_a0000000024),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_a0000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_a0000000010,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_a0000008004),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_a0000002004),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_e0000000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_b0000000000,
     True.intro⟩

public theorem win_3_400100 : Winning 31 0x3 0x400100 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_401100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_404100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_408100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_410100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_480104),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_500100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c00100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1400100,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100400100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100400200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100400400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100400800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_101400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_102400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_104400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_108400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000400100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100401000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100402000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100404000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100408000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_110400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_120400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_140400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_180400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_100100400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_200100400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_400100400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_800100400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000400100,
     True.intro⟩

public theorem win_3_402000 : Winning 31 0x3 0x402000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_403000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_406000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_412000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_422000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_442000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_482000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_502000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c02000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000402000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000404000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000408000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000010400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000020400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000040400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000080400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2100000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2200000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2400000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2800000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000402000,
     True.intro⟩

public theorem win_3_600000 : Winning 31 0x3 0x600000 :=
  nodePacked 15 2 false
    [(0xbffffbffff0f4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 20, 23, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000001,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000400,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000100,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000000010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000002000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_e0000000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_70000000000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_60000400000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_4000060000000000,
     True.intro⟩

public theorem win_3_800100 : Winning 31 0x3 0x800100 :=
  nodePacked 21 2 false
    [(0x4ffff0ffff0ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 40, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_900100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c00100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000800100,
     True.intro⟩

public theorem win_3_802000 : Winning 31 0x3 0x802000 :=
  nodePacked 21 2 false
    [(0x4fffd0ffdf0fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 29, 40, 41, 42, 43, 45, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_802004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_802008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_902000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c02000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000000802000,
     True.intro⟩

public theorem win_3_a00000 : Winning 31 0x3 0xa00000 :=
  nodePacked 12 2 false
    [(0xffffffffff0f0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 20, 22] (by decide +kernel)
    ⟨moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1b_20200104),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20200200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_a00104),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20204000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20208000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20220000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_22200000,
     True.intro⟩

public theorem win_3_1000100 : Winning 31 0x3 0x1000100 :=
  nodePacked 21 2 false
    [(0x4efff0fffe8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 40, 41, 42, 43, 56, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10001000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20001000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40001000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80001000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_101100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000001000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000001000100,
     True.intro⟩

public theorem win_3_1002000 : Winning 31 0x3 0x1002000 :=
  nodePacked 21 2 false
    [(0x4fffd0ffde8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20001002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40001002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80001002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000001002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000001002000,
     True.intro⟩

public theorem win_3_1200000 : Winning 31 0x3 0x1200000 :=
  nodePacked 12 2 false
    [(0xfffffffffedf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_241000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_240400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_244000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_1202004),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_248000,
     True.intro⟩

public theorem win_3_2000004 : Winning 31 0x3 0x2000004 :=
  nodePacked 21 3 false
    []
    [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000084,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000000000488),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000804,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000000400408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004004,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20004000000408),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000202800),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200820),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200a00),
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000200000408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1020000200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2800004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000020200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000220800),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1104000000800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1004100000800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200840),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200c00),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200804),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000004,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000000001408),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000400200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002000004,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_8020000000000408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400002000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1004000010800),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000001004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000002004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200900),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000008004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1001000200800),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1010000200800),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_102000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_202000000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000001200800),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_802000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002000004,
     True.intro⟩

public theorem win_3_2000008 : Winning 31 0x3 0x2000008 :=
  nodePacked 48 2 false
    []
    [2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000011000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000101000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2001001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2010001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2100001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_3000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_12000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_10002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_100002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_1000002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000003000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000021000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2002001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2020001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2200001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_22000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_202000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_20002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000005000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000041000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000401000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2004001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2040001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2400001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_6000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_42000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_402000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_40002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000001800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000009000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000081000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000801000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2008001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2080001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2800001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_a000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_82000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_802000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_8002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_800002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_8000002000001000,
     True.intro⟩

public theorem win_3_2000010 : Winning 31 0x3 0x2000010 :=
  nodePacked 21 2 false
    [(0xffff0fffd8fffe0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002000010,
     True.intro⟩

public theorem win_3_2000020 : Winning 31 0x3 0x2000020 :=
  nodePacked 21 2 false
    [(0xffff0fffd8fffd0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000020,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000002000024),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002000020,
     True.intro⟩

public theorem win_3_2000040 : Winning 31 0x3 0x2000040 :=
  nodePacked 21 2 false
    [(0xffff0fffd0fffb0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100040,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1024000000200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002000040,
     True.intro⟩

public theorem win_3_2000080 : Winning 31 0x3 0x2000080 :=
  nodePacked 21 2 false
    [(0xffff0fffd8fff70, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002000080,
     True.intro⟩

public theorem win_3_2000200 : Winning 31 0x3 0x2000200 :=
  nodePacked 41 2 false
    [(0xffff1fffd0ffdf0, .force 3 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 21, 22, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 21 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_20000000000488),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000a_2020001,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000a_80002020000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000b_20002020004),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000a_40002020000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000a_2420000,
     moveForcesPacked 21 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_800000000488),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000a_8000000002020000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000b_2000000002020004),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_20000a_1000000002020000,
     True.intro⟩

public theorem win_3_2000400 : Winning 31 0x3 0x2000400 :=
  nodePacked 21 2 false
    [(0xffff0fffd0ffbf0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002000400,
     True.intro⟩

end TicTacToe.Qubic
