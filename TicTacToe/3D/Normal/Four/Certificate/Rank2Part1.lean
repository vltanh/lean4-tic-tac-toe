module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_c0000 : Winning 31 0x21 0xc0000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bd07bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 17, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40011000000,
     True.intro⟩

public theorem win_21_120000 : Winning 31 0x21 0x120000 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbcc7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000010010,
     True.intro⟩

public theorem win_21_140000 : Winning 31 0x21 0x140000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bca7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000010,
     True.intro⟩

public theorem win_21_180000 : Winning 31 0x21 0x180000 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbc67bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000001000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1400010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001000010,
     True.intro⟩

public theorem win_21_200002 : Winning 31 0x21 0x200002 :=
  nodePacked 12 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200110,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200410,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200090,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200810,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_208010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_210010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10200010,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b_222014)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_240010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_600010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_280010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_a00010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000200010,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_20000200014),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000200010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_4002004200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800000000200010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_8004000004200),
     True.intro⟩

public theorem win_21_200004 : Winning 31 0x21 0x200004 :=
  nodePacked 12 1 false
    [(0xffffffffffdf0800, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 13, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200110,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200300,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200140,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200500,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200180,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_200904),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_208100,
     True.intro⟩

public theorem win_21_200008 : Winning 31 0x21 0x200008 :=
  nodePacked 12 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_203000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_408202),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_205000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_209000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_488200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_c08200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_80408200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_448200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_4408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_428200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_601000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_281000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_508200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_10408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_400408200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_4000408200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104d_40000408202)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_200408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_8000000408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_8000000000408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_80004000008200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_2000000408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800000000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_8004000008200),
     True.intro⟩

public theorem win_21_200040 : Winning 31 0x21 0x200040 :=
  nodePacked 48 1 false
    []
    [1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_250000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_2c0000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_100240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_200240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_400240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_800240000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200200008,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200280000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_a00200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_8000000240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_340000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_640000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_a40000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200200040,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200600000,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21011_4000240100),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_8000240000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200200080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200a00000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_8200200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_80000000240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_240800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_1240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_2240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_4240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_8240000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200200400,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_204200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_40000240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_80000240000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200200800,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_208200000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_80200200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_800000000240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_242000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_244000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_248000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_10240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_20240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_40240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_80240000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200204000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_240200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_400000240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_800000240000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_200208000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_280200000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_800200200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_8000000000240000,
     True.intro⟩

public theorem win_21_200080 : Winning 31 0x21 0x200080 :=
  nodePacked 12 1 false
    [(0xff7fffbfffdf4000, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 2, 3, 4, 6, 8, 9, 10, 11, 13, 15, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_203000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_206000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_202080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20a000,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_20000202004),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000202000,
     True.intro⟩

public theorem win_21_200400 : Winning 31 0x21 0x200400 :=
  nodePacked 3 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_201400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_202400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_204400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_210400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_220400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_240400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_280404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_300400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a00400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8200400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_10200404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10000200400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000200404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000200400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_800000000200404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000200400,
     True.intro⟩

public theorem win_21_200800 : Winning 31 0x21 0x200800 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xffffffffffdf2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_205000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_206000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20c000,
     True.intro⟩

public theorem win_21_208000 : Winning 31 0x21 0x208000 :=
  nodePacked 3 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_209000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_218000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_228000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_248000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_288000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_308000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_608000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a08000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80208000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_100208004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10000208000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000208004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200000000208000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_400000000208004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_800000000208004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000208000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_2000000000208004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000208000,
     True.intro⟩

public theorem win_21_210000 : Winning 31 0x21 0x210000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffff7bde4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 26, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_210002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_210004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_210010,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_18db_104000008724))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_210200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_210400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_488200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_218000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80210000,
     True.intro⟩

