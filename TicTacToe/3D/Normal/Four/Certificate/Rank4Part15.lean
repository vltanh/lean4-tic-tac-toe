module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21009_10420000002 : Winning 29 0x21009 0x10420000002 :=
  nodePacked 38 2 false
    [(0xedf7ecb3cdbdedb4, .force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x400240, .force 4 8 (.force 21 55 (.force 51 25 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))),
    (0x1208120812000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 21 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_20004200004 : Winning 29 0x21009 0x20004200004 :=
  nodePacked 16 1 false
    [(0xdef3fdf3fbd0e7f0, .force 51 34 (.fork 19 18 35)),
    (0xc000c000c0000, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [1, 11, 56, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_20004200006,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_20004200804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_100020004200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_2000020004200004,
     True.intro⟩

public theorem win_21009_400000c0002 : Winning 29 0x21009 0x400000c0002 :=
  nodePacked 25 2 false
    [(0xfff7fbbbfdf1eff4, .fork 51 34 38),
    (0x8004400000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_400000c0004 : Winning 29 0x21009 0x400000c0004 :=
  nodePacked 22 1 false
    [(0xffb3fbbbfdb1edb2, .force 6 9 (.force 38 54 (.fork 51 25 34))),
    (0x48004002000240, .force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x4000000000000, .force 34 51 (.force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_20200030002,
     True.intro⟩

public theorem win_21009_40200200100 : Winning 29 0x21009 0x40200200100 :=
  nodePacked 25 1 false
    [(0xfff7fbb9fdddeef6, .fork 51 34 38),
    (0x400000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 34 35))))),
    (0x8000000000000, .force 9 6 (.force 41 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40220000100 : Winning 29 0x21009 0x40220000100 :=
  nodePacked 25 1 false
    [(0xfff7fbb9ddfdeef6, .fork 51 34 38),
    (0x400000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 34 35))))),
    (0x8000000000000, .force 9 6 (.force 41 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40400080002 : Winning 29 0x21009 0x40400080002 :=
  nodePacked 25 2 false
    [(0xff77fbbbddd5eee4, .force 38 51 (.force 4 8 (.fork 21 29 55))),
    (0x88000020200110, .force 9 6 (.force 41 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52)))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501009_70010000010,
     True.intro⟩

public theorem win_21009_40400080004 : Winning 29 0x21009 0x40400080004 :=
  nodePacked 22 1 false
    [(0xf703bbbbdd91e0a2, .force 6 9 (.force 4 8 (.force 38 54 (.force 21 55 (.fork 25 29 51))))),
    (0x10000000000910, .force 6 9 (.force 38 54 (.force 25 51 (.force 60 41 (.force 21 29 (.fork 20 23 40)))))),
    (0x8e8000022200640, .force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))]
    [18, 38, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_20200030002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_22200010002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_220200010002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_2020200010002,
     True.intro⟩

public theorem win_21009_40400080010 : Winning 29 0x21009 0x40400080010 :=
  nodePacked 38 1 false
    [(0x8000000000006, .force 6 9 (.force 22 54 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x2e0, .force 1 2 (.force 25 51 (.force 21 29 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0xcdb7f9bbddd5ed00, .force 9 6 (.force 25 51 (.force 41 57 (.force 21 29 (.fork 1 2 61))))),
    (0x3240020020200000, .force 1 2 (.force 9 6 (.force 25 51 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000, .force 1 2 (.force 6 9 (.force 33 49 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40400080020 : Winning 29 0x21009 0x40400080020 :=
  nodePacked 38 1 false
    [(0xff77fbbbddd5eec6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000002200110, .force 1 2 (.force 6 9 (.force 33 49 (.force 22 54 (.force 41 60 (.force 35 44 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0x20000000, .force 1 2 (.force 9 6 (.force 4 8 (.force 21 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x8000000000000, .force 1 2 (.force 9 6 (.force 4 8 (.force 21 55 (.force 41 61 (.fork 25 29 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40400080040 : Winning 29 0x21009 0x40400080040 :=
  nodePacked 22 1 false
    [(0xe004080022a44406, .force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xffbb1bbdd01abb0, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.fork 29 25 46)))))),
    (0x100000, .force 1 2 (.force 4 8 (.force 41 60 (.force 21 61 (.force 38 55 (.fork 25 29 51))))))]
    [38, 41, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_22200010020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_60200010020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_220200010020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_248009_8000020200010020,
     True.intro⟩

public theorem win_21009_40400080200 : Winning 29 0x21009 0x40400080200 :=
  nodePacked 48 1 false
    [(0x6000200040006, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0xfff8bbb9fff1edf0, .force 33 18 (.fork 1 2 49))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_b000000000080200,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_e000000000080200,
     True.intro⟩

public theorem win_21009_40400080400 : Winning 29 0x21009 0x40400080400 :=
  nodePacked 38 1 false
    [(0xfb77fbbbd9d5eae6, .force 25 51 (.force 21 29 (.fork 4 8 55))),
    (0x80000020200110, .force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x2000000, .force 1 2 (.force 6 9 (.force 22 54 (.force 41 60 (.force 21 61 (.fork 4 8 55)))))),
    (0x8000000000000, .force 4 8 (.force 21 55 (.force 1 2 (.force 41 61 (.force 22 60 (.fork 6 9 54))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_4100440040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_40000100440040,
     True.intro⟩

public theorem win_21009_44400080000 : Winning 29 0x21009 0x44400080000 :=
  nodePacked 46 1 false
    [(0x2, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.force 14 2 (.force 63 29 (.force 43 23 (.force 62 30 (.force 60 61 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))))))),
    (0x4, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 33 49 (.force 29 63 (.force 21 25 (.force 37 53 (.fork 41 45 61)))))))))),
    (0x10, .force 1 2 (.force 9 6 (.force 33 49 (.force 29 63 (.force 21 25 (.force 61 41 (.fork 13 5 45))))))),
    (0x20, .force 1 2 (.force 9 6 (.force 33 49 (.force 29 63 (.force 25 21 (.force 41 57 (.force 37 45 (.force 22 60 (.force 7 52 (.force 15 11 (.fork 48 18 26))))))))))),
    (0x140, .force 1 2 (.force 29 63 (.force 25 21 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))),
    (0xc480, .force 1 2 (.force 8 4 (.force 29 63 (.force 21 25 (.force 61 41 (.force 13 45 (.fork 9 5 6))))))),
    (0x200, .force 29 63 (.force 25 21 (.force 1 2 (.force 49 33 (.force 13 37 (.force 45 61 (.force 15 14 (.force 60 30 (.fork 44 28 47))))))))),
    (0xfffbbbbbfbf50800, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8))))),
    (0x4000004002000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_48400000002 : Winning 29 0x21009 0x48400000002 :=
  nodePacked 38 2 false
    [(0xff77fb3bd5dd6ee4, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000028208110, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x8000000000000, .force 6 9 (.force 4 8 (.force 21 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))]
    [25] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008089_2001440802),
     True.intro⟩

public theorem win_21009_48400000004 : Winning 29 0x21009 0x48400000004 :=
  nodePacked 38 1 false
    [(0xbf73fb3bd5996ee2, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000028208110, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x8000000000000, .force 6 9 (.force 4 8 (.force 21 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))]
    [18, 22, 25, 50, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_401440004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_40001440004,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008089_2001440804),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_4000001440004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_4000000001440004,
     True.intro⟩

public theorem win_21009_48400000040 : Winning 29 0x21009 0x48400000040 :=
  nodePacked 38 1 false
    [(0xff77fb3bd5dd6ea6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000028208110, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 25 35))))),
    (0x8000000000000, .force 1 2 (.force 4 8 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_2001440400,
     True.intro⟩

public theorem win_21009_48400000200 : Winning 29 0x21009 0x48400000200 :=
  nodePacked 36 1 false
    [(0x6000200040006, .force 8 4 (.force 24 48 (.force 40 56 (.force 60 20 (.fork 44 28 32))))),
    (0xfff8bb29fef9edf0, .force 48 24 (.force 33 18 (.fork 1 2 49))),
    (0x1000000, .force 4 8 (.force 1 2 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 49 (.fork 48 16 18))))))),
    (0x1000000000000, .force 4 8 (.force 20 52 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 21 55 (.fork 25 29 51))))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200101009_270000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200101009_2d0000000040,
     True.intro⟩

public theorem win_21009_4c400000000 : Winning 29 0x21009 0x4c400000000 :=
  nodePacked 46 1 false
    [(0x4000000002006, .force 9 6 (.force 4 8 (.force 29 63 (.force 25 21 (.force 41 57 (.force 22 60 (.force 19 28 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x46f0, .force 1 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 29 63 (.force 21 25 (.force 41 61 (.force 26 31 (.fork 22 30 60))))))))),
    (0x800000c008100, .force 1 2 (.force 33 49 (.force 29 63 (.force 9 6 (.force 13 5 (.force 61 45 (.fork 21 25 41))))))),
    (0xfff3bb0bf3fd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240008009_d440000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240008009_7440000,
     True.intro⟩

public theorem win_21009_80000240004 : Winning 29 0x21009 0x80000240004 :=
  nodePacked 48 1 false
    [(0xeefae6eaeec8eee2, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110110, .force 9 6 (.force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15))))))),
    (0x4001001000000, .force 34 51 (.force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 33 49 (.fork 32 16 35))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_2022800000000001,
     True.intro⟩

public theorem win_21009_80004210000 : Winning 29 0x21009 0x80004210000 :=
  nodePacked 31 1 false
    [(0x100200000cdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60)))))),
    (0x240, .force 2 1 (.force 51 34 (.force 19 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59))))))),
    (0xfffef7df7bdc2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80080210000 : Winning 29 0x21009 0x80080210000 :=
  nodePacked 26 1 false
    [(0x4006, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44)))))),
    (0xfff0f7b979dcaff0, .force 51 34 (.force 38 25 (.force 50 14 (.force 49 48 (.fork 1 2 33))))),
    (0xf004602000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80420000002 : Winning 29 0x21009 0x80420000002 :=
  nodePacked 48 2 false
    [(0xfffef7f0dff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x10000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0xa000c0000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_d0000040000 : Winning 29 0x21009 0xd0000040000 :=
  nodePacked 41 1 false
    [(0xfdf7f0bbfdf9edb6, .force 9 6 (.force 25 57 (.fork 51 34 38))),
    (0x200000000000240, .force 51 34 (.force 35 19 (.fork 38 25 44))),
    (0x8004402000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_e0000040000 : Winning 29 0x21009 0xe0000040000 :=
  nodePacked 40 1 false
    [(0xe7eee0eefce8eee6, .force 20 60 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 32 16 44))))),
    (0x110, .force 1 2 (.force 9 6 (.force 33 49 (.force 34 51 (.force 32 35 (.force 44 36 (.fork 60 20 28))))))),
    (0x1811101103110000, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_100004210000 : Winning 29 0x21009 0x100004210000 :=
  nodePacked 31 1 false
    [(0x87f6, .force 51 34 (.force 19 35 (.force 23 27 (.force 63 43 (.force 29 46 (.force 28 30 (.fork 25 22 38))))))),
    (0x800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15))))),
    (0xfffeefdf7bdc2000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14))))),
    (0x1002000004000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_100080210000 : Winning 29 0x21009 0x100080210000 :=
  nodePacked 26 1 false
    [(0x4006, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 51 34 (.fork 25 38 59)))))),
    (0xfff0efb979dcaff0, .force 51 34 (.force 38 25 (.force 50 14 (.force 49 48 (.fork 1 2 33))))),
    (0xf004602000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_100420000002 : Winning 29 0x21009 0x100420000002 :=
  nodePacked 41 2 false
    [(0xedb7edb30db5edb4, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x200000002000240, .force 8 4 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 56 24 (.force 26 11 (.force 16 31 (.fork 48 32 52))))))))),
    (0x10480048d0480000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 27 24 (.fork 59 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_240400000002 : Winning 29 0x21009 0x240400000002 :=
  nodePacked 25 2 false
    [(0xff77dbbbddddeee4, .force 38 51 (.force 4 8 (.fork 21 29 55))),
    (0x80000020200110, .force 38 51 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x8000000000000, .force 4 8 (.force 9 6 (.force 21 29 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501009_78000000010,
     True.intro⟩

public theorem win_21009_240400000040 : Winning 29 0x21009 0x240400000040 :=
  nodePacked 38 1 false
    [(0xff77dbbbddddeea6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000020200110, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 25 35))))),
    (0x8000000000000, .force 1 2 (.force 4 8 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_2020440400,
     True.intro⟩

public theorem win_21009_240400000200 : Winning 29 0x21009 0x240400000200 :=
  nodePacked 25 1 false
    [(0xff77dbbbdddde0e6, .force 38 51 (.force 4 8 (.fork 21 29 55))),
    (0x80000020200d10, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))),
    (0x8000000000000, .force 21 29 (.force 1 2 (.force 49 33 (.force 37 13 (.force 61 41 (.fork 53 5 57))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_501009_78000000040,
     True.intro⟩

public theorem win_21009_244400000000 : Winning 29 0x21009 0x244400000000 :=
  nodePacked 46 1 false
    [(0x4000000002006, .force 9 6 (.force 4 8 (.force 29 63 (.force 25 21 (.force 41 57 (.force 22 60 (.force 19 28 (.force 18 16 (.force 48 33 (.force 24 36 (.fork 26 27 30))))))))))),
    (0x46f0, .force 1 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 29 63 (.force 21 25 (.force 41 61 (.force 26 31 (.fork 22 30 60))))))))),
    (0x1000000044008100, .force 29 63 (.force 25 21 (.force 1 2 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))),
    (0xeffb9bbbbbfd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_400420000002 : Winning 29 0x21009 0x400420000002 :=
  nodePacked 38 2 false
    [(0xedf7adb3cdbdedb4, .force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x400240, .force 51 25 (.force 4 8 (.force 21 55 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))),
    (0x1208120812000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 21 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_400480000002 : Winning 29 0x21009 0x400480000002 :=
  nodePacked 38 2 false
    [(0xff77bfbb5dddeee4, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000020200110, .force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x8000002000000, .force 6 9 (.force 4 8 (.force 21 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_404020000002 : Winning 29 0x21009 0x404020000002 :=
  nodePacked 42 2 false
    [(0x7777bbbbddddeee4, .force 8 4 (.force 51 34 (.force 59 25 (.fork 63 21 55)))),
    (0x2000110, .force 51 34 (.force 19 35 (.force 63 21 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31))))))),
    (0x8880000000200000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 26 58 (.force 34 51 (.force 18 50 (.fork 22 30 62))))))))),
    (0x8000400000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 59 (.force 41 57 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_404420000000 : Winning 29 0x21009 0x404420000000 :=
  nodePacked 42 1 false
    [(0x6, .force 63 21 (.force 43 23 (.force 41 40 (.force 9 6 (.force 25 57 (.fork 8 4 59)))))),
    (0xcff0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xffffbbbbdffd2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_404480000000 : Winning 29 0x21009 0x404480000000 :=
  nodePacked 42 1 false
    [(0x777fbbbb5dddeee6, .force 8 4 (.force 25 59 (.fork 21 29 63))),
    (0x110, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x8880000022200000, .force 6 9 (.force 4 8 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_440400080000 : Winning 29 0x21009 0x440400080000 :=
  nodePacked 38 1 false
    [(0xff77bbbbddd5eee6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x110, .force 25 51 (.force 21 29 (.force 9 6 (.force 41 57 (.fork 1 2 61))))),
    (0x88000022200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_440420000000 : Winning 29 0x21009 0x440420000000 :=
  nodePacked 38 1 false
    [(0xedb7a9bbcdb5edb6, .force 6 9 (.force 25 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))),
    (0x240, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 25 35))))),
    (0x1248120012480000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_440480000000 : Winning 29 0x21009 0x440480000000 :=
  nodePacked 38 1 false
    [(0xff77bbbb5dddeee6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000020200110, .force 25 51 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x8000002000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_448400000000 : Winning 29 0x21009 0x448400000000 :=
  nodePacked 38 1 false
    [(0xff77bb3bd5dd6ee6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000028208110, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x8000002000000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_640400000000 : Winning 29 0x21009 0x640400000000 :=
  nodePacked 38 1 false
    [(0xff770bbbddddeee6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x80000020200110, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x8000002000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [44, 47] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_e0440000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_70440000,
     True.intro⟩

public theorem win_21009_1000000240004 : Winning 29 0x21009 0x1000000240004 :=
  nodePacked 41 1 false
    [(0xfdf2fdbbfdd9a9b2, .force 9 6 (.force 25 57 (.fork 51 34 38))),
    (0x200000000004640, .force 60 22 (.force 44 28 (.force 38 35 (.fork 51 25 34)))),
    (0x2000000, .force 6 9 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 34))))),
    (0x4000000000, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 34 35))))),
    (0x8000000000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 25 57 (.force 42 59 (.force 60 22 (.fork 40 20 43)))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_8020400040004,
     moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200248009_d020400000004),
     True.intro⟩

public theorem win_21009_1000000280002 : Winning 29 0x21009 0x1000000280002 :=
  nodePacked 41 2 false
    [(0xfdf6fdbbfdd5edb4, .force 9 6 (.force 25 57 (.fork 51 34 38))),
    (0x200000000000240, .force 51 34 (.force 38 25 (.force 44 35 (.fork 60 22 28)))),
    (0x8000402000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 60 22 (.force 28 44 (.fork 40 20 24))))))),
    (0x4000000000, .force 9 6 (.force 51 34 (.force 57 25 (.fork 60 22 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000000280200 : Winning 29 0x21009 0x1000000280200 :=
  nodePacked 22 1 false
    [(0xedb6fdbbfd95edb6, .force 51 34 (.force 38 25 (.force 54 6 (.fork 60 41 57)))),
    (0x1240000000000040, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.fork 51 34 38))))),
    (0x2000000, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 34 38 51))))))),
    (0x8000400000000, .force 4 8 (.force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x4000000000, .force 1 2 (.force 34 51 (.force 60 41 (.force 40 20 (.force 44 28 (.force 32 36 (.fork 33 35 49))))))),
    (0x20000000000, .force 1 2 (.force 4 8 (.force 51 34 (.force 25 38 (.force 49 33 (.force 37 13 (.force 7 52 (.force 5 6 (.fork 15 10 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000002208000 : Winning 29 0x21009 0x1000002208000 :=
  nodePacked 26 1 false
    [(0x2004008008004406, .force 6 9 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 30 (.force 54 38 (.fork 60 41 57))))))),
    (0x80000000000250, .force 2 1 (.force 34 51 (.force 50 18 (.force 38 14 (.force 42 46 (.force 58 10 (.fork 62 22 54))))))),
    (0xdf72fd3bf1d929a0, .force 2 1 (.force 34 51 (.force 50 18 (.force 14 38 (.fork 6 9 10))))),
    (0x8000400040000, .force 2 1 (.force 6 9 (.force 10 14 (.force 8 4 (.force 42 58 (.force 22 62 (.force 41 60 (.force 40 43 (.fork 56 11 24))))))))),
    (0x4000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 34 51 (.force 42 58 (.force 22 62 (.fork 18 30 50))))))),
    (0x20000000000, .force 51 34 (.force 19 35 (.force 18 16 (.force 22 30 (.force 8 4 (.force 9 6 (.force 10 11 (.force 42 58 (.fork 2 1 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000004208000 : Winning 29 0x21009 0x1000004208000 :=
  nodePacked 37 1 false
    [(0x2000200006426, .force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60)))))),
    (0xfffcffdd79dc0990, .force 1 2 (.force 9 6 (.force 49 33 (.fork 13 5 25)))),
    (0x2000240, .force 1 2 (.force 33 49 (.force 41 45 (.force 51 34 (.force 35 19 (.force 44 38 (.fork 60 22 28)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_8024800001000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_8124000001000,
     True.intro⟩

public theorem win_21009_1000400200002 : Winning 29 0x21009 0x1000400200002 :=
  nodePacked 41 2 false
    [(0xeca6fdb3ed95edb4, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x100000000000240, .force 8 4 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))),
    (0x218000812080000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 60 22 (.fork 40 20 24)))))),
    (0x1040000000400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 56 24 26))))))),
    (0x4000000000, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 18 16 (.force 26 30 (.force 24 27 (.force 56 11 (.fork 8 4 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000400200004 : Winning 29 0x21009 0x1000400200004 :=
  nodePacked 41 1 false
    [(0xeea2edb3fd91edb2, .force 6 9 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))),
    (0x100000000000240, .force 8 4 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))),
    (0x1058100800480000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))),
    (0x2000000, .force 6 9 (.force 4 8 (.force 7 5 (.force 11 15 (.force 22 60 (.force 37 52 (.force 56 26 (.force 38 54 (.force 35 44 (.force 39 36 (.force 43 47 (.fork 23 55 63)))))))))))),
    (0x4000000000, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 18 16 (.force 26 30 (.force 24 27 (.force 56 11 (.fork 8 4 40)))))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_8020400040004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_c020000040004,
     True.intro⟩

public theorem win_21009_1000400200010 : Winning 29 0x21009 0x1000400200010 :=
  nodePacked 38 1 false
    [(0xedb6edb3fd95eda6, .force 51 25 (.force 6 9 (.force 35 19 (.force 22 54 (.fork 41 44 60))))),
    (0x240, .force 1 2 (.force 33 49 (.force 51 25 (.force 35 19 (.force 41 44 (.force 37 45 (.force 39 36 (.force 15 27 (.force 22 60 (.fork 7 11 52)))))))))),
    (0x1240120000480000, .force 1 2 (.force 9 6 (.force 25 51 (.force 49 33 (.fork 13 5 37))))),
    (0x8000802000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 22 54 (.force 62 42 (.force 30 46 (.fork 26 18 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000400200020 : Winning 29 0x21009 0x1000400200020 :=
  nodePacked 60 1 false
    [(0x2248004000002242, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.fork 22 25 41))))),
    (0xcd96ed9bed95cd94, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x100010080000, .force 8 4 (.force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.force 42 59 (.fork 2 1 62))))))),
    (0x2000000, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 20 40 (.force 4 8 (.force 36 52 (.force 38 39 (.fork 44 28 35))))))))),
    (0x20000000000, .force 9 6 (.force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.force 25 22 (.fork 51 35 38)))))))]
    [22, 37, 53] (by decide +kernel)
    ⟨moveForcesPacked 20 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600084_4010004000088008),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000002001011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000002000111,
     True.intro⟩

