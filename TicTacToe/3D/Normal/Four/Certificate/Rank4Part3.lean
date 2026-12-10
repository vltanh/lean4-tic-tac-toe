module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100b_1020000000000204 : Winning 29 0x100b 0x1020000000000204 :=
  nodePacked 51 4 false
    [(0xefd4fff0fff0edf0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x400020000, .force 35 19 (.force 38 25 (.force 41 44 (.force 21 61 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_1020000000000404 : Winning 29 0x100b 0x1020000000000404 :=
  nodePacked 51 4 false
    [(0xefd4fff0fff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x400024000, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.force 21 61 (.fork 4 8 55)))))),
    (0x3000b000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_140080880000,
     True.intro⟩

public theorem win_100b_1020000000000804 : Winning 29 0x100b 0x1020000000000804 :=
  nodePacked 51 4 false
    [(0xefd4fff0fff0e7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x400020000, .force 35 19 (.force 38 25 (.force 41 44 (.force 21 61 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_1020000000002004 : Winning 29 0x100b 0x1020000000002004 :=
  nodePacked 51 4 false
    [(0xefd4fff0fff0cff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b00090000, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x400060000, .force 4 8 (.force 38 25 (.force 35 19 (.force 41 44 (.fork 21 55 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_1020000000008004 : Winning 29 0x100b 0x1020000000008004 :=
  nodePacked 51 4 false
    [(0xefd4dff0bff06ff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 35 19 (.force 41 44 (.fork 21 55 61)))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_24800800100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_124000800100,
     True.intro⟩

public theorem win_100b_8000000020000014 : Winning 29 0x100b 0x8000000020000014 :=
  nodePacked 51 5 false
    [(0x7ff4fff0dff0efe0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 17 34 (.force 33 49 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000000020000024 : Winning 29 0x100b 0x8000000020000024 :=
  nodePacked 51 4 false
    [(0x7ff0fff1dff0efd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000e000f0000, .force 4 8 (.force 6 9 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000000020000044 : Winning 29 0x100b 0x8000000020000044 :=
  nodePacked 51 4 false
    [(0x7ff4fff0dff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 4 8 (.force 38 25 (.force 21 55 (.force 35 19 (.fork 41 44 61))))),
    (0x800080000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.force 41 61 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_80040100800080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_48100800080,
     True.intro⟩

public theorem win_100b_8000000020000104 : Winning 29 0x100b 0x8000000020000104 :=
  nodePacked 51 4 false
    [(0x7ff0fff1dff0eef0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 25 38 (.force 9 6 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 25 38 (.force 9 6 (.force 13 5 (.force 17 34 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000000020000204 : Winning 29 0x100b 0x8000000020000204 :=
  nodePacked 51 4 false
    [(0x7ff4fff0dff0edf0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 4 8 (.force 38 25 (.force 21 55 (.force 35 19 (.fork 41 44 61))))),
    (0x800080000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.force 41 61 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000000020000404 : Winning 29 0x100b 0x8000000020000404 :=
  nodePacked 51 4 false
    [(0x7ff4fff0dff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x800084000, .force 6 9 (.force 17 34 (.force 33 49 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0x3000700070000, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_80040100800080,
     True.intro⟩

public theorem win_100b_8000000020000804 : Winning 29 0x100b 0x8000000020000804 :=
  nodePacked 51 4 false
    [(0x7ff4fff0dff0e7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 25 38 (.force 9 6 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 25 38 (.force 9 6 (.force 13 5 (.force 49 37 (.fork 17 33 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000000020008004 : Winning 29 0x100b 0x8000000020008004 :=
  nodePacked 60 4 false
    [(0x6db76dbf4db76db0, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x248024002480240, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x100010000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 6 9 (.force 22 41 (.force 21 23 (.fork 38 54 55)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20044400000004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20444000000004,
     True.intro⟩

public theorem win_100b_8000002000000014 : Winning 29 0x100b 0x8000002000000014 :=
  nodePacked 51 5 false
    [(0x7ff4ffd0fff0efe0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 17 34 (.force 9 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002000000044 : Winning 29 0x100b 0x8000002000000044 :=
  nodePacked 51 4 false
    [(0x7ff4ffd0fff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x1000700070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 4 8 (.fork 21 55 61))))),
    (0x2000800080000, .force 25 38 (.force 17 34 (.force 21 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_20080881000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_20088801000,
     True.intro⟩

public theorem win_100b_8000002000000104 : Winning 29 0x100b 0x8000002000000104 :=
  nodePacked 51 4 false
    [(0x7ff4ffd0fff0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 9 6 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002000000204 : Winning 29 0x100b 0x8000002000000204 :=
  nodePacked 51 4 false
    [(0x7ff4ffd0fff0edf0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x1000700070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 21 61 (.fork 4 8 55))))),
    (0x2000800080000, .force 8 4 (.force 25 38 (.force 42 59 (.force 17 34 (.force 21 29 (.force 41 61 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002000000404 : Winning 29 0x100b 0x8000002000000404 :=
  nodePacked 51 4 false
    [(0x7ff4ffd0fff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x1000700074000, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x2000800080000, .force 25 38 (.force 17 34 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_20080881000,
     True.intro⟩

public theorem win_100b_8000002000000804 : Winning 29 0x100b 0x8000002000000804 :=
  nodePacked 51 4 false
    [(0x7ff4ffd0fff0e7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 9 6 (.force 25 38 (.force 41 57 (.force 17 34 (.fork 21 29 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8000002000008004 : Winning 29 0x100b 0x8000002000008004 :=
  nodePacked 48 4 false
    [(0x7ff47fd07ff06ff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 9 6 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0xa000e000e0000, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))]
    [31, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20044400001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20044020001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_200e0000000008,
     True.intro⟩

public theorem win_100b_8000004000000014 : Winning 29 0x100b 0x8000004000000014 :=
  nodePacked 48 5 false
    [(0x7f70ffb0ffd8efe0, .force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))),
    (0xe000e00060000, .force 9 6 (.force 5 13 (.force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 8 56 (.fork 10 11 15))))))))]
    [16, 21, 32, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_28040000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_28040000020001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_28040000820000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_28040400020000,
     True.intro⟩

public theorem win_100b_8002000000000014 : Winning 29 0x100b 0x8002000000000014 :=
  nodePacked 60 5 false
    [(0x6fb5edb7edb7eda0, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x48004802080240, .force 41 22 (.force 21 61 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52)))))))),
    (0x20000400000, .force 40 20 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))),
    (0x100010000000, .force 9 6 (.force 5 13 (.force 41 22 (.force 25 57 (.force 40 20 (.force 10 15 (.force 8 11 (.fork 42 43 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8002000000000024 : Winning 29 0x100b 0x8002000000000024 :=
  nodePacked 60 4 false
    [(0x11011101110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x6feceeeeeeeeeec0, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x100010000000, .force 22 41 (.force 6 9 (.force 38 54 (.force 20 40 (.force 21 23 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8002000000000044 : Winning 29 0x100b 0x8002000000000044 :=
  nodePacked 60 4 false
    [(0x110, .force 20 40 (.force 28 44 (.force 22 41 (.force 21 23 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x6eeceeefeeeeaaa0, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110000, .force 4 8 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 21 55 61))))),
    (0x100010000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 42 43 (.force 25 59 (.force 57 9 (.fork 51 38 54)))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0040000000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_70040000000200,
     True.intro⟩

public theorem win_100b_8002000000000104 : Winning 29 0x100b 0x8002000000000104 :=
  nodePacked 25 4 false
    [(0x6db5edb7edb7a8b0, .force 9 6 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))),
    (0x200000000000240, .force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.fork 41 60 61)))))),
    (0x40100810484400, .force 51 38 (.force 17 34 (.force 21 29 (.force 41 61 (.fork 9 6 57))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 61))))))),
    (0x20000000000, .force 6 9 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))),
    (0x8000000000000, .force 9 6 (.force 13 5 (.force 41 57 (.force 60 22 (.force 61 21 (.force 45 29 (.fork 15 14 30))))))),
    (0x1000000000000000, .force 51 38 (.force 9 6 (.force 17 34 (.force 21 29 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8002000000000204 : Winning 29 0x100b 0x8002000000000204 :=
  nodePacked 60 4 false
    [(0x110, .force 41 22 (.force 44 28 (.force 40 20 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x6efceeeeeeeeece0, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110000, .force 4 8 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 21 55 61))))),
    (0x100010000000, .force 20 40 (.force 4 8 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.fork 51 25 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8002000000000404 : Winning 29 0x100b 0x8002000000000404 :=
  nodePacked 60 4 false
    [(0x101011101114010, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x6efceeeeeeeeaaa0, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0040000000200,
     True.intro⟩

public theorem win_100b_8002000000000804 : Winning 29 0x100b 0x8002000000000804 :=
  nodePacked 60 4 false
    [(0x101011101110110, .force 9 6 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))),
    (0x6efceeeeeeeee6e0, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100010000000, .force 41 22 (.force 21 61 (.force 20 40 (.force 4 8 (.force 38 55 (.force 9 6 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_8002000000008004 : Winning 29 0x100b 0x8002000000008004 :=
  nodePacked 60 4 false
    [(0x6db56dbf6db76db0, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x248024002480240, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100010000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 6 9 (.force 22 41 (.force 21 23 (.fork 38 54 55)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20044400000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20444000000200,
     True.intro⟩

public theorem win_1029_200482 : Winning 29 0x1029 0x200482 :=
  nodePacked 41 2 false
    [(0x248004802084244, .force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xedb7fdb7ed97a910, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x10400000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29)))))))),
    (0x1000000000000000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_200484 : Winning 29 0x1029 0x200484 :=
  nodePacked 20 1 false
    [(0xee7efeaeeeceaa02, .force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32))))),
    (0x181001101010110, .force 60 40 (.force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57)))))),
    (0x4000, .force 6 9 (.force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))),
    (0x1000004010000000, .force 4 8 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.fork 9 6 13))))))))),
    (0x10000000000, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_202700,
     True.intro⟩

public theorem win_1029_2004c0 : Winning 29 0x1029 0x2004c0 :=
  nodePacked 20 1 false
    [(0xee7efeaeeeceaa02, .force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32))))),
    (0x181001101010110, .force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13))))))),
    (0x1000004010004000, .force 2 1 (.force 4 8 (.force 36 52 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))),
    (0x10000000000, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.force 38 51 (.force 39 37 (.force 50 14 (.fork 2 1 34)))))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_202700,
     True.intro⟩

public theorem win_1029_200680 : Winning 29 0x1029 0x200680 :=
  nodePacked 17 1 false
    [(0x6, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))),
    (0xfff4fff1ffd0a010, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x3000000054040, .force 2 1 (.force 51 34 (.force 19 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59))))))),
    (0x800, .force 8 4 (.force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))),
    (0x8000800080000, .force 1 2 (.force 8 4 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.force 41 60 (.force 45 37 (.force 56 11 (.fork 8 4 40)))))))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_200780,
     True.intro⟩

public theorem win_1029_200882 : Winning 29 0x1029 0x200882 :=
  nodePacked 41 2 false
    [(0xefeeecce6a8ee644, .force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0x10000500110, .force 9 6 (.force 15 10 (.force 14 13 (.force 25 57 (.force 38 51 (.force 35 44 (.force 26 50 (.force 24 27 (.fork 48 36 37))))))))),
    (0x1011103195010000, .force 9 6 (.force 10 15 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_200a80 : Winning 29 0x1029 0x200a80 :=
  nodePacked 51 1 false
    [(0x800080006, .force 38 25 (.force 15 10 (.force 8 4 (.force 39 27 (.force 37 36 (.force 14 13 (.fork 26 48 50))))))),
    (0xfff0fff1ffd0e050, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x100, .force 10 15 (.force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))))),
    (0x400, .force 8 4 (.force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))))),
    (0x7000600070000, .force 25 38 (.force 19 35 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_202480 : Winning 29 0x1029 0x202480 :=
  nodePacked 51 1 false
    [(0xed77edb7ed97c906, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x1280124012400250, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 2 1 (.force 8 4 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_202c00 : Winning 29 0x1029 0x202c00 :=
  nodePacked 51 1 false
    [(0xed77edb7ed97c086, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x1280124012400050, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x100, .force 9 6 (.force 19 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))),
    (0x200, .force 8 4 (.force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))),
    (0x800080000, .force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208014 : Winning 29 0x1029 0x208014 :=
  nodePacked 38 1 false
    [(0xedb7ed3fe5976d82, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x80000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))),
    (0x1240128018400000, .force 9 6 (.force 51 25 (.force 17 34 (.force 1 13 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))]
    [6, 9, 25, 51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_200000010a2,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_20000001482,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_60000001082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8000020000001082,
     True.intro⟩

public theorem win_1029_208044 : Winning 29 0x1029 0x208044 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeece2a82, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x10000000110, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 36 24 39)))))))))),
    (0x111001001010000, .force 41 22 (.force 8 4 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43)))))))]
    [10, 14, 20, 28, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0004000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_70004000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_30004000010001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_30004000040001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_30004040000001,
     True.intro⟩

public theorem win_1029_208082 : Winning 29 0x1029 0x208082 :=
  nodePacked 41 2 false
    [(0xedb7ddb7ad976d14, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x248204842080240, .force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0x1000000010400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 59 42 (.fork 27 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208084 : Winning 29 0x1029 0x208084 :=
  nodePacked 60 1 false
    [(0xefeeeeee6ace6e42, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011185110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2080c0 : Winning 29 0x1029 0x2080c0 :=
  nodePacked 48 1 false
    [(0xee6efeaeeece6e06, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1190015011100110, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 13 9 (.force 49 17 (.force 25 37 (.fork 51 38 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208104 : Winning 29 0x1029 0x208104 :=
  nodePacked 51 1 false
    [(0xed77edb7ed972882, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x1280124012404410, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 6 13)))))),
    (0x240, .force 25 38 (.force 19 35 (.force 22 28 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))),
    (0x800080000, .force 6 9 (.force 7 4 (.force 38 25 (.force 22 54 (.force 37 52 (.force 36 39 (.force 48 24 (.force 33 18 (.fork 41 45 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208140 : Winning 29 0x1029 0x208140 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))),
    (0xfff0fff1ffd02a90, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x3000600024400, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13)))))),
    (0x40008000d0000, .force 25 38 (.force 1 2 (.force 13 9 (.force 49 37 (.fork 17 33 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208280 : Winning 29 0x1029 0x208280 :=
  nodePacked 48 1 false
    [(0x200e0206000e0006, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xdff0fdf8ffd06d50, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208440 : Winning 29 0x1029 0x208440 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeece2082, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13)))))),
    (0x111011001110a00, .force 8 4 (.force 22 41 (.force 28 44 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x4000, .force 2 1 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))))),
    (0x100000000000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.force 38 51 (.force 39 37 (.force 50 14 (.fork 2 1 34)))))))))))))]
    [2, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0004000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_90004000040001,
     True.intro⟩

public theorem win_1029_208840 : Winning 29 0x1029 0x208840 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeece6086, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001010110, .force 41 22 (.force 1 2 (.force 9 13 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))),
    (0x100600, .force 8 4 (.force 22 41 (.force 28 44 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x100010000000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_208a00 : Winning 29 0x1029 0x208a00 :=
  nodePacked 51 1 false
    [(0x7000600050006, .force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 4 7 8)))))),
    (0xfff0fff1ffd060d0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400, .force 8 4 (.force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x20000, .force 19 35 (.force 25 38 (.force 22 28 (.force 2 1 (.force 42 62 (.fork 8 4 59))))))]
    [8, 19, 35] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_70004000000001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_50004000040001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_50004040000001,
     True.intro⟩

public theorem win_1029_20a080 : Winning 29 0x1029 0x20a080 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0xfff4fff07bd04f50, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x800080000, .force 4 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 2 1 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_210012 : Winning 29 0x1029 0x210012 :=
  nodePacked 38 2 false
    [(0xcdb7edb7699eed84, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))),
    (0x1240100810400240, .force 15 10 (.force 14 13 (.force 26 50 (.force 48 37 (.force 25 51 (.fork 24 27 36)))))),
    (0x8000002000000, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28)))))))]
    [26, 31, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_24800000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_120800000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_20804000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_100020800000802,
     True.intro⟩

public theorem win_1029_210042 : Winning 29 0x1029 0x210042 :=
  nodePacked 41 2 false
    [(0x10100224004cc84, .force 8 4 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))),
    (0xeefefddd3b9a2310, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33)))))),
    (0x1000000000400000, .force 15 10 (.force 11 7 (.force 14 13 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25)))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208209_24800000402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208209_120800000402,
     True.intro⟩

public theorem win_1029_210440 : Winning 29 0x1029 0x210440 :=
  nodePacked 14 1 false
    [(0xffffffff7bde0990, .force 1 2 (.fork 13 9 15))]
    [1, 2, 9, 13, 15, 26, 31] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40100000160,
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_802000004442),
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_802000000642),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40100000860,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_40100008060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_42100000060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_840100000060,
     True.intro⟩

public theorem win_1029_218040 : Winning 29 0x1029 0x218040 :=
  nodePacked 25 1 false
    [(0x20006, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0xfff4dd9979dc0990, .force 1 2 (.force 13 9 (.force 49 37 (.force 17 33 (.fork 51 34 38))))),
    (0xb002600006600, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x4000000000, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.force 18 48 (.force 26 30 (.force 45 37 (.force 24 27 (.force 56 11 (.fork 8 4 40)))))))))))))),
    (0x220000000000, .force 1 2 (.force 13 9 (.force 49 37 (.force 51 38 (.fork 17 33 34)))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_2481400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_10481400,
     True.intro⟩

public theorem win_1029_220440 : Winning 29 0x1029 0x220440 :=
  nodePacked 60 1 false
    [(0xeeeeeeefcccca082, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001010910, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13)))))),
    (0x100200, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x4000, .force 2 1 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))))]
    [2, 25, 28, 29, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0000000000003,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_9000000000000b,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_90000000040003,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_90000000000007,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_90000040000003,
     True.intro⟩

public theorem win_1029_240012 : Winning 29 0x1029 0x240012 :=
  nodePacked 38 2 false
    [(0xcdb7edb7fd93ed84, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x1240100800480240, .force 15 10 (.force 14 13 (.force 26 50 (.force 48 37 (.force 25 51 (.fork 24 27 36)))))),
    (0x8000002000000, .force 15 10 (.force 14 13 (.force 6 9 (.force 11 7 (.force 26 50 (.force 41 56 (.fork 22 54 60)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_28004000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_100028000000802,
     True.intro⟩

public theorem win_1029_240210 : Winning 29 0x1029 0x240210 :=
  nodePacked 38 1 false
    [(0xfff2ff8bf0db00c2, .force 15 10 (.force 14 13 (.force 26 50 (.force 25 51 (.force 48 37 (.fork 24 27 36)))))),
    (0x400000004, .force 15 10 (.force 51 25 (.force 39 27 (.force 14 13 (.force 37 36 (.fork 26 48 50)))))),
    (0x500300d00ed00, .force 2 1 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46))))))),
    (0x8000002000000, .force 15 10 (.force 11 7 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_240300 : Winning 29 0x1029 0x240300 :=
  nodePacked 60 1 false
    [(0xeeeedcddba0b6056, .force 41 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x111212245900880, .force 10 15 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 2 1 14))))))),
    (0x8000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 22 41 (.force 6 7 (.force 38 54 (.fork 25 19 51))))))))),
    (0x20000400000, .force 28 44 (.force 15 10 (.force 11 7 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_82000000800081,
     True.intro⟩

public theorem win_1029_240440 : Winning 29 0x1029 0x240440 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeecaa082, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001010910, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13)))))),
    (0x100200, .force 8 4 (.force 22 41 (.force 28 44 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x4000, .force 2 1 (.force 41 22 (.force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 45 30 (.force 13 14 (.force 2 1 (.force 61 29 (.fork 62 42 63))))))))))))]
    [2, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b2000000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_92000000040001,
     True.intro⟩

public theorem win_1029_240600 : Winning 29 0x1029 0x240600 :=
  nodePacked 60 1 false
    [(0xee6eeeaeee0be8c6, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x11011101100000, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 4 7 8)))))),
    (0x180004000c00000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 13 14 (.force 45 30 (.force 61 29 (.force 2 1 (.fork 62 42 63))))))))))))]
    [4, 8, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_82000000100081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_82000000800081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_82000000040081,
     True.intro⟩

public theorem win_1029_248040 : Winning 29 0x1029 0x248040 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeeca6e86, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001010110, .force 41 22 (.force 1 2 (.force 9 13 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))),
    (0x100000, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x100010000000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_248200 : Winning 29 0x1029 0x248200 :=
  nodePacked 22 1 false
    [(0x6888044802080006, .force 4 8 (.force 7 6 (.force 52 37 (.force 36 20 (.force 48 24 (.fork 60 41 56)))))),
    (0x10000110, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25))))))))),
    (0x9777f9b7ed936cc0, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))))),
    (0x20000000000, .force 4 8 (.force 6 7 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_280042 : Winning 29 0x1029 0x280042 :=
  nodePacked 41 2 false
    [(0x10000224000cc84, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0xeefefdddbb932310, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x4040000, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x1001000000400000, .force 10 15 (.force 8 4 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_280044 : Winning 29 0x1029 0x280044 :=
  nodePacked 48 1 false
    [(0xeeeeeeeefec6aa82, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x10111101110110, .force 18 33 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))),
    (0x1100000000004000, .force 10 15 (.force 36 24 (.force 33 18 (.force 8 4 (.force 9 11 (.force 1 13 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000021002001,
     True.intro⟩

public theorem win_1029_288040 : Winning 29 0x1029 0x288040 :=
  nodePacked 48 1 false
    [(0xee6efeaeeec66e86, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1190015011100110, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 13 9 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 49 17 (.force 16 28 (.force 25 37 (.fork 51 38 50)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
