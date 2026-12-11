module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100b_2000000200000204 : Winning 29 0x100b 0x2000000200000204 :=
  nodePacked 60 4 false
    [(0x11001100000110, .force 41 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))),
    (0xcfeeeeeceeeeece0, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100010010000, .force 20 40 (.force 4 8 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.fork 51 25 57))))))),
    (0x10001100000, .force 22 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 8 4 (.force 42 59 (.force 63 21 (.fork 46 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200000404 : Winning 29 0x100b 0x2000000200000404 :=
  nodePacked 60 4 false
    [(0x11011001110110, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))),
    (0xcfeeeeeceeeeaaa0, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100110004000, .force 6 9 (.force 20 40 (.force 22 41 (.force 21 23 (.force 38 54 (.force 42 63 (.force 34 46 (.fork 51 17 25))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_b0000000002400,
     True.intro⟩

public theorem win_100b_2000000200000804 : Winning 29 0x100b 0x2000000200000804 :=
  nodePacked 60 4 false
    [(0x11011101110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0xcfeeeeeceeeee6e0, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100010000000, .force 8 4 (.force 40 20 (.force 24 56 (.force 41 22 (.force 42 43 (.force 9 6 (.fork 25 57 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000200002004 : Winning 29 0x100b 0x2000000200002004 :=
  nodePacked 60 4 false
    [(0x111011101100110, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0xceeeceecceefcee0, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x100010000000, .force 20 40 (.force 4 8 (.force 22 41 (.force 21 23 (.force 38 55 (.fork 6 9 54))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000000002444,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000000006440,
     True.intro⟩

public theorem win_100b_2000000200008004 : Winning 29 0x100b 0x2000000200008004 :=
  nodePacked 60 4 false
    [(0x111011101100110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0xceeeeeeceeef6ee0, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000800000014 : Winning 29 0x100b 0x2000000800000014 :=
  nodePacked 60 5 false
    [(0xcdb7edb7edb7eda0, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x240, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.force 41 22 (.force 42 43 (.force 21 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))))),
    (0x248024002480000, .force 9 6 (.force 5 13 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))),
    (0x100010000000, .force 20 40 (.force 6 9 (.force 22 41 (.force 38 54 (.force 21 23 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000000800000104 : Winning 29 0x100b 0x2000000800000104 :=
  nodePacked 25 4 false
    [(0xcfb7edb7edb7e0b0, .force 6 9 (.force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44))))),
    (0x640, .force 51 38 (.force 17 34 (.force 33 49 (.force 21 29 (.force 18 48 (.force 19 16 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))))),
    (0x1040120010400800, .force 9 6 (.force 13 5 (.force 14 15 (.force 49 37 (.force 33 17 (.force 48 18 (.fork 51 38 50))))))),
    (0x8004000080000, .force 9 6 (.force 13 5 (.force 49 37 (.force 17 33 (.force 21 29 (.force 42 63 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000002000000014 : Winning 29 0x100b 0x2000002000000014 :=
  nodePacked 51 5 false
    [(0xdff4ffd0fff0efe0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 41 60 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000002000000024 : Winning 29 0x100b 0x2000002000000024 :=
  nodePacked 21 4 false
    [(0x80000000000110, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51))))))),
    (0x5777bb9fddddeec0, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8808440022020000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000000000, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000002000000044 : Winning 29 0x100b 0x2000002000000044 :=
  nodePacked 51 4 false
    [(0xdff4ffd0fff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 25 38 (.force 8 4 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 35 19 (.force 41 44 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080881000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10088801000,
     True.intro⟩

public theorem win_100b_2000002000000104 : Winning 29 0x100b 0x2000002000000104 :=
  nodePacked 51 4 false
    [(0xdff4ffd0fff0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 6 (.force 25 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 6 9 (.force 21 63 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000002000000204 : Winning 29 0x100b 0x2000002000000204 :=
  nodePacked 51 4 false
    [(0xdff4ffd0fff0edf0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0x400020000, .force 8 4 (.force 19 35 (.force 25 38 (.force 42 59 (.force 22 28 (.force 41 60 (.force 43 40 (.fork 63 21 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000002000000404 : Winning 29 0x100b 0x2000002000000404 :=
  nodePacked 51 4 false
    [(0xdff4ffd0fff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x1000700074000, .force 6 9 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))),
    (0x2000800080000, .force 8 4 (.force 25 38 (.force 42 59 (.force 17 34 (.fork 21 29 63)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080881000,
     True.intro⟩

public theorem win_100b_2000002000000804 : Winning 29 0x100b 0x2000002000000804 :=
  nodePacked 51 4 false
    [(0xdff4ffd0fff0e7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 6 (.force 19 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))),
    (0x800080000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000002000002004 : Winning 29 0x100b 0x2000002000002004 :=
  nodePacked 25 4 false
    [(0x8880440000220110, .force 6 9 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))),
    (0x57779b9fddddcee0, .force 4 8 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46))))),
    (0x8004000000000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_10004000100810,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_10005000000810,
     True.intro⟩

public theorem win_100b_2000002000008004 : Winning 29 0x100b 0x2000002000008004 :=
  nodePacked 51 4 false
    [(0xdff4ffd0fbf06ff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x2000700070000, .force 9 6 (.force 19 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))),
    (0x800080000, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63)))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_8010002801000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_14002801000,
     True.intro⟩

public theorem win_100b_2000008000000014 : Winning 29 0x100b 0x2000008000000014 :=
  nodePacked 51 5 false
    [(0xddd0ff71fff0efe0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x227000600070000, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x800080000, .force 38 25 (.force 6 9 (.force 34 17 (.force 22 54 (.force 41 60 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000008000000024 : Winning 29 0x100b 0x2000008000000024 :=
  nodePacked 51 4 false
    [(0xddd0ff71fff0efd0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x227000600070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60))))),
    (0x800080000, .force 4 8 (.force 38 25 (.force 34 17 (.force 42 46 (.fork 21 55 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000008000000044 : Winning 29 0x100b 0x2000008000000044 :=
  nodePacked 51 4 false
    [(0xddd0ff71fff0abb0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x227000a000d0000, .force 34 17 (.force 4 8 (.force 38 25 (.force 42 46 (.fork 21 55 63))))),
    (0x400020000, .force 35 19 (.force 4 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080882000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10088802000,
     True.intro⟩

public theorem win_100b_2000008000000104 : Winning 29 0x100b 0x2000008000000104 :=
  nodePacked 51 4 false
    [(0xdff47770fff0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3880700070000, .force 6 9 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 25 38 (.force 17 34 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000008000000204 : Winning 29 0x100b 0x2000008000000204 :=
  nodePacked 51 4 false
    [(0xddd0ff71fff0edf0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x227000a000d0000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0x400020000, .force 35 19 (.force 38 25 (.force 41 44 (.force 4 8 (.force 22 60 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000008000000404 : Winning 29 0x100b 0x2000008000000404 :=
  nodePacked 51 4 false
    [(0xdff47770fff0abb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3880700074000, .force 6 9 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 21 63 (.fork 4 8 55)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080882000,
     True.intro⟩

public theorem win_100b_2000008000000804 : Winning 29 0x100b 0x2000008000000804 :=
  nodePacked 51 4 false
    [(0xddd0ff71fff0e7f0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x227000600070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 21 63 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000008000002004 : Winning 29 0x100b 0x2000008000002004 :=
  nodePacked 51 4 false
    [(0xdff45770dff0cff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3880b000d0000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0x400020000, .force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60)))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_11100804000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10001802100,
     True.intro⟩

public theorem win_100b_2000008000008004 : Winning 29 0x100b 0x2000008000008004 :=
  nodePacked 51 4 false
    [(0xdff47770fff06ff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3880700070000, .force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2000200000000014 : Winning 29 0x100b 0x2000200000000014 :=
  nodePacked 51 5 false
    [(0xdff4dff0dff0cfe0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 6 9 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x800080000, .force 34 17 (.force 38 25 (.force 42 46 (.force 21 63 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10041800100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_110100800020,
     True.intro⟩

public theorem win_100b_2000200000000024 : Winning 29 0x100b 0x2000200000000024 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff0cfd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000f000f0000, .force 38 25 (.force 4 8 (.force 6 9 (.force 21 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10011800100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_110100800010,
     True.intro⟩

public theorem win_100b_2000200000000044 : Winning 29 0x100b 0x2000200000000044 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff08bb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 34 17 (.force 38 25 (.force 4 8 (.force 21 55 (.fork 42 46 63))))),
    (0x400020000, .force 35 19 (.force 38 25 (.force 41 44 (.force 4 8 (.force 21 55 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))))]
    [10, 13, 14, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080880100,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10081800100,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10088800100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_110100800080,
     True.intro⟩

public theorem win_100b_2000200000000084 : Winning 29 0x100b 0x2000200000000084 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff0cf70, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000f000f0000, .force 38 25 (.force 4 8 (.force 6 9 (.force 21 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10021800100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_110100800040,
     True.intro⟩

public theorem win_100b_2000200000000104 : Winning 29 0x100b 0x2000200000000104 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff0cef0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 9 6 (.force 25 38 (.force 19 35 (.force 22 28 (.fork 41 57 60))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 25 38 (.force 17 34 (.fork 49 33 37)))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10001840100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_20110100800000,
     True.intro⟩

public theorem win_100b_2000200000000204 : Winning 29 0x100b 0x2000200000000204 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff0cdf0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0x400020000, .force 8 4 (.force 25 38 (.force 42 59 (.force 19 35 (.force 21 63 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10001810100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_10110100800000,
     True.intro⟩

public theorem win_100b_2000200000000404 : Winning 29 0x100b 0x2000200000000404 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff08bb0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700074000, .force 6 9 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))),
    (0x800080000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.fork 17 29 34)))))]
    [6, 13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10080880100,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10001880100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_80110100800000,
     True.intro⟩

public theorem win_100b_2000200000000804 : Winning 29 0x100b 0x2000200000000804 :=
  nodePacked 51 4 false
    [(0xdff4dff0dff0c7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b000d0000, .force 34 17 (.force 38 25 (.force 4 8 (.force 21 55 (.fork 42 46 63))))),
    (0x400020000, .force 9 6 (.force 25 38 (.force 19 35 (.force 22 28 (.fork 41 57 60)))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10001820100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_40110100800000,
     True.intro⟩

public theorem win_100b_2000200000002004 : Winning 29 0x100b 0x2000200000002004 :=
  nodePacked 29 4 false
    [(0x80000000000110, .force 6 9 (.force 63 46 (.force 23 43 (.force 21 42 (.force 22 20 (.force 38 54 (.fork 25 17 51))))))),
    (0x17770bbfdd9dcee0, .force 4 8 (.force 63 46 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x4808000002420000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 21 38 42))))))),
    (0x200000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))))),
    (0x4000000000, .force 9 6 (.force 63 46 (.force 42 21 (.force 43 23 (.force 41 40 (.force 25 57 (.fork 8 4 59))))))),
    (0x40000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 63 46 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))))]
    [44, 46, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2b001_2000300004002,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2b001_2000600004002,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2b001_2000a00004002,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2b001_a000200004002,
     True.intro⟩

public theorem win_100b_2000200000008004 : Winning 29 0x100b 0x2000200000008004 :=
  nodePacked 60 4 false
    [(0x101011101110110, .force 22 41 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0xcefeceeeceee4ee0, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20004000004440,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20004000004404,
     True.intro⟩

public theorem win_100b_2000200020000004 : Winning 29 0x100b 0x2000200020000004 :=
  nodePacked 13 4 false
    [(0xdfffdfffdfffcd90, .fork 9 5 6),
    (0x40, .force 5 9 (.fork 15 10 14))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1099_80008000800120,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1099_80008000800140,
     True.intro⟩

public theorem win_100b_2001000000000014 : Winning 29 0x100b 0x2001000000000014 :=
  nodePacked 25 5 false
    [(0xcfb0edbfedb7eda0, .force 6 9 (.force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44))))),
    (0x42000000000240, .force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000120010080000, .force 9 6 (.force 51 38 (.force 17 34 (.force 49 33 (.fork 13 5 37))))),
    (0xc004000400000, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2001000000000104 : Winning 29 0x100b 0x2001000000000104 :=
  nodePacked 25 4 false
    [(0xcdf6edb7edb7a8b0, .force 51 38 (.force 19 35 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x240, .force 51 38 (.force 17 34 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x1200100010484400, .force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.fork 9 5 6))))),
    (0x8004800000000, .force 9 6 (.force 13 5 (.force 41 57 (.force 49 37 (.force 17 33 (.force 21 29 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))))),
    (0x20000000000, .force 51 38 (.force 9 6 (.force 17 34 (.force 49 33 (.fork 13 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_2002000000000014 : Winning 29 0x100b 0x2002000000000014 :=
  nodePacked 60 5 false
    [(0xcd95edbfedb7eda0, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x48000000000240, .force 41 22 (.force 44 28 (.force 40 20 (.force 38 35 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))),
    (0x24000480000, .force 9 6 (.force 5 13 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))),
    (0x2000000, .force 9 6 (.force 20 40 (.force 28 44 (.force 16 24 (.force 22 41 (.force 21 23 (.force 26 31 (.force 18 30 (.fork 48 32 33))))))))),
    (0x100010000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 25 57 59))))))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000000100700,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600020_20000000100e00,
     True.intro⟩

public theorem win_100b_2002000000000104 : Winning 29 0x100b 0x2002000000000104 :=
  nodePacked 22 4 false
    [(0xcd95edbfedb7e0b0, .force 60 41 (.force 6 9 (.force 28 44 (.force 38 54 (.fork 25 19 51))))),
    (0x48000000000e40, .force 60 41 (.force 20 40 (.force 21 23 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 63 42 46))))))),
    (0x80000, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 25 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))),
    (0x2000000, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))),
    (0x10000000, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x4000000000, .force 9 6 (.force 5 13 (.force 10 15 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x100000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 41 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 34 17 (.force 42 46 (.force 41 44 (.force 43 40 (.fork 63 21 23)))))))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_4044000000000802,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_4404000000000802,
     True.intro⟩

public theorem win_100b_4000040000200004 : Winning 29 0x100b 0x4000040000200004 :=
  nodePacked 22 4 false
    [(0xed30, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x240, .force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xbffffbffff9f0080, .force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_4000042000000004 : Winning 29 0x100b 0x4000042000000004 :=
  nodePacked 22 4 false
    [(0xadb0, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x240, .force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48)))))),
    (0xbfff7bdeffbf4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_2000024800000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_2000124000000002,
     True.intro⟩

public theorem win_100b_6000040000000004 : Winning 29 0x100b 0x6000040000000004 :=
  nodePacked 22 4 false
    [(0x800000000000adb0, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))),
    (0x240, .force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xffffbffffbf4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20800d_e000020000000002,
     True.intro⟩

public theorem win_1029_2000010012 : Winning 29 0x1029 0x2000010012 :=
  nodePacked 38 2 false
    [(0xedb7ed97fdb6ed84, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x40020000000240, .force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0x1208100802480000, .force 6 9 (.force 10 15 (.force 14 2 (.force 26 50 (.force 42 58 (.force 63 21 (.fork 46 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2000010042 : Winning 29 0x1029 0x2000010042 :=
  nodePacked 60 2 false
    [(0xeeeeeeceeeeeee84, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111011101100110, .force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))),
    (0x100010000000, .force 8 4 (.force 20 40 (.force 22 41 (.force 21 23 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2400000012 : Winning 29 0x1029 0x2400000012 :=
  nodePacked 41 2 false
    [(0xedb7ed93fdb7ed84, .force 6 9 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))),
    (0x200004000000240, .force 15 10 (.force 14 13 (.force 60 22 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x1048100802480000, .force 9 6 (.force 10 15 (.force 11 8 (.force 26 56 (.force 42 58 (.force 63 21 (.fork 43 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2400000042 : Winning 29 0x1029 0x2400000042 :=
  nodePacked 41 2 false
    [(0xefaeec8aeeaeee04, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0x1010000000110, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25))))))),
    (0x1050105111510080, .force 10 15 (.force 8 4 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2800000012 : Winning 29 0x1029 0x2800000012 :=
  nodePacked 60 2 false
    [(0xcdb7cd95ed97ed84, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x200000240, .force 41 22 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x2248224002680000, .force 9 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15))))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 10 15 (.force 8 11 (.fork 42 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2800000210 : Winning 29 0x1029 0x2800000210 :=
  nodePacked 63 1 false
    [(0x20000c0100f00006, .force 46 29 (.force 15 10 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))),
    (0xfff71d6ff0fedc0, .force 1 2 (.force 21 42 (.force 41 61 (.force 22 60 (.fork 23 20 43))))),
    (0x5000820000000000, .force 43 23 (.force 42 21 (.force 15 10 (.force 11 7 (.force 59 27 (.force 25 8 (.fork 51 38 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000008012 : Winning 29 0x1029 0x4000008012 :=
  nodePacked 21 2 false
    [(0x6da790ab9d0d6d84, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x1250290040d00240, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 29 46 (.fork 17 25 51)))))))),
    (0x8000022020000, .force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.fork 36 24 44)))))))),
    (0x400000000, .force 63 42 (.force 46 29 (.force 53 37 (.force 48 58 (.force 32 16 (.force 36 24 (.force 40 44 (.force 23 43 (.fork 20 22 60))))))))),
    (0x1000000000, .force 9 6 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 7 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))))),
    (0x20000000000, .force 63 42 (.force 9 6 (.force 53 37 (.force 48 58 (.force 43 23 (.force 46 29 (.force 32 16 (.force 33 18 (.force 35 34 (.force 47 39 (.force 36 24 (.fork 44 40 45))))))))))))]
    [42, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_44000008012,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2086408000_b000048200000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_8000004000008012,
     True.intro⟩

public theorem win_1029_4000008042 : Winning 29 0x1029 0x4000008042 :=
  nodePacked 60 2 false
    [(0xeebeee8eeaae6e84, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x110, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 24 36 (.fork 16 28 32)))))))),
    (0x141000115010000, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.fork 4 8 36)))))),
    (0x3000000000, .force 20 40 (.force 8 4 (.force 22 41 (.force 21 23 (.force 42 63 (.force 25 59 (.fork 28 19 44)))))))]
    [20, 22, 40, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1010004000010020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1011004000000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1010004080000020,
     moveForcesPacked 41 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004608010_1011004040000020),
     True.intro⟩

public theorem win_1029_4000008082 : Winning 29 0x1029 0x4000008082 :=
  nodePacked 25 2 false
    [(0x703ff0bffd1f6c04, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))),
    (0xc80000000000110, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 21 29 (.force 23 20 (.fork 63 42 43))))))))),
    (0x3400b0000c00240, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 37 53 (.force 49 13 (.force 51 34 (.force 48 50 (.fork 32 16 47))))))))),
    (0x200000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 26 30 (.force 45 37 (.force 24 27 (.force 56 11 (.fork 8 4 40))))))))))))),
    (0x8000040000000000, .force 8 4 (.force 9 6 (.force 11 10 (.force 41 57 (.force 26 56 (.force 24 27 (.force 22 60 (.force 48 36 (.fork 18 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000008102 : Winning 29 0x1029 0x4000008102 :=
  nodePacked 21 2 false
    [(0xef0ffc9fff0f6004, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xb0002000000c90, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0x40000000d00240, .force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.force 33 18 (.force 29 46 (.force 34 35 (.fork 17 25 51)))))))),
    (0x1000030000000000, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000008202 : Winning 29 0x1029 0x4000008202 :=
  nodePacked 60 2 false
    [(0xee7eeeaeeece6cc4, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100000000000110, .force 41 22 (.force 44 28 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.fork 32 36 47))))))),
    (0x81000010210000, .force 20 40 (.force 4 8 (.force 52 36 (.force 7 6 (.fork 22 37 41))))),
    (0x100000, .force 4 8 (.force 7 6 (.force 22 41 (.force 52 37 (.force 48 56 (.force 33 18 (.force 32 16 (.force 28 44 (.force 35 34 (.fork 19 25 51)))))))))),
    (0x101001000000, .force 41 22 (.force 4 8 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x10100000000, .force 4 8 (.force 44 28 (.force 7 6 (.force 22 41 (.force 52 37 (.force 36 20 (.fork 48 24 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000a010 : Winning 29 0x1029 0x400000a010 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46))))))),
    (0xfff78bf7f0f4fc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x5000810080d00000, .force 1 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x20000000000, .force 1 2 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 34 35 51))))))))),
    (0x40000000000, .force 1 2 (.force 9 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46)))))))),
    (0x8000000000000000, .force 1 2 (.force 6 9 (.force 37 53 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.fork 32 36 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000a040 : Winning 29 0x1029 0x400000a040 :=
  nodePacked 22 1 false
    [(0xc0000c0800a00006, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x2fffe0b7ff0f4f90, .force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x1000000000100000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63)))))))),
    (0x130000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.fork 37 7 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000a080 : Winning 29 0x1029 0x400000a080 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xfff2ffb0fff04f50, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000a100 : Winning 29 0x1029 0x400000a100 :=
  nodePacked 60 1 false
    [(0xa000060000a00006, .force 20 40 (.force 6 9 (.force 4 7 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x4fbff0bfff0f4e90, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x40080000000040, .force 2 1 (.force 22 41 (.force 42 62 (.force 21 63 (.fork 20 23 40))))),
    (0x10000100000, .force 2 1 (.force 22 41 (.force 42 62 (.force 21 63 (.force 37 53 (.force 7 52 (.fork 6 4 9))))))),
    (0x400000, .force 1 2 (.force 28 44 (.force 6 9 (.force 4 7 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000a200 : Winning 29 0x1029 0x400000a200 :=
  nodePacked 60 1 false
    [(0xeefeee8eeaee4cc6, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x101103115010110, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 8 4 (.force 22 41 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 28 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000c200 : Winning 29 0x1029 0x400000c200 :=
  nodePacked 48 1 false
    [(0x8000e000e0006, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xfff2ffb0fbf02dd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 7 6 (.force 22 37 (.fork 60 41 56))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_1002220000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2220040008000,
     True.intro⟩

public theorem win_1029_4002008040 : Winning 29 0x1029 0x4002008040 :=
  nodePacked 22 1 false
    [(0xe0002c0040a00006, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xfffd0bfbd1f6f90, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x30000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.fork 37 7 53)))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8000002004001020,
     True.intro⟩

public theorem win_1029_4002008200 : Winning 29 0x1029 0x4002008200 :=
  nodePacked 41 1 false
    [(0xe0002c0040a00006, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xfffd0bfbd1f6dd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x10000400000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47))))))),
    (0x1000000000000000, .force 1 2 (.force 4 8 (.force 7 6 (.force 21 61 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4008008040 : Winning 29 0x1029 0x4008008040 :=
  nodePacked 22 1 false
    [(0xe000040800a00006, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xff7e837f70f6f90, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x1000000000100000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63)))))))),
    (0x130000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.fork 37 7 53)))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_3001001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_1002001001020,
     True.intro⟩

public theorem win_1029_4008008200 : Winning 29 0x1029 0x4008008200 :=
  nodePacked 37 1 false
    [(0xef07fc1f77076006, .force 4 8 (.force 7 6 (.force 22 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0xd0010080080dd0, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))),
    (0x1000020000d00000, .force 8 4 (.force 1 2 (.force 21 53 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 49 13 33))))))),
    (0x20000000200000, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 41 60 (.force 42 62 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_402020041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000402000041,
     True.intro⟩

end TicTacToe.Qubic