public theorem win_21009_1000400200040 : Winning 29 0x21009 0x1000400200040 :=
  nodePacked 25 1 false
    [(0x26, .force 51 38 (.force 19 35 (.force 18 16 (.force 22 28 (.force 26 30 (.force 24 27 (.force 41 60 (.force 56 11 (.fork 8 4 40))))))))),
    (0xfff8ddd0f9d90990, .force 1 2 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))),
    (0x6202b0404e600, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x20000000000, .force 4 8 (.force 1 2 (.force 38 51 (.force 49 33 (.force 37 13 (.force 36 39 (.force 20 52 (.force 60 40 (.force 28 44 (.force 19 22 (.fork 16 18 24)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000400200100 : Winning 29 0x21009 0x1000400200100 :=
  nodePacked 41 1 false
    [(0xeca6fdb3ed95ecb6, .force 22 60 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0x200000000000240, .force 1 2 (.force 33 49 (.force 37 45 (.force 60 22 (.force 44 28 (.force 38 35 (.force 36 39 (.fork 40 20 32)))))))),
    (0x1158004810480000, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.fork 49 33 37))))),
    (0x2000000, .force 1 2 (.force 6 9 (.force 33 49 (.force 37 45 (.force 22 60 (.force 38 54 (.force 35 44 (.force 39 36 (.force 51 19 (.force 15 27 (.fork 7 11 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000400200200 : Winning 29 0x21009 0x1000400200200 :=
  nodePacked 60 1 false
    [(0xeefaeceaec80ecf2, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.fork 22 25 41))))),
    (0x10080004, .force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x100, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 44 28 (.force 38 35 (.force 36 39 (.fork 40 20 32)))))))),
    (0x104011101150000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x2000000, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 20 40 (.force 4 8 (.force 36 52 (.force 38 39 (.fork 44 28 35))))))))),
    (0x20000000000, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.force 25 22 (.fork 51 35 38))))))]
    [22, 44] (by decide +kernel)
    ⟨moveForcesPacked 20 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004600084_4010004000018008),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000000042000081,
     True.intro⟩

public theorem win_21009_1000400200400 : Winning 29 0x21009 0x1000400200400 :=
  nodePacked 41 1 false
    [(0xedf0edb0ed05e9b6, .force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))),
    (0x200000000000240, .force 2 1 (.force 8 4 (.force 22 60 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))),
    (0x6104b10980000, .force 2 1 (.force 9 6 (.force 25 57 (.force 22 60 (.force 42 62 (.fork 8 4 59)))))),
    (0x400000, .force 2 1 (.force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 40 43 (.force 38 51 (.force 44 35 (.fork 60 20 28))))))))),
    (0x2000000, .force 1 2 (.force 6 9 (.force 33 49 (.force 37 45 (.force 22 60 (.force 38 54 (.force 36 39 (.force 52 7 (.fork 4 8 20))))))))),
    (0x8000000000000, .force 2 1 (.force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.fork 22 60 62)))))),
    (0x1000000000000000, .force 2 1 (.force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 22 62 (.force 19 28 (.fork 51 35 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000400208000 : Winning 29 0x21009 0x1000400208000 :=
  nodePacked 37 1 false
    [(0x6000b00040004, .force 6 9 (.force 4 8 (.force 7 5 (.force 22 52 (.force 60 41 (.force 38 54 (.force 28 44 (.fork 25 19 51)))))))),
    (0xfff8ffd0fdd94d90, .force 1 2 (.force 49 33 (.force 13 25 (.fork 9 5 6)))),
    (0x2002260, .force 1 2 (.force 4 8 (.force 33 49 (.force 41 45 (.force 60 22 (.force 20 40 (.force 36 52 (.force 38 39 (.fork 44 28 35)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_8020000041002,
     True.intro⟩

public theorem win_21009_1000800200040 : Winning 29 0x21009 0x1000800200040 :=
  nodePacked 25 1 false
    [(0xfff6ffb3fdddefb6, .fork 51 34 38),
    (0x400000000, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x8004000000000, .force 1 2 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1000800200200 : Winning 29 0x21009 0x1000800200200 :=
  nodePacked 41 1 false
    [(0x6, .force 22 60 (.force 51 34 (.force 25 38 (.force 19 28 (.force 18 16 (.force 26 30 (.force 24 27 (.force 56 11 (.fork 8 4 40))))))))),
    (0xeef0ece2ee80ecf0, .force 34 51 (.force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 18 19 (.fork 2 1 50))))))),
    (0x1000000000400100, .force 1 2 (.force 33 49 (.force 37 45 (.force 51 34 (.force 38 25 (.force 39 36 (.force 15 27 (.force 11 7 (.force 10 5 (.force 14 13 (.fork 26 50 56))))))))))),
    (0xe1015101d0000, .force 2 1 (.force 8 4 (.force 22 60 (.force 42 62 (.force 40 43 (.force 59 25 (.force 56 24 (.force 26 11 (.fork 58 10 57))))))))),
    (0x100010001000000, .force 1 2 (.force 4 8 (.force 33 49 (.force 37 45 (.force 22 60 (.force 52 7 (.force 36 20 (.force 38 39 (.fork 51 25 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_1002000208000 : Winning 29 0x21009 0x1002000208000 :=
  nodePacked 26 1 false
    [(0xefd6df90a9906fd6, .force 51 34 (.force 19 35 (.force 18 16 (.force 22 30 (.fork 25 28 38))))),
    (0x1000200b504d0000, .force 6 9 (.force 51 34 (.force 38 25 (.force 14 50 (.fork 2 1 10))))),
    (0x8004402000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 40 43 (.force 56 11 (.fork 8 4 24)))))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1409001_1000020002000208,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1409001_1200020002000008,
     True.intro⟩

public theorem win_21009_2000000240004 : Winning 29 0x21009 0x2000000240004 :=
  nodePacked 60 1 false
    [(0x2248024002400242, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0xcdb1fdbbfd99edb0, .force 22 41 (.force 6 9 (.force 38 54 (.fork 51 25 34))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022000000000201,
     moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_6014480000_e2020008),
     True.intro⟩

public theorem win_21009_4000200200004 : Winning 29 0x21009 0x4000200200004 :=
  nodePacked 60 1 false
    [(0x6648226002400242, .force 20 40 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x89b3dd99fd99edb0, .force 22 41 (.force 6 9 (.force 38 54 (.fork 51 25 34)))),
    (0x40000, .force 34 51 (.force 20 40 (.force 28 44 (.force 4 8 (.force 36 52 (.fork 24 16 48))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2220000000002001,
     True.intro⟩

public theorem win_21009_4000400200002 : Winning 29 0x21009 0x4000400200002 :=
  nodePacked 41 2 false
    [(0xedb3fdb3ed91edb0, .force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38))))),
    (0x248004802080240, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))),
    (0x1000000010400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 59 42 (.fork 27 24 43)))))))]
    [2, 18] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_4020000040006,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_4020400040002,
     True.intro⟩

public theorem win_21009_4000400200004 : Winning 29 0x21009 0x4000400200004 :=
  nodePacked 18 1 false
    [(0xfffafff8ffd0eff2, .force 16 19 (.fork 48 32 33)),
    (0x100090000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 33 48 49)))))),
    (0x1000000000000, .force 9 6 (.force 19 16 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61009_4000600200004,
     True.intro⟩

public theorem win_21009_4000400200010 : Winning 29 0x21009 0x4000400200010 :=
  nodePacked 38 1 false
    [(0x3000384010002, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0xfff0ffb079d0efe0, .force 51 25 (.force 19 35 (.force 1 2 (.force 18 16 (.fork 33 48 49))))),
    (0x80008020c0000, .force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 22 54 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_4020000040804,
     True.intro⟩

end TicTacToe.Qubic
