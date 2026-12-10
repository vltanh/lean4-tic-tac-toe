module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_800000800 : Winning 31 0x21 0x800000800 :=
  nodePacked 21 1 false
    [(0x7fde7bd77bde70de, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x300, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000208000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_228000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_208000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000208000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_208000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000208000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_288000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_208000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_208000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_248000000000,
     True.intro⟩

public theorem win_21_800001000 : Winning 31 0x21 0x800001000 :=
  nodePacked 21 1 false
    [(0x7bde7bd6fbde6bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000002008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000002008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008400000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1000400200800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42008000000,
     True.intro⟩

public theorem win_21_800002000 : Winning 31 0x21 0x800002000 :=
  nodePacked 21 1 false
    [(0x7fde7bd6fbde5bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_208100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_208000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_208400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_208000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40208000000,
     True.intro⟩

public theorem win_21_800004000 : Winning 31 0x21 0x800004000 :=
  nodePacked 3 1 false
    [(0xfffffff7ffff0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000c000,
     True.intro⟩

public theorem win_21_800008000 : Winning 31 0x21 0x800008000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_228000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20018000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_20009000004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_128000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_828000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20808000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000c000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_428000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20408000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60008000000,
     True.intro⟩

public theorem win_21_800010000 : Winning 31 0x21 0x800010000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffff7fffe4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800018000,
     True.intro⟩

public theorem win_21_800080000 : Winning 31 0x21 0x800080000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffffff7fff72800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800080002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800080004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800080010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800080040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800080200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800088000,
     True.intro⟩

public theorem win_21_800400000 : Winning 31 0x21 0x800400000 :=
  nodePacked 21 1 false
    [(0x7bde7bd77b9e7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8001008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8401000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008001000,
     True.intro⟩

public theorem win_21_800800000 : Winning 31 0x21 0x800800000 :=
  nodePacked 21 1 false
    [(0x7fde7bd77b5e7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8400100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008000100,
     True.intro⟩

public theorem win_21_802000000 : Winning 31 0x21 0x802000000 :=
  nodePacked 21 1 false
    [(0x7bde7bd779de7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000101000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000008000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000001008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000008000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000401000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000001004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_48000001000,
     True.intro⟩

public theorem win_21_804000000 : Winning 31 0x21 0x804000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffff7fbff0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804008000,
     True.intro⟩

public theorem win_21_808000000 : Winning 31 0x21 0x808000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd773de7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000108000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_128000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000108000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000108000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_188000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_148000000000,
     True.intro⟩

public theorem win_21_810000000 : Winning 31 0x21 0x810000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd6ebde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000001008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000001008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41008000000,
     True.intro⟩

public theorem win_21_820000000 : Winning 31 0x21 0x820000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd75bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40108000000,
     True.intro⟩

public theorem win_21_840000000 : Winning 31 0x21 0x840000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd73bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000100008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000100008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140008000000,
     True.intro⟩

public theorem win_21_880000000 : Winning 31 0x21 0x880000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd67bde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50008000000,
     True.intro⟩

public theorem win_21_900000000 : Winning 31 0x21 0x900000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd07bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 33, 34, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8900000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8880000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080280000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000008800004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8c00000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008800000,
     True.intro⟩

public theorem win_21_a00000000 : Winning 31 0x21 0xa00000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd0fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 34, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8180000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8880000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88080000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000000a80000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000008080004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8480000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8080004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008080000,
     True.intro⟩

public theorem win_21_c00000000 : Winning 31 0x21 0xc00000000 :=
  nodePacked 21 1 false
    [(0x7fde7bd0fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 33, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88080000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000008280000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40088000000,
     True.intro⟩

public theorem win_21_1400000000 : Winning 31 0x21 0x1400000000 :=
  nodePacked 21 1 false
    [(0x7fde7bcafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80400080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080000080,
     True.intro⟩

public theorem win_21_1800000000 : Winning 31 0x21 0x1800000000 :=
  nodePacked 21 1 false
    [(0x7fde7bc6fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8400080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008000080,
     True.intro⟩

public theorem win_21_2000010000 : Winning 31 0x21 0x2000010000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xfffdffdffdfe4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000018000,
     True.intro⟩

public theorem win_21_2100000000 : Winning 31 0x21 0x2100000000 :=
  nodePacked 42 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 10, 11, 14, 15, 16, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 31, 33, 36, 34, 40, 35, 44, 38, 41, 39, 45, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_4010004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_4010004,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200800),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200800),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200008),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200008),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_4010040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_4010040,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200002),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200002),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200400),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200004),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200004),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080200001),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_104010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_404010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_404010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_204010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_204010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_804010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_804010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_40004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_4004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_4004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_80004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_80004010000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_208401_2004010020),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_8004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_8004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_800004010000,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080a00000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080a00000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000088200000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000088200000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080280000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080280000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080600000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080600000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080220000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080220000),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_4810000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_4810000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_84010000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_208401_1000004010020),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_81000080200000),
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_81000080200000),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_2000004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_2000004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_8000004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_8000004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_400000004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_40000004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_40000004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_800000004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_800000004010000,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_401000080200000),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_80000004010000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_80000004010000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_8000000004010000,
     True.intro⟩

public theorem win_21_2400000000 : Winning 31 0x21 0x2400000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x1000004004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffeffdbfbff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400008000,
     True.intro⟩

public theorem win_21_2800000000 : Winning 31 0x21 0x2800000000 :=
  nodePacked 12 1 false
    [(0x1000004000804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xfffeffd7fbff4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_80408200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_102000008000,
     True.intro⟩

public theorem win_21_4000000004 : Winning 31 0x21 0x4000000004 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde7bda, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_80020008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020008000,
     True.intro⟩

public theorem win_21_4000000008 : Winning 31 0x21 0x4000000008 :=
  nodePacked 48 1 false
    [(0x7fda7b9e7bde3bd6, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x80000000, .force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 42 47 63)))))]
    [10, 14, 15, 16, 21, 26, 32, 37, 42, 47, 50, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_404000008,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_21001_1020800000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_8000004000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_4000018,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_4200008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_4004000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_4000108,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_6000008,
     moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21101_40004000018),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_800000004000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_4004008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21001_24000008,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004210000_8040080400000),
     True.intro⟩

public theorem win_21_4000000040 : Winning 31 0x21 0x4000000040 :=
  nodePacked 21 1 false
    [(0x7b9e7b9e7b9e7b9e, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 22, 26, 37, 42, 47, 48, 53, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_b000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1040000400040),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000000000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000a000,
     True.intro⟩

public theorem win_21_4000000080 : Winning 31 0x21 0x4000000080 :=
  nodePacked 3 1 false
    [(0x4000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffbfffff0000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6)))))]
    [1, 2, 4, 6, 8, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000090,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_40000000c2),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008080,
     True.intro⟩

