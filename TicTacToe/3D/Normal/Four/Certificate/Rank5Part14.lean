module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_209028_8008000400000041 : Winning 28 0x209028 0x8008000400000041 :=
  nodePacked 17 1 false
    [(0x7354ffdbdddd0f96, .force 25 29 (.force 37 53 (.fork 13 14 49))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 49 61))))),
    (0x423002000000000, .force 29 25 (.force 13 14 (.force 61 45 (.fork 1 9 41))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8088000400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8808000400000041,
     True.intro⟩

public theorem win_209028_8008040000020001 : Winning 28 0x209028 0x8008040000020001 :=
  nodePacked 34 1 false
    [(0x7777fbfbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0xad0, .force 37 53 (.force 48 26 (.force 33 18 (.force 35 32 (.force 36 24 (.force 38 39 (.fork 41 44 45)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_1011020000040008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_1101020000040008,
     True.intro⟩

public theorem win_209028_8008040400000001 : Winning 28 0x209028 0x8008040400000001 :=
  nodePacked 17 1 false
    [(0x7777bbbbffdd6506, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 13 14 (.force 25 29 (.fork 37 49 53)))]
    [38, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8008044400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8008440400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8088040400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8808040400000001,
     True.intro⟩

public theorem win_209028_8021040000000001 : Winning 28 0x209028 0x8021040000000001 :=
  nodePacked 58 1 false
    [(0x8ce88ee8cce0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11)),
    (0x200, .force 7 11 (.force 4 6 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 20 23 (.fork 52 36 37))))))))),
    (0x40, .force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 17 29 (.fork 49 33 37)))))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182608000_1842004000400,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182608000_401842004000000,
     True.intro⟩

public theorem win_209028_8088000000000041 : Winning 28 0x209028 0x8088000000000041 :=
  nodePacked 59 1 false
    [(0x6706ddd9bb996716, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x11000000000880, .force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x1000220044440000, .force 13 14 (.force 9 1 (.force 37 53 (.force 25 49 (.force 8 42 (.fork 11 7 10)))))),
    (0x60002200000000, .force 11 7 (.force 27 43 (.force 13 14 (.force 1 9 (.force 41 61 (.force 26 56 (.force 31 16 (.force 23 19 (.fork 22 20 60)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282608000_222014000800,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282608000_100222014000000,
     True.intro⟩

public theorem win_209028_8088040000000001 : Winning 28 0x209028 0x8088040000000001 :=
  nodePacked 59 1 false
    [(0x6242, .force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))),
    (0x7777fbfbffdd0d94, .force 9 6 (.fork 13 1 14))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282608000_1222004000800,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282608000_101222004000000,
     True.intro⟩

public theorem win_209028_8420040000000001 : Winning 28 0x209028 0x8420040000000001 :=
  nodePacked 48 1 false
    [(0x8ce88ef88cf0894, .force 13 14 (.fork 9 1 6)),
    (0x7310731073106102, .force 7 11 (.fork 6 4 9)),
    (0x440, .force 26 37 (.force 18 33 (.force 22 30 (.force 11 7 (.fork 41 56 60))))),
    (0x200, .force 26 37 (.force 24 36 (.force 25 27 (.force 14 13 (.fork 38 50 51)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2006410001_8000840100208000,
     True.intro⟩

public theorem win_209028_8800040000000101 : Winning 28 0x209028 0x8800040000000101 :=
  nodePacked 25 1 false
    [(0x7755fbdffddf0ed6, .force 13 14 (.fork 37 49 53)),
    (0xa2002000006000, .force 51 38 (.force 6 9 (.fork 7 4 11)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609028_d000040000000005,
     True.intro⟩

public theorem win_209028_8800040002000001 : Winning 28 0x209028 0x8800040002000001 :=
  nodePacked 8 1 false
    [(0x6242, .force 37 53 (.force 48 26 (.force 24 36 (.force 56 40 (.force 7 11 (.fork 52 22 60)))))),
    (0x7777fbfffddf0c94, .force 9 6 (.fork 13 1 14))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20902c_d000040000400001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20902c_e000040000400001,
     True.intro⟩

public theorem win_209028_8808000000000041 : Winning 28 0x209028 0x8808000000000041 :=
  nodePacked 55 1 false
    [(0x7756ff0bfadd6f86, .force 38 4 (.force 37 53 (.force 48 26 (.fork 36 24 39)))),
    (0x21006004000010, .force 7 11 (.force 23 39 (.force 22 20 (.force 13 14 (.force 1 9 (.fork 41 60 61)))))),
    (0x9001000000, .force 14 13 (.force 38 4 (.force 37 53 (.fork 26 48 50))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_222000410080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_10222000410000,
     True.intro⟩

public theorem win_209028_8808000000000201 : Winning 28 0x209028 0x8808000000000201 :=
  nodePacked 55 1 false
    [(0x7777ffbbffdd6506, .force 4 38 (.fork 7 6 11)),
    (0x4000000010, .force 37 53 (.force 7 11 (.force 22 52 (.fork 23 20 39)))),
    (0x8c0, .force 37 53 (.force 48 26 (.force 38 4 (.fork 36 24 39))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_222080400080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_10222080400000,
     True.intro⟩

public theorem win_209028_8808040000000001 : Winning 28 0x209028 0x8808040000000001 :=
  nodePacked 55 1 false
    [(0x6242, .force 38 4 (.force 37 53 (.force 48 26 (.fork 36 24 39)))),
    (0x7777fbfbfddd0c94, .force 13 14 (.fork 9 1 6))]
    [8, 17, 25, 34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_1000222040400000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_1000222000400080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_1000222000408000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280008_1010222000400000,
     True.intro⟩

public theorem win_209028_8880000000000041 : Winning 28 0x209028 0x8880000000000041 :=
  nodePacked 51 1 false
    [(0x7304ff9ffd9f0f96, .force 37 53 (.force 25 38 (.fork 13 14 49))),
    (0x453000000406000, .force 39 27 (.force 38 25 (.fork 37 36 53))),
    (0x20006002000000, .force 13 14 (.force 1 9 (.force 41 61 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 22 20 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8880000000000201 : Winning 28 0x209028 0x8880000000000201 :=
  nodePacked 51 1 false
    [(0x7306f70ff2df65d6, .force 37 53 (.force 39 27 (.force 36 38 (.fork 48 24 26)))),
    (0x8d009000800, .force 37 53 (.force 13 14 (.force 49 25 (.fork 48 26 50)))),
    (0x471002004000000, .force 25 38 (.force 19 35 (.force 22 28 (.force 23 20 (.fork 27 31 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8880040000000001 : Winning 28 0x209028 0x8880040000000001 :=
  nodePacked 51 1 false
    [(0x7777fbfffddf6406, .force 6 9 (.fork 7 4 11)),
    (0xbd0, .force 25 38 (.force 13 14 (.fork 37 49 53)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2004601010_800400b008000,
     True.intro⟩

public theorem win_209048_22000211 : Winning 28 0x209048 0x22000211 :=
  nodePacked 41 1 false
    [(0xe000600000086022, .force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))),
    (0xfff9dff8d970d84, .force 61 1 (.force 60 22 (.force 30 45 (.force 62 63 (.fork 14 13 46))))),
    (0x1000000050400000, .force 11 7 (.force 14 13 (.force 2 10 (.force 26 56 (.force 50 38 (.force 18 34 (.fork 48 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209048_4000104210 : Winning 28 0x209048 0x4000104210 :=
  nodePacked 0 1 false
    [(0x7fca3b8a6ace2986, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21002000000420, .force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000c40591010000, .force 1 2 (.force 5 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [26, 36, 50, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_4004104210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_5000104210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_4004000104210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209049_10004000104210,
     True.intro⟩

public theorem win_209048_8000040000000211 : Winning 28 0x209048 0x8000040000000211 :=
  nodePacked 22 1 false
    [(0x65b7e9b7fd976ca6, .force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60)))),
    (0x1a08120802080100, .force 14 13 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37))))),
    (0x40004000000000, .force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_b002000000800 : Winning 28 0x209081 0xb002000000800 :=
  nodePacked 50 1 false
    [(0xfff0ffdffddf400e, .force 4 8 (.fork 5 6 10)),
    (0x2000770, .force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206501000_1000222040800000,
     True.intro⟩

public theorem win_209081_d002000000800 : Winning 28 0x209081 0xd002000000800 :=
  nodePacked 49 1 false
    [(0xfff0ffdfffdf600e, .force 5 10 (.fork 4 6 8)),
    (0x770, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1000002000400048 : Winning 28 0x209081 0x1000002000400048 :=
  nodePacked 41 1 false
    [(0xe000000000006006, .force 8 4 (.force 10 5 (.force 9 11 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0xfbffd9fff9f0910, .force 13 14 (.force 1 61 (.fork 5 9 10))),
    (0x620, .force 61 1 (.force 63 42 (.force 29 46 (.fork 13 14 45))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_1044004008400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000405009_401004004008400,
     True.intro⟩

public theorem win_209081_1000022000000048 : Winning 28 0x209081 0x1000022000000048 :=
  nodePacked 22 1 false
    [(0xef7fdd1dff0f6e26, .force 4 8 (.force 23 20 (.fork 55 38 39))),
    (0x8000c000900110, .force 5 10 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000044400000021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000444000000021,
     True.intro⟩

public theorem win_209081_1048002000000800 : Winning 28 0x209081 0x1048002000000800 :=
  nodePacked 57 1 false
    [(0xedb7ffdfffdf600e, .force 5 10 (.fork 4 6 8)),
    (0x670, .force 13 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 61 45 (.force 49 53 (.fork 1 33 41))))))),
    (0x100, .force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 4))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1208002000000800 : Winning 28 0x209081 0x1208002000000800 :=
  nodePacked 54 1 false
    [(0xedb7ffdfffdf600e, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 14 13 (.force 63 42 (.force 46 29 (.force 62 30 (.force 50 58 (.force 26 38 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_84010060 : Winning 28 0x209408 0x84010060 :=
  nodePacked 4 0 false
    [(0xb81, .force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 37 (.force 1 33 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))))),
    (0xffffffff7bde6006, .force 11 7 (.fork 8 0 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_184010001 : Winning 28 0x209408 0x184010001 :=
  nodePacked 48 1 false
    [(0x8cee8cee08ce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x40, .force 18 33 (.force 13 14 (.force 11 7 (.force 9 8 (.force 5 1 (.force 37 53 (.force 36 24 (.force 38 39 (.fork 25 49 51))))))))),
    (0x200, .force 24 36 (.force 7 11 (.force 14 13 (.force 6 2 (.force 5 4 (.force 37 53 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_4084014000 : Winning 28 0x209408 0x4084014000 :=
  nodePacked 50 0 false
    [(0xfffbffbf7bde2037, .force 11 7 (.fork 9 6 8)),
    (0xbc0, .force 0 5 (.force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_1000084010001 : Winning 28 0x209408 0x1000084010001 :=
  nodePacked 32 1 false
    [(0x8cee8cee08ce09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209408_1000084010041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100209408_1000084010041,
     True.intro⟩

public theorem win_209408_4000084014000 : Winning 28 0x209408 0x4000084014000 :=
  nodePacked 38 0 false
    [(0xfffbffbf7bde2037, .force 11 7 (.fork 9 6 8)),
    (0xbc0, .force 5 0 (.force 37 53 (.force 39 36 (.fork 51 25 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_20002004000060 : Winning 28 0x209408 0x20002004000060 :=
  nodePacked 0 1 false
    [(0x7707bb9fd9dd6a86, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8d8404022020110, .force 7 11 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x8000040000000000, .force 4 8 (.force 1 2 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_20042000000060 : Winning 28 0x209408 0x20042000000060 :=
  nodePacked 38 0 false
    [(0x50000000000301, .force 7 11 (.force 55 4 (.force 39 23 (.fork 51 25 27)))),
    (0xff0f7b9effdf6006, .force 4 55 (.force 8 0 (.fork 11 7 9))),
    (0x80000000000010, .force 7 11 (.force 14 13 (.force 25 51 (.force 29 17 (.force 26 50 (.force 31 16 (.fork 63 46 47))))))),
    (0x880, .force 4 55 (.force 0 8 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000401409_20000084200060,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000401409_20000004210060,
     True.intro⟩

public theorem win_209408_20042100000020 : Winning 28 0x209408 0x20042100000020 :=
  nodePacked 47 0 false
    [(0x8ccf08ce8ccf6007, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x40, .force 63 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x200, .force 63 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_20842000000020 : Winning 28 0x209408 0x20842000000020 :=
  nodePacked 32 0 false
    [(0x8ccf08ce8ccf6007, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209408_20842000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100209408_20842000000060,
     True.intro⟩

public theorem win_209408_21002000000060 : Winning 28 0x209408 0x21002000000060 :=
  nodePacked 4 0 false
    [(0x101, .force 38 55 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0x7bceffdfff9f6006, .force 11 7 (.fork 8 0 9)),
    (0x10000000400a80, .force 0 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940a_421002000000220,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940a_8021002000000220,
     True.intro⟩

public theorem win_209408_420002000000060 : Winning 28 0x209408 0x420002000000060 :=
  nodePacked 4 0 false
    [(0x101, .force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 31 16 (.force 63 47 (.fork 29 17 46))))))),
    (0x7bdeffdfffdf6006, .force 8 0 (.fork 11 7 9)),
    (0xa80, .force 0 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [48, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940a_421002000000220,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940a_8420002000000220,
     True.intro⟩

public theorem win_209408_421002000000020 : Winning 28 0x209408 0x421002000000020 :=
  nodePacked 63 0 false
    [(0x8ce8ccf8ccf0991, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106006, .force 9 6 (.fork 11 8 7)),
    (0x40, .force 31 47 (.force 23 43 (.force 27 19 (.force 7 11 (.fork 39 51 55))))),
    (0x200, .force 31 47 (.force 29 46 (.force 30 28 (.force 13 14 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8008040000020001 : Winning 28 0x209408 0x8008040000020001 :=
  nodePacked 34 1 false
    [(0x7777fbfbffdd6036, .force 11 7 (.fork 9 6 8)),
    (0x40, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 48 26 (.force 25 49 (.force 33 18 (.fork 41 45 57))))))))),
    (0xb80, .force 14 13 (.force 2 6 (.force 18 50 (.force 48 33 (.force 26 37 (.force 16 31 (.force 22 30 (.force 20 23 (.fork 24 28 36)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409201_1011020000040008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409201_1101020000040008,
     True.intro⟩

public theorem win_209408_8008040400000001 : Winning 28 0x209408 0x8008040400000001 :=
  nodePacked 17 1 false
    [(0x7777bbbbffdd6036, .force 9 6 (.fork 11 7 8)),
    (0xbc0, .force 13 14 (.force 25 29 (.force 37 49 (.force 5 53 (.force 48 26 (.force 24 36 (.force 33 18 (.force 41 45 (.force 22 60 (.force 20 23 (.fork 28 16 19)))))))))))]
    [38, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8008044400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8008440400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8088040400000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229408_8808040400000001,
     True.intro⟩

public theorem win_209408_8020002000000060 : Winning 28 0x209408 0x8020002000000060 :=
  nodePacked 4 0 false
    [(0x101, .force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 11 7 (.force 26 56 (.fork 14 13 50))))))),
    (0x7bdeffdfffdf6006, .force 8 0 (.fork 11 7 9)),
    (0xa80, .force 0 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940a_8021002000000220,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20940a_8420002000000220,
     True.intro⟩

public theorem win_209408_8021002000000020 : Winning 28 0x209408 0x8021002000000020 :=
  nodePacked 58 0 false
    [(0x8ce8ccf8ccf0991, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106006, .force 9 6 (.fork 11 8 7)),
    (0x200, .force 26 42 (.force 11 7 (.force 41 56 (.force 1 61 (.force 2 0 (.fork 14 6 13)))))),
    (0x40, .force 26 42 (.force 14 13 (.force 38 50 (.force 4 55 (.force 8 0 (.fork 11 9 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8088040000000001 : Winning 28 0x209408 0x8088040000000001 :=
  nodePacked 59 1 false
    [(0x7777fbfbffdd09b2, .force 14 13 (.fork 6 2 9)),
    (0x6004, .force 9 6 (.fork 11 7 8)),
    (0x40, .force 11 7 (.force 27 43 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 25 49 (.fork 26 24 48)))))))),
    (0x200, .force 14 13 (.force 6 2 (.force 7 11 (.force 5 4 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202618000_1222004000800,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202618000_101222004000000,
     True.intro⟩

public theorem win_209408_8401040000000001 : Winning 28 0x209408 0x8401040000000001 :=
  nodePacked 53 1 false
    [(0x8ce88ee8cce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x40, .force 13 14 (.force 37 5 (.force 25 49 (.force 29 17 (.force 45 61 (.force 60 30 (.fork 41 22 33))))))),
    (0x200, .force 7 11 (.force 37 5 (.force 22 52 (.force 23 20 (.force 39 55 (.force 51 27 (.fork 38 25 36)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_186400001_8000842000200020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_186400001_8020842000200000,
     True.intro⟩

public theorem win_209408_8420002000000020 : Winning 28 0x209408 0x8420002000000020 :=
  nodePacked 48 0 false
    [(0x8ce8ccf8ccf0991, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106006, .force 9 6 (.fork 11 8 7))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2086400001_1840100090000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2086400001_1840100090000,
     True.intro⟩

public theorem win_209408_8420040000000001 : Winning 28 0x209408 0x8420040000000001 :=
  nodePacked 48 1 false
    [(0x8ce88ef8ccf6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x40, .force 24 36 (.force 26 37 (.force 25 27 (.force 14 13 (.fork 38 50 51))))),
    (0x200, .force 18 33 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8808040000000001 : Winning 28 0x209408 0x8808040000000001 :=
  nodePacked 55 1 false
    [(0x7777fbfbfddd08b2, .force 6 9 (.fork 14 2 13)),
    (0x6244, .force 7 11 (.force 38 4 (.force 39 23 (.force 37 36 (.force 53 5 (.fork 52 22 54))))))]
    [8, 17, 25, 34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200008_1000222040400000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200008_1000222000400080,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200008_1000222000408000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_216200008_1010222000400000,
     True.intro⟩

public theorem win_209408_8880040000000001 : Winning 28 0x209408 0x8880040000000001 :=
  nodePacked 51 1 false
    [(0x7777fbfffddf6036, .force 9 6 (.fork 11 7 8)),
    (0xbc0, .force 25 38 (.force 19 35 (.force 22 28 (.force 27 39 (.fork 23 20 31)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2004681000_800d002008000,
     True.intro⟩

public theorem win_209480_6000000061 : Winning 28 0x209480 0x6000000061 :=
  nodePacked 39 1 false
    [(0x7f377717f7176316, .force 3 11 (.force 23 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x800000008, .force 13 14 (.force 51 27 (.force 55 23 (.force 63 59 (.force 29 46 (.force 45 61 (.force 31 47 (.fork 30 28 60)))))))),
    (0x80000000800, .force 23 55 (.force 27 51 (.force 31 19 (.force 26 16 (.force 25 24 (.force 63 47 (.fork 29 17 46))))))),
    (0x8000008080000, .force 3 11 (.force 13 14 (.force 23 55 (.force 22 20 (.force 60 41 (.force 45 30 (.force 29 61 (.fork 63 43 46)))))))),
    (0x8000800000000000, .force 3 11 (.force 23 55 (.force 22 20 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44))))))),
    (0x80000000000000, .force 11 3 (.force 13 14 (.force 8 9 (.force 27 51 (.force 59 43 (.force 42 25 (.force 26 58 (.force 31 16 (.force 19 23 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))))))))))]
    [22, 23, 54] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200804a_22000201220,
     moveForcesPacked 3 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200804b_22000021224),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200804a_20022000001220,
     True.intro⟩

public theorem win_209480_6000000068 : Winning 28 0x209480 0x6000000068 :=
  nodePacked 42 0 false
    [(0x1, .force 13 14 (.force 26 58 (.force 31 16 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))))),
    (0x7bbf7b0f7b9e6b16, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400000004010000, .force 14 13 (.force 63 0 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))),
    (0x800080000000, .force 26 58 (.force 0 63 (.force 8 4 (.force 25 59 (.force 27 24 (.force 17 29 (.fork 51 34 39)))))))]
    [22, 36, 39, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004000129_60002001600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004000129_e0000001600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004000129_70000001600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004000129_200060000001600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004000129_1060000001600,
     True.intro⟩

public theorem win_209480_6000000070 : Winning 28 0x209480 0x6000000070 :=
  nodePacked 22 0 false
    [(0x7f67770f77076307, .force 3 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x808, .force 13 14 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.force 25 28 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 26 18 24)))))))))),
    (0x88800088080000, .force 3 11 (.force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))),
    (0x8010080000900000, .force 3 11 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609210_e0000000e0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609210_70000000e0,
     True.intro⟩

public theorem win_209480_6000000160 : Winning 28 0x209480 0x6000000160 :=
  nodePacked 22 0 false
    [(0x7f777707f7076217, .force 3 11 (.force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))))),
    (0x808, .force 13 14 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.force 25 28 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 26 18 24)))))))))),
    (0x88800808080000, .force 3 11 (.force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))),
    (0x8000080000900000, .force 3 11 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609210_e000000860,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609210_7000000860,
     True.intro⟩

public theorem win_209480_6000000260 : Winning 28 0x209480 0x6000000260 :=
  nodePacked 41 0 false
    [(0xcfbbdd0f9b9f0115, .force 3 11 (.force 13 14 (.force 61 1 (.force 45 29 (.fork 60 22 30))))),
    (0x3000200060000002, .force 13 14 (.force 11 3 (.force 26 56 (.force 42 58 (.force 31 16 (.fork 63 0 47)))))),
    (0x800, .force 13 14 (.force 61 1 (.force 29 45 (.force 63 46 (.force 42 0 (.force 26 58 (.fork 31 16 47))))))),
    (0x4000004006000, .force 1 61 (.force 3 11 (.force 0 2 (.force 4 8 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))]
    [3, 22, 36, 39, 54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401403_2200268,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401403_20002200260,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401403_22200260,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401403_2220260,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401403_200000002200260,
     True.intro⟩

public theorem win_209480_6000000860 : Winning 28 0x209480 0x6000000860 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x7bbf7b0f7b9e631e, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 29 46 (.force 25 17 (.force 42 0 (.force 59 8 (.force 51 55 (.force 26 58 (.fork 27 24 39)))))))]
    [22, 36, 39, 54] (by decide +kernel)
    ⟨transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204088009_802660000,
     transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204088009_800760000,
     transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204088009_800e60000,
     transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204088009_820660000,
     True.intro⟩

public theorem win_209480_6000002060 : Winning 28 0x209480 0x6000002060 :=
  nodePacked 25 0 false
    [(0x8000040000000001, .force 11 3 (.force 9 8 (.force 17 29 (.force 41 57 (.force 26 56 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22))))))))),
    (0x77b7bb0bdd9d4014, .force 29 17 (.force 63 46 (.force 42 0 (.force 8 59 (.fork 11 3 9))))),
    (0x808000000000908, .force 29 17 (.force 63 46 (.force 31 47 (.force 26 16 (.fork 42 0 58))))),
    (0x400420020000, .force 11 3 (.force 9 8 (.force 41 57 (.force 26 56 (.force 31 16 (.force 63 47 (.fork 42 0 58)))))))]
    [1, 9, 22, 36, 39, 54] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605201_440000004d0,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605201_44000000470,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605201_44004000450,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605201_44400000450,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605201_444000000450,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605201_400044000000450,
     True.intro⟩

public theorem win_209480_6000400060 : Winning 28 0x209480 0x6000400060 :=
  nodePacked 54 0 false
    [(0x609af00ff11f0006, .force 13 14 (.force 11 3 (.force 8 9 (.force 0 4 (.force 42 63 (.force 26 58 (.force 41 56 (.force 43 40 (.fork 59 25 27))))))))),
    (0x4010000004000, .force 11 3 (.force 8 9 (.force 0 4 (.force 42 63 (.force 26 58 (.force 16 31 (.force 25 59 (.force 24 27 (.fork 48 32 36))))))))),
    (0xa000000, .force 11 3 (.force 8 9 (.force 0 4 (.force 42 63 (.force 13 14 (.force 26 58 (.force 41 56 (.force 61 1 (.force 45 29 (.force 60 30 (.fork 40 20 43))))))))))),
    (0x4000000, .force 11 3 (.force 8 9 (.force 0 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 60 57 (.force 30 45 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))))))))),
    (0x621000000000000, .force 11 3 (.force 8 9 (.force 0 4 (.force 13 14 (.force 42 63 (.force 25 59 (.force 29 17 (.force 45 61 (.force 60 30 (.force 28 44 (.force 40 20 (.force 56 24 (.fork 41 26 43))))))))))))),
    (0x100000000000000, .force 11 3 (.force 8 9 (.force 0 4 (.force 13 14 (.force 42 63 (.force 25 59 (.force 29 17 (.force 45 61 (.force 60 30 (.force 20 40 (.force 28 44 (.force 16 24 (.fork 26 31 58))))))))))))),
    (0x800000000000000, .force 11 3 (.force 8 9 (.force 0 4 (.force 42 63 (.force 13 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 56 41 (.force 60 52 (.fork 24 36 40)))))))))))]
    [0, 3, 4, 8, 9, 11, 13, 23, 36, 39, 41, 42, 43, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000012010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000010210001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000011010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000018010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000090010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000010810001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000050010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001000010010011,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1101000010010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1011000010010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_9001000010010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1009000010010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1081000010010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001040010010001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104581000_1001004010010001,
     True.intro⟩

public theorem win_209480_7000000060 : Winning 28 0x209480 0x7000000060 :=
  nodePacked 39 0 false
    [(0x8000040000000001, .force 3 11 (.force 23 55 (.force 22 20 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44))))))),
    (0x7337730f7316631e, .force 51 27 (.force 55 23 (.force 63 59 (.force 42 0 (.force 31 47 (.fork 26 16 58)))))),
    (0x80000000800, .force 23 55 (.force 27 51 (.force 31 19 (.force 26 16 (.force 42 58 (.fork 63 0 47)))))),
    (0xc0880008c090000, .force 3 11 (.force 23 55 (.force 22 20 (.force 41 60 (.force 1 61 (.force 0 2 (.fork 63 42 43))))))),
    (0x80000000800000, .force 11 3 (.force 8 9 (.force 0 4 (.force 27 51 (.force 43 59 (.force 63 42 (.fork 47 31 35)))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200804a_222000200220,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200804a_20222000000220,
     True.intro⟩

public theorem win_209480_e000000060 : Winning 28 0x209480 0xe000000060 :=
  nodePacked 36 0 false
    [(0x100000013, .force 13 14 (.force 11 3 (.force 8 9 (.force 24 48 (.force 56 40 (.force 26 41 (.force 25 27 (.fork 42 58 59)))))))),
    (0x7bbe7b0e7a9e4004, .force 48 24 (.force 11 3 (.force 8 9 (.force 0 4 (.force 16 32 (.force 26 31 (.fork 42 58 63))))))),
    (0x8400840084010000, .force 11 3 (.force 8 9 (.force 0 4 (.force 24 48 (.force 40 56 (.force 60 20 (.fork 44 28 32))))))),
    (0x1000001000000, .force 11 3 (.force 8 9 (.force 0 4 (.force 63 42 (.force 46 29 (.force 47 31 (.force 44 45 (.force 40 32 (.fork 60 20 28)))))))))]
    [3, 8, 9, 11, 13, 22, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_222000001220,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_222000000224,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_222000000260,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_222000004220,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_2220000002a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_222002000220,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20020a408_200222000000220,
     True.intro⟩

public theorem win_209480_46000000060 : Winning 28 0x209480 0x46000000060 :=
  nodePacked 46 0 false
    [(0x4fbb0b0e8b9f0b1f, .force 13 14 (.force 29 63 (.force 45 61 (.force 60 30 (.fork 44 28 47))))),
    (0x3004300054006000, .force 3 11 (.force 63 29 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x8000000000000000, .force 14 13 (.force 3 11 (.force 30 62 (.force 60 45 (.force 28 44 (.force 29 31 (.force 25 17 (.fork 22 19 41))))))))]
    [22, 29, 32, 36, 39, 47, 54] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_62002000600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_62000040600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_862000000600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_e2000000600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_72000000600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_62100000600,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204000129_200062000000600,
     True.intro⟩

public theorem win_209480_40006000000060 : Winning 28 0x209480 0x40006000000060 :=
  nodePacked 22 0 false
    [(0x7f077707f7076317, .force 3 11 (.force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))))),
    (0x808, .force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.force 28 25 (.force 60 44 (.force 30 45 (.force 26 18 (.force 42 58 (.force 62 2 (.fork 14 13 46))))))))))),
    (0xb0800808080000, .force 3 11 (.force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))),
    (0x8008080000900000, .force 3 11 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609210_2000e000000060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609210_20007000000060,
     True.intro⟩

public theorem win_209480_8000006000000060 : Winning 28 0x209480 0x8000006000000060 :=
  nodePacked 60 0 false
    [(0xfbb9d0f0b9f0315, .force 13 14 (.force 45 30 (.force 61 29 (.force 41 1 (.fork 3 11 22))))),
    (0x6004000004006002, .force 30 45 (.force 28 44 (.force 29 31 (.force 25 17 (.force 3 11 (.fork 22 19 41)))))),
    (0x808, .force 28 44 (.force 30 45 (.force 31 29 (.force 26 16 (.force 22 18 (.force 23 20 (.fork 19 25 27))))))),
    (0x10000000, .force 13 14 (.force 3 11 (.force 22 41 (.force 20 23 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 30 18 45))))))))),
    (0x6200e0000000, .force 44 28 (.force 11 3 (.force 8 9 (.force 0 4 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))))]
    [22, 36, 39, 54] (by decide +kernel)
    ⟨transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204081009_2668000,
     transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204081009_768000,
     transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204081009_e68000,
     transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_204081009_20668000,
     True.intro⟩

public theorem win_209820_100020004400008 : Winning 28 0x209820 0x100020004400008 :=
  nodePacked 60 0 false
    [(0x401, .force 30 45 (.force 14 13 (.force 28 44 (.force 29 31 (.fork 46 62 63))))),
    (0x10001046306, .force 30 45 (.force 28 44 (.force 29 31 (.force 0 10 (.fork 63 42 46))))),
    (0xeefffcffba9b00d0, .force 10 0 (.force 9 8 (.fork 13 1 14)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_100509001_1842004000400,
     True.intro⟩

public theorem win_209820_100020004440000 : Winning 28 0x209820 0x100020004440000 :=
  nodePacked 30 0 false
    [(0xfeaffd9fbb9b0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x50006000006202, .force 0 10 (.force 4 8 (.fork 7 3 6))),
    (0xc8, .force 60 45 (.force 13 14 (.force 9 1 (.fork 10 0 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209820_100020044040000 : Winning 28 0x209820 0x100020044040000 :=
  nodePacked 22 0 false
    [(0xfecffddfbb9b6757, .force 37 53 (.fork 7 3 52)),
    (0x30002000000088, .force 10 0 (.force 9 8 (.fork 13 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209820_100020044400000 : Winning 28 0x209820 0x100020044400000 :=
  nodePacked 18 0 false
    [(0x1000010001000501, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x6202, .force 0 10 (.force 4 8 (.fork 7 3 6))),
    (0xeefffcffba9b00d4, .force 10 0 (.force 9 8 (.fork 13 1 14)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249820_100020044400008,
     True.intro⟩

public theorem win_209820_100022204000000 : Winning 28 0x209820 0x100022204000000 :=
  nodePacked 45 0 false
    [(0x100000004007c9, .force 13 14 (.force 29 61 (.force 63 46 (.force 31 47 (.fork 30 28 60))))),
    (0xfeefddddfb9f6016, .force 10 0 (.force 3 7 (.fork 9 6 8)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
