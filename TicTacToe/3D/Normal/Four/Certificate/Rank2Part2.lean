module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_401000000 : Winning 31 0x21 0x401000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdafade7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040080000000,
     True.intro⟩

public theorem win_21_800000002 : Winning 31 0x21 0x800000002 :=
  nodePacked 21 2 false
    [(0x7fde7bd6fbde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008020000,
     True.intro⟩

public theorem win_21_800000010 : Winning 31 0x21 0x800000010 :=
  nodePacked 21 1 false
    [(0x7fde7bd77bde7bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008000020,
     True.intro⟩

public theorem win_21_800020000 : Winning 31 0x21 0x800020000 :=
  nodePacked 21 1 false
    [(0x7fde7bd6fbdc7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008010000,
     True.intro⟩

public theorem win_21_800040000 : Winning 31 0x21 0x800040000 :=
  nodePacked 21 1 false
    [(0x7fde7bd6bb9a7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x140400000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_18100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_18000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_18400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_18000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40018000000,
     True.intro⟩

public theorem win_21_800100000 : Winning 31 0x21 0x800100000 :=
  nodePacked 21 1 false
    [(0x7fde7bd77bce7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8400010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008000010,
     True.intro⟩

public theorem win_21_800200000 : Winning 31 0x21 0x800200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffff7ffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800208000,
     True.intro⟩

public theorem win_21_801000000 : Winning 31 0x21 0x801000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd6f0de7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x10a000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000008010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000008010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_48010000000,
     True.intro⟩

public theorem win_21_2000000002 : Winning 31 0x21 0x2000000002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20208,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_228,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_38,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20108,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_128,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a8,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20088,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_6000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20808,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_828,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_68,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020008,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8002000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2c,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20408,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_428,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000028,
     True.intro⟩

public theorem win_21_2000020000 : Winning 31 0x21 0x2000020000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_38,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10208,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_218,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10108,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000018,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208021_2000500400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_118,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_98,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_18008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10808,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_818,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_58,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1c,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_14008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10408,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_418,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000018,
     True.intro⟩

public theorem win_21_2000040000 : Winning 31 0x21 0x2000040000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000208,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000020000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10200000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_210000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10001008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10800008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_18000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000808,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10800000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_810000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_14000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000048,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000c,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000408,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000008,
     True.intro⟩

public theorem win_21_2000200000 : Winning 31 0x21 0x2000200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffdffdffddf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000200400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_4000408200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000208000,
     True.intro⟩

public theorem win_21_4000000002 : Winning 31 0x21 0x4000000002 :=
  nodePacked 21 2 false
    [(0x7bde7b9efbde7bdc, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000000028004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_128000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000028000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_6000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_428000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20004000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000028000,
     True.intro⟩

public theorem win_21_4000000010 : Winning 31 0x21 0x4000000010 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde7bce, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000008020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000008020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_408020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8024,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     True.intro⟩

public theorem win_21_4000020000 : Winning 31 0x21 0x4000020000 :=
  nodePacked 3 1 false
    [(0xffffffbffffd0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000020004,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_147d_40200c382))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000020200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000028000,
     True.intro⟩

public theorem win_21_4000040000 : Winning 31 0x21 0x4000040000 :=
  nodePacked 21 1 false
    [(0x7bde7b9efbda7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10108000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_10c0002000000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010008000,
     True.intro⟩

public theorem win_21_4000100000 : Winning 31 0x21 0x4000100000 :=
  nodePacked 21 1 false
    [(0x7bde7b9efbce7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000008010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000008010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000008010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000008010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_408010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000008010,
     True.intro⟩

public theorem win_21_4000200000 : Winning 31 0x21 0x4000200000 :=
  nodePacked 3 1 false
    [(0xff7fffbfffdf0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80004000200000,
     True.intro⟩

public theorem win_21_4001000000 : Winning 31 0x21 0x4001000000 :=
  nodePacked 21 1 false
    [(0x7bde7b9efade7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1008000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8008000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040010000000,
     True.intro⟩

public theorem win_21_8000000002 : Winning 31 0x21 0x8000000002 :=
  nodePacked 21 2 false
    [(0x7fde7b5f7bde7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000020800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020800,
     True.intro⟩

public theorem win_21_8000000010 : Winning 31 0x21 0x8000000010 :=
  nodePacked 21 1 false
    [(0x7fde7b5f7bde7bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_828,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_824,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000820,
     True.intro⟩

public theorem win_21_8000020000 : Winning 31 0x21 0x8000020000 :=
  nodePacked 21 1 false
    [(0x7fde7b5efbdc7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000010800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000010800,
     True.intro⟩

public theorem win_21_8000040000 : Winning 31 0x21 0x8000040000 :=
  nodePacked 21 1 false
    [(0x7fde7b5ebb9a7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x140400000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000800,
     True.intro⟩

public theorem win_21_8000100000 : Winning 31 0x21 0x8000100000 :=
  nodePacked 21 1 false
    [(0x7fde7b5efbce7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_818,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_814,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000810,
     True.intro⟩

public theorem win_21_8000200000 : Winning 31 0x21 0x8000200000 :=
  nodePacked 12 1 false
    [(0xff7fff7fff5f0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14))))),
    (0x80000000000000, .force 15 10 (.force 13 14 (.force 4 8 (.force 9 1 (.fork 6 3 7)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000208000,
     True.intro⟩

public theorem win_21_8001000000 : Winning 31 0x21 0x8001000000 :=
  nodePacked 21 1 false
    [(0x7fde7b4f7ade6bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x1080001000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000810000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20810000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_810100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000810000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_810000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000810000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80810000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_810400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_810000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40810000000,
     True.intro⟩

public theorem win_21_40000000002 : Winning 31 0x21 0x40000000002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000020000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000002020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000200000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000002000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000200000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000010000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000001020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_9000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000001000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000100000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000000000a0,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000080000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000008020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000008000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000800000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000060,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000040000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000004020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000004000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000400000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000040000000020,
     True.intro⟩

public theorem win_21_40000020000 : Winning 31 0x21 0x40000020000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000200000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000210,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000200000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000011000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000010000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000001010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_9000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000100000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000001000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000100000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000010000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000090,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000018000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000080000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000008000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000800000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000050,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000004010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000040000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000004010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000004000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000400000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000040000000010,
     True.intro⟩

public theorem win_21_40000040000 : Winning 31 0x21 0x40000040000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0xfffffbfffffb4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_40001008000,
     True.intro⟩

public theorem win_21_40000200000 : Winning 31 0x21 0x40000200000 :=
  nodePacked 3 1 false
    [(0xbffffbffff9f4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x4000000000402800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000200004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4002004200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000208000,
     True.intro⟩

public theorem win_21_80000000002 : Winning 31 0x21 0x80000000002 :=
  nodePacked 21 2 false
    [(0x7bde73df7bde7bdc, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840000000020,
     True.intro⟩

public theorem win_21_80000000010 : Winning 31 0x21 0x80000000010 :=
  nodePacked 21 1 false
    [(0x7bde73df7bde7bce, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000420000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840000020000,
     True.intro⟩

public theorem win_21_80000020000 : Winning 31 0x21 0x80000020000 :=
  nodePacked 21 1 false
    [(0x7fde73defb5c7bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100800008, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840000000010,
     True.intro⟩

public theorem win_21_80000040000 : Winning 31 0x21 0x80000040000 :=
  nodePacked 21 1 false
    [(0x7fde73debb1a7bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x140c00008, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10820000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10800000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10800000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10880000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10800000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10800000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10840000000000,
     True.intro⟩

public theorem win_21_80000100000 : Winning 31 0x21 0x80000100000 :=
  nodePacked 21 1 false
    [(0x7fde73defb4e7bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100800008, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000110000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000410000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000010004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840000010000,
     True.intro⟩

public theorem win_21_80000200000 : Winning 31 0x21 0x80000200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffff7ffffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000208000,
     True.intro⟩

public theorem win_21_80001000000 : Winning 31 0x21 0x80001000000 :=
  nodePacked 21 1 false
    [(0x7fde73def05e7bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x10a800008, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840010000000,
     True.intro⟩

public theorem win_21_800000000002 : Winning 31 0x21 0x800000000002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80020000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000002020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80002000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a0000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80010000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000001020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80001000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_90000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000a0,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80080000020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80008000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_880000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000060,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80040000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000004020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80004000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_480000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c0000000020,
     True.intro⟩

public theorem win_21_800000020000 : Winning 31 0x21 0x800000020000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000210,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a0000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000011000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80010000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000001010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80001000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_90000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000090,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000018000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80080000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80008000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_880000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000050,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80040000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000004010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80004000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_480000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c0000000010,
     True.intro⟩

public theorem win_21_800000040000 : Winning 31 0x21 0x800000040000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10080020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10280000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10180000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80110000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10880000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80810000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_880010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80014000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10480000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_84010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80410000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_480010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0010000000,
     True.intro⟩

public theorem win_21_800000200000 : Winning 31 0x21 0x800000200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffff7fffffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800000208000,
     True.intro⟩

public theorem win_21_1000000000002 : Winning 31 0x21 0x1000000000002 :=
  nodePacked 12 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000110,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000001010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_8000000000284),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000002010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000410,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000090,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000000810,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000008010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000100010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000001000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000010000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000020010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000002000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000020000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000040010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000400010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000040000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000080010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000000800010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000008000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000080000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000100000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1001000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1010000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1100000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000200000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1002000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1020000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1200000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000400000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1040000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1400000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1000800000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1008000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1080000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1800000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_11000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_101000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1001000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_3000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_21000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_201000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_5000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_41000000000010,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_401000000000014),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4001000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_9000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_81000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_801000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8001000000000010,
     True.intro⟩

public theorem win_21_1000000020000 : Winning 31 0x21 0x1000000020000 :=
  nodePacked 3 1 false
    [(0xfffefffffffd0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000028000,
     True.intro⟩

public theorem win_21_1000000040000 : Winning 31 0x21 0x1000000040000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2004004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffeffdffbfb2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000048000,
     True.intro⟩

public theorem win_21_1000000200000 : Winning 31 0x21 0x1000000200000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffffffdf0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000408200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000208000,
     True.intro⟩

public theorem win_21_2000000000002 : Winning 31 0x21 0x2000000000002 :=
  nodePacked 21 2 false
    [(0x7bdc7bdc7bdc7bdc, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 17, 26, 33, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_70,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_e0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_68,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400060,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_64,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000060,
     True.intro⟩

public theorem win_21_2000000000010 : Winning 31 0x21 0x2000000000010 :=
  nodePacked 21 1 false
    [(0x7bdc7bde7bde7bce, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000020040,
     True.intro⟩

public theorem win_21_2000000020000 : Winning 31 0x21 0x2000000020000 :=
  nodePacked 21 1 false
    [(0x5ddc7bdcfbdc7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [1, 10, 15, 16, 26, 33, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_70,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_d0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_58,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400050,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_54,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000050,
     True.intro⟩

public theorem win_21_2000000040000 : Winning 31 0x21 0x2000000040000 :=
  nodePacked 21 1 false
    [(0x59dc7bdf7bda7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10140000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10440000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010040000,
     True.intro⟩

public theorem win_21_2000000100000 : Winning 31 0x21 0x2000000100000 :=
  nodePacked 21 1 false
    [(0x5ddc7bdefbce7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_410040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000010040,
     True.intro⟩

public theorem win_21_2000000200000 : Winning 31 0x21 0x2000000200000 :=
  nodePacked 12 1 false
    [(0xfffdffffffdf0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000201000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_80000000400204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000200400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_80000000400210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_10000000208000,
     True.intro⟩

public theorem win_21_2000001000000 : Winning 31 0x21 0x2000001000000 :=
  nodePacked 21 1 false
    [(0x59dc7bdf7ade7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000010000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20010000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000010000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000010000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80010000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10400040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40010000040,
     True.intro⟩

public theorem win_21_4000000000002 : Winning 31 0x21 0x4000000000002 :=
  nodePacked 21 2 false
    [(0x7bda7bdf7bde7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040020000,
     True.intro⟩

public theorem win_21_4000000000004 : Winning 31 0x21 0x4000000000004 :=
  nodePacked 21 1 false
    [(0x7bda7bda7bda7bda, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 18, 26, 34, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_70000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40060000000,
     True.intro⟩

public theorem win_21_4000000000008 : Winning 31 0x21 0x4000000000008 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7bde7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40042000000,
     True.intro⟩

public theorem win_21_4000000000010 : Winning 31 0x21 0x4000000000010 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7bde7bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000020,
     True.intro⟩

public theorem win_21_4000000000040 : Winning 31 0x21 0x4000000000040 :=
  nodePacked 21 1 false
    [(0x7bda7bde7bde7b9e, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40402000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040002000,
     True.intro⟩

public theorem win_21_4000000000080 : Winning 31 0x21 0x4000000000080 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7bde7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000200,
     True.intro⟩

public theorem win_21_4000000000100 : Winning 31 0x21 0x4000000000100 :=
  nodePacked 21 1 false
    [(0x7bda7bde7bde7ade, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040040000000,
     True.intro⟩

public theorem win_21_4000000000200 : Winning 31 0x21 0x4000000000200 :=
  nodePacked 21 1 false
    [(0x7bda7bde7bde79de, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040040000000,
     True.intro⟩

public theorem win_21_4000000000400 : Winning 31 0x21 0x4000000000400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000040000000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_801040000000400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000008,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_801000002000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000840000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000044000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000440000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040040000000,
     True.intro⟩

public theorem win_21_4000000000800 : Winning 31 0x21 0x4000000000800 :=
  nodePacked 21 1 false
    [(0x7bda7bde7bde73de, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40220000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40200000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1040200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40200000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40280000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40200000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40200000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40240000000000,
     True.intro⟩

public theorem win_21_4000000001000 : Winning 31 0x21 0x4000000001000 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7bde6bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000002040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000002040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82040000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1030000200000),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1010000200800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42040000000,
     True.intro⟩

public theorem win_21_4000000002000 : Winning 31 0x21 0x4000000002000 :=
  nodePacked 21 1 false
    [(0x7bda7bdefbde5bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40240000000,
     True.intro⟩

end TicTacToe.Qubic