public theorem win_21_4000000100 : Winning 31 0x21 0x4000000100 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde7ade, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8020020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1008000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020000008,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8008000020000004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040020000000,
     True.intro⟩

public theorem win_21_4000000200 : Winning 31 0x21 0x4000000200 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde79de, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040000008000,
     True.intro⟩

public theorem win_21_4000000400 : Winning 31 0x21 0x4000000400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000000028004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000002008004),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008000020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008200000000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000002000008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000200008000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000000400404),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000018000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008010,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1004000400400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000000008000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1040000400400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000100008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000088000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_100000a000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008008,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000000008804),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008000000008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_a000000000008004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000800008000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000000440400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000048000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_801000002000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000400008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000008000,
     True.intro⟩

public theorem win_21_4000000800 : Winning 31 0x21 0x4000000800 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde73de, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8220000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8200000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1008200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8200000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8008200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8280000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8200000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8200000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8240000000000,
     True.intro⟩

public theorem win_21_4000001000 : Winning 31 0x21 0x4000001000 :=
  nodePacked 37 1 false
    [(0x7bd67b8f78de6bde, .force 21 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400001081000000, .force 21 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 21, 25, 26, 42, 47, 48, 51, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000002000008004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_22000008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_2000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_2000008001,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_1002000008000,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_1000002000008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000002000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_82000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_2000408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_2004008000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_208021_20000000400408),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_42000008000,
     True.intro⟩

public theorem win_21_4000002000 : Winning 31 0x21 0x4000002000 :=
  nodePacked 3 1 false
    [(0xfffbffbffbff0800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 8, 9, 10, 12, 14, 15, 26, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_4000002042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000002400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4008280),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4000a80),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004002000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_2002000004200),
     True.intro⟩

