module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_8420000080000000 : Winning 29 0x200029 0x8420000080000000 :=
  nodePacked 48 1 false
    [(0x800000000006, .force 15 10 (.force 18 33 (.force 26 37 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x7f50, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x7bde7fff7fdf0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8088400020000000,
     True.intro⟩

public theorem win_200029_8420000200000000 : Winning 29 0x200029 0x8420000200000000 :=
  nodePacked 48 1 false
    [(0x7bdedddc7bde7bd6, .force 15 10 (.force 26 37 (.fork 16 31 32))),
    (0x8400, .force 1 2 (.force 16 32 (.force 41 61 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))),
    (0x222184010000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000800000000 : Winning 29 0x200029 0x8420000800000000 :=
  nodePacked 48 1 false
    [(0x7bdeffd67bde7bd6, .force 15 10 (.force 26 37 (.fork 16 31 32))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420010000000000 : Winning 29 0x200029 0x8420010000000000 :=
  nodePacked 48 1 false
    [(0x7bdefede7bde7bd6, .force 15 10 (.force 26 37 (.fork 16 31 32))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420080000000000 : Winning 29 0x200029 0x8420080000000000 :=
  nodePacked 48 1 false
    [(0x7bdef7de7bde7bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420800000000000 : Winning 29 0x200029 0x8420800000000000 :=
  nodePacked 48 1 false
    [(0x7bde7bde7bde7bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x40004000400, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2180010000, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8808400020000000,
     True.intro⟩

public theorem win_200029_8800000002000100 : Winning 29 0x200029 0x8800000002000100 :=
  nodePacked 42 1 false
    [(0x7000030000d00006, .force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))),
    (0x777f8fffd0ffed0, .force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008028_d004000004000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008028_7004000004000,
     True.intro⟩

public theorem win_200029_8808000000000100 : Winning 29 0x200029 0x8808000000000100 :=
  nodePacked 55 1 false
    [(0x7777fbbffddf6006, .force 4 38 (.force 15 10 (.fork 7 6 11))),
    (0x4000009ed0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 60 22 (.force 40 20 (.fork 42 43 47)))))))))]
    [25, 42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600288_248020002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600288_1240020002000000,
     True.intro⟩

public theorem win_200029_8808000000800000 : Winning 29 0x200029 0x8808000000800000 :=
  nodePacked 55 1 false
    [(0x7777ffbffd5fec06, .force 4 38 (.force 6 7 (.fork 12 8 9))),
    (0x40020013d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000000000100 : Winning 29 0x200029 0xb000000000000100 :=
  nodePacked 62 1 false
    [(0xd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.force 42 47 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))),
    (0x20002000fe00, .force 37 53 (.force 2 1 (.force 22 42 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0xfffdfffdfdf0000, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000000100 : Winning 29 0x200029 0xd000000000000100 :=
  nodePacked 61 1 false
    [(0x20000000006, .force 37 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0xffffdffffdffed0, .fork 1 2 41)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000800000 : Winning 29 0x200029 0xd000000000800000 :=
  nodePacked 61 1 false
    [(0x20000000006, .force 37 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0xffffdffff5fffd0, .fork 1 2 41)]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_20000008081 : Winning 29 0x20002a 0x20000008081 :=
  nodePacked 25 2 false
    [(0xffddfddffddf5d54, .force 37 53 (.fork 13 9 49)),
    (0x2200, .force 17 29 (.force 33 49 (.force 48 18 (.force 53 37 (.force 63 58 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))))),
    (0x22002000000000, .force 29 17 (.force 9 13 (.force 12 6 (.force 63 46 (.force 23 43 (.force 51 38 (.force 22 20 (.fork 19 28 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_2000000000008081 : Winning 29 0x20002a 0x2000000000008081 :=
  nodePacked 48 2 false
    [(0xdfdcffddfdd95d54, .force 13 9 (.force 33 18 (.force 37 53 (.fork 49 17 25)))),
    (0x2200, .force 53 37 (.force 63 58 (.force 23 43 (.force 22 20 (.force 60 41 (.force 52 56 (.force 54 55 (.force 6 38 (.force 33 18 (.force 49 17 (.fork 51 50 57))))))))))),
    (0x2000002060000, .force 53 37 (.force 63 58 (.force 23 43 (.force 22 20 (.force 60 41 (.force 52 56 (.force 54 55 (.force 6 38 (.fork 9 12 13))))))))),
    (0x200000000, .force 53 37 (.force 9 13 (.force 12 6 (.force 63 58 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.fork 41 57 60))))))))),
    (0x20002000000000, .force 33 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8000020000800001 : Winning 29 0x20002a 0x8000020000800001 :=
  nodePacked 25 2 false
    [(0x7fddfddffd5fddd4, .force 13 9 (.fork 37 49 53)),
    (0x200, .force 17 29 (.force 49 33 (.fork 37 13 53))),
    (0x2000, .force 17 29 (.force 33 49 (.force 48 18 (.force 37 53 (.force 26 15 (.force 31 16 (.force 24 27 (.force 12 36 (.force 6 9 (.force 4 7 (.fork 38 51 55))))))))))),
    (0x2000000000, .force 9 13 (.force 17 29 (.force 12 6 (.force 51 38 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))),
    (0x2000000000000, .force 37 53 (.force 9 13 (.force 17 29 (.force 12 6 (.force 38 51 (.force 55 4 (.force 36 39 (.force 48 24 (.force 18 33 (.force 16 19 (.fork 26 15 31))))))))))),
    (0x20000000000000, .force 13 9 (.force 49 37 (.fork 17 29 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8021000000800000 : Winning 29 0x20002a 0x8021000000800000 :=
  nodePacked 58 0 false
    [(0x8405, .force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x7ad0, .force 41 61 (.force 0 2 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 10 15 26)))))),
    (0x7bdeffffff5f0100, .force 9 13 (.force 0 2 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_b000000000800000 : Winning 29 0x20002a 0xb000000000800000 :=
  nodePacked 62 0 false
    [(0x5, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.force 6 4 (.force 54 38 (.fork 50 51 58))))))))))),
    (0x5dd0, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 26 15 (.force 0 2 (.fork 16 31 32)))))))),
    (0xa200, .force 37 53 (.force 2 0 (.force 22 42 (.force 7 52 (.force 6 4 (.force 14 10 (.force 30 46 (.force 26 18 (.fork 38 50 54))))))))),
    (0xfffffffff5f0000, .force 0 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200045_80004000400400 : Winning 29 0x200045 0x80004000400400 :=
  nodePacked 37 1 false
    [(0x50000000001b9a, .force 63 42 (.force 53 5 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 1 3 (.force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0xff0fff9fff9fe000, .force 5 53 (.force 3 1 (.force 12 9 (.fork 4 7 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2000001012 : Winning 29 0x200049 0x2000001012 :=
  nodePacked 22 2 false
    [(0xeffffcdfff0fefa4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 18 30 (.force 16 31 (.fork 48 32 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2000101002 : Winning 29 0x200049 0x2000101002 :=
  nodePacked 15 2 false
    [(0xffffffdfffcf6304, .force 5 10 (.fork 7 4 11)),
    (0x430, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x880, .force 42 63 (.force 10 5 (.force 2 14 (.force 22 62 (.force 26 58 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2000401002 : Winning 29 0x200049 0x2000401002 :=
  nodePacked 7 2 false
    [(0xffffffdfff9f6304, .force 5 4 (.fork 15 10 11)),
    (0x30, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0x8c00, .force 63 42 (.force 23 43 (.force 4 5 (.fork 55 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2000801002 : Winning 29 0x200049 0x2000801002 :=
  nodePacked 38 2 false
    [(0x67376996ed17eea4, .force 22 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 41 60 (.fork 35 19 44)))))),
    (0x888920912080110, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x1040000000400000, .force 55 4 (.force 63 42 (.force 51 59 (.force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))))),
    (0x40000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 11 15 (.force 41 60 (.force 26 56 (.force 30 18 (.force 31 16 (.force 35 44 (.force 28 29 (.fork 19 25 51))))))))))),
    (0x8000000000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 11 15 (.force 41 60 (.force 44 35 (.force 26 56 (.force 30 18 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2100001002 : Winning 29 0x200049 0x2100001002 :=
  nodePacked 22 2 false
    [(0x7fff73deff0fefb4, .force 23 20 (.fork 63 42 43)),
    (0x800000900000, .force 42 63 (.force 38 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000080000000000, .force 20 23 (.fork 60 40 41))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600019_1000004040808000,
     True.intro⟩

public theorem win_200049_6000001002 : Winning 29 0x200049 0x6000001002 :=
  nodePacked 15 2 false
    [(0xfff7ff0ffddf6304, .force 5 10 (.fork 7 4 11)),
    (0x430, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x880, .force 10 5 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [25, 36, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_6002001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_7000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_e000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_8006000001002,
     True.intro⟩

public theorem win_200049_12000001002 : Winning 29 0x200049 0x12000001002 :=
  nodePacked 15 2 false
    [(0xfffffedfffdf6304, .force 5 10 (.fork 7 4 11)),
    (0x430, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x880, .force 42 63 (.force 10 5 (.force 2 14 (.force 22 62 (.force 26 58 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_22000001002 : Winning 29 0x200049 0x22000001002 :=
  nodePacked 38 2 false
    [(0x7fbfd19dff0fefb4, .force 22 54 (.force 23 20 (.fork 63 42 43))),
    (0x40000000d00000, .force 55 4 (.force 63 42 (.force 51 59 (.force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))))),
    (0x80000c0000000000, .force 22 54 (.force 23 20 (.force 55 4 (.force 7 39 (.force 15 11 (.force 10 5 (.force 14 2 (.force 26 50 (.force 18 30 (.force 16 31 (.fork 48 32 33)))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601018_8000004080808000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601018_8000804000808000,
     True.intro⟩

public theorem win_200049_42000001002 : Winning 29 0x200049 0x42000001002 :=
  nodePacked 22 2 false
    [(0xefff78deff0fefb4, .force 20 23 (.fork 60 40 41)),
    (0x30000100000, .force 38 54 (.force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 18 30 (.force 16 31 (.fork 48 32 33))))))))),
    (0x800000, .force 38 54 (.force 4 55 (.force 7 5 (.force 11 15 (.force 41 60 (.force 26 56 (.force 30 18 (.force 31 16 (.force 35 44 (.force 28 29 (.fork 19 25 51))))))))))),
    (0x1000000000000000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 43 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600019_1000004040808000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600019_1000204000808000,
     True.intro⟩

public theorem win_200049_82000001002 : Winning 29 0x200049 0x82000001002 :=
  nodePacked 22 2 false
    [(0xeffff4dfff0fefb4, .force 20 23 (.fork 60 40 41)),
    (0x30000900000, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x1000000000000000, .force 38 54 (.force 4 55 (.force 5 7 (.force 10 15 (.force 42 63 (.fork 2 14 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_802000001002 : Winning 29 0x200049 0x802000001002 :=
  nodePacked 22 2 false
    [(0x7fff73deff0fefb4, .force 23 20 (.fork 63 42 43)),
    (0x100900000, .force 42 63 (.force 38 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000080000000000, .force 20 23 (.fork 60 40 41))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600019_1000204000808000,
     True.intro⟩

public theorem win_200049_2002000002020 : Winning 29 0x200049 0x2002000002020 :=
  nodePacked 25 1 false
    [(0x2000000000000002, .force 9 12 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 57 60))))),
    (0xdff5df9bddddcd94, .force 17 29 (.force 51 34 (.fork 12 9 38))),
    (0x8204420021200, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_10002000001002 : Winning 29 0x200049 0x10002000001002 :=
  nodePacked 22 2 false
    [(0xefeffcdfff0fefb4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 38 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_40002000001002 : Winning 29 0x200049 0x40002000001002 :=
  nodePacked 15 2 false
    [(0xffbfffdfffdf6304, .force 5 10 (.fork 7 4 11)),
    (0x430, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x880, .force 10 5 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_80002000001002 : Winning 29 0x200049 0x80002000001002 :=
  nodePacked 22 2 false
    [(0x7f7ff3dfff0fefb4, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 54 38 (.force 60 41 (.force 51 57 (.force 17 34 (.force 25 29 (.fork 19 28 35)))))),
    (0x80000c0000000000, .force 20 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1000000000001410 : Winning 29 0x200049 0x1000000000001410 :=
  nodePacked 48 1 false
    [(0x6bde6bde6bde6b86, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_1011000400010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_1101000400010000,
     True.intro⟩

public theorem win_200049_8000002000001002 : Winning 29 0x200049 0x8000002000001002 :=
  nodePacked 22 2 false
    [(0x6fffbcdfdf0fefb4, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 38 54 (.force 4 55 (.force 7 5 (.force 11 15 (.force 41 60 (.force 26 56 (.force 30 18 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))))))),
    (0x1000020000000000, .force 23 20 (.force 38 54 (.force 55 4 (.force 7 39 (.force 15 11 (.force 10 5 (.force 14 2 (.force 26 50 (.force 16 31 (.force 18 30 (.fork 48 32 33)))))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600019_24800808000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600019_124000808000,
     True.intro⟩

public theorem win_200049_8000002000001020 : Winning 29 0x200049 0x8000002000001020 :=
  nodePacked 17 1 false
    [(0x2000000000002, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29))))))),
    (0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))))),
    (0x7ff4bfd0dfd0ef90, .force 51 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x1400300010000, .force 29 25 (.force 1 2 (.force 41 61 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 22 54 60))))))),
    (0xc0000, .force 1 2 (.force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 22 54 60))))))),
    (0xc00000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61))))))),
    (0x8000000000000, .force 1 2 (.force 33 49 (.force 41 61 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220049_8000002020001020,
     True.intro⟩

public theorem win_200049_8808000000000200 : Winning 29 0x200049 0x8808000000000200 :=
  nodePacked 55 1 false
    [(0x6537fcbfff0ffda6, .force 38 4 (.force 22 54 (.force 20 23 (.fork 60 40 41)))),
    (0x10, .force 2 1 (.force 10 14 (.force 5 15 (.force 53 37 (.force 54 52 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))))),
    (0x1240030000d00000, .force 4 38 (.force 5 7 (.force 2 1 (.fork 10 14 15)))),
    (0x4000000000, .force 2 1 (.force 10 14 (.force 5 15 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_8808000000000400 : Winning 29 0x200049 0x8808000000000400 :=
  nodePacked 55 1 false
    [(0x7777ffbfffdfe8a6, .force 4 38 (.fork 12 8 9)),
    (0x4000000010, .force 1 2 (.force 41 61 (.force 9 12 (.force 25 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))))),
    (0x1300, .force 1 2 (.force 41 61 (.force 38 4 (.fork 22 54 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_10004000400080 : Winning 29 0x200051 0x10004000400080 :=
  nodePacked 37 1 false
    [(0xc0000000005702, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0xc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000008020, .force 12 8 (.force 3 9 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))))),
    (0xff0fff9fff9f2800, .force 5 53 (.force 12 8 (.force 3 9 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_1000000000400208 : Winning 29 0x200051 0x1000000000400208 :=
  nodePacked 41 1 false
    [(0x6777b9bbed95e0a6, .force 38 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x21100, .force 38 55 (.force 44 35 (.force 42 63 (.force 46 34 (.force 45 47 (.force 5 7 (.fork 37 33 53))))))),
    (0x10080c00, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))),
    (0x8888444402000000, .force 12 8 (.force 5 7 (.force 37 53 (.force 45 33 (.force 61 1 (.force 13 29 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_1000020000400200 : Winning 29 0x200051 0x1000020000400200 :=
  nodePacked 3 1 false
    [(0xe4a6, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))),
    (0xedfffdfffd9f1900, .force 2 1 (.force 10 14 (.fork 5 7 15)))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_1000020002400200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_1200020000400200,
     True.intro⟩

public theorem win_200051_1000020002000200 : Winning 29 0x200051 0x1000020002000200 :=
  nodePacked 57 1 false
    [(0xed0ffd0ffd0ffd06, .force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))),
    (0xa0, .force 12 8 (.force 55 38 (.force 63 42 (.force 59 51 (.force 58 56 (.force 48 53 (.force 24 36 (.force 16 32 (.force 20 28 (.force 26 31 (.force 22 23 (.force 30 18 (.force 46 29 (.force 14 62 (.fork 15 13 37))))))))))))))),
    (0xd000d000900000, .force 5 7 (.force 12 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x20002000000000, .force 5 7 (.force 8 12 (.force 10 15 (.force 14 2 (.force 42 63 (.force 38 55 (.fork 26 50 58)))))))]
    [3, 22] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180c00008_1002004010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180c00008_1002000018001,
     True.intro⟩

public theorem win_200051_1200000002000200 : Winning 29 0x200051 0x1200000002000200 :=
  nodePacked 41 1 false
    [(0xc4ae, .force 38 55 (.force 42 63 (.force 34 46 (.force 35 44 (.force 32 33 (.force 43 40 (.fork 47 37 39))))))),
    (0xd95fdfffddf3900, .force 1 61 (.force 2 3 (.force 10 14 (.fork 5 7 15)))),
    (0xc022000000000000, .force 5 7 (.force 10 15 (.force 2 14 (.fork 1 3 61)))),
    (0x2000000000000000, .force 8 12 (.force 5 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_1000000040448000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_200040448000,
     True.intro⟩

public theorem win_200051_4000400040000400 : Winning 29 0x200051 0x4000400040000400 :=
  nodePacked 14 1 false
    [(0xbb0a, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0xbfffbfffbfdf0004, .force 12 8 (.force 5 7 (.force 9 3 (.fork 13 1 15)))),
    (0xa0, .force 63 42 (.force 38 55 (.force 22 54 (.force 12 8 (.force 23 20 (.fork 3 9 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_9000000000000480 : Winning 29 0x200051 0x9000000000000480 :=
  nodePacked 48 1 false
    [(0xe2ef62ffe0fe026, .force 12 8 (.force 36 24 (.force 20 52 (.force 22 23 (.fork 38 54 55))))),
    (0x150091001500a08, .force 16 32 (.force 38 55 (.force 26 31 (.force 50 14 (.force 51 49 (.fork 12 8 25)))))),
    (0x1100, .force 16 32 (.force 38 55 (.force 22 54 (.force 23 20 (.force 31 26 (.force 19 27 (.force 17 18 (.fork 25 28 29)))))))),
    (0x8000c000800000, .force 16 32 (.force 12 8 (.force 24 36 (.force 28 20 (.force 26 31 (.force 25 27 (.force 19 22 (.fork 17 18 29))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_251001_b000000400080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_251001_d000000400080000,
     True.intro⟩

public theorem win_200051_b000000000000400 : Winning 29 0x200051 0xb000000000000400 :=
  nodePacked 62 1 false
    [(0x527ff8fff0ffb0e, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0x30009000a0, .force 38 55 (.force 22 54 (.force 2 42 (.force 3 1 (.fork 12 8 9))))),
    (0x400000, .force 5 7 (.force 37 53 (.force 12 8 (.force 38 55 (.force 39 36 (.force 51 25 (.force 15 27 (.force 14 13 (.fork 26 48 50))))))))),
    (0xa58000000000000, .force 55 38 (.force 7 5 (.force 23 39 (.force 22 20 (.force 2 42 (.force 3 1 (.fork 12 8 9))))))),
    (0x80000000000000, .force 5 7 (.force 37 53 (.force 12 8 (.force 9 3 (.force 13 1 (.force 49 25 (.force 15 14 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 2 (.force 54 38 (.fork 50 51 58)))))))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_204008404_4222000000001,
     True.intro⟩

public theorem win_200051_d000000000000400 : Winning 29 0x200051 0xd000000000000400 :=
  nodePacked 61 1 false
    [(0x20000001b0e, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36))))),
    (0xffffdffffdfe0a0, .force 12 8 (.force 1 41 (.fork 3 2 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1414 : Winning 29 0x200061 0x1414 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 37 53 (.force 33 45 (.force 42 63 (.force 32 47 (.force 35 34 (.force 44 38 (.fork 40 36 43))))))),
    (0xdfddddddddddc988, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x22202222022200, .force 63 42 (.force 61 1 (.force 60 62 (.force 22 3 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1484 : Winning 29 0x200061 0x1484 :=
  nodePacked 38 1 false
    [(0xff0fff9fff9feb0a, .force 53 37 (.force 55 4 (.fork 54 22 52))),
    (0x30002000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62)))))),
    (0xc0000000400000, .force 42 63 (.force 46 34 (.force 37 53 (.force 47 32 (.force 44 45 (.force 35 41 (.fork 39 36 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_4414 : Winning 29 0x200061 0x4414 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 37 53 (.force 33 45 (.force 42 63 (.force 32 47 (.force 35 34 (.force 44 38 (.fork 40 36 43))))))),
    (0xdfdddddddddd9988, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x22202222022200, .force 63 42 (.force 61 1 (.force 60 62 (.force 22 3 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_4484 : Winning 29 0x200061 0x4484 :=
  nodePacked 38 1 false
    [(0xff0fff9fff9fbb0a, .force 53 37 (.force 55 4 (.fork 54 22 52))),
    (0x80000000000010, .force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.force 1 61 (.fork 9 12 13))))))),
    (0x70002000400000, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_2000001404 : Winning 29 0x200061 0x2000001404 :=
  nodePacked 38 1 false
    [(0xff7fff9fffdfeb0a, .fork 4 7 55),
    (0x80000000000090, .force 22 54 (.force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_4000000414 : Winning 29 0x200061 0x4000000414 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 37 53 (.force 42 63 (.force 32 47 (.force 40 43 (.force 48 16 (.force 60 20 (.force 52 56 (.fork 22 3 7)))))))),
    (0xdfdddd9dddddd988, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x22202222022200, .force 61 1 (.force 63 42 (.force 60 62 (.force 22 3 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_4000000484 : Winning 29 0x200061 0x4000000484 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 37 53 (.force 42 63 (.force 32 47 (.force 40 43 (.force 48 16 (.force 60 20 (.force 3 22 (.fork 33 18 45)))))))),
    (0xdfdddd9dddddd918, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x22202222022200, .force 63 42 (.force 61 1 (.force 60 62 (.force 22 3 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_20000000001404 : Winning 29 0x200061 0x20000000001404 :=
  nodePacked 22 1 false
    [(0xff1fffbfff9feb0a, .force 4 7 (.fork 38 54 55)),
    (0xc0004000000090, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1011000000000200 : Winning 29 0x200061 0x1011000000000200 :=
  nodePacked 56 1 false
    [(0x206bb1bdd1dec0e, .force 4 7 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))),
    (0x90, .force 37 53 (.force 10 15 (.force 42 63 (.force 58 26 (.force 59 57 (.force 25 8 (.force 49 13 (.force 17 29 (.force 1 33 (.fork 2 3 14)))))))))),
    (0x400422021100, .force 4 7 (.force 38 55 (.force 42 63 (.force 10 15 (.force 14 2 (.fork 26 50 58)))))),
    (0x8e800c000c00000, .force 10 15 (.force 2 14 (.force 1 3 (.force 41 61 (.force 7 4 (.force 26 11 (.fork 42 58 63))))))),
    (0x2000000000, .force 7 4 (.force 42 63 (.force 15 10 (.force 11 3 (.force 41 26 (.force 43 40 (.force 59 27 (.force 25 8 (.force 61 1 (.force 29 17 (.force 13 45 (.force 12 14 (.force 38 51 (.force 35 44 (.force 39 47 (.force 46 34 (.force 23 55 (.fork 22 20 54)))))))))))))))))),
    (0x6000040000000000, .force 4 7 (.force 37 53 (.force 38 55 (.force 54 22 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25)))))))),
    (0x400000000000000, .force 4 7 (.force 38 55 (.force 8 12 (.force 24 40 (.force 10 15 (.force 14 2 (.force 26 50 (.force 25 27 (.fork 42 59 63))))))))),
    (0x8000000000000000, .force 4 7 (.force 38 55 (.force 8 12 (.force 24 40 (.force 10 15 (.force 14 2 (.force 26 50 (.force 25 27 (.fork 42 58 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1048000000000200 : Winning 29 0x200061 0x1048000000000200 :=
  nodePacked 57 1 false
    [(0x69967bde7bde709e, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8400840180010900, .force 10 15 (.force 2 14 (.force 53 37 (.force 61 49 (.fork 1 3 41))))),
    (0x4008400, .force 4 7 (.force 8 12 (.force 53 37 (.force 61 49 (.force 41 1 (.force 42 63 (.force 40 43 (.force 56 24 (.fork 59 25 58))))))))),
    (0x1002000000000, .force 4 7 (.force 8 12 (.force 10 15 (.force 42 63 (.force 59 25 (.force 38 55 (.fork 58 26 56))))))),
    (0x20000000000000, .force 4 7 (.force 8 12 (.force 10 15 (.force 14 2 (.force 42 63 (.force 58 26 (.fork 59 25 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1101000000000200 : Winning 29 0x200061 0x1101000000000200 :=
  nodePacked 52 1 false
    [(0xeeceffdfff9ffd0e, .force 7 4 (.fork 37 22 53)),
    (0x90, .force 10 15 (.force 2 14 (.force 42 63 (.force 53 37 (.force 26 58 (.force 54 55 (.fork 22 38 62))))))),
    (0x400000, .force 4 7 (.force 55 38 (.fork 53 37 54))),
    (0x20002000000000, .force 4 7 (.force 20 36 (.force 22 23 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1110000000000200 : Winning 29 0x200061 0x1110000000000200 :=
  nodePacked 48 1 false
    [(0x6acefbdfffdffd9e, .force 63 42 (.fork 53 37 58)),
    (0x8420042000000000, .force 16 32 (.force 10 15 (.force 2 14 (.force 3 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_1208000000000200 : Winning 29 0x200061 0x1208000000000200 :=
  nodePacked 54 1 false
    [(0xed37fdbffd9ffd0e, .force 4 7 (.fork 38 22 55)),
    (0x80004000400090, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [25, 41] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200891_111020004000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200891_1110020004000000,
     True.intro⟩

public theorem win_200061_9000000000000210 : Winning 29 0x200061 0x9000000000000210 :=
  nodePacked 51 1 false
    [(0xbd0fb0ff1df008e, .force 37 53 (.force 15 10 (.force 48 26 (.force 49 50 (.force 25 13 (.force 39 27 (.fork 38 12 36))))))),
    (0x42704b00c000900, .force 17 34 (.force 10 15 (.force 2 14 (.force 3 1 (.force 19 35 (.force 25 29 (.force 22 28 (.fork 38 12 54)))))))),
    (0x8400, .force 17 34 (.force 37 53 (.force 25 29 (.force 49 13 (.force 33 1 (.force 48 50 (.force 16 32 (.fork 18 3 19)))))))),
    (0x4002007000, .force 17 34 (.force 37 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.fork 49 1 50))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_268001_b000000200010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_268001_d000000200010000,
     True.intro⟩

public theorem win_200061_9000000000000280 : Winning 29 0x200061 0x9000000000000280 :=
  nodePacked 38 1 false
    [(0xf0fff9fff9ffd0e, .force 53 37 (.force 55 4 (.fork 54 22 52))),
    (0xd0000000400010, .force 15 10 (.force 37 53 (.force 39 36 (.force 51 27 (.force 17 34 (.fork 25 12 29)))))),
    (0x20002000000000, .force 22 54 (.force 23 20 (.force 10 15 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208091_10070000000040,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208091_100e0000000040,
     True.intro⟩

public theorem win_200061_b000000000000200 : Winning 29 0x200061 0xb000000000000200 :=
  nodePacked 62 1 false
    [(0xfcf5bdf3f9f090a, .force 10 15 (.force 7 4 (.force 2 14 (.force 22 42 (.fork 37 52 53))))),
    (0x40000400004, .force 15 10 (.force 37 53 (.force 4 7 (.force 38 55 (.force 39 36 (.force 51 27 (.fork 12 8 25))))))),
    (0x10, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 2 (.force 38 54 (.force 39 36 (.force 52 7 (.force 34 46 (.fork 51 17 27))))))))))),
    (0x1080, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 2 (.force 38 54 (.force 39 36 (.force 23 20 (.force 51 27 (.fork 34 17 46))))))))))),
    (0xa000c000e400, .force 4 7 (.force 38 55 (.force 22 54 (.force 42 2 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))),
    (0x30002000000000, .force 10 15 (.force 2 14 (.force 22 42 (.force 38 54 (.fork 4 7 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200061_d000000000000200 : Winning 29 0x200061 0xd000000000000200 :=
  nodePacked 61 1 false
    [(0x200a200c040400e, .force 37 53 (.force 4 7 (.force 38 55 (.force 39 36 (.force 15 10 (.force 51 27 (.fork 12 8 25))))))),
    (0xdff5dff3d9f3990, .force 1 41 (.force 10 15 (.fork 2 3 14))),
    (0x2000400, .force 37 53 (.force 4 7 (.force 38 55 (.force 39 36 (.force 41 1 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 47 42 43))))))))),
    (0x8000, .force 4 7 (.force 37 53 (.force 38 55 (.force 12 8 (.force 41 1 (.force 45 33 (.force 13 29 (.fork 25 49 51))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
