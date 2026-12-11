module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20800a_2004000400040 : Winning 29 0x20800a 0x2004000400040 :=
  nodePacked 54 0 false
    [(0x1, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 42 40 (.force 58 10 (.fork 48 37 53))))))))),
    (0x4001000000000404, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 0 40))))))),
    (0xb0, .force 0 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 31 47 (.force 26 16 (.force 58 50 (.fork 48 37 53)))))))),
    (0x3b9cfb9e7b9e7b00, .force 0 2 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x2180010000, .force 0 2 (.force 10 5 (.force 42 63 (.force 26 58 (.force 41 61 (.fork 11 7 56)))))),
    (0x20000004000000, .force 0 2 (.force 11 7 (.force 61 41 (.force 63 42 (.force 62 60 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))))),
    (0x40000000000, .force 2 0 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.force 57 9 (.fork 51 39 60))))))))))),
    (0x8400000000000000, .force 11 7 (.force 0 2 (.force 41 61 (.force 26 56 (.force 37 48 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_2020000400020 : Winning 29 0x20800a 0x2020000400020 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 11 7 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))),
    (0x7ffdf9ffff9f7fd0, .fork 0 2 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_2020000400400 : Winning 29 0x20800a 0x2020000400400 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 11 7 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))),
    (0x7ffdf9ffff9f7bf0, .fork 0 2 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_8000002020001 : Winning 29 0x20800a 0x8000002020001 :=
  nodePacked 34 2 false
    [(0xcee6dd99a9956774, .force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48)))))),
    (0x101200254080000, .force 7 11 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 37 (.force 4 36 (.force 6 5 (.fork 38 54 55)))))))),
    (0x10002000400000, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 42 40 (.force 10 58 (.force 46 38 (.force 12 29 (.fork 9 6 8))))))))))),
    (0x1000000000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 48 37 (.force 18 33 (.force 22 30 (.force 63 47 (.fork 23 20 43)))))))))]
    [7, 11, 12, 38, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401005_1000004040018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401005_1000004040108,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401005_1000004048008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401005_1002004040008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401005_1040004040008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200401005_4001000004040008,
     True.intro⟩

public theorem win_20800a_40000002400040 : Winning 29 0x20800a 0x40000002400040 :=
  nodePacked 38 0 false
    [(0xc0000c0000004405, .force 41 61 (.force 35 44 (.force 7 11 (.force 55 4 (.force 39 23 (.fork 51 19 27)))))),
    (0x80008000800890, .force 0 2 (.force 42 63 (.force 34 46 (.force 41 61 (.force 51 17 (.fork 35 19 44)))))),
    (0x3f3ff33fed173320, .force 0 2 (.force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401005_20000004210020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401005_20000084200020,
     True.intro⟩

public theorem win_20800a_42000000400040 : Winning 29 0x20800a 0x42000000400040 :=
  nodePacked 38 0 false
    [(0x4080040000000c95, .force 41 61 (.force 35 44 (.force 51 19 (.force 39 27 (.force 37 36 (.force 33 45 (.fork 48 18 26))))))),
    (0x3f3df33fff1f3320, .force 0 2 (.force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43))))),
    (0x8000088000804000, .force 4 55 (.force 0 2 (.force 10 5 (.force 8 12 (.fork 11 7 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_800040002020000 : Winning 29 0x20800a 0x800040002020000 :=
  nodePacked 8 0 false
    [(0x625, .force 7 11 (.force 41 61 (.force 22 60 (.force 20 23 (.force 37 52 (.force 33 45 (.fork 48 18 26))))))),
    (0xf5fff9fffddd7050, .force 11 7 (.force 10 9 (.fork 0 2 5))),
    (0x200020000000880, .force 0 2 (.force 12 4 (.force 13 14 (.fork 9 5 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_800040022000000 : Winning 29 0x20800a 0x800040022000000 :=
  nodePacked 8 0 false
    [(0x4000000000400005, .force 11 7 (.force 9 10 (.force 13 5 (.fork 12 6 14)))),
    (0xb7fffbffdd9f7050, .force 0 2 (.force 10 5 (.fork 11 7 9))),
    (0x620, .force 0 2 (.force 4 12 (.force 7 11 (.force 38 55 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 36 37)))))))),
    (0x880, .force 0 2 (.force 12 4 (.force 13 14 (.fork 9 5 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_2000000002020001 : Winning 29 0x20800a 0x2000000002020001 :=
  nodePacked 37 2 false
    [(0xddd5ffdbfddd4404, .force 5 53 (.force 7 11 (.force 6 4 (.fork 9 12 13)))),
    (0x222000000003370, .force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0x880, .force 53 5 (.force 48 26 (.force 63 58 (.force 23 43 (.force 22 20 (.force 33 18 (.fork 41 45 60)))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_400400000c200,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_400400c200,
     True.intro⟩

public theorem win_20800a_2000000002400020 : Winning 29 0x20800a 0x2000000002400020 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x5ffffbffed977fd0, .fork 0 2 42)]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_20014020800,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_100020014020000,
     True.intro⟩

public theorem win_20800a_2000000002400400 : Winning 29 0x20800a 0x2000000002400400 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 11 7 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0x5ffffbffed977bf0, .fork 0 2 42)]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_20414000800,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_100020414000000,
     True.intro⟩

public theorem win_20800a_2000000022000001 : Winning 29 0x20800a 0x2000000022000001 :=
  nodePacked 37 2 false
    [(0xdddddfdfdddf4404, .force 5 53 (.force 7 11 (.force 6 4 (.fork 9 12 13)))),
    (0x222000000001370, .force 48 26 (.force 7 11 (.force 33 18 (.force 22 52 (.fork 41 45 60))))),
    (0x880, .force 53 5 (.force 48 26 (.force 63 58 (.force 23 43 (.force 33 18 (.force 22 20 (.fork 41 45 60)))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_400000a220,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_400000a202,
     True.intro⟩

public theorem win_20800a_2002000000400020 : Winning 29 0x20800a 0x2002000000400020 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x5dddfbffff9f7fd0, .fork 0 2 42)]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_200b0020000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_200d0020000,
     True.intro⟩

public theorem win_20800a_2002000000400400 : Winning 29 0x20800a 0x2002000000400400 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 11 7 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0x5dddfbffff9f7bf0, .fork 0 2 42)]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_204b0000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2081009_204d0000000,
     True.intro⟩

public theorem win_20800a_8000000002000081 : Winning 29 0x20800a 0x8000000002000081 :=
  nodePacked 48 2 false
    [(0xffeddddf9db7f74, .force 41 61 (.force 33 18 (.fork 37 26 45))),
    (0x200200040000, .force 41 61 (.force 26 37 (.force 56 11 (.fork 60 22 52)))),
    (0x2004000000, .force 33 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 41 60 61)))))))),
    (0x7000020000000000, .force 33 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 26 37 (.force 31 16 (.fork 27 23 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_8000000002400001 : Winning 29 0x20800a 0x8000000002400001 :=
  nodePacked 19 2 false
    [(0xe76757671167774, .force 41 61 (.force 51 35 (.force 27 39 (.force 31 23 (.force 26 16 (.fork 11 7 56)))))),
    (0x7100020000000800, .force 51 35 (.force 27 39 (.force 31 23 (.force 26 16 (.force 48 37 (.force 49 50 (.fork 33 17 18))))))),
    (0x1000084010000, .force 7 11 (.force 41 61 (.force 35 51 (.force 38 44 (.force 55 4 (.force 39 23 (.force 47 43 (.force 37 36 (.force 32 42 (.fork 33 34 45)))))))))),
    (0x88888908800000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 17 18 (.force 37 48 (.fork 33 45 49)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28800a_8000000002400081,
     True.intro⟩

public theorem win_20800a_8000000006000001 : Winning 29 0x20800a 0x8000000006000001 :=
  nodePacked 37 2 false
    [(0xfffddddb09f7ff4, .force 41 61 (.force 45 33 (.fork 60 22 30))),
    (0x7000220240400000, .force 5 53 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_8000804002008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_8000004082008000,
     True.intro⟩

public theorem win_20800a_8000000080880000 : Winning 29 0x20800a 0x8000000080880000 :=
  nodePacked 27 0 false
    [(0x7675, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x880, .force 0 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x7fffffff77570100, .force 0 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_8000000088800000 : Winning 29 0x20800a 0x8000000088800000 :=
  nodePacked 19 0 false
    [(0x5, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x7ff4fff077507ff0, .force 51 35 (.force 0 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0xb000f00070000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_80000000a0001000 : Winning 29 0x20800a 0x80000000a0001000 :=
  nodePacked 46 0 false
    [(0xeee9ddd0b9b4775, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x7110220000000080, .force 0 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x4042800, .force 0 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 47 44 (.force 42 32 (.force 40 43 (.fork 60 20 22))))))))),
    (0x400000, .force 0 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 47 44 (.force 42 32 (.force 40 43 (.fork 60 20 30))))))))),
    (0x1002200000000, .force 11 7 (.force 2 0 (.force 41 61 (.force 22 60 (.force 62 42 (.force 30 14 (.fork 26 18 56)))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204005001_10000000d0008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204005001_1000000070008,
     True.intro⟩

public theorem win_20800a_80000000b0000000 : Winning 29 0x20800a 0x80000000b0000000 :=
  nodePacked 30 0 false
    [(0x4fff9dff0f9f4ff5, .force 41 61 (.fork 60 22 45)),
    (0x2000, .force 0 2 (.force 5 10 (.force 45 60 (.force 37 53 (.fork 41 33 61))))),
    (0x3000220000400000, .force 0 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1409080_1000000010110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1409080_1000010010110000,
     True.intro⟩

public theorem win_20800a_80000000d0000000 : Winning 29 0x20800a 0x80000000d0000000 :=
  nodePacked 29 0 false
    [(0x3ff5, .force 17 25 (.force 41 61 (.force 33 49 (.force 37 45 (.fork 48 18 26))))),
    (0x7fffffff0fdf4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_80000000e0000000 : Winning 29 0x20800a 0x80000000e0000000 :=
  nodePacked 28 0 false
    [(0xd95, .force 41 61 (.force 60 22 (.force 12 44 (.force 13 14 (.fork 9 5 6))))),
    (0x260, .force 0 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 16 32 (.force 20 24 (.fork 22 23 60)))))))),
    (0x2000, .force 0 2 (.force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))),
    (0x7fffbfff0fdf4000, .force 0 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_8000000088800008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289010_8000080088800000,
     True.intro⟩

public theorem win_20800a_8000000202000001 : Winning 29 0x20800a 0x8000000202000001 :=
  nodePacked 22 2 false
    [(0x4ffffdfdfd9f7ff4, .fork 41 60 61),
    (0x3000020000000000, .force 7 11 (.force 37 52 (.force 5 53 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20800a_8000002002000001 : Winning 29 0x20800a 0x8000002002000001 :=
  nodePacked 51 2 false
    [(0x4000f458f0085774, .force 7 11 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 41 60 61))))),
    (0xff5000705070880, .force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 41 60 61))))),
    (0x10000500000, .force 27 39 (.force 19 35 (.force 31 23 (.force 41 61 (.force 26 16 (.fork 11 7 56)))))),
    (0x80008800000, .force 7 11 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.force 6 5 (.fork 22 54 60))))))),
    (0x8000000000, .force 19 35 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 18 17 (.fork 22 30 60)))))))]
    [13, 49, 41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2088009_8000004211000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2088009_8000004211000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2088009_8000004601000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2088009_1008000004201000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_2088009_8000014201000,
     True.intro⟩

public theorem win_20800a_8000020002000001 : Winning 29 0x20800a 0x8000020002000001 :=
  nodePacked 9 2 false
    [(0x7ffffdfffddf0d94, .force 12 6 (.fork 13 5 14)),
    (0x1040, .force 5 13 (.force 37 53 (.force 48 26 (.force 33 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 7 11 52))))))))))),
    (0x6000, .force 7 11 (.force 6 12 (.force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20820a_8000020002000021,
     True.intro⟩

public theorem win_20800a_80004000a0000000 : Winning 29 0x20800a 0x80004000a0000000 :=
  nodePacked 12 0 false
    [(0x7fffbfff0fdf0d95, .force 9 6 (.fork 13 5 14)),
    (0x260, .force 41 61 (.force 60 22 (.force 11 7 (.force 26 56 (.force 37 48 (.fork 45 30 33)))))),
    (0x6000, .force 0 2 (.force 4 8 (.force 5 10 (.fork 6 7 9))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900a_80004000b0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900a_80004000e0000000,
     True.intro⟩

public theorem win_20800a_8001000002000001 : Winning 29 0x20800a 0x8001000002000001 :=
  nodePacked 22 2 false
    [(0x4bdefdfefd9e7ff4, .fork 41 60 61),
    (0x3000020000000000, .force 7 11 (.force 20 23 (.force 52 37 (.force 4 36 (.force 6 5 (.fork 38 54 55))))))]
    [16, 32, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601005_1008000004080008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601005_1008000804000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601005_1048000004000008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601005_1208000004000008,
     True.intro⟩

public theorem win_20800a_9000000002000001 : Winning 29 0x20800a 0x9000000002000001 :=
  nodePacked 37 2 false
    [(0xffedcddb08b7ff4, .force 48 26 (.force 33 18 (.fork 41 45 61))),
    (0x22024d440000, .force 5 53 (.force 9 13 (.force 7 11 (.fork 6 4 12)))),
    (0x4001000000000000, .force 61 41 (.force 53 5 (.force 7 11 (.force 52 22 (.force 55 54 (.force 39 23 (.fork 38 4 36)))))))]
    [20, 40, 61] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_124002008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_24802008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_24002008200,
     True.intro⟩

public theorem win_20800a_a000000002000001 : Winning 29 0x20800a 0xa000000002000001 :=
  nodePacked 37 2 false
    [(0x9dcffdffddf4404, .force 5 53 (.force 7 11 (.force 6 4 (.fork 9 12 13)))),
    (0x200000000008f0, .force 48 26 (.force 33 18 (.force 41 45 (.force 49 17 (.force 51 50 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 22 20 60))))))))),
    (0x603000000003300, .force 53 5 (.force 7 11 (.force 52 22 (.force 55 54 (.force 39 23 (.fork 38 4 36))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_24002008200,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601041_200004002008200,
     True.intro⟩

public theorem win_20800c_d00001 : Winning 29 0x20800c 0xd00001 :=
  nodePacked 12 1 false
    [(0xeffffeffff0f09b2, .force 6 9 (.fork 14 10 13)),
    (0x400, .force 9 6 (.force 13 14 (.force 1 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))))),
    (0x6000, .force 6 9 (.force 7 11 (.force 5 4 (.force 37 53 (.force 48 26 (.force 18 33 (.force 36 24 (.force 38 39 (.force 50 34 (.fork 51 25 49))))))))))]
    [6, 9, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_10000d00001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_1000000000d00001,
     True.intro⟩

public theorem win_20800c_d00002 : Winning 29 0x20800c 0xd00002 :=
  nodePacked 12 0 false
    [(0xffffffffff0f0991, .force 6 9 (.fork 14 10 13)),
    (0x6000, .force 7 11 (.force 6 9 (.force 5 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 10 42))))))))]
    [5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20900c_d00402,
     True.intro⟩

public theorem win_208021_a000001400 : Winning 29 0x208021 0xa000001400 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 7 11 (.force 4 6 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))))),
    (0x4, .force 61 1 (.force 63 42 (.force 60 62 (.force 22 3 (.fork 20 23 40))))),
    (0x8, .force 61 1 (.force 63 42 (.force 60 62 (.force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.fork 31 16 47)))))))),
    (0xbff780efb0f6bd0, .force 61 1 (.force 63 42 (.force 60 62 (.force 20 40 (.fork 22 3 23))))),
    (0x5400010100100000, .force 1 61 (.force 13 9 (.force 3 2 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x800004c00000, .force 1 61 (.force 9 13 (.force 3 2 (.force 25 57 (.force 42 63 (.force 43 40 (.force 59 8 (.fork 11 7 27)))))))),
    (0x40000000000, .force 1 61 (.force 13 9 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.force 22 60 (.force 18 30 (.fork 48 32 33))))))))),
    (0x8000000000000000, .force 1 61 (.force 13 9 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60)))))))))]
    [36, 38] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000401048_404400000201,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000401048_444000000201,
     True.intro⟩