public theorem win_21_4000004000 : Winning 31 0x21 0x4000004000 :=
  nodePacked 3 1 false
    [(0xffbbffbffbbf0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x40000000400100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 15, 26, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004800,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_200000a204)),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4000a80),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004000004000,
     True.intro⟩

public theorem win_21_4000008000 : Winning 31 0x21 0x4000008000 :=
  nodePacked 3 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000008400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_4000008804),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10b1_20000008148)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000088000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4001008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4010008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4400008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_44000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_84000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_104000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_204000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_404000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_804000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_10004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_100004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_200004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_800004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_8000004000008004),
     True.intro⟩

public theorem win_21_4000010000 : Winning 31 0x21 0x4000010000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffffffbffffe2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000018000,
     True.intro⟩

public theorem win_21_4000080000 : Winning 31 0x21 0x4000080000 :=
  nodePacked 21 1 false
    [(0x7bde7b9efbd67bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000001008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001008000,
     True.intro⟩

public theorem win_21_4000400000 : Winning 31 0x21 0x4000400000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xffafff9fffbf2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14))))),
    (0x10002000004000, .force 8 4 (.force 10 15 (.force 9 11 (.force 1 13 (.fork 3 2 6)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 15, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20002008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200020002000000,
     True.intro⟩

public theorem win_21_4000800000 : Winning 31 0x21 0x4000800000 :=
  nodePacked 21 1 false
    [(0x7bde7b9f7b5e7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000008100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000008100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000008100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000008100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_408100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000008100,
     True.intro⟩

public theorem win_21_4004000000 : Winning 31 0x21 0x4004000000 :=
  nodePacked 12 1 false
    [(0xfffbffbffbff0004, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0x80, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 14, 15, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000002,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_104b_20000200224)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100020004000000,
     True.intro⟩

public theorem win_21_4008000000 : Winning 31 0x21 0x4008000000 :=
  nodePacked 12 1 false
    [(0xffffffbff7ff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040000004,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2d_20040000042),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20040008000,
     True.intro⟩

public theorem win_21_4010000000 : Winning 31 0x21 0x4010000000 :=
  nodePacked 21 1 false
    [(0x7bde7b9eebde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000001000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000001000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41000008000,
     True.intro⟩

public theorem win_21_4020000000 : Winning 31 0x21 0x4020000000 :=
  nodePacked 21 1 false
    [(0x7bde7b9f5bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000100008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000100008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000100008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100008000,
     True.intro⟩

public theorem win_21_4040000000 : Winning 31 0x21 0x4040000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffbfbfff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4040008000,
     True.intro⟩

public theorem win_21_4080000000 : Winning 31 0x21 0x4080000000 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde7bde, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50000008000,
     True.intro⟩

public theorem win_21_4100000000 : Winning 31 0x21 0x4100000000 :=
  nodePacked 21 1 false
    [(0x7bde7b9e7bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_908000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000808000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_1000080600000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000808004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000808000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c08000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_808004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000808000,
     True.intro⟩

public theorem win_21_4200000000 : Winning 31 0x21 0x4200000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffffffbdffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200000010,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_249_4021400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4200008000,
     True.intro⟩

public theorem win_21_4400000000 : Winning 31 0x21 0x4400000000 :=
  nodePacked 42 1 false
    [(0x7bde7b9afbde7bde, .force 15 10 (.force 21 63 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x400000000000000, .force 15 10 (.force 21 63 (.force 37 53 (.force 48 26 (.fork 32 16 47)))))]
    [10, 15, 16, 21, 26, 32, 37, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_100000a000400),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_508000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_100500000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_40000500000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_2000500000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_510000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_4500000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008021_100000a010400)),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_1000000500000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_400000000500000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200401_8000000000500000,
     True.intro⟩

public theorem win_21_4800000000 : Winning 31 0x21 0x4800000000 :=
  nodePacked 21 1 false
    [(0x7bde69977bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 41, 42, 44, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000008008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000008008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_80008008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008008000,
     True.intro⟩

public theorem win_21_5000000000 : Winning 31 0x21 0x5000000000 :=
  nodePacked 37 1 false
    [(0x7bde7b8efbde7bde, .force 21 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000100000000, .force 21 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 21, 26, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_2000000000008080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_20000008080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_108080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8081,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_1000000000008080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000008080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_80000008080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_408080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_40000008080,
     True.intro⟩

public theorem win_21_6000000000 : Winning 31 0x21 0x6000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffdff0ffdff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_6000000224)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4408200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_6000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_7000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e000000000,
     True.intro⟩

public theorem win_21_8000010000 : Winning 31 0x21 0x8000010000 :=
  nodePacked 12 1 false
    [(0xff7fff7fff7e0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x80000000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000018000,
     True.intro⟩

public theorem win_21_8100000000 : Winning 31 0x21 0x8100000000 :=
  nodePacked 21 1 false
    [(0x7fde7b5e7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_900800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000800800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000800800,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000080220000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800804),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000800800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c00800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000800800,
     True.intro⟩

public theorem win_21_8400000000 : Winning 31 0x21 0x8400000000 :=
  nodePacked 21 1 false
    [(0x7fde7b5afbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80400800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080000800,
     True.intro⟩

public theorem win_21_8800000000 : Winning 31 0x21 0x8800000000 :=
  nodePacked 21 1 false
    [(0x7fde73577bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 43, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808800000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8400800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008000800,
     True.intro⟩

public theorem win_21_c000000000 : Winning 31 0x21 0xc000000000 :=
  nodePacked 37 1 false
    [(0x7bde7b1f7bde7bde, .force 21 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 21 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 21, 26, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000000008804),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_20000008804),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_108800,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_208021_2000500400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_1000000000008800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000008800,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_80000008804),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_408800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_40000008800,
     True.intro⟩

public theorem win_21_10400000000 : Winning 31 0x21 0x10400000000 :=
  nodePacked 21 1 false
    [(0x7fde7adafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8080000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040080000000,
     True.intro⟩

public theorem win_21_10800000000 : Winning 31 0x21 0x10800000000 :=
  nodePacked 21 1 false
    [(0x7fde7ad6fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000008080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000008080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_48080000000,
     True.intro⟩

public theorem win_21_14000000000 : Winning 31 0x21 0x14000000000 :=
  nodePacked 3 1 false
    [(0xfffffebfffff0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000000010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_14000000042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_14000008000,
     True.intro⟩

public theorem win_21_18000000000 : Winning 31 0x21 0x18000000000 :=
  nodePacked 21 1 false
    [(0x7fde7a5efbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000880000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20880000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000880000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000880000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80880000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40880000000,
     True.intro⟩

public theorem win_21_20800000000 : Winning 31 0x21 0x20800000000 :=
  nodePacked 21 1 false
    [(0x7bde69977bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 38, 42, 44, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_28000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000008000008000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000000680000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000008008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000008000008004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8008008000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_88000008004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000408000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000008004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_48000008000,
     True.intro⟩

public theorem win_21_24000000000 : Winning 31 0x21 0x24000000000 :=
  nodePacked 3 1 false
    [(0xffbfedb7ffbf4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x40000000402800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 35, 44] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4200210),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_4200300),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_124000000000,
     True.intro⟩

end TicTacToe.Qubic
