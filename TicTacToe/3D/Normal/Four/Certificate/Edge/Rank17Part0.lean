module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank18

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100245170538d_1014245006818472 : Winning 16 0x100245170538d 0x1014245006818472 :=
  nodePacked 58 11 false
    [(0x2bca9b8b880e2800, .force 46 62 (.fork 63 29 53)),
    (0xc020400020000000, .force 33 18 (.force 35 32 (.fork 51 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_341a1022410ed_2816460843a212 : Winning 16 0x341a1022410ed 0x2816460843a212 :=
  nodePacked 35 8 false
    [(0x7fd42010d5184d00, .force 43 47 (.fork 63 23 29)),
    (0x8000880020800000, .force 24 36 (.force 56 8 (.fork 60 20 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_9661292304608_d20091212004b023 : Winning 16 0x9661292304608 0xd20091212004b023 :=
  nodePacked 61 2 false
    [(0x5f608cc4dcb00d4, .fork 8 11 59),
    (0x800000000000900, .force 4 52 (.fork 22 19 23))]
    [] (by decide +kernel)
    True.intro

public theorem win_13138426258108_12080072d1121013 : Winning 16 0x13138426258108 0x12080072d1121013 :=
  nodePacked 54 2 false
    [(0xe5a4e00908c86ee4, .fork 42 43 59),
    (0x8000c0000000000, .fork 11 7 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_1816002a15a229_120008a0d4e81482 : Winning 16 0x1816002a15a229 0x120008a0d4e81482 :=
  nodePacked 55 2 false
    [(0xed66610401024954, .fork 48 32 33),
    (0x1004300000000, .force 36 4 (.fork 59 8 63)),
    (0x800000000000, .force 35 38 (.force 36 4 (.fork 48 32 33)))]
    [35, 36] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1838502461450d_11050700d1989042,
     moveForcesPacked 38 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_918620458a5449_840001d1b2718214),
     True.intro⟩

public theorem win_1838502460450d_11050700d1189042 : Winning 16 0x1838502460450d 0x11050700d1189042 :=
  nodePacked 16 4 false
    [(0x6ee2400f02062a30, .fork 37 7 39),
    (0x800000a000000080, .force 47 46 (.fork 17 25 34)),
    (0x8000000, .force 23 63 (.force 47 46 (.fork 37 7 39)))]
    [23, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1838502461450d_11050700d1989042,
     moveForcesPacked 63 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_918620458a5449_840001d1b2718214),
     True.intro⟩

public theorem win_1838502460450d_11050700d1889042 : Winning 16 0x1838502460450d 0x11050700d1889042 :=
  nodePacked 27 4 false
    [(0xe6e200af020620b0, .force 47 46 (.fork 11 9 59)),
    (0x800400000010a00, .force 20 4 (.fork 37 7 39))]
    [20, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1838502c60450d_11050700d1989042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1838502c60450d_11058700d1889042,
     True.intro⟩

public theorem win_19486050c02a15_1080b2888000d4e8 : Winning 16 0x19486050c02a15 0x1080b2888000d4e8 :=
  nodePacked 63 1 false
    [(0x6f6601132f1f0102, .fork 42 21 34),
    (0x200000, .fork 42 34 62),
    (0x400000000, .fork 42 21 62),
    (0x40000000000, .fork 49 25 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_230650a8541803_2000120172ba720 : Winning 16 0x230650a8541803 0x2000120172ba720 :=
  nodePacked 56 2 false
    [(0x4, .fork 3 33 60),
    (0x8, .fork 46 34 63),
    (0xfcdcf88d408040d0, .fork 3 2 33),
    (0x200000000, .fork 3 2 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_231450a8541803_4120172ba720 : Winning 16 0x231450a8541803 0x4120172ba720 :=
  nodePacked 56 2 false
    [(0x4, .force 41 35 (.fork 3 33 60)),
    (0x20800000008, .force 57 61 (.fork 52 4 60)),
    (0xfedca885408040d0, .force 41 35 (.fork 3 2 33)),
    (0x200000000, .force 41 35 (.fork 3 2 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_2907402c80a854_810048a80120172b : Winning 16 0x2907402c80a854 0x810048a80120172b :=
  nodePacked 47 7 false
    [(0x3e963017d21f4080, .fork 22 54 62),
    (0x4040000000400000, .fork 50 14 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_2987402c80a054_810048a80120172b : Winning 16 0x2987402c80a054 0x810048a80120172b :=
  nodePacked 11 7 false
    [(0x3e963017d21f4080, .fork 22 54 62),
    (0x4040000000400000, .fork 50 14 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a0610941018cb_14000e00ae8a234 : Winning 16 0x2a0610941018cb 0x14000e00ae8a234 :=
  nodePacked 55 8 false
    [(0xfe15f90961054500, .fork 17 33 34),
    (0x600020000, .force 29 30 (.fork 60 40 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_32064098029685_2001003427312072 : Winning 16 0x32064098029685 0x2001003427312072 :=
  nodePacked 45 3 false
    [(0x8, .force 22 62 (.fork 60 30 44)),
    (0x8fccd98b008c4900, .force 22 62 (.fork 60 3 30)),
    (0x5000000000400000, .force 23 19 (.fork 11 3 8)),
    (0x40000000, .force 22 62 (.fork 60 3 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_32064098429681_2001003027b12072 : Winning 16 0x32064098429681 0x2001003027b12072 :=
  nodePacked 45 2 false
    [(0xcfccd98f000c4904, .fork 60 3 30),
    (0x8, .fork 60 30 44),
    (0x40000000, .fork 60 3 44),
    (0x1000000000000000, .fork 34 46 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_6506809280811d_800007005715662 : Winning 16 0x6506809280811d 0x800007005715662 :=
  nodePacked 13 7 false
    [(0x80, .force 52 55 (.fork 51 27 49)),
    (0x80000040000800, .fork 18 33 34),
    (0xf71af90f280a0000, .fork 7 11 55),
    (0x40000, .force 30 29 (.fork 43 40 63))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