public theorem win_208021_800000000488 : Winning 29 0x208021 0x800000000488 :=
  nodePacked 12 1 false
    [(0x77f773bbdd5d6a46, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x4000800110, .force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 63 42 46))))),
    (0x88080c0422020000, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208021_808000800400 : Winning 29 0x208021 0x808000800400 :=
  nodePacked 7 1 false
    [(0x3056, .force 3 11 (.force 37 53 (.force 22 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))),
    (0xa08, .force 4 6 (.force 37 53 (.force 26 48 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))),
    (0xffff7777ff5f4100, .force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080a1_808800800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080a1_888000800400,
     True.intro⟩

public theorem win_208021_1000800000408 : Winning 29 0x208021 0x1000800000408 :=
  nodePacked 51 1 false
    [(0x7bd6ff00d5d96bd6, .force 17 34 (.force 39 27 (.force 37 53 (.force 25 29 (.fork 38 12 36))))),
    (0x20003520021000, .force 39 27 (.force 63 42 (.force 55 59 (.force 7 23 (.fork 4 6 38))))),
    (0x2000000, .force 39 27 (.force 37 53 (.force 38 36 (.force 34 17 (.fork 42 46 63))))),
    (0x8400008008000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 37 49 53))))),
    (0x4000000000, .force 37 53 (.force 17 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 31 16 (.fork 63 42 47)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_10000024210000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_100000a4200000,
     True.intro⟩

public theorem win_208021_8000000000080408 : Winning 29 0x208021 0x8000000000080408 :=
  nodePacked 51 1 false
    [(0x7fd6b75bd0556bd6, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.fork 37 48 53))))),
    (0x8008001000, .force 37 53 (.force 17 34 (.force 48 26 (.force 49 50 (.fork 25 13 29))))),
    (0x400425020000, .force 39 27 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25))))),
    (0x2000000, .force 39 27 (.force 34 17 (.force 37 53 (.force 38 36 (.force 42 46 (.force 32 47 (.fork 48 16 26))))))),
    (0x2000000000, .force 17 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 16 31 (.force 48 32 (.force 50 49 (.fork 38 12 14)))))))),
    (0x21000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 1 9 (.fork 49 33 37))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_10020000220002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_2010020000220000,
     True.intro⟩

