module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_444010000000 : Winning 29 0x200029 0x444010000000 :=
  nodePacked 34 1 false
    [(0x8000000020006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff2bbb0ebd1bfd0, .force 2 1 (.force 18 50 (.force 33 48 (.force 51 17 (.fork 35 19 32))))),
    (0x5000b040c4000, .force 37 53 (.force 1 2 (.force 13 9 (.force 17 51 (.fork 25 29 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_700000010000 : Winning 29 0x200029 0x700000010000 :=
  nodePacked 47 1 false
    [(0x7fdf0bdeffdeffd6, .force 37 53 (.fork 42 32 63)),
    (0x8020042100000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800070000000 : Winning 29 0x200029 0x800070000000 :=
  nodePacked 31 1 false
    [(0xffde7fdf0bde7bd6, .force 15 10 (.force 37 53 (.fork 26 16 48))),
    (0x21002004018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000b0000000 : Winning 29 0x200029 0x8000b0000000 :=
  nodePacked 30 1 false
    [(0xcfff0cff0f0f5bd6, .force 15 10 (.force 60 45 (.force 20 40 (.fork 22 23 41)))),
    (0xa400, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x3000730000d00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000e0000000 : Winning 29 0x200029 0x8000e0000000 :=
  nodePacked 28 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xffff7fff0fdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800700000000 : Winning 29 0x200029 0x800700000000 :=
  nodePacked 35 1 false
    [(0x40000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x2000003fd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xffff7bd0ffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13))))),
    (0x8000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800d00000000 : Winning 29 0x200029 0x800d00000000 :=
  nodePacked 33 1 false
    [(0xffde7750fbdb7bd6, .force 37 53 (.force 15 10 (.fork 48 18 26))),
    (0x1000004048400, .force 37 53 (.force 41 45 (.fork 1 2 61))),
    (0x20002000000000, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_800000008000d00,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_800080000000d00,
     True.intro⟩

public theorem win_200029_800e00000000 : Winning 29 0x200029 0x800e00000000 :=
  nodePacked 32 1 false
    [(0xffde7750fbde7bd6, .force 48 16 (.force 37 53 (.fork 15 10 26))),
    (0x21002004018400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [39, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220109_800000008000e00,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220109_800080000000e00,
     True.intro⟩

public theorem win_200029_808800008000 : Winning 29 0x200029 0x808800008000 :=
  nodePacked 43 1 false
    [(0x7ff77377f75f7fd6, .fork 63 23 42),
    (0x40000800000, .force 1 2 (.force 13 9 (.force 41 61 (.force 22 60 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))))]
    [27, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_d00020001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_8000d00000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_1000d00000001,
     True.intro⟩

public theorem win_200029_808802000000 : Winning 29 0x200029 0x808802000000 :=
  nodePacked 43 1 false
    [(0x7fff7377fd5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808804000000 : Winning 29 0x200029 0x808804000000 :=
  nodePacked 43 1 false
    [(0x7fff7377fb5fffd6, .fork 63 23 42),
    (0x8000000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 42)))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808808000000 : Winning 29 0x200029 0x808808000000 :=
  nodePacked 43 1 false
    [(0x7ff77377f75f7fd6, .fork 63 23 42),
    (0x8008040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_d00020001,
     True.intro⟩

public theorem win_200029_808820000000 : Winning 29 0x200029 0x808820000000 :=
  nodePacked 43 1 false
    [(0x7fff7377df5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808c00000000 : Winning 29 0x200029 0x808c00000000 :=
  nodePacked 43 1 false
    [(0x7fff7370ff5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [32, 33] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_808d00000000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_88d00000000,
     True.intro⟩

public theorem win_200029_810001000100 : Winning 29 0x200029 0x810001000100 :=
  nodePacked 56 1 false
    [(0xfede7cdffadf7256, .force 37 53 (.force 15 10 (.force 11 7 (.fork 26 41 48)))),
    (0x21002004008c80, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_880800008000 : Winning 29 0x200029 0x880800008000 :=
  nodePacked 39 1 false
    [(0x7f0f77077fdf6c06, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xd00050000011d0, .force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x80000200, .force 63 42 (.force 37 53 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 7 52 55))))))),
    (0x20002000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_2000222020000000,
     True.intro⟩

public theorem win_200029_880802000000 : Winning 29 0x200029 0x880802000000 :=
  nodePacked 39 1 false
    [(0xff0f7707fddfec06, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xf00070000013d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_880808000000 : Winning 29 0x200029 0x880808000000 :=
  nodePacked 39 1 false
    [(0xf70f7707f7dfe406, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xf00070000013d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_2022200020000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_2202200020000000,
     True.intro⟩

public theorem win_200029_880c00000000 : Winning 29 0x200029 0x880c00000000 :=
  nodePacked 39 1 false
    [(0xff0f7700ffdfec06, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xf00070000013d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [32, 33] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_2000200070000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_20002000b0000000,
     True.intro⟩

public theorem win_200029_888020000000 : Winning 29 0x200029 0x888020000000 :=
  nodePacked 35 1 false
    [(0xf0007000e0006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff07770dfd1ffd0, .force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_888400000000 : Winning 29 0x200029 0x888400000000 :=
  nodePacked 35 1 false
    [(0xd000030080d00006, .force 19 51 (.force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 17 33)))))),
    (0x2fff70737f0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x40000008000, .force 51 19 (.force 37 53 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.fork 38 25 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b00000010000 : Winning 29 0x200029 0xb00000010000 :=
  nodePacked 46 1 false
    [(0x5fff0bdedfdecc06, .force 63 42 (.force 12 29 (.force 6 9 (.fork 4 7 8)))),
    (0x21200033d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xa000040000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000000700 : Winning 29 0x200029 0x1000000000700 :=
  nodePacked 11 1 false
    [(0x7420030000100002, .force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))),
    (0x40000000004, .force 7 15 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0xbdef8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x400000, .force 7 15 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x8000000000800000, .force 1 2 (.force 15 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000000d00 : Winning 29 0x200029 0x1000000000d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xfffeffffffdfd0d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000000e00 : Winning 29 0x200029 0x1000000000e00 :=
  nodePacked 8 1 false
    [(0x7000030000d00006, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xbdef8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8420040000000000, .force 4 12 (.force 1 2 (.force 6 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000400600 : Winning 29 0x200029 0x1000000400600 :=
  nodePacked 8 1 false
    [(0x7356fbbbdd9de8c6, .force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x4000001010, .force 1 2 (.force 42 63 (.force 25 59 (.force 29 17 (.force 61 41 (.force 13 45 (.fork 37 49 53))))))),
    (0x828000422020000, .force 4 12 (.force 7 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x40000000000, .force 2 1 (.force 4 12 (.force 7 6 (.force 15 11 (.force 53 37 (.force 55 38 (.force 54 52 (.force 39 23 (.force 51 27 (.force 19 35 (.force 34 17 (.force 50 18 (.force 58 62 (.force 59 63 (.fork 57 56 60))))))))))))))),
    (0x80000000000000, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8400000000000000, .force 1 2 (.force 4 12 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.fork 37 45 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000800044 : Winning 29 0x200029 0x1000000800044 :=
  nodePacked 41 1 false
    [(0x2000000000004002, .force 10 15 (.force 60 22 (.force 40 20 (.fork 42 43 63)))),
    (0xffef9ffff1fbb90, .force 61 1 (.force 63 42 (.fork 60 22 62))),
    (0xd000040000400000, .force 53 37 (.force 61 1 (.force 57 49 (.force 25 9 (.force 17 29 (.force 51 34 (.force 35 19 (.fork 38 12 44))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_2022000100400000,
     True.intro⟩

public theorem win_200029_1000000800402 : Winning 29 0x200029 0x1000000800402 :=
  nodePacked 38 2 false
    [(0xff7eff3fff5fe004, .force 4 55 (.force 12 8 (.fork 6 7 9))),
    (0x800080000000d0, .force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53))))))),
    (0x1b00, .force 4 55 (.force 7 6 (.force 37 53 (.force 52 22 (.fork 36 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000800404 : Winning 29 0x200029 0x1000000800404 :=
  nodePacked 6 1 false
    [(0xfffeffffff5fe002, .force 12 9 (.fork 4 7 8)),
    (0x990, .force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x1200, .force 4 7 (.force 37 53 (.force 55 38 (.force 63 42 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.force 41 45 (.force 61 1 (.fork 60 22 62)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000800440 : Winning 29 0x200029 0x1000000800440 :=
  nodePacked 41 1 false
    [(0x2, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0xdffefdffff5fbb90, .fork 1 2 61),
    (0x2000000000004000, .force 2 1 (.force 22 60 (.fork 42 62 63)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_2022000100400000,
     True.intro⟩

public theorem win_200029_1000000804400 : Winning 29 0x200029 0x1000000804400 :=
  nodePacked 12 1 false
    [(0xfffeffffff5fa006, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 53 37 (.force 60 41 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001040 : Winning 29 0x200029 0x1000001001040 :=
  nodePacked 36 1 false
    [(0x2000020000000006, .force 37 53 (.force 38 39 (.force 4 55 (.force 52 20 (.force 7 22 (.fork 15 10 11)))))),
    (0x4eeee0efee0eef90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x11101d0010d10000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 4 52 (.force 38 55 (.fork 37 39 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001080 : Winning 29 0x200029 0x1000001001080 :=
  nodePacked 36 1 false
    [(0x7000020000500006, .force 15 10 (.force 37 53 (.force 63 42 (.force 47 31 (.force 43 23 (.fork 39 35 38)))))),
    (0xffef1effe0fef50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0000800000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 60 22 (.force 15 10 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001200 : Winning 29 0x200029 0x1000001001200 :=
  nodePacked 36 1 false
    [(0x70000e0000d00006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0xffef1effe0fedd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 15 10 (.force 45 30 (.fork 37 33 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001001800 : Winning 29 0x200029 0x1000001001800 :=
  nodePacked 36 1 false
    [(0x7b0eff0ffe8fe706, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x4f000e0000000d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001011000 : Winning 29 0x200029 0x1000001011000 :=
  nodePacked 36 1 false
    [(0xf0000e0000c00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xffef1efee0eefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_100020002000a,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_300020000000a,
     True.intro⟩

public theorem win_200029_1000001081000 : Winning 29 0x200029 0x1000001081000 :=
  nodePacked 36 1 false
    [(0xf0000e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xffef1effe07efd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001801000 : Winning 29 0x200029 0x1000001801000 :=
  nodePacked 36 1 false
    [(0x7b0eff0ffe0fef06, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x4f000e0000000d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000011001000 : Winning 29 0x200029 0x1000011001000 :=
  nodePacked 36 1 false
    [(0xe0000e0000c00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xffee1efee0eefd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))]
    [16, 20, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_300020000000a,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_3000200020008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_7000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_b000200000008,
     True.intro⟩

public theorem win_200029_1000041001000 : Winning 29 0x200029 0x1000041001000 :=
  nodePacked 36 1 false
    [(0xf0000e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0xffef1efbe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000070000000 : Winning 29 0x200029 0x1000070000000 :=
  nodePacked 31 1 false
    [(0x7ffe7bff0fdf7bd6, .force 15 10 (.fork 63 42 47)),
    (0x800000008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040000000000, .force 15 10 (.force 11 7 (.force 1 2 (.force 41 61 (.fork 26 16 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000081001000 : Winning 29 0x200029 0x1000081001000 :=
  nodePacked 36 1 false
    [(0xf0000e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 10 (.force 37 53 (.force 38 39 (.force 7 11 (.fork 4 6 55))))),
    (0xffef1ef7e0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000b0000000 : Winning 29 0x200029 0x10000b0000000 :=
  nodePacked 30 1 false
    [(0xcffedcff0f0f5bd6, .force 15 10 (.force 60 45 (.force 20 40 (.fork 22 23 41)))),
    (0x8400, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x3000230000d02000, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000e0000000 : Winning 29 0x200029 0x10000e0000000 :=
  nodePacked 28 1 false
    [(0x6, .force 63 42 (.force 15 10 (.force 7 11 (.force 37 53 (.force 23 43 (.fork 22 20 52)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xfffeffff0fdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000201001000 : Winning 29 0x200029 0x1000201001000 :=
  nodePacked 36 1 false
    [(0x70000e0000d00006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0xffef1edfe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000401001000 : Winning 29 0x200029 0x1000401001000 :=
  nodePacked 36 1 false
    [(0x7b0eff0bfe8fef06, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x4f000e0000000d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000700000000 : Winning 29 0x200029 0x1000700000000 :=
  nodePacked 35 1 false
    [(0x7bfe33307b5f7bd6, .force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 39)))),
    (0x8400ccc084808400, .force 51 19 (.force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.fork 60 22 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000801001000 : Winning 29 0x200029 0x1000801001000 :=
  nodePacked 36 1 false
    [(0xf0008e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x8000000004, .force 37 53 (.force 15 10 (.force 7 11 (.force 52 22 (.fork 4 6 20))))),
    (0xffe7167fe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000b00000000 : Winning 29 0x200029 0x1000b00000000 :=
  nodePacked 34 1 false
    [(0xbfd6, .force 17 51 (.force 37 53 (.force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))),
    (0xfffefff0ffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000d00000000 : Winning 29 0x200029 0x1000d00000000 :=
  nodePacked 33 1 false
    [(0x100100bfd6, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.fork 41 45 60))))),
    (0xfffeffe0fedf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000e00000000 : Winning 29 0x200029 0x1000e00000000 :=
  nodePacked 32 1 false
    [(0x7bde7bd0ffdfffd6, .force 37 53 (.fork 42 47 63)),
    (0x8420842000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001040 : Winning 29 0x200029 0x1001000001040 :=
  nodePacked 24 1 false
    [(0x3010000000000006, .force 10 15 (.force 42 63 (.force 26 58 (.force 53 37 (.force 25 27 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))))),
    (0x1001b0010900010, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0x4eeee0efee0fef80, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000400000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 26 27 (.force 11 56 (.fork 10 8 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001080 : Winning 29 0x200029 0x1001000001080 :=
  nodePacked 24 1 false
    [(0x7000020000500006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 23 19 43)))))),
    (0xffef1effe0fef50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 26 27 (.force 11 56 (.fork 10 8 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001100 : Winning 29 0x200029 0x1001000001100 :=
  nodePacked 24 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 43 23 (.fork 27 25 59))))))),
    (0xd0100d0000500010, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0xfeef0effe8feec0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001200 : Winning 29 0x200029 0x1001000001200 :=
  nodePacked 24 1 false
    [(0x7000000000500006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 23 43 (.fork 27 19 25)))))),
    (0xffef1effe0fedd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000080000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 56 26 (.force 40 8 (.fork 60 20 22))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 42 63 (.force 22 62 (.force 20 23 (.force 16 28 (.fork 26 31 58))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001400 : Winning 29 0x200029 0x1001000001400 :=
  nodePacked 24 1 false
    [(0x2000000000000002, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x95101d0014d00010, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x4aeee0efea0febc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 27 (.force 16 31 (.force 28 20 (.fork 19 18 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001800 : Winning 29 0x200029 0x1001000001800 :=
  nodePacked 24 1 false
    [(0x7010030000500016, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 23 19 43)))))),
    (0xfeef0effe8fe7c0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000011000 : Winning 29 0x200029 0x1001000011000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1effe0eefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000081000 : Winning 29 0x200029 0x1001000081000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1effe07efd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000801000 : Winning 29 0x200029 0x1001000801000 :=
  nodePacked 24 1 false
    [(0x2000000000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 25 (.force 59 43 (.fork 51 39 55)))))))),
    (0xb0000100010, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0xfeef0effe0fefc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd010040000400000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001001000002 : Winning 29 0x200029 0x1001001000002 :=
  nodePacked 12 2 false
    [(0xfffeffeffedfec04, .force 6 9 (.fork 4 7 8)),
    (0x110, .force 37 53 (.force 15 10 (.force 63 42 (.force 13 14 (.force 25 49 (.fork 29 17 46)))))),
    (0x2c0, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001001000040 : Winning 29 0x200029 0x1001001000040 :=
  nodePacked 12 1 false
    [(0xe606, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0xfffeffeffedf0990, .force 1 2 (.force 13 9 (.fork 15 10 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001001000200 : Winning 29 0x200029 0x1001001000200 :=
  nodePacked 12 1 false
    [(0xfefefeeffedf6006, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x100010000008dd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001001000400 : Winning 29 0x200029 0x1001001000400 :=
  nodePacked 12 1 false
    [(0xfffeffeffedfe006, .force 6 9 (.fork 4 7 8)),
    (0xbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
