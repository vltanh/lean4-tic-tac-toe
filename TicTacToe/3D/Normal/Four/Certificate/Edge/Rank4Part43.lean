module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200083_80008000800004 : Winning 29 0x200083 0x80008000800004 :=
  nodePacked 15 3 false
    [(0x3e78, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.force 60 62 (.fork 30 18 45)))))))),
    (0xff7fff7fff5f4100, .force 5 10 (.force 6 4 (.force 3 11 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200083_80008000800008 : Winning 29 0x200083 0x80008000800008 :=
  nodePacked 51 2 false
    [(0x7777b30bdd5dee64, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x800083022001110, .force 63 42 (.force 17 34 (.force 49 33 (.force 48 50 (.force 53 58 (.fork 61 41 57)))))),
    (0x400020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 5 37 (.force 13 9 (.force 45 29 (.fork 15 10 30))))))))),
    (0x444000000000, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288003_8000000088800008,
     True.intro⟩

public theorem win_200089_d00800 : Winning 29 0x200089 0xd00800 :=
  nodePacked 12 1 false
    [(0xffffffffff0fe006, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))),
    (0x660, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_d08000 : Winning 29 0x200089 0xd08000 :=
  nodePacked 38 1 false
    [(0xff7fffbfff0f6c06, .force 4 55 (.force 6 5 (.fork 12 8 9))),
    (0x80000000001370, .force 1 2 (.force 42 63 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_20000400022 : Winning 29 0x200089 0x20000400022 :=
  nodePacked 25 2 false
    [(0x77f7b9bbdd9dcc44, .force 17 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x808404420021110, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))),
    (0x8000040000000000, .force 15 11 (.force 17 29 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 38 4 12))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_603001_4002000070,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_603001_40020000b0,
     True.intro⟩

public theorem win_200089_20000400802 : Winning 29 0x200089 0x20000400802 :=
  nodePacked 51 2 false
    [(0xc880098008800004, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.fork 4 5 8))))),
    (0x3677f07ff11ff670, .force 63 42 (.force 55 59 (.fork 23 39 43))),
    (0x100, .force 17 34 (.force 19 35 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 42 43))))))),
    (0x2000000, .force 19 35 (.force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 5 (.fork 12 8 9))))))),
    (0x40000000000, .force 17 34 (.force 19 35 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 43 59)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_24800400002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_120800400002,
     True.intro⟩

public theorem win_200089_20000408002 : Winning 29 0x200089 0x20000408002 :=
  nodePacked 51 2 false
    [(0xc880098000800004, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 5 9))))),
    (0x3777f07ffd1f7e70, .force 63 42 (.force 55 59 (.fork 23 39 43))),
    (0x100, .force 17 34 (.force 19 35 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 42 43))))))),
    (0x2000000, .force 19 35 (.force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 5 (.fork 12 8 9))))))),
    (0x40000000000, .force 17 34 (.force 19 35 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_20004400002 : Winning 29 0x200089 0x20004400002 :=
  nodePacked 51 2 false
    [(0xcc81082008808404, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.fork 4 5 8))))),
    (0x3376f1dfb31b7370, .force 11 15 (.force 63 42 (.force 43 23 (.fork 59 27 55)))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 23 39 (.fork 63 43 59))))))]
    [11, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_24800400002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_24000400042,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_40024000400002,
     True.intro⟩

public theorem win_200089_24000008010 : Winning 29 0x200089 0x24000008010 :=
  nodePacked 35 1 false
    [(0x7777b033fd577e66, .force 51 19 (.force 63 42 (.force 55 59 (.fork 23 39 43)))),
    (0x88804d8002800100, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x8000400080000, .force 2 1 (.force 42 63 (.force 22 62 (.force 37 52 (.force 47 32 (.force 39 43 (.fork 23 20 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_24800000010 : Winning 29 0x200089 0x24800000010 :=
  nodePacked 44 1 false
    [(0x7adee9967bde7346, .force 42 63 (.force 15 11 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x521000004010c20, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 37 52 (.force 32 47 (.fork 40 36 60))))))),
    (0x2100008000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 12 (.force 16 24 (.force 25 19 (.force 31 26 (.fork 29 17 30)))))))))),
    (0x8000040080000000, .force 1 2 (.force 15 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_124000000010 : Winning 29 0x200089 0x124000000010 :=
  nodePacked 35 1 false
    [(0x7eff21337b5f7766, .force 15 11 (.force 63 42 (.force 43 23 (.fork 47 31 39)))),
    (0x8100cc8084808800, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400000000, .force 51 19 (.force 15 11 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10010000000802 : Winning 29 0x200089 0x10010000000802 :=
  nodePacked 38 2 false
    [(0x7f6ff22fff4ff764, .force 55 4 (.force 23 39 (.fork 63 42 43))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 12 25 (.force 6 9 (.force 41 44 (.fork 22 54 60)))))))),
    (0x80000c9000900000, .force 4 55 (.force 6 5 (.fork 12 8 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10010000000804 : Winning 29 0x200089 0x10010000000804 :=
  nodePacked 12 1 false
    [(0xffeffeffffdfe002, .force 6 9 (.fork 4 5 8)),
    (0x10, .force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 23 43 (.force 41 57 (.fork 22 20 60))))))),
    (0x760, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.fork 23 39 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10010000400800 : Winning 29 0x200089 0x10010000400800 :=
  nodePacked 38 1 false
    [(0xff0ffebfff9fe406, .force 4 55 (.force 6 5 (.fork 12 8 9))),
    (0xe0000000001370, .force 1 2 (.force 42 63 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10010000800800 : Winning 29 0x200089 0x10010000800800 :=
  nodePacked 38 1 false
    [(0xff0ffebfff5fe406, .force 4 55 (.force 6 5 (.fork 12 8 9))),
    (0xe0000000001370, .force 1 2 (.force 42 63 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10020000000802 : Winning 29 0x200089 0x10020000000802 :=
  nodePacked 51 2 false
    [(0x7667f07ff15ff674, .force 63 42 (.force 55 59 (.fork 23 39 43))),
    (0x100, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 5 (.fork 12 9 25)))))),
    (0x80009800a800000, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 5 (.fork 12 8 9)))))),
    (0x8080040000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 25 29 (.force 28 22 (.fork 24 20 27)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_24810000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_120810000002,
     True.intro⟩

public theorem win_200089_10020000008002 : Winning 29 0x200089 0x10020000008002 :=
  nodePacked 12 2 false
    [(0xffeffdffffdf6c04, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x260, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10070000000000 : Winning 29 0x200089 0x10070000000000 :=
  nodePacked 43 1 false
    [(0x7e077077f3577776, .force 23 63 (.force 15 11 (.force 39 55 (.force 51 27 (.fork 35 19 47))))),
    (0x100000004008800, .force 23 63 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))),
    (0x80e8808808880000, .force 1 2 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10800000100010 : Winning 29 0x200089 0x10800000100010 :=
  nodePacked 36 1 false
    [(0x7bee7bce7bce7346, .force 42 63 (.force 15 11 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))),
    (0x1002004000420, .force 1 2 (.force 41 61 (.force 60 22 (.force 42 63 (.force 40 43 (.force 44 32 (.force 35 38 (.force 51 19 (.force 17 34 (.force 25 29 (.fork 57 9 54))))))))))),
    (0x8800, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.force 39 55 (.force 37 38 (.force 53 5 (.force 48 58 (.fork 33 18 45))))))))),
    (0x8400040180010000, .force 1 2 (.force 15 11 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_10801000000010 : Winning 29 0x200089 0x10801000000010 :=
  nodePacked 20 1 false
    [(0x7fef73efff0fff66, .force 23 22 (.fork 63 42 43)),
    (0x80000c0000c00000, .force 1 2 (.force 15 11 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_18000002001000 : Winning 29 0x200089 0x18000002001000 :=
  nodePacked 38 1 false
    [(0xff67ffbffddf6006, .force 15 11 (.force 5 10 (.fork 4 6 55))),
    (0x80000000008c70, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x300, .force 4 55 (.force 5 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_18004000001000 : Winning 29 0x200089 0x18004000001000 :=
  nodePacked 25 1 false
    [(0xe200200000ef66, .force 17 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))),
    (0xff05ff9ffddf0010, .force 1 2 (.force 15 11 (.force 5 10 (.force 37 53 (.fork 13 9 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_b0000000000020 : Winning 29 0x200089 0xb0000000000020 :=
  nodePacked 54 1 false
    [(0x3000000000400006, .force 15 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 26 16 (.force 27 19 (.force 25 24 (.force 17 29 (.fork 51 34 39))))))))),
    (0xb1000900010, .force 2 1 (.force 15 11 (.force 42 63 (.force 22 62 (.force 6 38 (.force 14 10 (.fork 12 9 13))))))),
    (0x4f0ff0efff0fff40, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x40000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 26 56 (.force 16 31 (.force 22 60 (.force 48 32 (.fork 18 30 33)))))))),
    (0x8000000000000000, .force 1 2 (.force 15 11 (.force 41 61 (.force 60 22 (.force 45 30 (.force 33 37 (.force 51 57 (.force 49 17 (.fork 48 18 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_d0000000000002 : Winning 29 0x200089 0xd0000000000002 :=
  nodePacked 53 2 false
    [(0xff0fffdfffdf7354, .force 5 37 (.fork 15 10 11)),
    (0x2000008820, .force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32))))))),
    (0x400, .force 37 5 (.force 15 11 (.force 63 42 (.fork 48 26 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_d0000000000004 : Winning 29 0x200089 0xd0000000000004 :=
  nodePacked 53 1 false
    [(0xff0fffdfffdf7352, .force 5 37 (.fork 15 10 11)),
    (0x2000008820, .force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32))))))),
    (0x400, .force 37 5 (.force 15 11 (.force 63 42 (.fork 48 26 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_d0000000000010 : Winning 29 0x200089 0xd0000000000010 :=
  nodePacked 53 1 false
    [(0xff0fffcfffcf7346, .force 5 37 (.fork 15 10 11)),
    (0x2000008c20, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600141_e22,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600141_2e20,
     True.intro⟩

public theorem win_200089_d0000000000020 : Winning 29 0x200089 0xd0000000000020 :=
  nodePacked 53 1 false
    [(0x7b0e7bde7bde7756, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 48 37 58))))),
    (0x401802184018800, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 15 11 (.fork 26 31 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_e0000000000002 : Winning 29 0x200089 0xe0000000000002 :=
  nodePacked 52 2 false
    [(0xef0ffcdfff0fff74, .force 22 37 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000d00000, .force 15 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))),
    (0x2000000000, .force 15 11 (.force 5 10 (.force 4 6 (.force 20 36 (.force 60 40 (.fork 22 23 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_e0000000000004 : Winning 29 0x200089 0xe0000000000004 :=
  nodePacked 52 1 false
    [(0xef0ffcdfff0fff72, .force 22 37 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000d00000, .force 15 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))),
    (0x2000000000, .force 15 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_e0000000000010 : Winning 29 0x200089 0xe0000000000010 :=
  nodePacked 52 1 false
    [(0x2000020000400006, .force 15 11 (.force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))),
    (0xcf0ffddfff9fff60, .force 22 37 (.force 1 2 (.fork 41 60 61))),
    (0x2000000000, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x1000000000000000, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_e0000000000020 : Winning 29 0x200089 0xe0000000000020 :=
  nodePacked 52 1 false
    [(0xef0ffcdfff0fff56, .force 22 37 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000900000, .force 22 37 (.force 2 1 (.fork 42 62 63))),
    (0x400000, .force 1 2 (.force 11 15 (.force 41 61 (.force 56 26 (.force 42 63 (.force 40 43 (.fork 60 20 48))))))),
    (0x2000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 60 22 (.fork 56 26 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_100020000400002 : Winning 29 0x200089 0x100020000400002 :=
  nodePacked 26 2 false
    [(0x7afff9fffb9f7354, .force 42 63 (.force 15 11 (.fork 10 5 58))),
    (0x8400040000000420, .force 16 31 (.force 15 11 (.fork 48 32 37))),
    (0x8800, .force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 38 14 (.fork 42 46 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_8010000000008800 : Winning 29 0x200089 0x8010000000008800 :=
  nodePacked 41 1 false
    [(0x6, .force 22 60 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9)))))),
    (0x5fef7dff7fdf7770, .fork 1 2 61),
    (0x2000000000000000, .force 2 1 (.force 22 60 (.force 62 42 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_2001000100000005,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_2001000000010005,
     True.intro⟩

public theorem win_200089_8010000000028000 : Winning 29 0x200089 0x8010000000028000 :=
  nodePacked 41 1 false
    [(0x6, .force 22 60 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9)))))),
    (0x5fef7dff7fdd7f70, .fork 1 2 61),
    (0x2000000000000000, .force 2 1 (.force 22 60 (.force 62 42 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_2001008100000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_2001008000010001,
     True.intro⟩

public theorem win_200089_8010000000048000 : Winning 29 0x200089 0x8010000000048000 :=
  nodePacked 12 1 false
    [(0x7fef7fff7fdb6c06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 17 29 (.force 33 49 (.force 40 20 (.force 36 32 (.fork 37 39 45)))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8010000080048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8010800000048000,
     True.intro⟩

public theorem win_200089_8010000000088000 : Winning 29 0x200089 0x8010000000088000 :=
  nodePacked 55 1 false
    [(0x7f6f7fbf7fd76c06, .force 4 38 (.force 6 5 (.fork 12 8 9))),
    (0x4000001370, .force 23 39 (.force 1 2 (.force 41 61 (.fork 22 20 60))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600228_22200020400,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600228_222000020400,
     True.intro⟩

public theorem win_200089_8010000100000800 : Winning 29 0x200089 0x8010000100000800 :=
  nodePacked 22 1 false
    [(0x3000020000000006, .force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))),
    (0x4feffdfeff9ff770, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_8010000200008000 : Winning 29 0x200089 0x8010000200008000 :=
  nodePacked 12 1 false
    [(0x7fef7ffd7fdf6c06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 42 43 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8010000280008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8010800200008000,
     True.intro⟩

public theorem win_200089_8010000400008000 : Winning 29 0x200089 0x8010000400008000 :=
  nodePacked 12 1 false
    [(0x7fef7ffb7fdf6c06, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 17 29 (.force 33 49 (.force 40 20 (.force 36 32 (.fork 37 39 45)))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8010000480008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_8010800400008000,
     True.intro⟩

public theorem win_200089_8010010000000800 : Winning 29 0x200089 0x8010010000000800 :=
  nodePacked 22 1 false
    [(0x3000020000000006, .force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))),
    (0x4feffcffff9ff770, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_8010200000000800 : Winning 29 0x200089 0x8010200000000800 :=
  nodePacked 22 1 false
    [(0x3000020000000006, .force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))),
    (0x4fefddffff9ff770, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_8014000000008000 : Winning 29 0x200089 0x8014000000008000 :=
  nodePacked 41 1 false
    [(0x6, .force 22 60 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9)))))),
    (0x5feb7dff7fdf7f70, .fork 1 2 61),
    (0x2000000000000000, .force 2 1 (.force 22 60 (.force 62 42 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_2801000100000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040800a_2801000000010001,
     True.intro⟩

public theorem win_200089_8018000000000800 : Winning 29 0x200089 0x8018000000000800 :=
  nodePacked 55 1 false
    [(0x7f67ffbffddfe406, .force 4 38 (.force 6 5 (.fork 12 8 9))),
    (0x4002001370, .force 23 39 (.force 1 2 (.force 41 61 (.fork 22 20 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200089_8810000000008000 : Winning 29 0x200089 0x8810000000008000 :=
  nodePacked 51 1 false
    [(0x5000b000d0006, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 5 9))))),
    (0x77e27ff07fd07f70, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_8088800010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_288009_8808800010000000,
     True.intro⟩

public theorem win_200109_4011002 : Winning 29 0x200109 0x4011002 :=
  nodePacked 22 2 false
    [(0xeffffcfffb0eeef4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.force 5 15 (.force 37 53 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 19 28 51))))))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_4011004 : Winning 29 0x200109 0x4011004 :=
  nodePacked 22 1 false
    [(0xeffffcfffb0eeef2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.force 5 15 (.fork 1 13 61))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_84001002 : Winning 29 0x200109 0x84001002 :=
  nodePacked 22 2 false
    [(0x7ffff3ff7b0feef4, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 17 29 34))))),
    (0x80000c0000000000, .force 20 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_84001004 : Winning 29 0x200109 0x84001004 :=
  nodePacked 22 1 false
    [(0x7ffff3ff7b0feef2, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 17 29 34))))),
    (0x80000c0000000000, .force 20 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_4084004000 : Winning 29 0x200109 0x4084004000 :=
  nodePacked 50 1 false
    [(0x400006, .force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 48 49 (.force 16 32 (.fork 18 19 33))))))),
    (0x77f3fbbb0999bef0, .force 2 1 (.force 34 18 (.force 17 51 (.force 25 29 (.fork 42 59 63))))),
    (0x8808040472060000, .force 1 2 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_24000000012 : Winning 29 0x200109 0x24000000012 :=
  nodePacked 15 2 false
    [(0xffffedb7ffdf7004, .force 11 7 (.fork 10 5 9)),
    (0xee0, .force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208109_24800000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208109_124000000012,
     True.intro⟩

public theorem win_200109_24000000014 : Winning 29 0x200109 0x24000000014 :=
  nodePacked 48 1 false
    [(0x7bfe69967bde7ac2, .force 42 63 (.force 16 32 (.force 26 31 (.force 10 58 (.fork 15 5 37))))),
    (0x400802184018420, .force 33 18 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 1 (.fork 51 34 50)))))),
    (0x8000040000000000, .force 16 32 (.force 26 31 (.force 18 33 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_4004014100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_4004004010100,
     True.intro⟩

public theorem win_200109_24002000010 : Winning 29 0x200109 0x24002000010 :=
  nodePacked 9 1 false
    [(0x108000000004006, .force 12 6 (.force 42 63 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0xfef7edb7f9dfa0a0, .force 2 1 (.force 10 11 (.fork 6 12 14))),
    (0x4000c40, .force 1 2 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [12, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200309_24002001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200309_24802000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200309_124002000010,
     True.intro⟩

public theorem win_200109_24800000010 : Winning 29 0x200109 0x24800000010 :=
  nodePacked 44 1 false
    [(0x677e8b76400fee0, .force 2 1 (.force 42 63 (.force 25 59 (.force 22 62 (.force 28 19 (.force 20 23 (.force 24 16 (.fork 40 56 60)))))))),
    (0x888000082030000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 12 28 (.force 9 6 (.force 10 11 (.force 26 58 (.force 30 18 (.fork 15 5 45))))))))))),
    (0x5100010019dc0000, .force 1 2 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.force 32 47 (.force 48 16 (.fork 51 34 50))))))))),
    (0x2000000000000000, .force 1 2 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 10 58 (.fork 15 5 37))))))))))]
    [1, 2, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040800a_842000000084,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040800a_842000000804,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040800a_862000000004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040800a_1000842000000004,
     True.intro⟩

public theorem win_200109_40004011000 : Winning 29 0x200109 0x40004011000 :=
  nodePacked 10 1 false
    [(0xfffffbfffbde6056, .force 11 9 (.fork 15 5 7)),
    (0x80a0, .force 1 2 (.force 41 61 (.force 9 11 (.force 25 57 (.force 17 29 (.force 22 60 (.force 51 34 (.fork 19 28 35)))))))),
    (0xa00, .force 1 2 (.force 5 15 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_40084000010 : Winning 29 0x200109 0x40084000010 :=
  nodePacked 10 1 false
    [(0xfffffbff7bdf7046, .force 11 9 (.fork 15 5 7)),
    (0x80a0, .force 2 1 (.force 6 14 (.fork 9 11 12))),
    (0xa00, .force 1 2 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_40084001000 : Winning 29 0x200109 0x40084001000 :=
  nodePacked 10 1 false
    [(0xfffffbff7bdf6056, .force 11 9 (.fork 15 5 7)),
    (0x80a0, .force 1 2 (.force 41 61 (.force 9 11 (.force 25 57 (.force 17 29 (.force 22 60 (.force 51 34 (.fork 19 28 35)))))))),
    (0xa00, .force 5 15 (.force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_64000000010 : Winning 29 0x200109 0x64000000010 :=
  nodePacked 34 1 false
    [(0xfff2e0b0fbd1bee0, .force 2 1 (.force 18 50 (.force 51 17 (.force 33 48 (.fork 35 19 32))))),
    (0x4000004084000, .force 1 2 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0x1000000040000, .force 1 2 (.force 17 51 (.force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 28 19 (.force 24 16 (.fork 40 56 60))))))))))))),
    (0x300000000, .force 2 1 (.force 17 51 (.force 25 29 (.force 18 50 (.force 19 16 (.force 22 28 (.force 20 23 (.force 40 60 (.force 24 56 (.fork 26 27 30)))))))))),
    (0x8000000000000, .force 2 1 (.force 18 50 (.force 48 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.force 40 60 (.fork 24 28 56)))))))))]
    [1, 2, 17, 35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_60004010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_60004010004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_60004010020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_60004010800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_70004010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_e0004010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100200409_100060004010000,
     True.intro⟩

public theorem win_200109_124000000010 : Winning 29 0x200109 0x124000000010 :=
  nodePacked 35 1 false
    [(0xf000304064006, .force 63 42 (.force 43 23 (.force 47 39 (.force 15 31 (.force 10 5 (.fork 11 7 9)))))),
    (0xfff0edb0fbd1bee0, .force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x400080000, .force 1 2 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_4004084000000 : Winning 29 0x200109 0x4004084000000 :=
  nodePacked 14 1 false
    [(0xfffbffbf7bdf0006, .force 12 4 (.force 15 13 (.force 11 7 (.fork 10 5 9)))),
    (0xbef0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_8024000000010 : Winning 29 0x200109 0x8024000000010 :=
  nodePacked 25 1 false
    [(0x77f7e9b7fddffee6, .fork 42 59 63),
    (0x8800040000000000, .force 1 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 40 56 (.fork 20 28 60)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601005_1000124000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601005_1000024800000002,
     True.intro⟩

public theorem win_200109_80024000000010 : Winning 29 0x200109 0x80024000000010 :=
  nodePacked 9 1 false
    [(0x100000000005046, .force 42 63 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))),
    (0xfe7fedb7fbdfa0a0, .force 2 1 (.force 10 11 (.fork 6 12 14))),
    (0x4000c00, .force 1 2 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 25 29 59)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200309_80024800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200309_80124000000010,
     True.intro⟩

public theorem win_200109_800000004000014 : Winning 29 0x200109 0x800000004000014 :=
  nodePacked 51 1 false
    [(0xe7f3fcf00901fee2, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x40007e0060000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 35 19 (.force 38 44 (.force 6 54 (.fork 12 9 25)))))))),
    (0x1000010810980000, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 41 57 61))))))))),
    (0x20002400000, .force 34 17 (.force 35 19 (.force 32 33 (.force 42 63 (.force 37 47 (.force 5 53 (.force 38 46 (.force 39 36 (.fork 15 10 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_800000004100010 : Winning 29 0x200109 0x800000004100010 :=
  nodePacked 48 1 false
    [(0x2, .force 32 16 (.force 33 18 (.force 35 34 (.force 42 63 (.force 37 47 (.force 5 53 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 41 61 (.force 22 60 (.force 37 45 (.fork 42 47 63))))))))),
    (0xf7e2ffe0fbc0fee0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80009000b0000, .force 1 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58)))))),
    (0x4000600040000, .force 1 2 (.force 16 32 (.force 41 61 (.force 42 63 (.force 40 43 (.force 56 24 (.fork 60 22 52)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100201009_804001110000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100201009_804010110000,
     True.intro⟩

public theorem win_200109_800000004400010 : Winning 29 0x200109 0x800000004400010 :=
  nodePacked 37 1 false
    [(0x2, .force 5 53 (.force 10 15 (.force 9 11 (.force 12 6 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 49 13 (.force 38 51 (.force 39 36 (.force 35 47 (.fork 41 44 57))))))))))))),
    (0x4, .force 5 53 (.force 10 15 (.force 9 11 (.force 12 6 (.force 13 1 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))),
    (0x20000000000e20, .force 1 2 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18)))))),
    (0xb7dffbdfbb9b50c0, .force 1 2 (.force 5 53 (.force 9 13 (.fork 10 11 15)))),
    (0x4000040000002000, .force 2 1 (.force 5 53 (.force 10 15 (.force 9 11 (.fork 6 12 14))))),
    (0x8000, .force 1 2 (.force 41 61 (.force 33 45 (.force 17 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100601001_820002010200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100601001_200820002010000,
     True.intro⟩

end TicTacToe.Qubic
