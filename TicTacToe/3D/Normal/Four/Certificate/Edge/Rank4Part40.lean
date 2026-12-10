module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_40024000000040 : Winning 29 0x200029 0x40024000000040 :=
  nodePacked 22 1 false
    [(0x7fbfe1b7ff0fff96, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 37 53 (.force 15 10 (.fork 7 11 52)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_1000000040008880,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_1000200000008880,
     True.intro⟩

public theorem win_200029_81000000000402 : Winning 29 0x200029 0x81000000000402 :=
  nodePacked 12 2 false
    [(0xff7effffffdfe004, .force 4 8 (.fork 6 7 9)),
    (0xbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000100000000 : Winning 29 0x200029 0xb0000100000000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0xd7d0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff0ffffeffdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100810000000100 : Winning 29 0x200029 0x100810000000100 :=
  nodePacked 24 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 63 42 (.force 43 23 (.fork 27 25 59))))))),
    (0xbed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfeff7efffedf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_111000000000004 : Winning 29 0x200029 0x111000000000004 :=
  nodePacked 60 1 false
    [(0xeeeefcfffe0ffed2, .force 20 40 (.fork 22 23 41)),
    (0x30001d00100, .force 15 10 (.force 63 42 (.force 62 61 (.force 31 47 (.force 30 45 (.force 29 28 (.fork 46 12 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200020000010200 : Winning 29 0x200029 0x200020000010200 :=
  nodePacked 25 1 false
    [(0x22002220022006, .force 15 10 (.force 42 63 (.force 8 59 (.force 7 11 (.fork 4 6 12))))),
    (0xfdddfddddddcddd0, .force 1 2 (.force 17 29 (.force 37 53 (.fork 49 13 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200020002000002 : Winning 29 0x200029 0x200020002000002 :=
  nodePacked 9 2 false
    [(0xfdfffdfffddf6084, .force 12 6 (.force 8 4 (.fork 10 11 15))),
    (0x1950, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8400, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200020002000040 : Winning 29 0x200029 0x200020002000040 :=
  nodePacked 9 1 false
    [(0x2006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xfdfffdfffddfdd90, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_201020000000200 : Winning 29 0x200029 0x201020000000200 :=
  nodePacked 25 1 false
    [(0x2002220022006, .force 15 10 (.force 42 63 (.force 8 59 (.force 7 11 (.fork 4 6 12))))),
    (0xfddcfdddddddddd0, .force 1 2 (.force 17 29 (.force 49 33 (.fork 37 13 53)))),
    (0x20000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000000008082 : Winning 29 0x200029 0x400000000008082 :=
  nodePacked 22 2 false
    [(0x7bfff3ffff0f7f54, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 53 37 (.force 63 42 (.force 60 41 (.force 61 62 (.force 57 49 (.force 54 51 (.force 38 6 (.fork 55 4 52)))))))),
    (0x80000c0000000000, .force 60 41 (.fork 20 23 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000000008402 : Winning 29 0x200029 0x400000000008402 :=
  nodePacked 16 2 false
    [(0x6bfc5cf003007bd4, .force 26 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x2000c3c8a0000, .force 42 63 (.force 37 53 (.force 48 32 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))),
    (0x1200300040000, .force 26 31 (.force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x90008300c0500000, .force 37 53 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000000008404 : Winning 29 0x200029 0x400000000008404 :=
  nodePacked 16 1 false
    [(0x6bfe5cf003023b92, .force 26 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x1200700040000, .force 26 31 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x824080000, .force 42 63 (.force 37 53 (.force 48 32 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))),
    (0x90008300d8d00000, .force 37 53 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210029_400000000008444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210029_40000000000c404,
     True.intro⟩

public theorem win_200029_40000000000b000 : Winning 29 0x200029 0x40000000000b000 :=
  nodePacked 14 1 false
    [(0x20000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xbffd0ffdf8f0fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x70002b0000500000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 42 63 (.force 50 26 (.fork 34 18 46))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8000000000000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000000000d000 : Winning 29 0x200029 0x40000000000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xfbffffffffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000000000e000 : Winning 29 0x200029 0x40000000000e000 :=
  nodePacked 12 1 false
    [(0xfbffffffffdf0c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000007000000 : Winning 29 0x200029 0x400000007000000 :=
  nodePacked 27 1 false
    [(0x1000000000006, .force 42 63 (.force 53 37 (.force 15 10 (.force 7 11 (.force 39 51 (.force 55 23 (.fork 4 6 38))))))),
    (0x200200000bf50, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xfbfcffdff0df4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000000e000000 : Winning 29 0x200029 0x40000000e000000 :=
  nodePacked 24 1 false
    [(0x1000000000006, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0xa00a00000bf50, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xfbf4ff5ff0df4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400002000004002 : Winning 29 0x200029 0x400002000004002 :=
  nodePacked 12 2 false
    [(0xfbffffdfffdfac04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400002002000004 : Winning 29 0x200029 0x400002002000004 :=
  nodePacked 13 1 false
    [(0x2, .force 15 10 (.force 7 11 (.force 12 14 (.fork 6 4 9)))),
    (0xfbffffdffddf0990, .force 9 1 (.force 12 6 (.fork 15 10 14))),
    (0xd440, .force 1 9 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x200, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 61 1 (.force 29 45 (.force 12 46 (.fork 15 10 14))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400002002002000 : Winning 29 0x200029 0x400002002002000 :=
  nodePacked 49 1 false
    [(0x20000000002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))))),
    (0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 17 33 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 55 4 59)))))))))),
    (0xbfdd1dfdd0fdfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0002c0020d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400008008008000 : Winning 29 0x200029 0x400008008008000 :=
  nodePacked 51 1 false
    [(0xf0000b0000500006, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 7 9))))),
    (0xbf7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000000, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400020000008200 : Winning 29 0x200029 0x400020000008200 :=
  nodePacked 25 1 false
    [(0x22002200002006, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfbddfddddddd5dd0, .force 1 2 (.force 17 29 (.force 49 33 (.fork 37 13 53)))),
    (0x20020000, .force 2 1 (.force 42 63 (.force 22 62 (.force 19 28 (.force 51 35 (.force 8 59 (.fork 12 4 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400040000008400 : Winning 29 0x200029 0x400040000008400 :=
  nodePacked 26 1 false
    [(0x20006, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))),
    (0x7bf27bd073507bd0, .force 2 1 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))),
    (0x800d800d888d0000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x2200000000, .force 16 31 (.force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.fork 25 19 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400808800000000 : Winning 29 0x200029 0x400808800000000 :=
  nodePacked 43 1 false
    [(0x7bff7377ff5fffd6, .fork 63 23 42),
    (0x8000000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 42)))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400888000000000 : Winning 29 0x200029 0x400888000000000 :=
  nodePacked 35 1 false
    [(0x6, .force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))),
    (0xfed0, .force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0xfbff7777ffdf0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_401000001001000 : Winning 29 0x200029 0x401000001001000 :=
  nodePacked 36 1 false
    [(0x70000a0000d00006, .force 37 53 (.force 63 42 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11)))))),
    (0xbfef1effa0febd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x40004000400, .force 1 2 (.force 41 61 (.force 13 9 (.force 22 60 (.force 20 23 (.force 52 4 (.fork 37 7 53))))))),
    (0x8000000000000000, .force 53 37 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 20 (.fork 55 38 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_401001000001000 : Winning 29 0x200029 0x401001000001000 :=
  nodePacked 24 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 15 10 11))))))),
    (0xbfef1effa0febd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x4800400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x50000c0000500000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 15 10 (.force 26 27 (.fork 11 7 56))))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 37 53 (.fork 63 42 43))))))),
    (0x8000000000000000, .force 53 37 (.force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_402002002000000 : Winning 29 0x200029 0x402002002000000 :=
  nodePacked 13 1 false
    [(0x6, .force 15 10 (.force 12 14 (.force 6 9 (.fork 4 7 8)))),
    (0xfbfdffdffddfddd0, .fork 1 2 9),
    (0x200, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_410000000008002 : Winning 29 0x200029 0x410000000008002 :=
  nodePacked 22 2 false
    [(0xebeffcffff0f7fd4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 53 37 (.force 60 41 (.force 63 42 (.force 61 62 (.force 57 49 (.force 54 51 (.force 6 38 (.force 4 7 (.fork 12 8 9))))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_410000000100010 : Winning 29 0x200029 0x410000000100010 :=
  nodePacked 36 1 false
    [(0x7b0e7bcefbce7bc6, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x840104018400, .force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x8081002000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 51 38 (.fork 17 29 34))))))),
    (0x60000000000000, .force 63 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 29 46 (.force 25 17 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_410001000000010 : Winning 29 0x200029 0x410001000000010 :=
  nodePacked 20 1 false
    [(0xebeffcefff0fffc6, .force 22 23 (.fork 60 40 41)),
    (0xc00000, .force 1 2 (.force 42 63 (.force 41 61 (.fork 40 43 60)))),
    (0x1000030000000000, .force 63 42 (.fork 23 22 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_420000000000802 : Winning 29 0x200029 0x420000000000802 :=
  nodePacked 48 2 false
    [(0xfbdeffde7bde73d4, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2004008400, .force 32 16 (.force 33 18 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))),
    (0x180010000, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_444000000008000 : Winning 29 0x200029 0x444000000008000 :=
  nodePacked 62 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 61)))),
    (0x3bbbfbffff9f7fd0, .force 2 1 (.fork 42 22 63)),
    (0x8000040000400000, .force 1 2 (.force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800010000008002 : Winning 29 0x200029 0x800010000008002 :=
  nodePacked 22 2 false
    [(0x77fff2ffff0f7fd4, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 37 53 (.force 52 7 (.force 60 41 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))),
    (0x80000c0000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800040002800000 : Winning 29 0x200029 0x800040002800000 :=
  nodePacked 8 1 false
    [(0x3256, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))))),
    (0xf7fffbfffd5fcc80, .force 12 4 (.force 9 6 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_801000001001000 : Winning 29 0x200029 0x801000001001000 :=
  nodePacked 36 1 false
    [(0x70000f0010510006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0x7fef0efee8eefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 20 (.fork 37 22 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_801001000001000 : Winning 29 0x200029 0x801001000001000 :=
  nodePacked 24 1 false
    [(0x6000030000000006, .force 15 10 (.force 37 53 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x90100c0000500010, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56))))))),
    (0x7eef0effe8fefc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000004040008000 : Winning 29 0x200029 0x1000004040008000 :=
  nodePacked 45 1 false
    [(0x2000000020002206, .force 37 53 (.force 33 41 (.force 48 18 (.force 32 16 (.fork 42 47 63))))),
    (0xcfffddbf9fdf5dd0, .force 1 2 (.force 13 9 (.fork 61 29 41))),
    (0x20000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.fork 29 17 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000007000000000 : Winning 29 0x200029 0x1000007000000000 :=
  nodePacked 39 1 false
    [(0x6bff33037b5f7bd6, .force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 35)))),
    (0x8400, .force 1 2 (.force 63 42 (.force 23 43 (.force 7 55 (.force 6 4 (.fork 9 12 13)))))),
    (0x8400cc0c84800000, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100000e000000000 : Winning 29 0x200029 0x100000e000000000 :=
  nodePacked 36 1 false
    [(0x3302, .force 63 42 (.force 23 43 (.force 20 22 (.force 15 10 (.force 4 52 (.fork 7 6 11)))))),
    (0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 31 30 47))))))))))))),
    (0x50, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 10 15 (.force 8 11 (.fork 42 59 63))))))),
    (0x8880, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))),
    (0x400, .force 63 42 (.force 23 43 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 20 22 52))))))),
    (0xefffff0fffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000044400000000 : Winning 29 0x200029 0x1000044400000000 :=
  nodePacked 46 1 false
    [(0x4000000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 6 4 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 12 9 29)))))))),
    (0x4400d5d0, .force 37 53 (.force 1 2 (.force 61 41 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0x200000000200, .force 37 53 (.force 1 2 (.force 15 10 (.force 26 48 (.force 16 31 (.force 11 7 (.fork 41 56 61))))))),
    (0xeffb9bbbbbdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000204000008000 : Winning 29 0x200029 0x1000204000008000 :=
  nodePacked 30 1 false
    [(0x6bda9099bb0b3bd6, .force 63 42 (.force 23 43 (.force 22 20 (.force 18 26 (.force 48 33 (.fork 53 37 58)))))),
    (0x404400, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))))),
    (0x425492604940000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 41 57 61))))))),
    (0x60000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 28 31 (.force 22 19 (.force 18 26 (.force 48 33 (.force 16 32 (.fork 20 23 24))))))))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 22 26 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000444000000000 : Winning 29 0x200029 0x1000444000000000 :=
  nodePacked 34 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 51 17 (.force 35 19 (.force 33 32 (.fork 48 18 26)))))),
    (0xebdabb99fbdb3bd0, .force 37 53 (.force 15 10 (.force 2 1 (.force 18 50 (.fork 48 26 33))))),
    (0x42500220404c400, .force 1 2 (.force 9 13 (.force 41 61 (.force 17 51 (.fork 25 29 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000000000600 : Winning 29 0x200029 0x1001000000000600 :=
  nodePacked 11 1 false
    [(0x6acef0dffb0f7156, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 15 52))))),
    (0x80, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 63 42 (.force 43 23 (.force 59 27 (.force 55 51 (.force 38 4 (.force 35 44 (.fork 39 36 47))))))))))),
    (0x2000008000, .force 1 2 (.force 41 61 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 25 29 (.force 33 49 (.force 38 12 (.fork 35 19 44))))))))))),
    (0x20000000500000, .force 7 15 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x4800000, .force 2 1 (.force 7 15 (.force 37 53 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x84000f0000000000, .force 2 1 (.force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200829_1011000000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200829_1101000000000600,
     True.intro⟩

public theorem win_200029_1001000001001000 : Winning 29 0x200029 0x1001000001001000 :=
  nodePacked 36 1 false
    [(0x6a0eef0fee8fef06, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xc000c0005000d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x8420002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 20 22 52))))))]
    [28, 44, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_b000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_d000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_9000200080008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_9000a00000008,
     True.intro⟩

public theorem win_200029_1001000010001000 : Winning 29 0x200029 0x1001000010001000 :=
  nodePacked 44 1 false
    [(0x2222222200026246, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xcccccdcdccdd0090, .force 1 2 (.force 13 9 (.force 15 10 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x22008d00, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 45 33 (.force 46 47 (.force 38 35 (.fork 42 34 63))))))))]
    [24, 36, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_9000000030001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_9000400010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_d000000010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_b000000010001,
     True.intro⟩

public theorem win_200029_1001001000001000 : Winning 29 0x200029 0x1001001000001000 :=
  nodePacked 24 1 false
    [(0x2022222022022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xcccccdcd8cdd4dd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x200000240008000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [28, 44, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_9000200080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_9000a00000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_b000200000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_d000200000008,
     True.intro⟩

public theorem win_200029_1001100000001000 : Winning 29 0x200029 0x1001100000001000 :=
  nodePacked 28 1 false
    [(0x602a202202022006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xac4cd8decddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x24000000200, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51))))))),
    (0x8400000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_9000800040008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_9000a00000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_b000800000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_d000800000008,
     True.intro⟩

public theorem win_200029_1011000000000100 : Winning 29 0x200029 0x1011000000000100 :=
  nodePacked 56 1 false
    [(0x101011003256, .force 63 42 (.force 15 10 (.force 11 7 (.force 31 47 (.fork 26 16 41))))),
    (0x8c80, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.fork 12 6 46))))))),
    (0xeeeeefefeedf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1011000000001000 : Winning 29 0x200029 0x1011000000001000 :=
  nodePacked 56 1 false
    [(0x2000000000004046, .force 15 10 (.force 11 7 (.force 26 41 (.force 31 16 (.fork 63 42 47))))),
    (0xceeeedcfea9f2310, .force 1 2 (.force 15 10 (.force 11 7 (.fork 41 26 61)))),
    (0x4408c80, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x22000000000, .force 63 42 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 39 43))))))]
    [24, 28, 36, 44] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_9000400010001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_d000000010001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_9000000030001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_b000000010001,
     True.intro⟩

