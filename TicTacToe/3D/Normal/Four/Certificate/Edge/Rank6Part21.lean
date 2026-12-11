module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_242610000_8401000000060008 : Winning 27 0x242610000 0x8401000000060008 :=
  nodePacked 53 0 false
    [(0x7bdefffd2100fff7, .force 23 20 (.force 19 28 (.fork 31 26 27))),
    (0x9c180000, .force 37 5 (.force 49 13 (.force 41 45 (.fork 61 1 57))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246280200_1000001061048,
     True.intro⟩

public theorem win_243600000_1000020041048 : Winning 27 0x243600000 0x1000020041048 :=
  nodePacked 9 0 false
    [(0x7ffeb7fd8c02edb7, .force 20 23 (.fork 28 16 19)),
    (0x80010990000, .force 41 57 (.force 1 61 (.force 37 45 (.fork 13 5 49))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600200_1400020041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600200_8001000020041048,
     True.intro⟩

public theorem win_243600000_1000020041208 : Winning 27 0x243600000 0x1000020041208 :=
  nodePacked 6 0 false
    [(0x7ffeb7fd8c02edb7, .force 20 23 (.fork 28 16 19)),
    (0x80010990000, .force 26 27 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600040_1400020041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600040_8001000020041208,
     True.intro⟩

public theorem win_243600000_1000020141008 : Winning 27 0x243600000 0x1000020141008 :=
  nodePacked 63 0 false
    [(0x60100010001, .force 19 28 (.force 27 26 (.force 31 23 (.force 15 47 (.force 51 39 (.force 55 59 (.force 60 45 (.force 54 57 (.fork 38 4 6))))))))),
    (0x6fde59dc10806996, .force 26 27 (.force 0 42 (.force 31 16 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 45 41 60))))))),
    (0x20800084008420, .force 42 0 (.force 8 59 (.force 40 56 (.force 41 43 (.force 1 61 (.force 49 17 (.fork 37 13 45))))))),
    (0x2020000a0000, .force 26 27 (.force 42 0 (.force 2 62 (.force 10 58 (.force 8 59 (.force 11 9 (.force 6 14 (.fork 56 40 41)))))))),
    (0x1000000000000000, .force 26 27 (.force 0 42 (.force 31 16 (.force 15 47 (.force 5 10 (.force 37 53 (.force 13 49 (.force 9 1 (.fork 41 45 57)))))))))]
    [6, 9, 27] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a01000_8401000028040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a01000_8021000028040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a01000_8001000028140008,
     True.intro⟩

public theorem win_243600000_1000030041008 : Winning 27 0x243600000 0x1000030041008 :=
  nodePacked 60 0 false
    [(0x20000d0084080401, .force 23 20 (.force 45 15 (.force 37 41 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))))),
    (0x4bfe92fd00034996, .force 20 23 (.force 0 40 (.force 26 27 (.force 15 45 (.force 10 5 (.fork 42 58 63)))))),
    (0x900020, .force 26 27 (.force 31 16 (.force 15 45 (.force 63 47 (.force 61 62 (.force 41 1 (.force 56 11 (.force 40 8 (.fork 42 0 43))))))))),
    (0x2000, .force 26 27 (.force 20 23 (.force 31 16 (.force 0 40 (.force 63 42 (.force 61 62 (.force 41 1 (.force 11 56 (.force 9 57 (.force 10 8 (.fork 15 5 45))))))))))),
    (0x400000008008000, .force 20 23 (.force 0 40 (.force 63 42 (.force 61 62 (.force 41 1 (.force 37 45 (.force 53 5 (.fork 49 13 57)))))))),
    (0x200000000000, .force 26 27 (.force 20 23 (.force 31 16 (.force 0 40 (.force 63 42 (.force 61 62 (.force 41 1 (.force 11 56 (.force 9 57 (.force 10 8 (.fork 15 5 47)))))))))))]
    [6, 9, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a08000_84010000a0040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a08000_80210000a0040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a08000_80014000a0040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a08000_80010000a0041008,
     True.intro⟩

public theorem win_243600000_1001000041048 : Winning 27 0x243600000 0x1001000041048 :=
  nodePacked 9 0 false
    [(0x7ffef7edac02edb7, .force 20 23 (.fork 28 16 19)),
    (0x8000080010990000, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_243600000_1001000041208 : Winning 27 0x243600000 0x1001000041208 :=
  nodePacked 6 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 26 27 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_243600000_1400020041008 : Winning 27 0x243600000 0x1400020041008 :=
  nodePacked 63 0 false
    [(0x7ffebffd8c02edb7, .force 20 23 (.fork 28 16 19)),
    (0x10000, .force 27 26 (.force 23 20 (.fork 19 28 31))),
    (0x10980000, .force 42 0 (.force 2 62 (.force 8 59 (.force 40 56 (.force 41 43 (.force 61 1 (.force 37 45 (.force 49 13 (.fork 57 9 53)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a01000_8401400020040008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246a01000_8021400020040008,
     True.intro⟩

public theorem win_243600000_8001000020041008 : Winning 27 0x243600000 0x8001000020041008 :=
  nodePacked 46 0 false
    [(0x7bd6b7f58c00edb7, .force 28 19 (.fork 20 16 23)),
    (0x8080800030000, .force 23 20 (.force 19 28 (.fork 27 26 31))),
    (0x10180000, .force 26 27 (.force 62 14 (.force 42 2 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58)))))))]
    [6, 9, 23, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008600020_1008008400108001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008600020_1008008000128001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008600020_1048008000108001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008600020_1008008040108001,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_15008600020_1008208000108001,
     True.intro⟩

public theorem win_244009001_1700000040008 : Winning 27 0x244009001 0x1700000040008 :=
  nodePacked 47 1 false
    [(0x7bfe0bfd3bdb6bd6, .force 10 5 (.force 42 58 (.fork 63 21 31))),
    (0x400040000000420, .force 14 13 (.force 4 8 (.force 38 50 (.force 21 55 (.fork 31 16 63))))),
    (0x8000000080200000, .force 8 4 (.force 10 5 (.force 11 9 (.force 56 41 (.force 24 40 (.force 25 27 (.fork 42 58 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244009001_1e00000040008 : Winning 27 0x244009001 0x1e00000040008 :=
  nodePacked 44 1 false
    [(0x4ace09fd0b9a4bd6, .force 10 5 (.force 28 60 (.force 31 29 (.force 42 58 (.fork 21 16 63))))),
    (0x9530040090400420, .force 14 13 (.force 38 50 (.force 51 25 (.force 34 17 (.fork 35 32 41))))),
    (0x2000020020212000, .force 8 4 (.force 10 5 (.force 42 58 (.force 25 59 (.force 27 24 (.fork 51 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244208001_1400000070008 : Winning 27 0x244208001 0x1400000070008 :=
  nodePacked 19 1 false
    [(0x7bfebbfdbbd07bd6, .force 10 5 (.fork 42 58 63)),
    (0x420, .force 60 45 (.force 20 40 (.force 23 22 (.force 31 27 (.fork 63 42 47))))),
    (0x8400040000000000, .force 5 10 (.force 45 60 (.fork 37 41 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_244208001_14000000d0008 : Winning 27 0x244208001 0x14000000d0008 :=
  nodePacked 17 1 false
    [(0x3112222800000002, .force 51 34 (.force 10 5 (.fork 42 58 63))),
    (0xcee49dd5bbd07ff4, .force 45 60 (.force 41 37 (.fork 1 49 61)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244228001_94000000d0008,
     True.intro⟩

public theorem win_246200001_1000000058088 : Winning 27 0x246200001 0x1000000058088 :=
  nodePacked 11 1 false
    [(0x210e020020000002, .force 27 24 (.force 59 43 (.fork 42 8 63))),
    (0xdef0fdfd99d87774, .force 17 29 (.force 1 49 (.fork 41 56 61)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200801_1000000078088,
     True.intro⟩

public theorem win_246200001_1000000058808 : Winning 27 0x246200001 0x1000000058808 :=
  nodePacked 7 1 false
    [(0x77f2bbb999d86662, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x804440400000004, .force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.force 4 6 (.force 12 8 (.fork 38 51 55))))))),
    (0x1110, .force 17 29 (.force 1 49 (.force 41 61 (.force 51 34 (.force 63 42 (.force 55 59 (.force 23 39 (.force 22 20 (.fork 37 45 52))))))))),
    (0x20000000, .force 27 24 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 1 49 (.force 41 61 (.force 57 9 (.force 60 54 (.fork 40 20 43))))))))))),
    (0x8004000000000, .force 17 29 (.force 27 24 (.force 42 63 (.force 49 1 (.force 37 13 (.force 5 53 (.force 58 10 (.force 4 6 (.fork 8 12 59))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 1 (.force 37 13 (.force 51 34 (.force 12 38 (.force 4 8 (.fork 5 6 53)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200081_1000000078808,
     True.intro⟩

public theorem win_246200001_1000000078008 : Winning 27 0x246200001 0x1000000078008 :=
  nodePacked 19 1 false
    [(0xeffefdfd00107776, .force 28 22 (.force 31 29 (.fork 27 23 24))),
    (0x400000, .force 27 24 (.force 42 63 (.force 58 10 (.force 59 8 (.force 56 57 (.fork 11 41 43)))))),
    (0x9800000, .force 28 22 (.force 29 31 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))),
    (0x10000000, .force 42 63 (.force 58 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43)))))),
    (0x1000020020000000, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x80000000, .force 22 28 (.force 20 23 (.force 60 40 (.force 63 42 (.force 61 62 (.force 41 1 (.force 37 45 (.force 49 13 (.fork 53 5 57)))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246280001_1000000078088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246280001_1000000078808,
     True.intro⟩

public theorem win_246200040_1000000061208 : Winning 27 0x246200040 0x1000000061208 :=
  nodePacked 19 0 false
    [(0x1100800001, .force 24 27 (.force 16 31 (.fork 28 20 22))),
    (0xfffeffec3050edb6, .force 31 16 (.fork 27 23 24)),
    (0x88010000, .force 22 28 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246280040_1000001061208,
     True.intro⟩

public theorem win_246200040_1000001041208 : Winning 27 0x246200040 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xfffeffed08d0edb7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.force 38 39 (.fork 4 7 55))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c600200_1000001141048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c600200_1000001841048,
     True.intro⟩

public theorem win_246200040_1000020041208 : Winning 27 0x246200040 0x1000020041208 :=
  nodePacked 37 0 false
    [(0x5ffc9dcd18d80db5, .force 16 31 (.force 49 13 (.force 1 17 (.fork 41 45 61)))),
    (0x200222000002e002, .force 5 53 (.force 7 4 (.force 16 31 (.force 22 52 (.force 20 23 (.fork 24 27 28)))))),
    (0x10000, .force 5 53 (.force 7 4 (.force 22 52 (.force 19 28 (.force 49 13 (.force 1 17 (.fork 41 45 61))))))),
    (0x1080000000, .force 24 27 (.force 49 13 (.force 1 17 (.fork 41 45 61))))]
    [24, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246200040_1000021041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246200040_1400020041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246200040_8001000020041208,
     True.intro⟩

public theorem win_246200080_1000020048808 : Winning 27 0x246200080 0x1000020048808 :=
  nodePacked 22 0 false
    [(0xfffefffd00027777, .force 19 28 (.force 23 20 (.fork 27 24 31))),
    (0x99990000, .force 37 52 (.force 13 49 (.force 41 45 (.force 1 61 (.fork 5 9 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200200_1000001041048 : Winning 27 0x246200200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfffeffed08d0edb7, .force 29 17 (.fork 31 16 28)),
    (0xb00b0000, .force 41 57 (.force 1 61 (.force 37 45 (.fork 13 5 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200200_1000222000408000 : Winning 27 0x246200200 0x1000222000408000 :=
  nodePacked 3 0 false
    [(0xefefdddd099c7d77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 24 27 (.force 48 18 (.fork 12 6 36)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200208_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200208_1010222000408000,
     True.intro⟩

public theorem win_246200400_1000222000408000 : Winning 27 0x246200400 0x1000222000408000 :=
  nodePacked 3 0 false
    [(0xefefdddd099c7b77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 27 24 (.force 42 58 (.force 59 8 (.force 43 11 (.fork 63 0 23)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200408_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246200408_1010222000408000,
     True.intro⟩

public theorem win_246208000_1000008041048 : Winning 27 0x246208000 0x1000008041048 :=
  nodePacked 9 0 false
    [(0xedfeddcdb0db6db7, .force 41 57 (.fork 45 37 60)),
    (0x1200222000000000, .force 29 17 (.fork 31 16 28))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246208200_1000009041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246208200_1001008041048,
     True.intro⟩

public theorem win_246208000_1000008041208 : Winning 27 0x246208000 0x1000008041208 :=
  nodePacked 6 0 false
    [(0xfffeffed00d06db7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 1 49 (.force 41 61 (.fork 45 37 60)))),
    (0x20000000, .force 31 16 (.force 63 47 (.force 0 42 (.force 5 10 (.force 37 53 (.fork 45 41 60))))))]
    [17, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246208040_1000008061208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246208040_1000009041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246208040_1001008041208,
     True.intro⟩

public theorem win_246208000_1000009041008 : Winning 27 0x246208000 0x1000009041008 :=
  nodePacked 36 0 false
    [(0xfffeffed00d06db7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 49 1 (.force 37 13 (.fork 45 41 60)))),
    (0x20020000, .force 45 60 (.force 41 37 (.force 1 61 (.force 9 57 (.force 5 13 (.force 10 0 (.fork 11 8 56)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c608000_1000041041208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120c608000_1000041041048,
     True.intro⟩

public theorem win_246208000_1001008041008 : Winning 27 0x246208000 0x1001008041008 :=
  nodePacked 24 0 false
    [(0xfffeffed00d06db7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 49 1 (.force 37 13 (.fork 45 41 60)))),
    (0x20020000, .force 16 31 (.force 20 28 (.force 60 45 (.force 0 40 (.force 10 5 (.fork 42 58 63))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_247208000_1001008041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_247208000_1001008041208,
     True.intro⟩

public theorem win_246208000_8001000080840008 : Winning 27 0x246208000 0x8001000080840008 :=
  nodePacked 43 0 false
    [(0xaced5dd11505ff5, .force 29 17 (.force 45 60 (.force 41 37 (.fork 61 1 13)))),
    (0x2020022002, .force 27 24 (.force 59 11 (.force 51 39 (.force 60 45 (.force 57 54 (.force 41 9 (.fork 42 8 40))))))),
    (0x7110220000090000, .force 27 24 (.force 17 29 (.force 49 1 (.force 13 37 (.force 51 39 (.fork 12 14 38))))))]
    [27, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008601400_8008000008071,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008601400_8008000028031,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008601400_8008400008031,
     True.intro⟩

public theorem win_246208000_8001080080040008 : Winning 27 0x246208000 0x8001080080040008 :=
  nodePacked 23 0 false
    [(0x6110020020022007, .force 60 45 (.force 27 24 (.force 51 39 (.force 12 38 (.force 22 20 (.fork 28 19 44)))))),
    (0xaced5dd19595ff0, .force 45 60 (.force 41 37 (.force 61 1 (.fork 29 13 17)))),
    (0x2000000000, .force 17 29 (.force 1 49 (.force 20 22 (.force 27 24 (.force 51 39 (.force 0 34 (.fork 60 40 45))))))),
    (0x1000200000000000, .force 22 20 (.force 27 24 (.force 51 39 (.force 12 38 (.force 13 14 (.force 17 29 (.fork 49 1 37)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a08000_8021080080040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246a08000_8401080080040008,
     True.intro⟩

public theorem win_246208000_8021000080040008 : Winning 27 0x246208000 0x8021000080040008 :=
  nodePacked 58 0 false
    [(0xced5dd395b75f7, .force 45 60 (.force 41 37 (.force 56 11 (.fork 57 9 59)))),
    (0x7b10222000000a00, .force 27 24 (.force 51 39 (.force 10 42 (.force 0 5 (.fork 17 29 34)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5408601000_8008000028031,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5408601000_8008000028411,
     True.intro⟩

public theorem win_246208000_8401000080040008 : Winning 27 0x246208000 0x8401000080040008 :=
  nodePacked 53 0 false
    [(0x7bdcf7dd19595dd5, .force 37 5 (.force 49 13 (.fork 17 1 29))),
    (0x2002020022222, .force 27 24 (.force 51 39 (.force 60 45 (.force 54 57 (.force 55 52 (.fork 38 4 12))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008621000_8008400008031,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008621000_8008400008411,
     True.intro⟩

public theorem win_260008009_2270020 : Winning 27 0x260008009 0x2270020 :=
  nodePacked 19 1 false
    [(0xffd7ff5504407fd6, .force 31 28 (.force 51 35 (.fork 27 23 39))),
    (0x11100000, .force 11 7 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))),
    (0x8008808800000, .force 31 28 (.force 45 60 (.force 13 61 (.force 12 14 (.fork 63 46 47)))))]
    [31, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260088009_82270020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260088009_2002270020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260088009_20000002270020,
     True.intro⟩

public theorem win_260008009_2270800 : Winning 27 0x260008009 0x2270800 :=
  nodePacked 19 1 false
    [(0x7fff77fd044077f6, .force 31 28 (.force 63 47 (.fork 23 27 43))),
    (0x8000880019900000, .force 1 2 (.force 5 10 (.force 45 60 (.fork 13 9 61))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260088009_82270800,
     True.intro⟩

public theorem win_260008009_22e0020 : Winning 27 0x260008009 0x22e0020 :=
  nodePacked 16 1 false
    [(0xefdedddc89907fd6, .force 45 60 (.force 48 32 (.fork 37 26 41))),
    (0x1020104400000, .force 28 31 (.force 60 45 (.fork 20 24 40))),
    (0x1000200000000000, .force 28 31 (.force 7 11 (.force 24 20 (.force 48 32 (.force 12 36 (.force 46 63 (.fork 14 13 62)))))))]
    [28, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260018009_122e0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260018009_20022e0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260018009_200000022e0020,
     True.intro⟩

public theorem win_260008009_22e0800 : Winning 27 0x260008009 0x22e0800 :=
  nodePacked 16 1 false
    [(0xefffdefd044077f6, .force 28 31 (.force 60 45 (.fork 20 24 40))),
    (0x1000210089900000, .force 2 1 (.force 10 5 (.force 14 6 (.force 46 62 (.fork 12 13 63)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260018009_122e0800,
     True.intro⟩

public theorem win_260008009_2002260020 : Winning 27 0x260008009 0x2002260020 :=
  nodePacked 53 1 false
    [(0x2fdd8fdd09d00fd6, .force 28 31 (.force 60 45 (.force 12 44 (.force 46 63 (.fork 14 13 62))))),
    (0x5000700004005000, .force 7 11 (.force 31 28 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0x90000000, .force 7 11 (.force 45 60 (.force 13 61 (.force 12 14 (.force 4 8 (.force 63 46 (.force 23 43 (.force 55 39 (.force 52 54 (.force 36 20 (.fork 48 24 58))))))))))),
    (0x8000000000000000, .force 60 45 (.force 7 11 (.force 20 40 (.force 28 31 (.force 12 44 (.force 4 8 (.force 36 52 (.fork 24 16 48))))))))]
    [13, 16, 19, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980600800_8008000098088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980600800_80000000d8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980600800_80000000b8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980600800_8000008098088,
     True.intro⟩

public theorem win_260008009_20000002260020 : Winning 27 0x260008009 0x20000002260020 :=
  nodePacked 37 1 false
    [(0xefdfdddd9dd07fd6, .fork 45 41 60),
    (0x1000220000000000, .force 31 28 (.force 47 63 (.force 48 26 (.fork 32 16 42))))]
    [16, 19] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_620209001_20e22000000020,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_620209001_20722000000020,
     True.intro⟩

public theorem win_280209001_222004000802 : Winning 27 0x280209001 0x222004000802 :=
  nodePacked 56 2 false
    [(0x7eff59dd7bdf67fc, .fork 63 42 47),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 46 47))))),
    (0x800000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 27 39 (.force 34 17 (.force 35 32 (.fork 19 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280209001_222004000820 : Winning 27 0x280209001 0x222004000820 :=
  nodePacked 56 1 false
    [(0x7eff59dd7bdf67de, .fork 63 42 47),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 46 47))))),
    (0x800000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 27 39 (.force 34 17 (.force 35 32 (.fork 19 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280209001_100222004000002 : Winning 27 0x280209001 0x100222004000002 :=
  nodePacked 11 2 false
    [(0x7eff59dd7bdf67fc, .fork 63 42 47),
    (0x8000840000000000, .force 8 4 (.fork 10 5 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_280209001_100222004000020 : Winning 27 0x280209001 0x100222004000020 :=
  nodePacked 11 1 false
    [(0x7eff59dd7bdf67de, .fork 63 42 47),
    (0x8000840000000000, .force 3 7 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280209008_1000222000400080 : Winning 27 0x280209008 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0xee66dd5573106777, .force 16 26 (.force 18 48 (.force 19 17 (.force 27 23 (.fork 51 35 39))))),
    (0x18900880c8f0800, .force 13 14 (.force 63 47 (.force 9 6 (.force 5 1 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_286018000_1000101240008 : Winning 27 0x286018000 0x1000101240008 :=
  nodePacked 12 0 false
    [(0xfff2ffbc78da0ff7, .force 14 13 (.fork 38 50 51)),
    (0x6000, .force 51 38 (.force 27 39 (.force 19 23 (.force 63 47 (.force 29 46 (.fork 28 22 30)))))),
    (0xc004000000000, .force 13 14 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_286018000_1000108240008 : Winning 27 0x286018000 0x1000108240008 :=
  nodePacked 12 0 false
    [(0xfff2ffbc71da0ff7, .force 14 13 (.fork 38 50 51)),
    (0x6000, .force 63 47 (.force 46 29 (.force 38 51 (.force 42 34 (.force 10 58 (.force 0 5 (.fork 8 4 59))))))),
    (0xc004000000000, .force 13 14 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_300208009_1022004010800 : Winning 27 0x300208009 0x1022004010800 :=
  nodePacked 56 1 false
    [(0xa104000020006, .force 63 42 (.force 43 23 (.force 47 31 (.fork 35 34 39)))),
    (0xfef4ed90fbdc77f0, .force 1 2 (.force 34 35 (.fork 17 49 51))),
    (0xc00000000, .force 1 2 (.force 17 49 (.force 25 29 (.force 5 10 (.force 9 13 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_300409001_1001022000000208 : Winning 27 0x300409001 0x1001022000000208 :=
  nodePacked 25 1 false
    [(0xeee6ed90fdbd6df6, .force 34 35 (.fork 51 17 38)),
    (0x8104c00020000, .force 8 4 (.force 10 5 (.force 42 59 (.force 2 62 (.fork 14 6 13)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302409001_1011022000000208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302409001_1101022000000208,
     True.intro⟩

public theorem win_300409001_1011022000000008 : Winning 27 0x300409001 0x1011022000000008 :=
  nodePacked 56 1 false
    [(0x206000000006e66, .force 8 4 (.force 24 40 (.force 34 35 (.force 51 17 (.force 27 39 (.fork 25 26 38)))))),
    (0xece0fdd0fdbd0090, .force 13 14 (.force 5 10 (.force 1 9 (.force 17 49 (.fork 34 35 51))))),
    (0x8000800020100, .force 14 13 (.force 10 5 (.force 2 6 (.force 42 62 (.force 26 58 (.force 18 30 (.fork 50 34 38))))))),
    (0x2000000, .force 4 8 (.force 5 10 (.force 6 7 (.force 38 54 (.force 34 35 (.force 42 46 (.fork 21 55 63))))))),
    (0x400000000, .force 14 13 (.force 10 5 (.force 2 6 (.force 42 62 (.force 58 26 (.force 59 57 (.fork 8 4 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_300409001_1101022000000008 : Winning 27 0x300409001 0x1101022000000008 :=
  nodePacked 52 1 false
    [(0x206000002026666, .force 4 8 (.force 20 36 (.force 21 23 (.force 38 55 (.force 34 35 (.fork 42 46 63)))))),
    (0xece0fdd0f9bd0090, .force 5 10 (.force 13 14 (.force 1 9 (.force 17 49 (.fork 34 35 51))))),
    (0x100, .force 14 13 (.force 34 35 (.force 51 17 (.force 10 5 (.force 6 2 (.fork 38 25 54)))))),
    (0x8000c00000000, .force 4 8 (.force 5 10 (.force 6 7 (.force 20 36 (.force 21 23 (.fork 38 54 55))))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2a00601200_248024002000008,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2a00601200_1208024002000008,
     True.intro⟩

public theorem win_302001208_872000000040 : Winning 27 0x302001208 0x872000000040 :=
  nodePacked 43 0 false
    [(0xfff73090fdf7edb7, .force 35 34 (.fork 51 19 38)),
    (0x400000080000, .force 34 35 (.force 48 18 (.force 0 16 (.force 17 51 (.fork 1 2 49))))),
    (0x8004c00000000, .force 48 18 (.force 0 16 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_302001208_8e2000000040 : Winning 27 0x302001208 0x8e2000000040 :=
  nodePacked 40 0 false
    [(0xfff73090fdf7edb7, .force 35 34 (.fork 51 19 38)),
    (0x8404400080000, .force 48 18 (.fork 36 24 44))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1500401048_d46000000200,
     True.intro⟩

public theorem win_302009001_1222020002000 : Winning 27 0x302009001 0x1222020002000 :=
  nodePacked 61 1 false
    [(0xdff6cd90ddfd4ffe, .force 34 35 (.fork 51 17 38)),
    (0x8000c00020000, .force 8 4 (.force 42 59 (.force 63 21 (.force 60 62 (.force 40 20 (.fork 44 28 36)))))),
    (0x104000000000, .force 8 4 (.force 35 34 (.force 10 5 (.force 42 59 (.force 26 58 (.force 27 24 (.force 39 51 (.force 47 43 (.fork 63 21 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_302009001_2001222000002000 : Winning 27 0x302009001 0x2001222000002000 :=
  nodePacked 29 1 false
    [(0x5ffe99dcdddd4ffe, .force 21 17 (.fork 63 42 46)),
    (0x20000, .force 8 4 (.force 42 59 (.fork 63 21 46))),
    (0x8000440000000000, .force 34 35 (.fork 17 21 51))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_322009001_2001222000202000,
     True.intro⟩

public theorem win_500201009_44800010012 : Winning 27 0x500201009 0x44800010012 :=
  nodePacked 41 2 false
    [(0xfdf7f9b2dddceda4, .force 17 51 (.force 25 29 (.fork 9 6 57))),
    (0x40, .force 17 51 (.force 29 25 (.force 63 46 (.force 23 43 (.fork 22 20 60))))),
    (0x208000022020200, .force 60 22 (.force 40 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500201009_64800010010 : Winning 27 0x500201009 0x64800010010 :=
  nodePacked 44 1 false
    [(0xefffe0a2eeceefe6, .force 60 28 (.fork 40 20 36)),
    (0x1000001010100000, .force 9 6 (.force 1 2 (.force 17 51 (.force 25 29 (.force 49 33 (.fork 13 5 37)))))),
    (0x80001000000, .force 40 36 (.fork 60 20 28))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2098009008_800046482000,
     True.intro⟩

public theorem win_500201009_144800010010 : Winning 27 0x500201009 0x144800010010 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 17 51 (.force 25 29 (.fork 9 6 57))),
    (0xdfffe9b2ffdeefe0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_500201401_44004014010 : Winning 27 0x500201401 0x44004014010 :=
  nodePacked 50 1 false
    [(0xbff0fbb0fb98abe2, .force 18 2 (.force 51 17 (.force 48 49 (.fork 33 3 35)))),
    (0x44000c, .force 5 15 (.force 37 53 (.force 17 51 (.force 25 29 (.force 49 13 (.fork 33 1 35)))))),
    (0x20000, .force 5 15 (.force 37 53 (.force 33 35 (.force 41 45 (.force 1 61 (.fork 2 3 18)))))),
    (0x400b000a00000000, .force 2 18 (.force 3 1 (.force 9 6 (.force 11 8 (.fork 15 5 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500201401_444004014000 : Winning 27 0x500201401 0x444004014000 :=
  nodePacked 50 1 false
    [(0xbff0a9b0bbd0abf2, .force 51 17 (.force 48 49 (.force 33 35 (.fork 18 2 3)))),
    (0x40004, .force 8 4 (.force 9 11 (.force 3 6 (.force 35 33 (.fork 51 17 19))))),
    (0x20000000008, .force 4 8 (.force 18 2 (.force 51 17 (.force 48 49 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0xb100a000a0000, .force 8 4 (.force 9 11 (.force 3 6 (.fork 2 1 18))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_2048089800_17500080,
     transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_2048089800_17410080,
     True.intro⟩

public theorem win_500201401_4044004010010 : Winning 27 0x500201401 0x4044004010010 :=
  nodePacked 14 1 false
    [(0xfffbfbbafbde0bce, .fork 15 5 13),
    (0xa020, .force 6 2 (.force 3 9 (.force 35 33 (.fork 51 17 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500201401_4444004010000 : Winning 27 0x500201401 0x4444004010000 :=
  nodePacked 14 1 false
    [(0xfffbbbbafbde0bde, .fork 15 5 13),
    (0xa020, .force 6 2 (.force 8 4 (.fork 9 3 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500401009_44202010100 : Winning 27 0x500401009 0x44202010100 :=
  nodePacked 59 1 false
    [(0xe5ffc880ecaeecf6, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x800000200, .force 2 1 (.force 18 50 (.force 26 30 (.force 41 60 (.force 11 56 (.force 43 27 (.force 63 23 (.fork 51 17 55)))))))),
    (0x1200333011100000, .force 51 17 (.force 63 55 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500401009_64000030004 : Winning 27 0x500401009 0x64000030004 :=
  nodePacked 40 1 false
    [(0xefffe80aefa0eff2, .force 44 36 (.fork 60 20 28)),
    (0x100000a010100000, .force 8 4 (.force 24 56 (.fork 36 44 48))),
    (0x1000000000, .force 60 20 (.force 28 44 (.force 35 33 (.fork 19 25 51)))),
    (0x100000000000, .force 35 33 (.force 6 9 (.force 4 8 (.force 20 60 (.force 52 36 (.fork 7 5 37))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000638002_2001000020002029,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000638002_2001200020000029,
     True.intro⟩

public theorem win_500401009_64200010004 : Winning 27 0x500401009 0x64200010004 :=
  nodePacked 37 1 false
    [(0xf7efe090fdbeec02, .force 4 8 (.force 7 52 (.fork 6 5 9))),
    (0x350, .force 7 52 (.force 15 11 (.force 10 5 (.force 13 14 (.force 25 49 (.force 19 28 (.fork 51 17 35))))))),
    (0x800000002000020, .force 9 6 (.force 7 52 (.force 11 15 (.fork 8 4 10)))),
    (0x10000000000000, .force 17 51 (.force 4 8 (.force 6 9 (.force 5 7 (.force 21 53 (.force 25 29 (.force 13 49 (.fork 15 10 14))))))))]
    [7, 35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002888009_80c602080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002888009_88c600080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002888009_80c640080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002888009_84c600080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002888009_80c610080,
     True.intro⟩

public theorem win_500401009_74000010004 : Winning 27 0x500401009 0x74000010004 :=
  nodePacked 43 1 false
    [(0xfff7d090ffb4eff2, .force 35 33 (.fork 51 17 19)),
    (0x80002000a0000, .force 4 8 (.force 6 9 (.force 7 5 (.force 23 63 (.force 20 21 (.fork 52 36 37)))))),
    (0x202000000000, .force 51 17 (.fork 35 19 33))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2038009001_100087202000,
     True.intro⟩

public theorem win_500401009_e4000010004 : Winning 27 0x500401009 0xe4000010004 :=
  nodePacked 40 1 false
    [(0xefffe00aefaeeff2, .force 44 36 (.fork 60 20 28)),
    (0x1000109010100000, .force 35 33 (.fork 51 17 19)),
    (0x2000000000, .force 60 20 (.fork 44 28 36))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
