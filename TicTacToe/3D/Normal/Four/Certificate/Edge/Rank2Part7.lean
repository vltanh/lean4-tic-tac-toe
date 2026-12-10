module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_401000000000000 : Winning 31 0x21 0x401000000000000 :=
  nodePacked 3 1 false
    [(0x7bdeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_208000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000000004,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_401000000000014),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_421000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8401000000000000,
     True.intro⟩

public theorem win_21_402000000000000 : Winning 31 0x21 0x402000000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xfbfdffffffff2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_280000000000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_410000000008000,
     True.intro⟩

public theorem win_21_408000000000000 : Winning 31 0x21 0x408000000000000 :=
  nodePacked 3 1 false
    [(0x8008004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfbf7ff7ff7ff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_201000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_201000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000008000,
     True.intro⟩

public theorem win_21_800000000010000 : Winning 31 0x21 0x800000000010000 :=
  nodePacked 12 1 false
    [(0xf7fffbfffdfe0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x40002004080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_4000000000010400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_4000000000018004),
     True.intro⟩

public theorem win_21_800000100000000 : Winning 31 0x21 0x800000100000000 :=
  nodePacked 37 1 false
    [(0x73de7bde7bde7bde, .force 21 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000000000000, .force 21 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 21, 26, 31, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_2000400000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_420000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_400000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_400000800001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_1000400000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_410000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000400000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_480000800000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208021_8004000080000400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_400000800004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_440000800000,
     True.intro⟩

public theorem win_21_800000400000000 : Winning 31 0x21 0x800000400000000 :=
  nodePacked 21 1 false
    [(0x73de7bdafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80420000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80400000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1080400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80400000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80480000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80400000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80400000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80440000000000,
     True.intro⟩

public theorem win_21_800000800000000 : Winning 31 0x21 0x800000800000000 :=
  nodePacked 21 1 false
    [(0x73de7bd6fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000408000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_428000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_408000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000408000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_408000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000408000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_488000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_408000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_408000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_448000000000,
     True.intro⟩

public theorem win_21_800004000000000 : Winning 31 0x21 0x800004000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xf7f7ffbffdff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000000010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_800004000000042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000008000,
     True.intro⟩

public theorem win_21_800010000000000 : Winning 31 0x21 0x800010000000000 :=
  nodePacked 3 1 false
    [(0xf7fffeffffff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010000008000,
     True.intro⟩

public theorem win_21_800020000000000 : Winning 31 0x21 0x800020000000000 :=
  nodePacked 21 1 false
    [(0x73de79df7bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000008008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000408000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000008004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440000008000,
     True.intro⟩

public theorem win_21_800100000000000 : Winning 31 0x21 0x800100000000000 :=
  nodePacked 21 1 false
    [(0x73de6bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400008100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000400008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400008000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000400008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_480008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400008400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400008000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_440008000000,
     True.intro⟩

public theorem win_21_c00000000000000 : Winning 31 0x21 0xc00000000000000 :=
  nodePacked 21 1 false
    [(0x70567bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x88000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 56, 57, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000420000000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000400000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000400000000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000400000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000440000000000,
     True.intro⟩

public theorem win_21_8000000000010000 : Winning 31 0x21 0x8000000000010000 :=
  nodePacked 3 1 false
    [(0x7ffffffffffe0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000018000,
     True.intro⟩

public theorem win_21_8000000100000000 : Winning 31 0x21 0x8000000100000000 :=
  nodePacked 3 1 false
    [(0x7ffffffeffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000100008000,
     True.intro⟩

public theorem win_21_8000000400000000 : Winning 31 0x21 0x8000000400000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x800080004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x7fff7ffb7fff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400000400,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_8000000400001002),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000400008000,
     True.intro⟩

public theorem win_21_8000000800000000 : Winning 31 0x21 0x8000000800000000 :=
  nodePacked 3 1 false
    [(0x7ffffff7ffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000800008000,
     True.intro⟩

public theorem win_21_8000004000000000 : Winning 31 0x21 0x8000004000000000 :=
  nodePacked 12 1 false
    [(0x804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x7fffffbfffff2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000020000000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_8000000208200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000020000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000020000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000020000000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_8000000200600),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_8000020000000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_8000020000008004),
     True.intro⟩

public theorem win_21_8400000000000000 : Winning 31 0x21 0x8400000000000000 :=
  nodePacked 3 1 false
    [(0x800080004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x7bde7fff7fff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_208000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8401000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8420000000000000,
     True.intro⟩

public theorem win_28_1000000000001 : Winning 31 0x28 0x1000000000001 :=
  nodePacked 12 1 false
    []
    [1, 4, 2, 8, 6, 9, 7, 13, 10, 11, 14, 15, 16, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000000003,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000000003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000000005,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000000005,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000000081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000000081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000000401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000000801,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000000801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000020001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000040001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000040001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000080001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000200001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000400001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000400001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000800001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000800001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000004000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000008000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000008000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000080000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000200000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000200000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000400000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000800000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000800000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1002000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1004000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1004000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1008000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1008000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1040000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1080000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1080000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1800000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_3000000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_3000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_5000000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_5000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_9000000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_9000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_21000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_41000000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_41000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_81000000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_81000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_401000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_801000000000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_801000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_8001000000000001,
     True.intro⟩

public theorem win_28_1000000000002 : Winning 31 0x28 0x1000000000002 :=
  nodePacked 15 0 false
    [(0x100, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0xfffeffffffff0000, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2)))))]
    [0, 2, 4, 6, 7, 9, 10, 11, 12, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000008080,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000880,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000000284),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000280,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000082,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_80000000000000c0,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2b_8000000000000484),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000084,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000001080,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000090,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000180,
     True.intro⟩

public theorem win_28_1000000000004 : Winning 31 0x28 0x1000000000004 :=
  nodePacked 15 0 false
    [(0xfffefffefffe0010, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14)))))]
    [0, 1, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000008800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000880,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000802,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000004800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000804,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000001800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000810,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000000900,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000800000000800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000080000800,
     True.intro⟩

public theorem win_28_1000000000010 : Winning 31 0x28 0x1000000000010 :=
  nodePacked 0 1 false
    []
    [1, 2, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000000284),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000090,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000080010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000008000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000080000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000200000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1002000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1040000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1080000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1200000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1800000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_9000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_201000000000010,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_401000000000014),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8001000000000010,
     True.intro⟩

public theorem win_28_1000000000040 : Winning 31 0x28 0x1000000000040 :=
  nodePacked 41 0 false
    []
    [0, 1, 2, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000001400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000410,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000500,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000004400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000404,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000002400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000420,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000600,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000402,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000008400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000480,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000c00,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000408,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000100000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000001000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000010000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000100000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000400000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000004000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000040000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000400000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000200000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000002000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000020000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000200000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000800000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000008000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000080000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000800000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000010000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000100400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000001000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000010400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000040000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000400400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000004000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000040400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000020000400,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008040_9020000000400),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000020400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000080000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000800400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000008000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000080400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1010000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1100000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1001000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_5000000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1040000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1400000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1004000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_3000000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1020000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1200000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1002000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_9000000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1080000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1800000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1008000000000400,
     True.intro⟩

public theorem win_28_1000000000080 : Winning 31 0x28 0x1000000000080 :=
  nodePacked 0 1 false
    [(0x4000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffffffff0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [1, 2, 4, 6, 8, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000090,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10000000000c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000008080,
     True.intro⟩

public theorem win_28_1000000000100 : Winning 31 0x28 0x1000000000100 :=
  nodePacked 0 1 false
    [(0x4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffeffffffff0000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [1, 2, 4, 6, 7, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000110,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000008100,
     True.intro⟩

public theorem win_28_1000000000200 : Winning 31 0x28 0x1000000000200 :=
  nodePacked 0 1 false
    []
    [1, 2, 4, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000020200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000040200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000080200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000200200,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000200600),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000008000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000080000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000200000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000200,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8004000000600),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1040000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1080000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1200000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1800000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_9000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_201000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000200,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_104b_9000000000000224)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8001000000000200,
     True.intro⟩

public theorem win_28_1000000000400 : Winning 31 0x28 0x1000000000400 :=
  nodePacked 41 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000001200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000210,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000300,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000004200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000600,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000204,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000002200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000220,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000202,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000008200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000280,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000a00,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000000208,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000100000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000001000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000010000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000100000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000400000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000004000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000040000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000400000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000200000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000002000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000020000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000200000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000800000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000008000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000080000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000800000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000010000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000100200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000001000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000010200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000040000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000400200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000004000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000040200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000020000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000002000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000020200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000080000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000800200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000008000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1000000000080200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1010000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1100000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1001000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_5000000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1040000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1400000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1004000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_3000000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1020000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1200000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1002000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_9000000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1080000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1800000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200041_1008000000000200,
     True.intro⟩

public theorem win_28_1000000000800 : Winning 31 0x28 0x1000000000800 :=
  nodePacked 0 1 false
    [(0xfffeffdffbff2000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 8, 9, 10, 12, 14, 15, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000000c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1002000000800,
     True.intro⟩

public theorem win_28_1000000001000 : Winning 31 0x28 0x1000000001000 :=
  nodePacked 0 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000001800,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_800000000c200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_800000000a204)),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10b1_1000000008148)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000101000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000408200),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000208200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000008001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000080001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000200001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8004000008200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1040000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1080000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1200000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1800000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_9000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_201000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001000000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_1008000000008200),
     True.intro⟩

public theorem win_28_1000000002000 : Winning 31 0x28 0x1000000002000 :=
  nodePacked 0 1 false
    [(0xfffeffdffbff0800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 8, 9, 10, 12, 14, 15, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000002400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_800000000c200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004002000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8004000004200),
     True.intro⟩

public theorem win_28_1000000004000 : Winning 31 0x28 0x1000000004000 :=
  nodePacked 0 1 false
    [(0x1001000080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffeffeff0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000004800,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_800000000a204)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100000000c000,
     True.intro⟩

public theorem win_28_1000000008000 : Winning 31 0x28 0x1000000008000 :=
  nodePacked 12 0 false
    []
    [0, 1, 4, 2, 8, 6, 9, 7, 13, 10, 11, 14, 16, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008001,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1068_1000000008202),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1068_1000000008202),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000008800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000028000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000048000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000088000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000088000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000408000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000000808000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000000808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000008008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000200008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000200008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000400008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000400008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1000800008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1000800008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1004000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1008000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1040000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1080000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_1080000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_1800000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_3000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_3000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_5000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_5000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_9000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_9000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_21000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_41000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_41000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_81000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_81000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_401000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_801000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_801000000008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1028_8001000000000001,
     True.intro⟩

public theorem win_28_1000000010000 : Winning 31 0x28 0x1000000010000 :=
  nodePacked 0 1 false
    [(0xfffefffffffe0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000018000,
     True.intro⟩

public theorem win_28_1000000020000 : Winning 31 0x28 0x1000000020000 :=
  nodePacked 0 1 false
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

public theorem win_28_1000000040000 : Winning 31 0x28 0x1000000040000 :=
  nodePacked 0 1 false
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

public theorem win_28_1000000080000 : Winning 31 0x28 0x1000000080000 :=
  nodePacked 15 0 false
    [(0xfffefffffff70002, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000800000010,
     True.intro⟩

public theorem win_28_1000000100000 : Winning 31 0x28 0x1000000100000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffffffef0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000800204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000100010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_1000000100042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000100200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000108000,
     True.intro⟩

public theorem win_28_1000000200000 : Winning 31 0x28 0x1000000200000 :=
  nodePacked 0 1 false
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

public theorem win_28_1000000400000 : Winning 31 0x28 0x1000000400000 :=
  nodePacked 15 0 false
    [(0xfffeffffffbf0002, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2b_8000020000008004),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000020000000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000020000000002,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000200600),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000020000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000020000000004,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8000000208200),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000020000000010,
     True.intro⟩

public theorem win_28_1000000800000 : Winning 31 0x28 0x1000000800000 :=
  nodePacked 0 1 false
    [(0xfffeffffff7f0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000808000,
     True.intro⟩

public theorem win_28_1000001000000 : Winning 31 0x28 0x1000001000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffeffeff0100, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000001008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001001000000,
     True.intro⟩

public theorem win_28_1000002000000 : Winning 31 0x28 0x1000002000000 :=
  nodePacked 0 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0xfffefffffdff4000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000002008000,
     True.intro⟩

public theorem win_28_1000008000000 : Winning 31 0x28 0x1000008000000 :=
  nodePacked 15 0 false
    [(0x2, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0xfffefffef7fe0014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x100014100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400000004,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2d_8000000400001002),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000400000010,
     True.intro⟩

public theorem win_28_1000010000000 : Winning 31 0x28 0x1000010000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffffefff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000010008000,
     True.intro⟩

public theorem win_28_1000020000000 : Winning 31 0x28 0x1000020000000 :=
  nodePacked 0 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2004004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffeffdfdbff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000020008000,
     True.intro⟩

public theorem win_28_1000040000000 : Winning 31 0x28 0x1000040000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffffbfff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000040008000,
     True.intro⟩

public theorem win_28_1000080000000 : Winning 31 0x28 0x1000080000000 :=
  nodePacked 15 0 false
    [(0xfffeffff7fff0002, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000100000010,
     True.intro⟩

public theorem win_28_1000100000000 : Winning 31 0x28 0x1000100000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffefffeffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100008000,
     True.intro⟩

public theorem win_28_1000200000000 : Winning 31 0x28 0x1000200000000 :=
  nodePacked 37 0 false
    []
    [0, 1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000808000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800080,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000802000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000804000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000801000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000800001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000800000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000008000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000080000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000800800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000200000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000002000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000020000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000200800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000400000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000004000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000040000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000400800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000100000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000001000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000010000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000100800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000080800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000008800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000880000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000020800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000002800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000820000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000040800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000c00000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000004800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000840000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000010800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000900000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000001800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8000000000810000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8080000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8800000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8008000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_a000000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8020000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8200000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8002000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_c000000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8040000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8400000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8004000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_9000000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8010000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8100000000800000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200028_8001000000800000,
     True.intro⟩

public theorem win_28_1000400000000 : Winning 31 0x28 0x1000400000000 :=
  nodePacked 0 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2004004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffeffdbfbff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400008000,
     True.intro⟩

public theorem win_28_1000800000000 : Winning 31 0x28 0x1000800000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffefff7ffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800008000,
     True.intro⟩

public theorem win_28_1001000000000 : Winning 31 0x28 0x1001000000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffeffeff0100, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001001000000,
     True.intro⟩

public theorem win_28_1002000000000 : Winning 31 0x28 0x1002000000000 :=
  nodePacked 15 0 false
    [(0x102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0xfffeffdfffff4000, .force 0 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000208000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000200200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000200002,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8004000000600),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000200400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000200004,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8004000008200),
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8004000004200),
     True.intro⟩

public theorem win_28_1004000000000 : Winning 31 0x28 0x1004000000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffbfffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000008000,
     True.intro⟩

public theorem win_28_1008000000000 : Winning 31 0x28 0x1008000000000 :=
  nodePacked 0 1 false
    [(0xfffeff7fffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1008000008000,
     True.intro⟩

public theorem win_28_1010000000000 : Winning 31 0x28 0x1010000000000 :=
  nodePacked 0 1 false
    [(0xfffefeffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8080000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1010000008000,
     True.intro⟩

public theorem win_28_1020000000000 : Winning 31 0x28 0x1020000000000 :=
  nodePacked 0 1 false
    [(0xfffefdffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8040000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8040000000220),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000008000,
     True.intro⟩

public theorem win_28_1080000000000 : Winning 31 0x28 0x1080000000000 :=
  nodePacked 15 0 false
    [(0x2, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0xfffef7fefffe0014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x100014100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000048000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000040200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000040002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000040040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000040400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000040004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000041000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000040010,
     True.intro⟩

public theorem win_28_1100000000000 : Winning 31 0x28 0x1100000000000 :=
  nodePacked 0 1 false
    [(0xfffeefffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1100000008000,
     True.intro⟩

public theorem win_28_1200000000000 : Winning 31 0x28 0x1200000000000 :=
  nodePacked 15 0 false
    [(0x102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0xfffedfffffff4000, .force 0 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2b_8000000000108004),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000100200,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8400000000210),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000100040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000100400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000100004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000101000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000100010,
     True.intro⟩

public theorem win_28_1400000000000 : Winning 31 0x28 0x1400000000000 :=
  nodePacked 0 1 false
    [(0xfffebfffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000008000,
     True.intro⟩

public theorem win_28_1800000000000 : Winning 31 0x28 0x1800000000000 :=
  nodePacked 15 0 false
    [(0xfffe7fffffff0002, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000018000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000010200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000010002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000010040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000010400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000010004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000011000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8000000000010010,
     True.intro⟩

public theorem win_28_3000000000000 : Winning 31 0x28 0x3000000000000 :=
  nodePacked 0 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0xfff0ffffffff4000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_3000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_7000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_b000000000000,
     True.intro⟩

public theorem win_28_5000000000000 : Winning 31 0x28 0x5000000000000 :=
  nodePacked 0 1 false
    [(0xfff0fffbfffb0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400042800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_7000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d000000000000,
     True.intro⟩

end TicTacToe.Qubic
