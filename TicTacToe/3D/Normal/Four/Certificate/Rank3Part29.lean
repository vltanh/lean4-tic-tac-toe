module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21001_8000000240000 : Winning 30 0x21001 0x8000000240000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0xdff7fdffffd90800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x2000020000002000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))),
    (0x4000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [1, 2, 4, 5, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000248000,
     True.intro⟩

public theorem win_21001_80000000240000 : Winning 30 0x21001 0x80000000240000 :=
  nodePacked 48 1 false
    [(0xee0eeeeefec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1170110100110100, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39)))))),
    (0x1001000000, .force 32 16 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_80000200200010,
     True.intro⟩

public theorem win_21001_800000000240000 : Winning 30 0x21001 0x800000000240000 :=
  nodePacked 48 1 false
    [(0xe6feeeeeeec8eeee, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110010, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39)))))),
    (0x100, .force 51 34 (.force 25 38 (.force 24 36 (.force 26 27 (.force 37 15 (.fork 49 13 50)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_8000000000240000 : Winning 30 0x21001 0x8000000000240000 :=
  nodePacked 48 1 false
    [(0xefeeeeeeec8eeee, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x7100110110110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 36 24 (.fork 37 15 39)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000002 : Winning 30 0x28001 0x8000000080000002 :=
  nodePacked 12 2 false
    [(0xffc, .force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 13 14 (.fork 37 48 49)))))),
    (0x6000, .force 5 10 (.force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.fork 37 48 53))))))),
    (0x7fffffff7ffd0000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000004 : Winning 30 0x28001 0x8000000080000004 :=
  nodePacked 12 1 false
    [(0xffa, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53))))))),
    (0x7fffffff7ffd0000, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000008 : Winning 30 0x28001 0x8000000080000008 :=
  nodePacked 21 1 false
    [(0x7bd6f70b55556bd6, .force 5 10 (.force 51 34 (.force 39 27 (.force 37 53 (.force 38 36 (.fork 25 12 29)))))),
    (0x20000000000420, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0x20001000, .force 5 10 (.force 37 53 (.force 48 26 (.force 51 34 (.force 49 50 (.force 1 33 (.fork 13 9 25))))))),
    (0x401009008080000, .force 51 34 (.force 5 10 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 37 49 53)))))),
    (0x2000000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 4 55 (.force 12 8 (.force 14 13 (.fork 26 48 50))))))))),
    (0x400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.force 48 26 (.force 36 24 (.fork 38 39 51))))))))),
    (0x2000000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 42 58 (.force 8 59 (.fork 12 4 38)))))))),
    (0x4000000000, .force 51 34 (.force 5 10 (.force 25 29 (.force 27 39 (.force 26 24 (.fork 37 48 53)))))),
    (0x8000000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.force 48 26 (.force 36 24 (.fork 38 39 55)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8000000080800008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8000080080000008,
     True.intro⟩

public theorem win_28001_8000000080000010 : Winning 30 0x28001 0x8000000080000010 :=
  nodePacked 48 1 false
    [(0xb088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff2fff077707fe0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000020 : Winning 30 0x28001 0x8000000080000020 :=
  nodePacked 48 1 false
    [(0x3000d220e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x7ff0fff87ff05dd0, .force 51 34 (.force 49 50 (.force 16 32 (.force 33 1 (.fork 18 3 19))))),
    (0xe000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000040 : Winning 30 0x28001 0x8000000080000040 :=
  nodePacked 48 1 false
    [(0xb008d000e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x7ff2fff077707fb0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000408000000, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.force 33 1 (.force 18 3 (.fork 16 19 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000080 : Winning 30 0x28001 0x8000000080000080 :=
  nodePacked 12 1 false
    [(0xf7e, .force 14 13 (.force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0x6000, .force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.force 27 39 (.force 26 24 (.fork 10 5 58))))))),
    (0x7fffffff7ffd0000, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000100 : Winning 30 0x28001 0x8000000080000100 :=
  nodePacked 48 1 false
    [(0xb088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff2fff077707ef0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000200 : Winning 30 0x28001 0x8000000080000200 :=
  nodePacked 48 1 false
    [(0x8800003088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7772fff877707df0, .force 16 32 (.force 18 19 (.force 3 33 (.force 34 51 (.fork 2 1 50))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000400 : Winning 30 0x28001 0x8000000080000400 :=
  nodePacked 48 1 false
    [(0x3000d000e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x7ff0fff87ff07bf0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0xe000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080000800 : Winning 30 0x28001 0x8000000080000800 :=
  nodePacked 12 1 false
    [(0x7fe, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53))))))),
    (0x7fffffff7ffd0000, .force 4 8 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080001000 : Winning 30 0x28001 0x8000000080001000 :=
  nodePacked 48 1 false
    [(0xb0001000a, .force 5 10 (.force 37 26 (.force 21 53 (.force 51 34 (.force 49 50 (.fork 25 13 29)))))),
    (0x7ff0bff057706ff4, .force 16 32 (.force 18 19 (.force 51 34 (.force 49 50 (.fork 33 1 3))))),
    (0x40000, .force 51 34 (.force 5 10 (.force 39 27 (.force 37 26 (.force 21 53 (.force 38 36 (.force 4 55 (.force 7 6 (.force 3 11 (.force 2 1 (.force 49 50 (.fork 25 13 29)))))))))))),
    (0x4000008880000, .force 32 16 (.force 34 51 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0xa000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 22 30 (.force 10 5 (.force 42 58 (.force 2 62 (.fork 3 1 33))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200002_40000400404,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200002_4000040000400400,
     True.intro⟩

public theorem win_28001_8000000080002000 : Winning 30 0x28001 0x8000000080002000 :=
  nodePacked 48 1 false
    [(0x88000030005000e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x7772fff877705ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 34 51 (.fork 2 1 50))))),
    (0x4000008880000, .force 32 16 (.force 34 51 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0x8000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 22 30 (.force 10 5 (.force 42 58 (.force 2 62 (.fork 3 1 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080004000 : Winning 30 0x28001 0x8000000080004000 :=
  nodePacked 48 1 false
    [(0xb088d000a, .force 51 34 (.force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.fork 49 13 50)))))),
    (0xc000400000004, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))))),
    (0x7ff2fff077703ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080010000 : Winning 30 0x28001 0x8000000080010000 :=
  nodePacked 21 1 false
    [(0x7bd6ff0b55546bde, .force 5 10 (.force 51 34 (.force 39 27 (.force 37 53 (.force 38 36 (.fork 25 12 29)))))),
    (0x420001000880420, .force 25 29 (.force 51 34 (.force 12 38 (.force 13 14 (.force 37 49 (.force 27 39 (.fork 26 24 48))))))),
    (0x8028001000, .force 5 10 (.force 37 53 (.force 48 26 (.force 51 34 (.force 49 50 (.force 1 33 (.fork 13 9 25))))))),
    (0x2000000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 4 55 (.force 12 8 (.force 14 13 (.fork 26 48 50))))))))),
    (0x400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.fork 38 51 55))))))),
    (0x1002000000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8004000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 1 9 (.force 3 2 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080040000 : Winning 30 0x28001 0x8000000080040000 :=
  nodePacked 12 1 false
    [(0xffa, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0x7fffffff7ff90004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 5 10 (.force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080080000 : Winning 30 0x28001 0x8000000080080000 :=
  nodePacked 21 1 false
    [(0x7bd0fb9b51511bda, .force 5 10 (.force 37 53 (.force 48 26 (.force 51 34 (.force 49 50 (.fork 25 13 29)))))),
    (0x420040000042424, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0x4022004000, .force 5 10 (.force 34 51 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 35 (.force 3 18 (.fork 1 2 49)))))))),
    (0x7002004000000, .force 5 10 (.force 25 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))))),
    (0x8000400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7))))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8000000080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8000000088080000,
     True.intro⟩

public theorem win_28001_8000000080100000 : Winning 30 0x28001 0x8000000080100000 :=
  nodePacked 12 1 false
    [(0x7fe, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x7fffffff7fed0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080200000 : Winning 30 0x28001 0x8000000080200000 :=
  nodePacked 26 1 false
    [(0x7ff0bf0b50dd2ffe, .force 51 34 (.force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.fork 48 37 49)))))),
    (0x440d02b005000, .force 34 51 (.force 48 37 (.force 32 16 (.force 33 35 (.force 3 18 (.fork 1 2 49)))))),
    (0xa000400000000, .force 48 37 (.force 16 32 (.force 18 19 (.force 30 22 (.force 60 45 (.force 52 56 (.force 20 40 (.force 36 4 (.fork 24 12 28))))))))),
    (0x2000000000, .force 5 10 (.force 51 34 (.force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.force 48 49 (.force 16 32 (.force 19 18 (.force 22 28 (.force 6 54 (.force 7 4 (.fork 3 11 35))))))))))))),
    (0x1000000000000, .force 5 10 (.force 51 34 (.force 27 39 (.force 25 24 (.force 12 38 (.force 13 14 (.force 1 9 (.fork 49 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000080400000 : Winning 30 0x28001 0x8000000080400000 :=
  nodePacked 3 1 false
    [(0x2, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 34 51 (.force 18 50 (.force 16 19 (.fork 48 32 33))))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x7772fff87fb07ff0, .force 34 51 (.force 2 1 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x88d0007000d0000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000081000000 : Winning 30 0x28001 0x8000000081000000 :=
  nodePacked 48 1 false
    [(0x3000d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff0fff87ef07ff0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3)))))))),
    (0x2000000000000, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000082000000 : Winning 30 0x28001 0x8000000082000000 :=
  nodePacked 48 1 false
    [(0x200000002, .force 16 32 (.force 18 19 (.force 26 37 (.force 22 30 (.force 10 5 (.force 34 51 (.force 2 50 (.fork 42 58 62)))))))),
    (0x4000000040004, .force 5 10 (.force 37 26 (.force 21 53 (.force 32 16 (.force 34 51 (.force 33 35 (.force 1 49 (.fork 41 45 61)))))))),
    (0x100080008, .force 5 10 (.force 51 34 (.force 49 50 (.force 37 26 (.force 33 1 (.force 45 41 (.force 60 30 (.force 57 54 (.fork 53 21 61))))))))),
    (0x7ff0fff87df07ff0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0x10000, .force 51 34 (.force 27 39 (.force 10 5 (.force 26 37 (.force 58 42 (.force 49 50 (.force 33 1 (.force 18 3 (.force 30 22 (.force 60 45 (.force 57 54 (.fork 56 52 59)))))))))))),
    (0x8000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 22 30 (.force 10 5 (.force 42 58 (.force 2 62 (.fork 3 1 33)))))))),
    (0x2000000000000, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000084000000 : Winning 30 0x28001 0x8000000084000000 :=
  nodePacked 3 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 51 34 (.force 19 35 (.force 16 18 (.force 32 48 (.force 39 27 (.force 55 23 (.force 38 21 (.fork 12 8 25))))))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))))))),
    (0x7ff0fff17bd07ff0, .force 51 34 (.force 1 2 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0xf000e000c0000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [16, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28009_8000000084010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28009_8000000084200000,
     True.intro⟩

public theorem win_28001_8000000088000000 : Winning 30 0x28001 0x8000000088000000 :=
  nodePacked 19 1 false
    [(0xa0000000e, .force 16 18 (.force 48 32 (.force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))),
    (0x7bd4fff173d07ff0, .force 18 16 (.force 51 34 (.force 3 35 (.force 33 48 (.fork 1 2 49))))),
    (0x423000004250000, .force 5 10 (.force 51 34 (.force 3 35 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13))))))),
    (0x8000400000000, .force 5 10 (.force 16 18 (.force 48 32 (.force 37 26 (.force 21 53 (.force 25 29 (.force 13 49 (.force 12 14 (.force 4 8 (.force 24 36 (.fork 28 20 22)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000090000000 : Winning 30 0x28001 0x8000000090000000 :=
  nodePacked 12 1 false
    [(0xffa, .force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))),
    (0x7fffffff0ffd0004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 5 10 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 21 29 53)))))))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_80000000b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_80000000d0000000,
     True.intro⟩

public theorem win_28001_80000000a0000000 : Winning 30 0x28001 0x80000000a0000000 :=
  nodePacked 12 1 false
    [(0xffa, .force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))),
    (0x7fffffff0ffd0004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 8 4 (.force 42 59 (.fork 10 5 58)))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_80000000b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_80000000e0000000,
     True.intro⟩

public theorem win_28001_80000000c0000000 : Winning 30 0x28001 0x80000000c0000000 :=
  nodePacked 12 1 false
    [(0xf7e, .force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))),
    (0x7fffffff0ffd0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x6000, .force 5 10 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 21 29 53)))))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_80000000d0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_80000000e0000000,
     True.intro⟩