public theorem win_208021_8000000080000408 : Winning 29 0x208021 0x8000000080000408 :=
  nodePacked 51 1 false
    [(0x7fd6b75b005d6bd6, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.fork 37 48 53))))),
    (0x8008001000, .force 37 53 (.force 17 34 (.force 48 26 (.force 49 50 (.fork 25 13 29))))),
    (0x400475020000, .force 39 27 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25))))),
    (0x2000000, .force 39 27 (.force 34 17 (.force 37 53 (.force 38 36 (.force 42 46 (.force 32 47 (.fork 48 16 26))))))),
    (0x2000000000, .force 17 34 (.force 27 39 (.force 25 29 (.force 24 26 (.force 12 38 (.force 36 48 (.force 4 8 (.force 20 52 (.force 7 6 (.force 28 16 (.fork 22 19 23))))))))))),
    (0x21000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 1 9 (.fork 49 33 37))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_10020200200002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_2010020200200000,
     True.intro⟩

public theorem win_208021_8800000000000408 : Winning 29 0x208021 0x8800000000000408 :=
  nodePacked 51 1 false
    [(0x77d6b75bd05d6bd6, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.fork 37 48 53))))),
    (0x8008001000, .force 37 53 (.force 17 34 (.force 48 26 (.force 49 50 (.fork 25 13 29))))),
    (0x400425020000, .force 39 27 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25))))),
    (0x2000000, .force 39 27 (.force 37 53 (.force 38 36 (.force 34 17 (.force 42 46 (.force 32 47 (.fork 48 16 26))))))),
    (0x2000000000, .force 17 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 16 31 (.force 48 32 (.force 50 49 (.fork 38 12 14)))))))),
    (0x21000000000000, .force 17 34 (.force 25 29 (.force 12 38 (.force 13 14 (.force 1 9 (.fork 49 33 37))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_210020000200002,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002400088_2210020000200000,
     True.intro⟩

public theorem win_208028_7020000 : Winning 29 0x208028 0x7020000 :=
  nodePacked 27 0 false
    [(0x77f7777770557757, .force 51 39 (.force 19 35 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x8808888880880880, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_e020000 : Winning 29 0x208028 0xe020000 :=
  nodePacked 24 0 false
    [(0x8040400007703, .force 7 11 (.force 4 6 (.force 38 55 (.force 37 53 (.force 36 39 (.fork 52 20 22)))))),
    (0xf7f7fbfbf0dd0014, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x8000000000008c0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_27000000 : Winning 29 0x208028 0x27000000 :=
  nodePacked 27 0 false
    [(0x8c000c0000000501, .force 7 11 (.force 39 51 (.force 55 23 (.fork 4 6 38)))),
    (0x73fff3ffd05f7256, .force 11 7 (.force 43 59 (.force 0 10 (.fork 63 23 42)))),
    (0x800880, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_2e000000 : Winning 29 0x208028 0x2e000000 :=
  nodePacked 24 0 false
    [(0x40000007703, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0xf7fffbffd0df0014, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x8000000000008c0, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_2002001400 : Winning 29 0x208028 0x2002001400 :=
  nodePacked 51 0 false
    [(0xff35ff1ff51f0003, .force 7 11 (.force 4 6 (.force 55 38 (.fork 39 23 27)))),
    (0x40004000404054, .force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0x80000000000b80, .force 27 39 (.force 19 35 (.force 23 31 (.force 22 20 (.force 41 60 (.force 1 61 (.force 0 2 (.fork 63 42 43)))))))),
    (0x800000, .force 7 11 (.force 19 35 (.force 4 6 (.force 55 38 (.force 63 59 (.force 31 47 (.force 16 26 (.force 17 18 (.fork 0 34 42))))))))),
    (0x8000000, .force 7 11 (.force 4 6 (.force 55 38 (.force 63 59 (.force 43 23 (.force 42 0 (.force 41 40 (.force 61 1 (.fork 60 22 62)))))))))]
    [13, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1010004210000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1010004200020,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1010084200000,
     True.intro⟩

public theorem win_208028_2002003000 : Winning 29 0x208028 0x2002003000 :=
  nodePacked 49 0 false
    [(0x7000400020500002, .force 7 11 (.force 4 6 (.force 0 10 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x30000000004, .force 11 7 (.force 0 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xff5b89fdd0f4bd0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000040000800000, .force 7 11 (.force 0 10 (.force 1 2 (.force 41 61 (.force 17 33 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 4 6 55)))))))))]
    [0, 10, 38, 51] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20222040a_2022020008021)),
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_80002000008021,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_1002000008021,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_2004008021,
     True.intro⟩

public theorem win_208028_2022000001 : Winning 29 0x208028 0x2022000001 :=
  nodePacked 13 1 false
    [(0x202, .force 7 11 (.force 4 6 (.force 38 55 (.force 14 12 (.force 26 50 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))))),
    (0xffffffdfdddf0d94, .force 12 14 (.fork 9 1 6)),
    (0x5040, .force 11 7 (.force 1 9 (.force 41 61 (.force 26 56 (.force 31 16 (.force 22 60 (.force 63 47 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_4000400050 : Winning 29 0x208028 0x4000400050 :=
  nodePacked 54 0 false
    [(0x40080000401, .force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))),
    (0x7b9e7b9e7b9e7b86, .force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 10 42))))),
    (0x401800104010000, .force 7 11 (.force 0 10 (.force 53 37 (.force 55 52 (.force 39 23 (.force 51 27 (.fork 63 42 59))))))),
    (0x20002000000000, .force 0 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000000000000000, .force 7 11 (.force 0 10 (.force 2 1 (.force 37 53 (.force 48 26 (.force 18 33 (.force 16 32 (.force 17 19 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_6002001000 : Winning 29 0x208028 0x6002001000 :=
  nodePacked 51 0 false
    [(0x77753717d0574757, .force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0x880c0082d080880, .force 0 10 (.force 1 2 (.force 41 61 (.force 34 17 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))),
    (0x8000080000800000, .force 7 11 (.force 35 19 (.force 0 10 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))]
    [13, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1002004210000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1002004200020,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1002084200000,
     True.intro⟩

public theorem win_208028_40002020100 : Winning 29 0x208028 0x40002020100 :=
  nodePacked 59 0 false
    [(0x208020400007655, .force 11 7 (.force 43 27 (.force 63 23 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))),
    (0xf5f7f9fbfddd0002, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.fork 0 2 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_40022000100 : Winning 29 0x208028 0x40022000100 :=
  nodePacked 59 0 false
    [(0x200020000006005, .force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.fork 51 27 63))))),
    (0xf5fff9ffdddf0002, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x1ed0, .force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 51 55 (.force 27 39 (.fork 23 19 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_1000003001000 : Winning 29 0x208028 0x1000003001000 :=
  nodePacked 36 0 false
    [(0xff56ff0ff0df6707, .force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))),
    (0xa000a0000008d0, .force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))))]
    [26, 27, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_8000842000008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_842080008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_1842000008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_842004008000,
     True.intro⟩

public theorem win_208028_1000081001000 : Winning 29 0x208028 0x1000081001000 :=
  nodePacked 36 0 false
    [(0xff5eff0f7edf6707, .force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))),
    (0xa000e0000008d0, .force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_1001002001000 : Winning 29 0x208028 0x1001002001000 :=
  nodePacked 24 0 false
    [(0x6a06ff0ffc0f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x85d0008000900890, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x1020002000400040, .force 0 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1020200400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1001000200400008,
     True.intro⟩

public theorem win_208028_1001080001000 : Winning 29 0x208028 0x1001080001000 :=
  nodePacked 24 0 false
    [(0x5000470020000407, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 37 53 (.fork 22 20 52)))))),
    (0x2bdeb8ef5e0f6bd0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8420000000d00000, .force 0 10 (.force 1 2 (.force 9 13 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 25 27 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_1004002001000 : Winning 29 0x208028 0x1004002001000 :=
  nodePacked 51 0 false
    [(0x77767727e0176757, .force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))),
    (0x888088881cc80880, .force 0 10 (.force 1 2 (.force 9 13 (.force 41 61 (.force 17 34 (.force 33 49 (.fork 37 45 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_8401002004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_8021002004000000,
     True.intro⟩

public theorem win_208028_2002002001000 : Winning 29 0x208028 0x2002002001000 :=
  nodePacked 13 0 false
    [(0x401, .force 11 7 (.force 1 9 (.force 41 61 (.force 26 56 (.force 31 16 (.force 22 60 (.force 63 47 (.fork 23 20 43)))))))),
    (0x206, .force 0 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xfff5ff9ffddf49d0, .force 0 10 (.fork 1 2 9))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2090a0_10022000400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2090a0_1010002000400008,
     True.intro⟩

public theorem win_208028_4002080000001 : Winning 29 0x208028 0x4002080000001 :=
  nodePacked 22 1 false
    [(0xff7bff0f7b0f3706, .force 7 11 (.force 4 6 (.force 55 38 (.fork 23 20 39)))),
    (0x5004004050, .force 7 11 (.force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))))),
    (0x80008000800880, .force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 19 28 (.force 12 6 (.fork 51 35 38))))))),
    (0x100000, .force 7 11 (.force 6 4 (.force 12 9 (.force 38 54 (.force 60 41 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8002002001000 : Winning 29 0x208028 0x8002002001000 :=
  nodePacked 38 0 false
    [(0xff75ff9ffddf4707, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004002020001,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004402000001,
     True.intro⟩

public theorem win_208028_20000000005400 : Winning 29 0x208028 0x20000000005400 :=
  nodePacked 63 0 false
    [(0x775f7737f75f2003, .force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))),
    (0x88080c808000b90, .force 23 43 (.force 22 20 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x80000800000, .force 31 47 (.force 11 7 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501009_1110100800000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501009_1011100800000,
     True.intro⟩

public theorem win_208028_20000084000001 : Winning 29 0x208028 0x20000084000001 :=
  nodePacked 12 1 false
    [(0x8ccf8cef08cf6406, .force 6 9 (.fork 7 4 11)),
    (0x7310731073100990, .force 9 6 (.fork 13 1 14)),
    (0x40, .force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 30 45 (.force 44 28 (.force 38 35 (.force 4 55 (.force 25 51 (.force 17 29 (.fork 49 33 37))))))))))),
    (0x200, .force 7 11 (.force 4 6 (.force 38 55 (.force 51 25 (.force 27 39 (.force 35 19 (.force 41 44 (.force 1 61 (.force 22 60 (.force 20 23 (.fork 52 36 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_800040002020000 : Winning 29 0x208028 0x800040002020000 :=
  nodePacked 8 0 false
    [(0x601, .force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))),
    (0xf7fffbfffddd7056, .force 11 7 (.fork 10 0 9)),
    (0x880, .force 0 10 (.force 12 4 (.force 9 6 (.fork 13 1 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_800040022000000 : Winning 29 0x208028 0x800040022000000 :=
  nodePacked 8 0 false
    [(0x601, .force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))),
    (0xf7fffbffdddf7056, .force 10 0 (.fork 11 7 9)),
    (0x880, .force 0 10 (.force 12 4 (.force 9 6 (.fork 1 2 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8000000000000111 : Winning 29 0x208028 0x8000000000000111 :=
  nodePacked 12 1 false
    [(0x6242, .force 37 53 (.force 48 26 (.force 24 36 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x7fffffffffdf0c84, .force 9 6 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8000000020021000 : Winning 29 0x208028 0x8000000020021000 :=
  nodePacked 46 0 false
    [(0x7b0ebf1fdf0d6707, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 4 6 (.fork 55 38 39)))))),
    (0xd000c0009008d0, .force 0 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x400000000400000, .force 0 10 (.force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.fork 37 48 53)))))),
    (0x21002000000000, .force 7 11 (.force 4 6 (.force 38 55 (.force 42 34 (.force 0 10 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