public theorem win_200029_1011004000000000 : Winning 29 0x200029 0x1011004000000000 :=
  nodePacked 56 1 false
    [(0x1000103356, .force 15 10 (.force 11 7 (.force 26 41 (.force 31 16 (.fork 63 42 47))))),
    (0x8c80, .force 1 2 (.force 37 53 (.force 41 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0xeeeeffafffcf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1101000000000004 : Winning 29 0x200029 0x1101000000000004 :=
  nodePacked 52 1 false
    [(0x2ecef3dfff0fff52, .force 63 42 (.force 37 53 (.force 22 7 (.fork 23 20 43)))),
    (0x80, .force 15 10 (.force 63 42 (.force 23 43 (.force 53 37 (.force 55 54 (.force 4 38 (.fork 20 22 36))))))),
    (0xc0000c0000d00000, .force 53 37 (.force 55 54 (.force 4 38 (.force 6 7 (.fork 12 8 9))))),
    (0x20002000000000, .force 15 10 (.force 63 42 (.force 23 43 (.force 7 11 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1101000000000100 : Winning 29 0x200029 0x1101000000000100 :=
  nodePacked 52 1 false
    [(0x6acef2dffe0ffe56, .force 37 53 (.force 22 7 (.force 23 20 (.fork 63 42 43)))),
    (0x80, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x84200c2000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [24, 40] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_8000b00000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_8000d00000008,
     True.intro⟩

public theorem win_200029_1101004000000000 : Winning 29 0x200029 0x1101004000000000 :=
  nodePacked 52 1 false
    [(0x6acef39fff0fff56, .force 37 53 (.force 22 7 (.force 23 20 (.fork 63 42 43)))),
    (0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x84200c2000d00000, .force 15 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1400000040008000 : Winning 29 0x200029 0x1400000040008000 :=
  nodePacked 45 1 false
    [(0x2000000020002206, .force 37 53 (.force 33 41 (.force 48 18 (.force 32 16 (.fork 42 47 63))))),
    (0xcbffddff9fdf5dd0, .force 1 2 (.force 61 41 (.fork 13 9 29))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 29 61 (.force 25 17 (.fork 37 49 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1400200000008000 : Winning 29 0x200029 0x1400200000008000 :=
  nodePacked 30 1 false
    [(0x6a0ed01fbb0f7b06, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x80024000000450, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 18 16 26))))))))),
    (0x1310d2004d00080, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61))))))),
    (0x8040008000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000002000000104 : Winning 29 0x200029 0x4000002000000104 :=
  nodePacked 22 1 false
    [(0x3ffff3dfff0ffed2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 15 10 (.force 11 7 (.force 41 60 (.force 61 1 (.force 26 56 (.force 16 31 (.force 18 30 (.fork 48 32 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4001000000000104 : Winning 29 0x200029 0x4001000000000104 :=
  nodePacked 22 1 false
    [(0xaffefcffff0ffed2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 53 (.force 15 10 (.fork 7 11 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4001000001001000 : Winning 29 0x200029 0x4001000001001000 :=
  nodePacked 36 1 false
    [(0x3b0eff0ffe8fef06, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x4f000e0000000d0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x8000000000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4001001000001000 : Winning 29 0x200029 0x4001001000001000 :=
  nodePacked 24 1 false
    [(0x30000f0000000002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 37 53 (.fork 22 20 52))))))),
    (0x400004, .force 10 15 (.force 42 63 (.force 26 58 (.force 53 37 (.force 25 27 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))))),
    (0x8010000000900010, .force 1 2 (.force 13 9 (.force 10 15 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0xfeef0effe0fefc0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4404000000008000 : Winning 29 0x200029 0x4404000000008000 :=
  nodePacked 54 1 false
    [(0xb0002f0040900406, .force 53 37 (.force 55 52 (.force 4 38 (.force 12 8 (.fork 6 7 9))))),
    (0xbbbd0ffbb0f7bd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x4400000, .force 1 2 (.force 42 63 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4440000000008000 : Winning 29 0x200029 0x4440000000008000 :=
  nodePacked 50 1 false
    [(0x3000000000000002, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xbbbf0fffb0f7bd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x80000f0004d00400, .force 2 1 (.force 18 34 (.force 48 33 (.force 49 51 (.force 37 53 (.force 25 13 (.force 17 29 (.fork 16 19 32))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_4008400040000004,
     True.intro⟩

public theorem win_200029_8000000000000700 : Winning 29 0x200029 0x8000000000000700 :=
  nodePacked 11 1 false
    [(0x6b0e7cdf7f0f7056, .force 7 15 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0x20002000000080, .force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))),
    (0x8000, .force 1 2 (.force 41 61 (.force 56 26 (.force 60 22 (.force 48 52 (.force 37 53 (.fork 33 18 45))))))),
    (0x4d0800080d00000, .force 15 7 (.force 1 2 (.force 41 61 (.force 26 56 (.fork 37 48 53))))),
    (0x1000030000000000, .force 7 15 (.force 4 6 (.force 38 55 (.force 37 53 (.force 52 22 (.fork 36 20 39)))))),
    (0x1000000000000, .force 1 2 (.force 15 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000000001044 : Winning 29 0x200029 0x8000000000001044 :=
  nodePacked 1 4 false
    [(0x5ddd9ddddddd8990, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2022200, .force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))),
    (0x200000200004000, .force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2002000000000, .force 10 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 11 56 (.fork 9 8 13)))))))),
    (0x2000200000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26))))))]
    [10, 29, 41, 46, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000000000001444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000000020001044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000020000001044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000400000001044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8020000000001044,
     True.intro⟩

end TicTacToe.Qubic
