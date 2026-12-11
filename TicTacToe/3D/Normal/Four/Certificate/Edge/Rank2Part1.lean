module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3_2000800 : Winning 31 0x3 0x2000800 :=
  nodePacked 48 2 false
    [(0xfff4fff0fdf0f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_102000008000,
     True.intro⟩

public theorem win_3_2002000 : Winning 31 0x3 0x2002000 :=
  nodePacked 21 2 false
    [(0xffdd0dfdd8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 37, 41, 42, 43, 49, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002002000,
     True.intro⟩

public theorem win_3_2004000 : Winning 31 0x3 0x2004000 :=
  nodePacked 21 2 false
    [(0xffff0fffd0fbff0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002004000,
     True.intro⟩

public theorem win_3_2010000 : Winning 31 0x3 0x2010000 :=
  nodePacked 21 2 false
    [(0xffff0fffd8efff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000202800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002010000,
     True.intro⟩

public theorem win_3_2020000 : Winning 31 0x3 0x2020000 :=
  nodePacked 21 2 false
    [(0xffff1fffd0dfff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200820),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2120000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2420000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_20002020004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002020000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000002020004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002020000,
     True.intro⟩

public theorem win_3_2040000 : Winning 31 0x3 0x2040000 :=
  nodePacked 21 2 false
    [(0xffff0fffd0bfff0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200a00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2140000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002040000,
     True.intro⟩

public theorem win_3_2100000 : Winning 31 0x3 0x2100000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100080,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2120000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2140000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2500000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2900000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_102100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_202100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_802100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002100000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20000b_2000101004),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000102000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000104000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000108000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2020100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2040100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_102000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_202000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_402000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_802000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000002100000,
     True.intro⟩

public theorem win_3_2400000 : Winning 31 0x3 0x2400000 :=
  nodePacked 12 2 false
    [(0x80, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0xbfbffbbfedb74000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 19, 28, 38, 42, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2401000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2404000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2408000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_12400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2480000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_20002400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_40002400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_200000002400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000002400000,
     True.intro⟩

public theorem win_3_2800000 : Winning 31 0x3 0x2800000 :=
  nodePacked 21 2 false
    [(0xffff0fffd0ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000000000000000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 40, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2800004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2900000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2c00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002800000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_8000000002800004),
     True.intro⟩

public theorem win_3_3000000 : Winning 31 0x3 0x3000000 :=
  nodePacked 21 2 false
    [(0xffff0fff08ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 26, 27, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000020200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_7000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20003000000,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_8000000000080408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80003000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000003000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000003000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000003000000,
     True.intro⟩

public theorem win_3_4000100 : Winning 31 0x3 0x4000100 :=
  nodePacked 21 2 false
    [(0xffff0fffb8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000004000100,
     True.intro⟩

public theorem win_3_4002000 : Winning 31 0x3 0x4002000 :=
  nodePacked 21 2 false
    [(0xfffd1ffdb0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000004002000,
     True.intro⟩

public theorem win_3_4200000 : Winning 31 0x3 0x4200000 :=
  nodePacked 12 2 false
    [(0xfffeffdf7bde0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x1002000004000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200002,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_4200024),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200400,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_4200804),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4208000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4210000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_84200000,
     True.intro⟩

public theorem win_3_6000000 : Winning 31 0x3 0x6000000 :=
  nodePacked 51 2 false
    [(0xfff4fff070d0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x180200000, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))]
    [2, 3, 16, 17, 18, 19, 24, 27, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000001,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_6000804),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000200,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000100,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_e000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_7000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000020,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6000010,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_6008004),
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100a_6002000,
     True.intro⟩

public theorem win_3_8000100 : Winning 31 0x3 0x8000100 :=
  nodePacked 21 2 false
    [(0x4ffff0fff78ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000008000100,
     True.intro⟩

public theorem win_3_8002000 : Winning 31 0x3 0x8002000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffd70fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20008002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40008002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80008002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000008002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000008002000,
     True.intro⟩

public theorem win_3_8200000 : Winning 31 0x3 0x8200000 :=
  nodePacked 48 2 false
    [(0xfff4fff073d0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x84080000, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_200000208000,
     True.intro⟩

public theorem win_3_a000000 : Winning 31 0x3 0xa000000 :=
  nodePacked 21 2 false
    [(0xffff1fff00ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 24, 26, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2004008080_1000000220800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a100000,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_208021_1000800000408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_e000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000a000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000a000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000a000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000000a000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000a000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000000a000000,
     True.intro⟩

public theorem win_3_10000100 : Winning 31 0x3 0x10000100 :=
  nodePacked 21 2 false
    [(0xffff0ffef8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000010000100,
     True.intro⟩

public theorem win_3_10002000 : Winning 31 0x3 0x10002000 :=
  nodePacked 21 2 false
    [(0xfffd0ffcf8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000010002000,
     True.intro⟩

public theorem win_3_10200000 : Winning 31 0x3 0x10200000 :=
  nodePacked 12 2 false
    [(0xffffffffefdf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_281000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_284000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_288000,
     True.intro⟩

public theorem win_3_12000000 : Winning 31 0x3 0x12000000 :=
  nodePacked 21 2 false
    [(0xffff0ffed87fff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 19, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1104000000800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_12400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000012000000,
     True.intro⟩

public theorem win_3_20000004 : Winning 31 0x3 0x20000004 :=
  nodePacked 21 3 false
    []
    [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000004,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1001000200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000040000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000080000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20100000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20200000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20400000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20800000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000004,
     True.intro⟩

public theorem win_3_20000008 : Winning 31 0x3 0x20000008 :=
  nodePacked 21 2 false
    []
    [2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000808,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1004000204000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20008008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20010008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400008,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000040000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000080000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20100000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20200000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20400000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20800000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000008,
     True.intro⟩

public theorem win_3_20000010 : Winning 31 0x3 0x20000010 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fdfe0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000010,
     True.intro⟩

public theorem win_3_20000020 : Winning 31 0x3 0x20000020 :=
  nodePacked 21 2 false
    [(0xffff0ffdf0fffd0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000020,
     True.intro⟩

public theorem win_3_20000040 : Winning 31 0x3 0x20000040 :=
  nodePacked 21 2 false
    [(0xffff0ffdf0fbbb0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4400, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000040,
     True.intro⟩

public theorem win_3_20000080 : Winning 31 0x3 0x20000080 :=
  nodePacked 21 2 false
    [(0xffff0ffdf0fff70, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000080,
     True.intro⟩

public theorem win_3_20000100 : Winning 31 0x3 0x20000100 :=
  nodePacked 21 2 false
    [(0xfffd1ffdf0fdef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000100,
     True.intro⟩

public theorem win_3_20000200 : Winning 31 0x3 0x20000200 :=
  nodePacked 21 2 false
    [(0xffff0ffdf0ffdf0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000200,
     True.intro⟩

public theorem win_3_20000400 : Winning 31 0x3 0x20000400 :=
  nodePacked 21 2 false
    [(0xfffd0ffdf8f9bb0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4040, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000400,
     True.intro⟩

public theorem win_3_20000800 : Winning 31 0x3 0x20000800 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0fd7f0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020000800,
     True.intro⟩

public theorem win_3_20002000 : Winning 31 0x3 0x20002000 :=
  nodePacked 48 2 false
    [(0xdff4dff0dff0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 45, 49, 51, 61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_70000000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_30000000008000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_b0000000000000,
     True.intro⟩

public theorem win_3_20004000 : Winning 31 0x3 0x20004000 :=
  nodePacked 21 2 false
    [(0xffff0ffdf0fbbb0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x440, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020004000,
     True.intro⟩

public theorem win_3_20008000 : Winning 31 0x3 0x20008000 :=
  nodePacked 21 2 false
    [(0xffff0ffdf0f7ff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20008008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020008000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_80020008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020008000,
     True.intro⟩

public theorem win_3_20010000 : Winning 31 0x3 0x20010000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0edff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20010008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020010000,
     True.intro⟩

public theorem win_3_20020000 : Winning 31 0x3 0x20020000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffdf0ddff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20120000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20420000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020020000,
     True.intro⟩

public theorem win_3_20040000 : Winning 31 0x3 0x20040000 :=
  nodePacked 21 2 false
    [(0xffbf0fbdf0bfff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000400000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20140000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020040000,
     True.intro⟩

public theorem win_3_20080000 : Winning 31 0x3 0x20080000 :=
  nodePacked 21 2 false
    [(0xffff0ffdf07fff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20180000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020080000,
     True.intro⟩

public theorem win_3_20100000 : Winning 31 0x3 0x20100000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 22, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20120000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20140000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20180000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20500000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20900000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020100000,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200421_18900),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000040100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000080100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20100000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20200000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20400000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20800000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020100000,
     True.intro⟩

public theorem win_3_20200000 : Winning 31 0x3 0x20200000 :=
  nodePacked 12 2 false
    [(0x80004000000080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0xff7fffbfdddd4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 17, 25] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a01000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a04000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a00080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a08000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_b00000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_e00000,
     True.intro⟩

public theorem win_3_20400000 : Winning 31 0x3 0x20400000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 23, 24, 25, 26, 27, 28, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400800,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_8001004000004000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20420000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20500000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20c00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_120400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_220400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000040400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20000080400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20100000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20200000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20400000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_20800000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020400000,
     True.intro⟩

public theorem win_3_20800000 : Winning 31 0x3 0x20800000 :=
  nodePacked 21 2 false
    [(0xfffd0ffdf0fdff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000000000000000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 13, 20, 22, 40, 41, 42, 43, 45, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20900000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20c00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000020800000,
     True.intro⟩

public theorem win_3_21000000 : Winning 31 0x3 0x21000000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffde0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_21400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000021000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000021000000,
     True.intro⟩

public theorem win_3_22000000 : Winning 31 0x3 0x22000000 :=
  nodePacked 21 2 false
    [(0xfffd1ffdd0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_22400000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_20022000004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40022000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80022000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000022000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000022000004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000022000000,
     True.intro⟩

public theorem win_3_24000000 : Winning 31 0x3 0x24000000 :=
  nodePacked 21 2 false
    [(0xfffd1ffdb0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_24400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000024000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000024000000,
     True.intro⟩

public theorem win_3_28000000 : Winning 31 0x3 0x28000000 :=
  nodePacked 21 2 false
    [(0x4fffd1ffd70fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_28400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000028000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000028000000,
     True.intro⟩

public theorem win_3_30000000 : Winning 31 0x3 0x30000000 :=
  nodePacked 21 2 false
    [(0xfffd1ff0f0fdff0, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 30, 31, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_30400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_70000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000030000000,
     True.intro⟩

public theorem win_3_40000100 : Winning 31 0x3 0x40000100 :=
  nodePacked 21 2 false
    [(0xffff0ffbf8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000040000100,
     True.intro⟩

public theorem win_3_40002000 : Winning 31 0x3 0x40002000 :=
  nodePacked 21 2 false
    [(0xffff0ffbf0fdff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000040002000,
     True.intro⟩

public theorem win_3_40200000 : Winning 31 0x3 0x40200000 :=
  nodePacked 12 2 false
    [(0x80004000000080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0xff7fffbfbfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8204000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8208000,
     True.intro⟩

public theorem win_3_42000000 : Winning 31 0x3 0x42000000 :=
  nodePacked 21 2 false
    [(0xffff0ffbd8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_42400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20042000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40042000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80042000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000042000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000042000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000042000000,
     True.intro⟩

public theorem win_3_60000000 : Winning 31 0x3 0x60000000 :=
  nodePacked 21 2 false
    [(0xffff0ff0f0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 28, 31, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_60400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_70000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_e0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000060000000,
     True.intro⟩

public theorem win_3_80000100 : Winning 31 0x3 0x80000100 :=
  nodePacked 21 2 false
    [(0xffff1ff7f0ffef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000080000100,
     True.intro⟩

public theorem win_3_80002000 : Winning 31 0x3 0x80002000 :=
  nodePacked 21 2 false
    [(0x4fffd1ff5f0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000080002000,
     True.intro⟩

public theorem win_3_80200000 : Winning 31 0x3 0x80200000 :=
  nodePacked 48 2 false
    [(0xfff0fff07bd8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [2, 3, 16, 17, 18, 26, 32, 33, 34, 35, 49, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200002,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_80000000200024),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200200,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1b_2000020000200004),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000200800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_2000000000208000,
     True.intro⟩

public theorem win_3_82000000 : Winning 31 0x3 0x82000000 :=
  nodePacked 21 2 false
    [(0xffff1ff7d0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1004100000800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_82400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000082000000,
     True.intro⟩

public theorem win_3_a0000000 : Winning 31 0x3 0xa0000000 :=
  nodePacked 21 2 false
    [(0xffff0ff0f0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 28, 30, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a0400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_e0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000000a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80000000a0000000,
     True.intro⟩

public theorem win_3_100000100 : Winning 31 0x3 0x100000100 :=
  nodePacked 21 2 false
    [(0x4ffff0feff8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100000100,
     True.intro⟩

public theorem win_3_100000200 : Winning 31 0x3 0x100000200 :=
  nodePacked 21 2 false
    [(0x4ffff0feff8ffdf0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100400200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100000200,
     True.intro⟩

public theorem win_3_100000400 : Winning 31 0x3 0x100000400 :=
  nodePacked 21 2 false
    [(0xffff0feff0ffbf0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100000400,
     True.intro⟩

public theorem win_3_100000800 : Winning 31 0x3 0x100000800 :=
  nodePacked 21 2 false
    [(0x4ffff0feff8ff7f0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100000808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100100800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100400800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100000800,
     True.intro⟩

public theorem win_3_100001000 : Winning 31 0x3 0x100001000 :=
  nodePacked 21 2 false
    [(0xffff0feff8feff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100001008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100001000,
     True.intro⟩

public theorem win_3_100002000 : Winning 31 0x3 0x100002000 :=
  nodePacked 21 2 false
    [(0x4fffd0fedf8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_100402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_40100002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_80100002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000000100002000,
     True.intro⟩

end TicTacToe.Qubic