public theorem win_21_220000 : Winning 31 0x21 0x220000 :=
  nodePacked 12 1 false
    [(0xffffffffdddd0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15, 25, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_c08200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_300400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_308000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_700000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_b00000,
     True.intro⟩

public theorem win_21_240000 : Winning 31 0x21 0x240000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffffffffffdb2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1208000,
     True.intro⟩

public theorem win_21_280000 : Winning 31 0x21 0x280000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffffffd74100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_280002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_280004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_280010,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_280044),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_280200,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_280404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_281000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_288000,
     True.intro⟩

public theorem win_21_400002 : Winning 31 0x21 0x400002 :=
  nodePacked 21 2 false
    [(0x7bde7bdf7b9e7bdc, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_121000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_421000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000021000,
     True.intro⟩

public theorem win_21_400010 : Winning 31 0x21 0x400010 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7b9e7bce, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000001020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000001020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_101020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000001020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000001020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000001020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_401020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000001020,
     True.intro⟩

public theorem win_21_420000 : Winning 31 0x21 0x420000 :=
  nodePacked 21 1 false
    [(0x7bde7bdefb9c7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1028000000400),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_20000011004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_111000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1068000000000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000011000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000011000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_411000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000011000,
     True.intro⟩

public theorem win_21_440000 : Winning 31 0x21 0x440000 :=
  nodePacked 21 1 false
    [(0x7bde7bdebb9a7bde, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 30, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10001008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10401000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010001000,
     True.intro⟩

public theorem win_21_500000 : Winning 31 0x21 0x500000 :=
  nodePacked 21 1 false
    [(0x7bde7bdefb8e7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000001010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000001010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_101010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000001010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_2000500400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000001010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000001010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_401010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000001010,
     True.intro⟩

public theorem win_21_600000 : Winning 31 0x21 0x600000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x2000020000004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xdffffdffff0f2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_601000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_608000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_700000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e00000,
     True.intro⟩

public theorem win_21_800002 : Winning 31 0x21 0x800002 :=
  nodePacked 21 2 false
    [(0x7fde7bdf7b5e7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000020100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020100,
     True.intro⟩

public theorem win_21_800010 : Winning 31 0x21 0x800010 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7b5e7bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_128,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_124,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000120,
     True.intro⟩

public theorem win_21_820000 : Winning 31 0x21 0x820000 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7b5c7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000010100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000010100,
     True.intro⟩

public theorem win_21_840000 : Winning 31 0x21 0x840000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7b5a7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000100,
     True.intro⟩

public theorem win_21_900000 : Winning 31 0x21 0x900000 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7b4e7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_118,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_114,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000110,
     True.intro⟩

public theorem win_21_a00000 : Winning 31 0x21 0xa00000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffffff0f4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 20, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a00002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a00004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a00010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_500220),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a00200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a00400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_508200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a08000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_b00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e00000,
     True.intro⟩

public theorem win_21_1040000 : Winning 31 0x21 0x1040000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7ada7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040010000000,
     True.intro⟩

public theorem win_21_1080000 : Winning 31 0x21 0x1080000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7ad67bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000001010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_21010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000001010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000001010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_81010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_41010000000,
     True.intro⟩

public theorem win_21_1400000 : Winning 31 0x21 0x1400000 :=
  nodePacked 21 1 false
    [(0x7bde7bdefa9e7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2001000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1001000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8001000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1040010000000,
     True.intro⟩

public theorem win_21_1800000 : Winning 31 0x21 0x1800000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7a5e7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000110000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20110000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000110000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000110000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80110000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40110000000,
     True.intro⟩

public theorem win_21_4000002 : Winning 31 0x21 0x4000002 :=
  nodePacked 12 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000110,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4001010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4002010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000410,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000090,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000810,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4008010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4100010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_14000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4020010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_6000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_24000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4040010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4400010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_44000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4080010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4800010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_c000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_84000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_104000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_404000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4004000010,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_24b_20002001084)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_804000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_80000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_800000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000000004000010,
     True.intro⟩

public theorem win_21_4020000 : Winning 31 0x21 0x4020000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffffbfd0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4028000,
     True.intro⟩

public theorem win_21_4040000 : Winning 31 0x21 0x4040000 :=
  nodePacked 12 1 false
    [(0x804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffffffffbbbb2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15, 22, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_a008200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_7000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_d000000,
     True.intro⟩

public theorem win_21_4200000 : Winning 31 0x21 0x4200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfbfffbff7bde4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400040000002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84200000,
     True.intro⟩

public theorem win_21_8000002 : Winning 31 0x21 0x8000002 :=
  nodePacked 21 2 false
    [(0x7fde7bdf73de7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000100000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140000000020,
     True.intro⟩

public theorem win_21_8000010 : Winning 31 0x21 0x8000010 :=
  nodePacked 21 1 false
    [(0x7fde7bdf73de7bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000100000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000420000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140000020000,
     True.intro⟩

public theorem win_21_8020000 : Winning 31 0x21 0x8020000 :=
  nodePacked 21 1 false
    [(0x7fde7bdf73dc7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000100010,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1048400000000),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140000000010,
     True.intro⟩

public theorem win_21_8040000 : Winning 31 0x21 0x8040000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf73da7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10120000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10180000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10140000000000,
     True.intro⟩

public theorem win_21_8100000 : Winning 31 0x21 0x8100000 :=
  nodePacked 21 1 false
    [(0x7fde7bdf73ce7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000110000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000100000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000410000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000010004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140000010000,
     True.intro⟩

public theorem win_21_8200000 : Winning 31 0x21 0x8200000 :=
  nodePacked 12 1 false
    [(0xfffffffff7df0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40208000,
     True.intro⟩

public theorem win_21_9000000 : Winning 31 0x21 0x9000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdef0de7bde, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 25, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100010001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000100010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140010000000,
     True.intro⟩

public theorem win_21_80000002 : Winning 31 0x21 0x80000002 :=
  nodePacked 21 2 false
    [(0x7fde7bde7bde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000010000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_30000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000010000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_90000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_50000000020,
     True.intro⟩

public theorem win_21_80020000 : Winning 31 0x21 0x80020000 :=
  nodePacked 21 1 false
    [(0x7fde7bde7bdc7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000010000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_30000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000010000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_90000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_50000000010,
     True.intro⟩

public theorem win_21_80040000 : Winning 31 0x21 0x80040000 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bda7bde, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50010000000,
     True.intro⟩

public theorem win_21_80200000 : Winning 31 0x21 0x80200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffff7bde4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 16, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_10408200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84200000,
     True.intro⟩

public theorem win_21_100000002 : Winning 31 0x21 0x100000002 :=
  nodePacked 21 2 false
    [(0x7fde7bde7bde7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_900020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c00020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000800020,
     True.intro⟩

public theorem win_21_100020000 : Winning 31 0x21 0x100020000 :=
  nodePacked 21 1 false
    [(0x7fde7bde7bdc7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_900010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c00010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000800010,
     True.intro⟩

public theorem win_21_100040000 : Winning 31 0x21 0x100040000 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bda7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10900000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10800008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10c00000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010800000,
     True.intro⟩

public theorem win_21_100200000 : Winning 31 0x21 0x100200000 :=
  nodePacked 3 1 false
    [(0xfffffffeffdf4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100201000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_100208004),
     True.intro⟩

public theorem win_21_200000002 : Winning 31 0x21 0x200000002 :=
  nodePacked 21 2 false
    [(0x7fdc7bdcfbdc7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 17, 26, 37, 42, 47, 48, 49, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000000000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_b0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000000000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a8,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000000000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000a0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_e0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a4,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000a0,
     True.intro⟩

public theorem win_21_200000010 : Winning 31 0x21 0x200000010 :=
  nodePacked 21 1 false
    [(0x7fde7bdcfbde7bce, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20088,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20084,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000020080,
     True.intro⟩

public theorem win_21_200020000 : Winning 31 0x21 0x200020000 :=
  nodePacked 21 1 false
    [(0x7fdc7bdcfbdc7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [1, 10, 15, 16, 26, 37, 42, 47, 48, 49, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_b0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_98,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400090,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_d0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_94,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000090,
     True.intro⟩

public theorem win_21_200040000 : Winning 31 0x21 0x200040000 :=
  nodePacked 21 1 false
    [(0x7bde7bdd7bda7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [3, 10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10180000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10480000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010080000,
     True.intro⟩

public theorem win_21_200100000 : Winning 31 0x21 0x200100000 :=
  nodePacked 21 1 false
    [(0x7fde7bdcfbce7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10088,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_410080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10084,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000010080,
     True.intro⟩

public theorem win_21_200200000 : Winning 31 0x21 0x200200000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xfffffffdffdf2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000208000,
     True.intro⟩

public theorem win_21_201000000 : Winning 31 0x21 0x201000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdcfade7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000010000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20010000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000010000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000088,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000010000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80010000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000084,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40010000080,
     True.intro⟩

public theorem win_21_400000002 : Winning 31 0x21 0x400000002 :=
  nodePacked 21 2 false
    [(0x7fde7bdafbde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080020000,
     True.intro⟩

public theorem win_21_400000010 : Winning 31 0x21 0x400000010 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbde7bce, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080000020,
     True.intro⟩

public theorem win_21_400020000 : Winning 31 0x21 0x400020000 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbdc7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080010000,
     True.intro⟩

public theorem win_21_400040000 : Winning 31 0x21 0x400040000 :=
  nodePacked 21 1 false
    [(0x7bda7bdafbda7bda, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [2, 10, 15, 16, 26, 37, 42, 47, 48, 50, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_b0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_d0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40090000000,
     True.intro⟩

public theorem win_21_400100000 : Winning 31 0x21 0x400100000 :=
  nodePacked 21 1 false
    [(0x7fde7bdafbce7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80400010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080000010,
     True.intro⟩

public theorem win_21_400200000 : Winning 31 0x21 0x400200000 :=
  nodePacked 12 1 false
    [(0xfffffffbffdf0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000208000,
     True.intro⟩

end TicTacToe.Qubic
