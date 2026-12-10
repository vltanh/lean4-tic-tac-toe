module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_30001000000010 : Winning 29 0x200029 0x30001000000010 :=
  nodePacked 20 1 false
    [(0x7f0ff3efff0fffc6, .force 63 42 (.fork 23 22 43)),
    (0x80000c0000c00000, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 60 40 (.force 45 30 (.fork 61 29 41)))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_221021_222000200000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_221021_2022000200000002,
     True.intro⟩

public theorem win_200029_4000000000d000 : Winning 29 0x200029 0x4000000000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffbfffffffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000000000e000 : Winning 29 0x200029 0x4000000000e000 :=
  nodePacked 12 1 false
    [(0xffbfffffffdf0c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000000070000 : Winning 29 0x200029 0x40000000070000 :=
  nodePacked 19 1 false
    [(0x7bbf73de73507bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000000b0000 : Winning 29 0x200029 0x400000000b0000 :=
  nodePacked 18 1 false
    [(0xff0effddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0xb1002204008400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000007000000 : Winning 29 0x200029 0x40000007000000 :=
  nodePacked 27 1 false
    [(0x73bff3fff05f7256, .force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42)))),
    (0x8c000c0000808d80, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000000e000000 : Winning 29 0x200029 0x4000000e000000 :=
  nodePacked 24 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 12 36 (.force 4 8 (.fork 6 7 9))))))),
    (0x7bff0fff08ff7d0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf8000f0000500800, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40040002000100 : Winning 29 0x200029 0x40040002000100 :=
  nodePacked 59 1 false
    [(0x4002000000407256, .force 37 53 (.force 15 10 (.force 11 7 (.force 43 27 (.force 26 48 (.force 31 16 (.fork 63 23 47))))))),
    (0x400002004008c80, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 51 55 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))),
    (0xb3bdfbdff99f0000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40808800000000 : Winning 29 0x200029 0x40808800000000 :=
  nodePacked 43 1 false
    [(0x7fbf7377ff5fffd6, .fork 63 23 42),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40888000000000 : Winning 29 0x200029 0x40888000000000 :=
  nodePacked 35 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 33 18 34))))),
    (0xbed0, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0xffbf7777ffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40b00000000000 : Winning 29 0x200029 0x40b00000000000 :=
  nodePacked 46 1 false
    [(0x5fbf0bdedfdfcc06, .force 63 42 (.force 12 29 (.force 6 9 (.fork 4 7 8)))),
    (0x21200033d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xa000040000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40e00000000000 : Winning 29 0x200029 0x40e00000000000 :=
  nodePacked 44 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xffbf0fffffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_41000001001000 : Winning 29 0x200029 0x41000001001000 :=
  nodePacked 36 1 false
    [(0xf0000e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 15 10 (.force 7 11 (.force 37 53 (.force 52 22 (.fork 4 6 20))))),
    (0xfbef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_41001000001000 : Winning 29 0x200029 0x41001000001000 :=
  nodePacked 24 1 false
    [(0x7000000000500006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xfbef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xa0000800000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_48000000400040 : Winning 29 0x200029 0x48000000400040 :=
  nodePacked 38 1 false
    [(0x6d07f30fff0fff06, .force 55 4 (.force 37 53 (.force 39 36 (.force 23 7 (.fork 63 42 43))))),
    (0x90089000900090, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43))))),
    (0x8000040000000000, .force 55 4 (.force 37 53 (.force 39 36 (.force 7 23 (.fork 15 10 11)))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_800000002000111,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_40002000111,
     True.intro⟩

public theorem win_200029_48000002001000 : Winning 29 0x200029 0x48000002001000 :=
  nodePacked 38 1 false
    [(0xed37ffbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008cd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x300, .force 4 55 (.force 7 6 (.fork 15 10 11)))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_808004002000100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8044002000100,
     True.intro⟩

public theorem win_200029_48004000001000 : Winning 29 0x200029 0x48004000001000 :=
  nodePacked 25 1 false
    [(0x2000020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xcdb7fdbffd9fcd90, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [6, 22, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1200020000000208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1200020002000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1240020000000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1208020000000008,
     True.intro⟩

public theorem win_200029_50000000000402 : Winning 29 0x200029 0x50000000000402 :=
  nodePacked 38 2 false
    [(0xff0fff9fff9fe004, .force 4 55 (.force 53 37 (.force 12 8 (.fork 6 7 9)))),
    (0x80000000000010, .force 53 37 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22)))))))),
    (0x20002000400bc0, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x1000, .force 55 4 (.force 37 53 (.force 63 42 (.force 23 43 (.fork 39 7 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_50000000100010 : Winning 29 0x200029 0x50000000100010 :=
  nodePacked 36 1 false
    [(0x2002002002206, .force 15 10 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdd0dddcdddcdddc0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x2280220220020000, .force 53 37 (.force 1 2 (.force 9 13 (.force 12 6 (.force 48 24 (.fork 63 42 58))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_88b0000,
     True.intro⟩

public theorem win_200029_50001000000010 : Winning 29 0x200029 0x50001000000010 :=
  nodePacked 20 1 false
    [(0xef0ffcefff0fffc6, .force 22 23 (.fork 60 40 41)),
    (0xc00000, .force 1 2 (.force 42 63 (.force 41 61 (.fork 40 43 60)))),
    (0x1080030000000000, .force 53 37 (.force 63 42 (.fork 23 22 43)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_221021_222000200000002,
     True.intro⟩

public theorem win_200029_60000000000402 : Winning 29 0x200029 0x60000000000402 :=
  nodePacked 55 2 false
    [(0xff1fffbfffdfe804, .force 4 38 (.force 6 7 (.fork 12 8 9))),
    (0x40000000d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))),
    (0x1300, .force 63 42 (.force 23 43 (.force 7 39 (.fork 4 6 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000000000010 : Winning 29 0x200029 0x70000000000010 :=
  nodePacked 55 1 false
    [(0x7f0ff36fff4f7046, .force 15 10 (.force 7 11 (.force 23 39 (.fork 63 42 43)))),
    (0x88000008f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600288_d44,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600288_4d40,
     True.intro⟩

public theorem win_200029_70000000000100 : Winning 29 0x200029 0x70000000000100 :=
  nodePacked 55 1 false
    [(0xff0fffbfff9f7006, .force 4 38 (.force 15 10 (.fork 7 6 11))),
    (0x40000002d0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x408c00, .force 1 2 (.force 9 13 (.force 4 38 (.fork 6 7 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000000000200 : Winning 29 0x200029 0x70000000000200 :=
  nodePacked 55 1 false
    [(0xff0fffbfff9f7006, .force 4 38 (.force 15 10 (.fork 7 6 11))),
    (0x40000084d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x400900, .force 10 15 (.force 2 1 (.force 4 38 (.fork 6 7 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000000000400 : Winning 29 0x200029 0x70000000000400 :=
  nodePacked 55 1 false
    [(0xff0fff9fff9fe806, .force 4 38 (.force 6 7 (.fork 12 8 9))),
    (0x40000012d0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x2000400100, .force 1 2 (.force 9 13 (.force 4 38 (.fork 6 7 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000000001000 : Winning 29 0x200029 0x70000000001000 :=
  nodePacked 55 1 false
    [(0xff0fffbfffdf6006, .force 15 10 (.force 7 11 (.fork 4 6 38))),
    (0x4000008fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000000008000 : Winning 29 0x200029 0x70000000008000 :=
  nodePacked 55 1 false
    [(0xff0fffbfff9f6c06, .force 4 38 (.force 12 8 (.fork 6 7 9))),
    (0x40000012d0, .force 63 42 (.force 23 43 (.force 1 2 (.force 41 61 (.fork 22 20 60))))),
    (0x400100, .force 1 2 (.force 9 13 (.force 4 38 (.fork 6 7 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70000002000000 : Winning 29 0x200029 0x70000002000000 :=
  nodePacked 55 1 false
    [(0xff0fffbffddf7006, .force 15 10 (.force 7 11 (.fork 4 6 38))),
    (0x4000008fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70008000000000 : Winning 29 0x200029 0x70008000000000 :=
  nodePacked 55 1 false
    [(0xff0fff3fffdf7006, .force 15 10 (.force 7 11 (.fork 4 6 38))),
    (0x4000008fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_74000000000000 : Winning 29 0x200029 0x74000000000000 :=
  nodePacked 55 1 false
    [(0xbb0bffbfffdf7006, .force 15 10 (.force 7 11 (.fork 4 6 38))),
    (0x4000008fd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [58, 62] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600288_100000001000d00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600288_10001000d00,
     True.intro⟩

public theorem win_200029_8000000000d000 : Winning 29 0x200029 0x8000000000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 53 (.force 45 33 (.force 29 61 (.fork 25 17 49)))))))),
    (0xff7fffffffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000000e000 : Winning 29 0x200029 0x8000000000e000 :=
  nodePacked 12 1 false
    [(0xff7fffffffdf0c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000000070000 : Winning 29 0x200029 0x80000000070000 :=
  nodePacked 19 1 false
    [(0x7b7f73de73507bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800000000b0000 : Winning 29 0x200029 0x800000000b0000 :=
  nodePacked 18 1 false
    [(0xff0effddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x71002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000000800480 : Winning 29 0x200029 0x80000000800480 :=
  nodePacked 39 1 false
    [(0x2000020000004046, .force 37 53 (.force 38 36 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.fork 32 33 47))))))),
    (0x777f07fff0fbb10, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xd8080d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000000808080 : Winning 29 0x200029 0x80000000808080 :=
  nodePacked 39 1 false
    [(0x2000020000000006, .force 42 63 (.force 37 53 (.force 38 36 (.force 47 32 (.force 35 43 (.force 51 19 (.fork 34 17 46))))))),
    (0x777707f7f0f7f50, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xd8088d0080500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000004800080 : Winning 29 0x200029 0x80000004800080 :=
  nodePacked 39 1 false
    [(0xff56, .force 37 53 (.force 38 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))),
    (0xff7fff7ffb5f0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80002000000402 : Winning 29 0x200029 0x80002000000402 :=
  nodePacked 12 2 false
    [(0xff7fffdfffdfe004, .force 4 8 (.fork 6 7 9)),
    (0xbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80004004004000 : Winning 29 0x200029 0x80004004004000 :=
  nodePacked 50 1 false
    [(0x400446, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xf7bf1bffb0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80007000000000 : Winning 29 0x200029 0x80007000000000 :=
  nodePacked 39 1 false
    [(0x7b7f33037b5f7bd6, .force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 35)))),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8400cc0c84800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80008000000480 : Winning 29 0x200029 0x80008000000480 :=
  nodePacked 23 1 false
    [(0x7f7ff37fff5ffb56, .fork 63 42 43),
    (0x80000c0000000000, .force 22 20 (.force 41 60 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80008000008080 : Winning 29 0x200029 0x80008000008080 :=
  nodePacked 23 1 false
    [(0x7f77f37ff75f7f56, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_10001001001010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_11001000001010,
     True.intro⟩

public theorem win_200029_80008000800400 : Winning 29 0x200029 0x80008000800400 :=
  nodePacked 7 1 false
    [(0x3256, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 11 26))))),
    (0xff7fff7fff5fc900, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80008000808000 : Winning 29 0x200029 0x80008000808000 :=
  nodePacked 7 1 false
    [(0x6, .force 4 6 (.force 12 8 (.force 37 53 (.force 42 63 (.force 52 22 (.force 36 20 (.force 48 24 (.fork 32 16 47)))))))),
    (0x3250, .force 1 2 (.force 37 53 (.force 41 61 (.fork 22 52 60)))),
    (0xff77ff7ff75f4d00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_80008008808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_88008000808000,
     True.intro⟩

public theorem win_200029_80008004000080 : Winning 29 0x200029 0x80008004000080 :=
  nodePacked 23 1 false
    [(0x7f7ff37ffb5fff56, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000a000000080 : Winning 29 0x200029 0x8000a000000080 :=
  nodePacked 23 1 false
    [(0x7f6ff30fff1fff56, .fork 63 42 43),
    (0x80100c0000000000, .force 22 20 (.force 1 2 (.fork 41 60 61)))]
    [22, 36, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_10005000200010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_1000d000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_10007000000010,
     True.intro⟩

public theorem win_200029_8000a000800000 : Winning 29 0x200029 0x8000a000800000 :=
  nodePacked 7 1 false
    [(0xff7fff0fff5f7356, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [36, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_8000b000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_8000e000800000,
     True.intro⟩

public theorem win_200029_8000b000000000 : Winning 29 0x200029 0x8000b000000000 :=
  nodePacked 38 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x200000200fe50, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff7dff0ffd5f0100, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [7, 23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_e220,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_e202,
     True.intro⟩

public theorem win_200029_8000e000000000 : Winning 29 0x200029 0x8000e000000000 :=
  nodePacked 36 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xbf50, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xff7fff0fff5f4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [7, 23] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_d4400000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_e4400000,
     True.intro⟩

public theorem win_200029_80022000000400 : Winning 29 0x200029 0x80022000000400 :=
  nodePacked 33 1 false
    [(0x6, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 29 25 (.force 63 42 (.force 58 53 (.force 12 46 (.force 8 4 (.force 24 36 (.force 23 43 (.force 40 56 (.fork 20 22 60))))))))))))),
    (0xff72fdd0fbd17bd0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x4000004088000, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8000000020000, .force 1 2 (.force 48 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 16 34))))))))))),
    (0x1000000040000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 34 32 (.fork 17 49 51))))))))))),
    (0xd00000000, .force 1 2 (.force 17 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80040000800080 : Winning 29 0x200029 0x80040000800080 :=
  nodePacked 39 1 false
    [(0x4000000000402b56, .force 37 53 (.force 38 36 (.force 15 10 (.force 51 27 (.force 17 34 (.fork 25 12 29)))))),
    (0x9400, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0xbf7ffb7fff1f4000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80044400000000 : Winning 29 0x200029 0x80044400000000 :=
  nodePacked 46 1 false
    [(0x4000000000206, .force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x400d5d0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0xff7bbbbbfbdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80048000000080 : Winning 29 0x200029 0x80048000000080 :=
  nodePacked 23 1 false
    [(0x3000020000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 43 47))))),
    (0xcf7ff97fff0fff50, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80444000000000 : Winning 29 0x200029 0x80444000000000 :=
  nodePacked 34 1 false
    [(0x6, .force 51 17 (.force 35 19 (.force 33 32 (.force 37 53 (.force 15 10 (.fork 48 18 26)))))),
    (0x404000000040bf50, .force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0xbf3fbbbbff9f4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_81000000800080 : Winning 29 0x200029 0x81000000800080 :=
  nodePacked 39 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 47 31 (.force 35 43 (.fork 51 19 27))))),
    (0xff50, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xff7eff7fff5f0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_81000001001000 : Winning 29 0x200029 0x81000001001000 :=
  nodePacked 36 1 false
    [(0x70000e0000800006, .force 15 10 (.force 7 11 (.force 37 53 (.force 52 22 (.fork 4 6 20))))),
    (0xf7ef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000500000, .force 1 2 (.force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_81001000001000 : Winning 29 0x200029 0x81001000001000 :=
  nodePacked 24 1 false
    [(0x7000000000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xf7ef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0x8000040000400000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_81008000000080 : Winning 29 0x200029 0x81008000000080 :=
  nodePacked 23 1 false
    [(0x7f7ef37fff5fff56, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_84000004004000 : Winning 29 0x200029 0x84000004004000 :=
  nodePacked 38 1 false
    [(0x806, .force 37 53 (.force 39 36 (.force 63 42 (.force 43 23 (.force 47 35 (.fork 15 10 31)))))),
    (0x100240004b750, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff7aff9bfbdb0080, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_84004004000000 : Winning 29 0x200029 0x84004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xff7bffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_90000000000402 : Winning 29 0x200029 0x90000000000402 :=
  nodePacked 48 2 false
    [(0x7b0efbdffbdffbd4, .force 63 42 (.fork 53 37 58)),
    (0x40000004000000, .force 53 37 (.fork 63 42 58)),
    (0x8400042000000000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_4b0000002,
     True.intro⟩

public theorem win_200029_90000000100010 : Winning 29 0x200029 0x90000000100010 :=
  nodePacked 36 1 false
    [(0x7b0e7bce6ace7bc6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x40000000000400, .force 53 37 (.force 1 2 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x8401842195018000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 51 38 (.fork 17 29 34)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_808b0000,
     True.intro⟩

public theorem win_200029_90001000000010 : Winning 29 0x200029 0x90001000000010 :=
  nodePacked 20 1 false
    [(0x7f0ff3efff0fffc6, .force 63 42 (.fork 23 22 43)),
    (0xc00000, .force 60 40 (.force 1 2 (.force 61 41 (.fork 63 42 62)))),
    (0x80400c0000000000, .force 53 37 (.force 22 23 (.fork 60 40 41)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_221021_2022000200000002,
     True.intro⟩

public theorem win_200029_a0000000000402 : Winning 29 0x200029 0xa0000000000402 :=
  nodePacked 48 2 false
    [(0xef0cfc700300fb54, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x200047c800080, .force 32 16 (.force 33 18 (.force 42 63 (.force 37 47 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.force 37 15 (.force 52 7 (.fork 60 41 56)))))))),
    (0x8a000e0000, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))),
    (0x1000030000500000, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 26 31 (.force 37 15 (.force 49 13 (.fork 51 34 50))))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_4b0000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_4e0000002,
     True.intro⟩

end TicTacToe.Qubic