public theorem win_28001_8000000180000000 : Winning 30 0x28001 0x8000000180000000 :=
  nodePacked 12 1 false
    [(0xf7e, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x7ffffffe7ffd0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000280000000 : Winning 30 0x28001 0x8000000280000000 :=
  nodePacked 12 1 false
    [(0xffa, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x7ffffffd7ffd0004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 5 10 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000480000000 : Winning 30 0x28001 0x8000000480000000 :=
  nodePacked 48 1 false
    [(0x2a0b088d000a, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 13 49 (.force 12 14 (.force 4 8 (.fork 38 51 55)))))))),
    (0x5bd4d1d073507bd4, .force 5 10 (.force 16 32 (.force 18 19 (.force 33 3 (.force 1 49 (.force 37 26 (.force 41 45 (.fork 21 53 61)))))))),
    (0x242a000000200420, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))))),
    (0x42004000000, .force 16 32 (.force 18 19 (.force 5 10 (.force 33 3 (.force 1 49 (.force 13 9 (.force 12 14 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000000880000000 : Winning 30 0x28001 0x8000000880000000 :=
  nodePacked 12 1 false
    [(0xf7e, .force 14 13 (.force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0x7ffffff77ffd0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x6000, .force 4 8 (.force 5 10 (.force 51 34 (.force 38 25 (.force 21 55 (.force 37 53 (.fork 39 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000001080000000 : Winning 30 0x28001 0x8000001080000000 :=
  nodePacked 48 1 false
    [(0x110b088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff2eee077707ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000002080000000 : Winning 30 0x28001 0x8000002080000000 :=
  nodePacked 3 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 51 34 (.force 19 35 (.force 39 27 (.force 55 23 (.force 38 21 (.fork 12 8 25))))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x3ff0, .force 51 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x7fffffdf7ffd4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000004080000000 : Winning 30 0x28001 0x8000004080000000 :=
  nodePacked 48 1 false
    [(0xb0005000e, .force 51 34 (.force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.fork 49 13 50)))))),
    (0x7ff2ffb077707ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0x4000008880000, .force 32 16 (.force 34 51 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0x8000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000008080000000 : Winning 30 0x28001 0x8000008080000000 :=
  nodePacked 48 1 false
    [(0xb088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff2ff7077707ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000400000000, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.force 33 1 (.force 16 32 (.fork 18 3 19))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000010080000000 : Winning 30 0x28001 0x8000010080000000 :=
  nodePacked 48 1 false
    [(0x101b088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff2eee077707ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000020080000000 : Winning 30 0x28001 0x8000020080000000 :=
  nodePacked 12 1 false
    [(0xf7e, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x7ffffdff7ffd0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000040080000000 : Winning 30 0x28001 0x8000040080000000 :=
  nodePacked 48 1 false
    [(0x880000a0025000e, .force 51 34 (.force 27 39 (.force 50 49 (.force 26 37 (.force 38 14 (.fork 25 12 24)))))),
    (0x7774fbf07bd87ff0, .force 32 16 (.force 34 51 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0xa000004000000, .force 10 5 (.force 16 32 (.force 18 19 (.force 3 33 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))))),
    (0x100000000, .force 10 5 (.force 51 34 (.force 49 50 (.force 37 26 (.force 25 13 (.force 39 27 (.fork 38 12 36))))))),
    (0x400000000, .force 16 32 (.force 18 19 (.force 37 26 (.force 33 3 (.force 1 49 (.force 41 45 (.force 21 61 (.fork 5 10 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000080080000000 : Winning 30 0x28001 0x8000080080000000 :=
  nodePacked 3 1 false
    [(0x2, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 34 51 (.force 18 50 (.force 16 19 (.fork 48 32 33))))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x7ffff7ff7ffd0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x7fe0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000100080000000 : Winning 30 0x28001 0x8000100080000000 :=
  nodePacked 12 1 false
    [(0x7fe, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x7fffefff7ffd0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 4 8 (.force 5 10 (.force 51 34 (.force 39 27 (.force 38 25 (.force 21 55 (.fork 37 36 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000200080000000 : Winning 30 0x28001 0x8000200080000000 :=
  nodePacked 48 1 false
    [(0x30005000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ff0dff87ff07ff0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0x4000000080000, .force 32 16 (.force 34 51 (.force 33 35 (.force 3 18 (.fork 1 2 49))))),
    (0xa000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 22 30 (.force 10 5 (.force 42 58 (.force 2 62 (.fork 3 1 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000400080000000 : Winning 30 0x28001 0x8000400080000000 :=
  nodePacked 12 1 false
    [(0x7fffbfff7ffd0002, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0xffc, .force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.force 14 13 (.fork 26 48 50)))))),
    (0x6000, .force 51 34 (.force 27 39 (.force 8 4 (.force 25 38 (.force 42 59 (.force 26 24 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8000800080000000 : Winning 30 0x28001 0x8000800080000000 :=
  nodePacked 12 1 false
    [(0xf7e, .force 14 13 (.force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0x7fff7fff7ffd0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11))))),
    (0x6000, .force 4 8 (.force 5 10 (.force 51 34 (.force 38 25 (.force 21 55 (.force 37 53 (.fork 39 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8001000080000000 : Winning 30 0x28001 0x8001000080000000 :=
  nodePacked 12 1 false
    [(0x7bdeffff7ffd0002, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0xbdc, .force 13 14 (.force 51 34 (.force 25 38 (.force 21 29 (.force 37 49 (.fork 5 10 53)))))),
    (0x420, .force 8 4 (.force 51 34 (.force 27 39 (.force 25 38 (.force 42 59 (.force 24 26 (.force 40 56 (.force 41 43 (.force 57 9 (.fork 60 20 54)))))))))),
    (0x6000, .force 4 8 (.force 51 34 (.force 38 25 (.force 21 55 (.force 39 27 (.force 37 36 (.fork 5 10 53)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_8021000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_8401000080000000,
     True.intro⟩

public theorem win_28001_8002000080000000 : Winning 30 0x28001 0x8002000080000000 :=
  nodePacked 12 1 false
    [(0x7fe, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0x7ffdffff7ffd0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8004000080000000 : Winning 30 0x28001 0x8004000080000000 :=
  nodePacked 12 1 false
    [(0x80000800ffa, .force 13 14 (.force 51 34 (.force 27 39 (.force 25 38 (.force 26 24 (.fork 37 48 49)))))),
    (0x7ffbf7ff7f7d0004, .force 4 8 (.force 5 10 (.force 6 7 (.force 9 3 (.fork 13 1 14))))),
    (0x6000, .force 51 34 (.force 27 39 (.force 25 38 (.force 26 24 (.force 21 29 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8008000080000000 : Winning 30 0x28001 0x8008000080000000 :=
  nodePacked 21 1 false
    [(0xa, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 8 4 (.force 48 26 (.force 32 16 (.fork 42 47 59))))))))),
    (0x53549bdc09d04bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 25 29 (.force 49 13 (.force 33 1 (.fork 18 3 19)))))))),
    (0x2000400050001000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 13 9 (.fork 25 29 49))))))))),
    (0x2000022002000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.force 7 11 (.force 6 4 (.force 22 52 (.fork 41 60 61))))))))))),
    (0x2403040d0000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7))))))))]
    [5, 10, 37, 48, 53, 55, 58, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8008000080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8008000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8008002080000000,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228021_8009000080000400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8028000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8088000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8408000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8808000080000000,
     True.intro⟩

public theorem win_28001_8010000080000000 : Winning 30 0x28001 0x8010000080000000 :=
  nodePacked 12 1 false
    [(0x7fe, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 37 49 (.fork 26 24 48)))))),
    (0x7fefffff7ffd0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8020000080000000 : Winning 30 0x28001 0x8020000080000000 :=
  nodePacked 48 1 false
    [(0x3000d000e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x7fd0fff87ff07ff0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0xe000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8040000080000000 : Winning 30 0x28001 0x8040000080000000 :=
  nodePacked 48 1 false
    [(0x44000003000d000e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x3bb0fff87ff07ff0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0xe000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8080000080000000 : Winning 30 0x28001 0x8080000080000000 :=
  nodePacked 21 1 false
    [(0x7b00fb9b59d91bda, .force 51 34 (.force 5 10 (.force 37 53 (.force 48 26 (.force 49 50 (.fork 25 13 29)))))),
    (0x470040000042424, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0x4004422004000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61)))))))),
    (0x3002004000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_8088000080000000,
     True.intro⟩

public theorem win_28001_8100000080000000 : Winning 30 0x28001 0x8100000080000000 :=
  nodePacked 48 1 false
    [(0xb088d000e, .force 5 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 51 34 (.fork 49 13 50)))))),
    (0x7ef2fff077707ff0, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51))))),
    (0xc000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8200000080000000 : Winning 30 0x28001 0x8200000080000000 :=
  nodePacked 12 1 false
    [(0x7fe, .force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.fork 37 48 49)))))),
    (0x7dffffff7ffd0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 51 34 (.force 25 38 (.force 21 29 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8400000080000000 : Winning 30 0x28001 0x8400000080000000 :=
  nodePacked 48 1 false
    [(0x40400003000d000e, .force 26 37 (.force 51 34 (.force 27 39 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x3bb0fff87ff07ff0, .force 51 34 (.force 49 50 (.force 16 32 (.force 33 1 (.fork 18 3 19))))),
    (0xe000400000000, .force 16 32 (.force 18 19 (.force 26 37 (.force 30 22 (.force 60 45 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28001_8800000080000000 : Winning 30 0x28001 0x8800000080000000 :=
  nodePacked 48 1 false
    [(0x3000d000e, .force 51 34 (.force 27 39 (.force 26 37 (.force 25 24 (.force 50 49 (.fork 38 12 14)))))),
    (0x77f0fff87ff07ff0, .force 51 34 (.force 49 50 (.force 33 1 (.force 16 32 (.fork 18 3 19))))),
    (0x4000400000000, .force 5 10 (.force 16 32 (.force 18 19 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 33 1 3)))))))),
    (0x2000000000000, .force 16 32 (.force 18 19 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200002_e0000000400,
     True.intro⟩

public theorem win_28001_9000000080000000 : Winning 30 0x28001 0x9000000080000000 :=
  nodePacked 21 1 false
    [(0xff0bf0b00dd2ffe, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0x400072005000, .force 5 10 (.force 51 34 (.force 27 39 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.fork 49 1 50))))))))),
    (0x700b00d000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8004400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_b000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_d000000080000000,
     True.intro⟩

public theorem win_28001_a000000080000000 : Winning 30 0x28001 0xa000000080000000 :=
  nodePacked 21 1 false
    [(0x9d49f0b00dd0ffe, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 37 48 (.force 13 49 (.fork 12 14 38))))))),
    (0x604450005000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.force 49 1 (.fork 25 13 29)))))))),
    (0x22002000, .force 5 10 (.force 34 51 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 2 50 (.fork 3 1 33)))))))),
    (0x62300b00d000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8000000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 1 2 (.fork 13 9 49)))))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_b000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_e000000080000000,
     True.intro⟩

public theorem win_28001_c000000080000000 : Winning 30 0x28001 0xc000000080000000 :=
  nodePacked 21 1 false
    [(0xbd6ff0b55556bde, .force 5 10 (.force 51 34 (.force 39 27 (.force 37 53 (.force 38 36 (.fork 25 12 29)))))),
    (0x420000000880420, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 48 37 (.force 50 49 (.fork 38 12 14))))))),
    (0x22001000, .force 5 10 (.force 34 51 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 2 50 (.fork 3 1 33)))))))),
    (0x100b008000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8004400000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7))))))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_d000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228001_e000000080000000,
     True.intro⟩

public theorem win_200003_1c : Winning 30 0x200003 0x1c :=
  nodePacked 37 5 false
    [(0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0xdfddddddddddddc0, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2c : Winning 30 0x200003 0x2c :=
  nodePacked 38 4 false
    [(0x888000002021110, .force 41 61 (.force 35 44 (.force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))))),
    (0x7777bbbbfdddeec0, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000400400000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 54 57 (.fork 22 6 23))))))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
