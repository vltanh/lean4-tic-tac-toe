module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3_400000200000 : Winning 31 0x3 0x400000200000 :=
  nodePacked 12 2 false
    [(0xffffbfffffdf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_400000200104),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000204000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000208000,
     True.intro⟩

public theorem win_3_400002000000 : Winning 31 0x3 0x400002000000 :=
  nodePacked 48 2 false
    [(0xfff4bff0fdf0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_400002000008000,
     True.intro⟩

public theorem win_3_400020000000 : Winning 31 0x3 0x400020000000 :=
  nodePacked 21 2 false
    [(0x4fff91bbdf0fdff0, .force 63 42 (.force 41 61 (.force 3 2 (.force 22 60 (.fork 23 20 43))))),
    (0x200000002000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4400800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000400020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000400020000000,
     True.intro⟩

public theorem win_3_400100000000 : Winning 31 0x3 0x400100000000 :=
  nodePacked 21 2 false
    [(0xfffb1feff0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400100000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400100100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_400100400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_420100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_440100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_480100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000400100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000400100000000,
     True.intro⟩

public theorem win_3_402000000000 : Winning 31 0x3 0x402000000000 :=
  nodePacked 21 2 false
    [(0xfffb1dfff0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1000001200800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_402000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_422000000000,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_208021_8800000000000408),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_482000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000402000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000402000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000402000000000,
     True.intro⟩

public theorem win_3_800000000100 : Winning 31 0x3 0x800000000100 :=
  nodePacked 21 2 false
    [(0xfff71ffff0ffef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_840000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000800000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000800000000100,
     True.intro⟩

public theorem win_3_800000002000 : Winning 31 0x3 0x800000002000 :=
  nodePacked 21 2 false
    [(0xfff51ffdf0fdff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x200020000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_840000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000800000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000800000002000,
     True.intro⟩

public theorem win_3_800000200000 : Winning 31 0x3 0x800000200000 :=
  nodePacked 48 2 false
    [(0xfff07ff0ffd8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000201000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000200080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4000000000208000,
     True.intro⟩

public theorem win_3_800002000000 : Winning 31 0x3 0x800002000000 :=
  nodePacked 21 2 false
    [(0xfff71fffd0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008080_1004000010800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800002400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_840002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000800002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000800002000000,
     True.intro⟩

public theorem win_3_800020000000 : Winning 31 0x3 0x800020000000 :=
  nodePacked 21 2 false
    [(0xfff50ffdf8fdff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_840020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000800020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000800020000000,
     True.intro⟩

public theorem win_3_800100000000 : Winning 31 0x3 0x800100000000 :=
  nodePacked 21 2 false
    [(0xfff71deff0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000002000800000, .force 42 63 (.force 3 2 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800100000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800100100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_800100400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_820100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_840100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_880100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000800100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000800100000000,
     True.intro⟩

public theorem win_3_802000000000 : Winning 31 0x3 0x802000000000 :=
  nodePacked 42 2 false
    [(0x4fef70df7f8f7f70, .force 3 2 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000080, .force 3 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [2, 3, 15, 20, 21, 22, 31, 40, 41, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_84000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_84000008,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_84008000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_10084000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_40084000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_20084000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_800084000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_84100000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_84400000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_84800000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_1000000084000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000084000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_8000000084000000,
     True.intro⟩

public theorem win_3_1000000002000 : Winning 31 0x3 0x1000000002000 :=
  nodePacked 21 2 false
    [(0xffef0ffff0fdff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1040000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1001000000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8001000000002000,
     True.intro⟩

public theorem win_3_1000020000000 : Winning 31 0x3 0x1000020000000 :=
  nodePacked 21 2 false
    [(0xffef0ffdf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1001000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8001000020000000,
     True.intro⟩

public theorem win_3_2000000002000 : Winning 31 0x3 0x2000000002000 :=
  nodePacked 21 2 false
    [(0xffdf0dffd0fdff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 25, 37, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000000002000,
     True.intro⟩

public theorem win_3_2000000004000 : Winning 31 0x3 0x2000000004000 :=
  nodePacked 21 2 false
    [(0x4dddf1ffff0fbbb0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x440, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x220000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000000004000,
     True.intro⟩

public theorem win_3_2000000008000 : Winning 31 0x3 0x2000000008000 :=
  nodePacked 21 2 false
    [(0xffdf0ffff0f7ff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000000008000,
     True.intro⟩

public theorem win_3_2000010000000 : Winning 31 0x3 0x2000010000000 :=
  nodePacked 21 2 false
    [(0xdddf0ffef8ffff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x220000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000010000000,
     True.intro⟩

public theorem win_3_2000020000000 : Winning 31 0x3 0x2000020000000 :=
  nodePacked 21 2 false
    [(0xffdf0ffdf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000020000000,
     True.intro⟩

public theorem win_3_2000040000000 : Winning 31 0x3 0x2000040000000 :=
  nodePacked 21 2 false
    [(0xffdf0ffbf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000040000000,
     True.intro⟩

public theorem win_3_2000080000000 : Winning 31 0x3 0x2000080000000 :=
  nodePacked 21 2 false
    [(0x4dddf1ff7f0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x220000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002000080000000,
     True.intro⟩

public theorem win_3_2100000000000 : Winning 31 0x3 0x2100000000000 :=
  nodePacked 21 2 false
    [(0xffde0ffff0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2100000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2120000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2140000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2180000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002100000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002100000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002100000000000,
     True.intro⟩

public theorem win_3_2200000000000 : Winning 31 0x3 0x2200000000000 :=
  nodePacked 21 2 false
    [(0xffdd0ffff0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2200000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2200000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2200000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2200000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2220000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2240000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2280000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002200000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002200000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002200000000000,
     True.intro⟩

public theorem win_3_2400000000000 : Winning 31 0x3 0x2400000000000 :=
  nodePacked 21 2 false
    [(0xdddb1ffff0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x220000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2400000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2420000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2440000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2480000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002400000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002400000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002400000000000,
     True.intro⟩

public theorem win_3_2800000000000 : Winning 31 0x3 0x2800000000000 :=
  nodePacked 21 2 false
    [(0xddd71ffff0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x220000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2800000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2800000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2800000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2800000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2820000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2840000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2880000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1002800000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002800000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8002800000000000,
     True.intro⟩

public theorem win_3_4000020000000 : Winning 31 0x3 0x4000020000000 :=
  nodePacked 21 2 false
    [(0xffbf0fbdf0bfff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x400040000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1004000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8004000020000000,
     True.intro⟩

public theorem win_3_8000020000000 : Winning 31 0x3 0x8000020000000 :=
  nodePacked 21 2 false
    [(0xff7f0ffdf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1008000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008000020000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_8008000020000004),
     True.intro⟩

public theorem win_3_10000020000000 : Winning 31 0x3 0x10000020000000 :=
  nodePacked 21 2 false
    [(0xfefd1ffdf0fdff0, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x200000002000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_10080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1010000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8010000020000000,
     True.intro⟩

public theorem win_3_20000020000000 : Winning 31 0x3 0x20000020000000 :=
  nodePacked 21 2 false
    [(0xfdff0ffdf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000020400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000020000000,
     True.intro⟩

public theorem win_3_20000040000000 : Winning 31 0x3 0x20000040000000 :=
  nodePacked 21 2 false
    [(0xfdff0ffbf0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000040000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000040100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000040400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000040000000,
     True.intro⟩

public theorem win_3_20000080000000 : Winning 31 0x3 0x20000080000000 :=
  nodePacked 21 2 false
    [(0xfdff0ff7f0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000080000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000080000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000080100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20020080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20040080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20080080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020000080000000,
     True.intro⟩

public theorem win_3_20100000000000 : Winning 31 0x3 0x20100000000000 :=
  nodePacked 21 2 false
    [(0xfdfe0ffff0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x800000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20100000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20120000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20140000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20180000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020100000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020100000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020100000000000,
     True.intro⟩

public theorem win_3_20200000000000 : Winning 31 0x3 0x20200000000000 :=
  nodePacked 21 2 false
    [(0xfdfd0ffff0ffff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20200000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20200000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20200000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20200000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20220000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20240000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20280000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020200000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020200000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020200000000000,
     True.intro⟩

public theorem win_3_20400000000000 : Winning 31 0x3 0x20400000000000 :=
  nodePacked 21 2 false
    [(0xdddb0ffff8ffff0, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x202000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20400000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20420000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20440000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20480000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020400000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020400000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_8020400000000000,
     True.intro⟩

public theorem win_3_20800000000000 : Winning 31 0x3 0x20800000000000 :=
  nodePacked 21 2 false
    [(0xddd71ffff0ffff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x202000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20800000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20820000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20840000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20880000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1020800000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020800000000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_8020800000000004),
     True.intro⟩

public theorem win_3_1000000000000100 : Winning 31 0x3 0x1000000000000100 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000000900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000040100,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_1000000000080104),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000001000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000002000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000004000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000020000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000000100000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000101000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000102000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000104000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000108000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000010000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000020000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000040000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000080000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000100000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000200000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000400000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_1000800000000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000100008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000110000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000120000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000140000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000000180000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000100100000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000200100000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000400100000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_1000800100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_5000000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_9000000000000100,
     True.intro⟩

public theorem win_3_1000000000200000 : Winning 31 0x3 0x1000000000200000 :=
  nodePacked 15 2 false
    [(0xefffffffffdf0100, .force 3 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000001,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000400,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000100,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000000010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100a_8000020000002000,
     True.intro⟩

public theorem win_3_2000000000000004 : Winning 31 0x3 0x2000000000000004 :=
  nodePacked 42 3 false
    []
    [3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 20, 21, 22, 23, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 43, 44, 56, 45, 57, 46, 58, 47, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_400000000000000a,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000102,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000102,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000402,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000402,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000202,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000202,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000802,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000802,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000012,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000042,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000042,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000022,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000000082,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000000082,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000001002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000001002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000004002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000004002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000002002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000002002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000008002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000000008002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000010000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000040000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000020000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000080000000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000001000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000001000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000004000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000004000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000002000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000002000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000008000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000008000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000100000000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000100000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000400000000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000400000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000200000000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000200000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000800000000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000800000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000100002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000400002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000000800002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000010000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000010000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000040000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000040000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000020000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000020000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_4000000080000002,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_200005_4000000080000002,
     moveForcesPacked 63 21 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2004048000_1020240000000),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_6000000000000002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200005_c000000000000002,
     True.intro⟩

public theorem win_3_2000000000000008 : Winning 31 0x3 0x2000000000000008 :=
  nodePacked 12 2 false
    []
    [2, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000003000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000005000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000001800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000009000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000101000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000001001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000010001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000021000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000020001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000041000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000401000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000004001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000040001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000081000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000000801000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000008001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000080001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000100001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80001000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80010000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80100000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000200001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80002000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80020000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80200000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000400001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80004000001000,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1d_80040000001002),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80008000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80800000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_81000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_90000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_180000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_1080000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_82000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_a0000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_2080000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_84000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_c0000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_480000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_4080000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_88000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_880000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_8080000000001000,
     True.intro⟩

public theorem win_3_2000000000000010 : Winning 31 0x3 0x2000000000000010 :=
  nodePacked 21 2 false
    []
    [2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000090,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000010010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000010800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000001010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000002010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000004010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000008010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000000010,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1028000000400),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000012000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000014000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000018000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000010010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000020010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000040010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000080010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000100000010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000200000010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000400000010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000800000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000000000010,
     True.intro⟩

public theorem win_3_2000000000000040 : Winning 31 0x3 0x2000000000000040 :=
  nodePacked 48 2 false
    [(0xdff4fff0fff0bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 10, 14, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80010001000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_180000001000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000000040014),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80000001008000,
     True.intro⟩

public theorem win_3_2000000000000400 : Winning 31 0x3 0x2000000000000400 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000000c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000040400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000200000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000400000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000400000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000401000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000402000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000404000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000408000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000400001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000400002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000400004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000400008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000410000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000420000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000440000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000480000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000100400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000200400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000400400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000800400000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000000000400,
     True.intro⟩

public theorem win_3_2000000000000800 : Winning 31 0x3 0x2000000000000800 :=
  nodePacked 48 2 false
    [(0xdff4fff0fff0f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000001000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000800000014),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000000200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2000000800000104),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_80100000008000,
     True.intro⟩

public theorem win_3_2000000000001000 : Winning 31 0x3 0x2000000000001000 :=
  nodePacked 48 2 false
    [(0xdff4fff0fff0eff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000001000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2001000000000014),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000000200,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2001000000000104),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_81000000008000,
     True.intro⟩

public theorem win_3_2000000000002000 : Winning 31 0x3 0x2000000000002000 :=
  nodePacked 48 2 false
    [(0xdff4dff0dff0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 29, 32, 33, 34, 35, 45, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000001000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2002000000000014),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_b0000000000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_2002000000000104),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_d0000000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_90000000008000,
     True.intro⟩

public theorem win_3_2000000000004000 : Winning 31 0x3 0x2000000000004000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000004800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000000c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000014000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000024000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000044000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000084000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000200004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000400004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000800004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004000000004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004000000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004000010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004200000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2004800000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000000004000,
     True.intro⟩

public theorem win_3_2000000000008000 : Winning 31 0x3 0x2000000000008000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008010,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000008400,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000000008804),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1004000400400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_200000000000c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000018000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000000028004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000088000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001008000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000000002008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020008000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_801000002000400),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_100000a000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000200008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000400008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000800008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001000008000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000002000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000008000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1000000400404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000008000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1000000440400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008000000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008000010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008200000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2008800000000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1040000400400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_a000000000008004),
     True.intro⟩

public theorem win_3_2000000000100000 : Winning 31 0x3 0x2000000000100000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 22, 23, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 42, 43, 44, 56, 45, 57, 46, 58, 47, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000100800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000100800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000101000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000102000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000104000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000104000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000108000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000500000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000900000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000001100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000002100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000004100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000008100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000010100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000020100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000040100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000080100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000100000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000200000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000400000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000800000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000000000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000000100000,
     True.intro⟩

public theorem win_3_2000000000400000 : Winning 31 0x3 0x2000000000400000 :=
  nodePacked 12 2 false
    [(0x80, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x9fbffbbfffbf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 38, 42, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000002008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80020002000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040002000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_280000002000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_880000002000000,
     True.intro⟩

public theorem win_3_2000000000800000 : Winning 31 0x3 0x2000000000800000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 20, 22, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 42, 43, 44, 56, 45, 57, 46, 58, 47, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000800800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000800800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000801000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000802000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000900000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000000c00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000001800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000001800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000002800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000004800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000004800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000008800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000008800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000020800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000020800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000040800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100000800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000100000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200000800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000200000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400000800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000400000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800000800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2000800000800000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1040080000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000800000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_a000000000800004),
     True.intro⟩

public theorem win_3_2000000004000000 : Winning 31 0x3 0x2000000004000000 :=
  nodePacked 25 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_28000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8002000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000100400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000410,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_18000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8001000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000800400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000480,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_88000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8008000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000400400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000440,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_48000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8004000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000020400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000402,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_a000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000200000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000010400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000401,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_9000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000100000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000080400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000800000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000040400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000404,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_c000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000400000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000020000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000002400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_2008000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8200000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000010000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000001400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_1008000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8100000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000080000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000008400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8008000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8800000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000040000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000004400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_4008000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8400000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000002000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000600,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_208000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8020000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000001000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000500,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_108000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8010000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000008000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000000000c00,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_808000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8080000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8000004000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_408000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200028_8040000000400,
     True.intro⟩

public theorem win_3_2000000010000000 : Winning 31 0x3 0x2000000010000000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000011000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000012000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000014000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000018000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000030000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000050000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000090000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000110000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000210000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000410000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000810000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010000010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010200000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2010800000000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_10c0000000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000010000000,
     True.intro⟩

public theorem win_3_2000000040000000 : Winning 31 0x3 0x2000000040000000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040004000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_801000002000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000040800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000041000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000042000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000044000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000048000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000050000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000060000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000c0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000140000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000240000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000440000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000840000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040000040000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2040000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2040100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2040200000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2040400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2040800000000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_801040000000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000040000000,
     True.intro⟩

public theorem win_3_2000000080000000 : Winning 31 0x3 0x2000000080000000 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080004000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_100000a000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000080800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000081000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000082000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000084000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000088000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000090000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000a0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_20000000c0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000180000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000280000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000480000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000000880000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000001080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000002080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000004080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000008080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000010080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000020080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000040080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000080080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000100080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000200080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000400080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2000800080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2001000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2002000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2004000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2008000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2010000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2020000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2040000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_2080000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080100000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080200000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200003_2080800000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_3000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_a000000080000000,
     True.intro⟩

public theorem win_3_2000010000000000 : Winning 31 0x3 0x2000010000000000 :=
  nodePacked 5 2 false
    [(0xdfffdeffdfff4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 3 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x200020000000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [2, 3, 4, 6, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_2000010000008000,
     True.intro⟩

public theorem win_3_2000040000000000 : Winning 31 0x3 0x2000040000000000 :=
  nodePacked 12 2 false
    [(0x80, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x9ffffbffffbf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000100,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1d_80040000001002),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80040002000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_6000040000000004),
     True.intro⟩

public theorem win_3_2000080000000000 : Winning 31 0x3 0x2000080000000000 :=
  nodePacked 12 2 false
    [(0x800000008000080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0xd7fff7fff7ff4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80400000008000,
     True.intro⟩

public theorem win_3_2000100000000000 : Winning 31 0x3 0x2000100000000000 :=
  nodePacked 12 2 false
    [(0x80, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0xdfffefffffff4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80000800008000,
     True.intro⟩

public theorem win_3_2000400000000000 : Winning 31 0x3 0x2000400000000000 :=
  nodePacked 12 2 false
    [(0x80, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0xdfffbfffffff4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_80080000008000,
     True.intro⟩

public theorem win_3_2000800000000000 : Winning 31 0x3 0x2000800000000000 :=
  nodePacked 48 2 false
    [(0xdff47770fff0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x88000080000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [2, 3, 16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000001000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000000080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_19_4080000000008000,
     True.intro⟩

public theorem win_3_3000000000000000 : Winning 31 0x3 0x3000000000000000 :=
  nodePacked 63 2 false
    []
    [2, 3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 20, 21, 22, 23, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 42, 43, 44, 56, 45, 57, 46, 58, 47, 59, 62] (by decide +kernel)
    ⟨moveForcesPacked 42 21 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2004048000_1020240000000),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000200400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_48000000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_48000000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000000480,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000000480,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_80040000000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_80040000000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000800400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000800400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40200000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40200000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000000402,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000000402,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_2040000000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_2040000000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000020400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000020400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_44000000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_44000000400,
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1040000000440),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_1040000000440),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40040000000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40040000000400,
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1040000400400),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_1040000400400),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_840000000400,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20040000008400),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_8020040000000400),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_1040080000400),
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40800000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40800000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000000408,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000000408,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_8040000000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_8040000000400,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004200020_20040000080400),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20040000080400),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_10c0000000400),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_10c0000000400),
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000000c00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000000c00,
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004008020_801040000000400),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_801040000000400),
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40008000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40008000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40100000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000000401,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_21040000000400),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200020_20040000010400),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40400000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40400000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000000404,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000000404,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_4040000000400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_4040000000400,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000020_40000040400,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2004000020_40000040400,
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008020_401040000000400),
     True.intro⟩

public theorem win_3_4000000000000100 : Winning 31 0x3 0x4000000000000100 :=
  nodePacked 21 2 false
    [(0xffff0ffff8ffef0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000000108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000040000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_5000000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_c000000000000100,
     True.intro⟩

public theorem win_3_4000000000002000 : Winning 31 0x3 0x4000000000002000 :=
  nodePacked 21 2 false
    [(0xfffd0ffdf8fdff0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 29, 41, 42, 43, 45, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000000402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000000020002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000020000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000040000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000080000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_4000200000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_5000000000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200003_6000000000002000,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200421_400040000008040),
     True.intro⟩

public theorem win_3_4000000000200000 : Winning 31 0x3 0x4000000000200000 :=
  nodePacked 12 2 false
    [(0xbffffbffff9f0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0x4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 15, 22, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000204000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000200080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000000208000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19_800000002200000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100b_4000040000200004),
     True.intro⟩

end TicTacToe.Qubic
