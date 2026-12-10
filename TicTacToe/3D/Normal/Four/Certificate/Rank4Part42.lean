module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200209_8020000000060 : Winning 29 0x200209 0x8020000000060 :=
  nodePacked 26 1 false
    [(0x737679de7bde7006, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 11 8 (.fork 15 7 37)))))),
    (0x8c80840000008d00, .force 16 31 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))),
    (0x1002180010000, .force 2 1 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8020010110000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_8020011010000,
     True.intro⟩

public theorem win_200209_8020000000082 : Winning 29 0x200209 0x8020000000082 :=
  nodePacked 15 2 false
    [(0xfef7fdfffbdf6004, .force 10 5 (.force 8 11 (.fork 12 4 6))),
    (0x100000000001950, .force 5 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4000420, .force 12 6 (.force 4 8 (.force 14 13 (.force 55 38 (.force 63 42 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000000402 : Winning 29 0x200209 0x8020000000402 :=
  nodePacked 48 2 false
    [(0x7bd6795e73de79d4, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x42080818c018020, .force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 23 22 (.fork 63 42 43)))))),
    (0x8000042000000000, .force 16 32 (.force 33 18 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000000802 : Winning 29 0x200209 0x8020000000802 :=
  nodePacked 26 2 false
    [(0x7356f9de7bde71d4, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x1000000000020, .force 31 16 (.force 12 6 (.force 4 8 (.force 63 42 (.force 15 47 (.force 14 13 (.fork 38 50 55))))))),
    (0x8ca0042000008400, .force 16 31 (.force 12 6 (.force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x180010000, .force 12 6 (.force 4 8 (.force 38 55 (.force 14 50 (.force 15 13 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000001002 : Winning 29 0x200209 0x8020000001002 :=
  nodePacked 15 2 false
    [(0xfff7fdbffddf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8020002001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8024000001002,
     True.intro⟩

public theorem win_200209_8020000002040 : Winning 29 0x200209 0x8020000002040 :=
  nodePacked 15 1 false
    [(0xfff7fdffffdf5006, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000004040 : Winning 29 0x200209 0x8020000004040 :=
  nodePacked 15 1 false
    [(0xfff7fdffffdf3006, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8020000008002 : Winning 29 0x200209 0x8020000008002 :=
  nodePacked 48 2 false
    [(0x76e6f06ff40f6ca4, .force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 63 42 (.fork 23 22 43)))))),
    (0x910011003001150, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x80000c0000d00000, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 12 6 (.force 24 36 (.fork 26 27 31)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_8028000008002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_8020008008002,
     True.intro⟩

public theorem win_200209_8020000008040 : Winning 29 0x200209 0x8020000008040 :=
  nodePacked 37 1 false
    [(0x2006, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.fork 23 20 43)))))))),
    (0xffd7fd5ff7df5d90, .force 5 53 (.fork 1 2 13)),
    (0x20000000000020, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 4 36 (.force 60 40 (.force 48 56 (.fork 32 16 47)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202200009_8028000048000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202200009_8020008048000,
     True.intro⟩

public theorem win_200209_8020100000040 : Winning 29 0x200209 0x8020100000040 :=
  nodePacked 15 1 false
    [(0xfff7fdfeffdf7006, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 1 2 (.fork 5 10 13)),
    (0x420, .force 7 11 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8022000000040 : Winning 29 0x200209 0x8022000000040 :=
  nodePacked 12 1 false
    [(0x2000002006006, .force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x8d30, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 29 17 (.force 31 30 (.fork 16 24 26)))))))))),
    (0xfff5ddddfddf0080, .force 1 2 (.force 8 4 (.force 5 13 (.fork 10 11 15))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201049_1000007000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201049_100000e000000200,
     True.intro⟩

public theorem win_200209_8060000000040 : Winning 29 0x200209 0x8060000000040 :=
  nodePacked 5 1 false
    [(0x2002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))),
    (0x4, .force 13 1 (.force 15 10 (.force 14 12 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 25 49 (.force 28 19 (.force 16 24 (.fork 26 31 48))))))))))),
    (0xfff7f0ffffdfdd90, .fork 1 2 13)]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200229_8070000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200229_80e0000000040,
     True.intro⟩

public theorem win_200209_9020000000040 : Winning 29 0x200209 0x9020000000040 :=
  nodePacked 15 1 false
    [(0xfff0fdffffdf7006, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 1 2 (.fork 5 10 13)),
    (0x420, .force 2 1 (.force 7 11 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 37 (.force 4 36 (.force 12 8 (.force 60 40 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 38 34 55)))))))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_b020000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_d020000000040,
     True.intro⟩

public theorem win_200209_10020000000042 : Winning 29 0x200209 0x10020000000042 :=
  nodePacked 15 2 false
    [(0xffeffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_10020000001002 : Winning 29 0x200209 0x10020000001002 :=
  nodePacked 15 2 false
    [(0xffeffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x980, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20000000400060 : Winning 29 0x200209 0x20000000400060 :=
  nodePacked 38 1 false
    [(0x7707bbbfdd9dec86, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8800000000000100, .force 4 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x1000, .force 4 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 29 57))))))),
    (0x440020020000, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 57 (.fork 1 2 61))))),
    (0xd8000002000000, .force 1 2 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.force 32 33 (.force 48 16 (.force 43 40 (.fork 47 37 39)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_204200009_20470000,
     True.intro⟩

public theorem win_200209_20020000000012 : Winning 29 0x200209 0x20020000000012 :=
  nodePacked 51 2 false
    [(0xffd7fdbbddddeda4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021040, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20020000000042 : Winning 29 0x200209 0x20020000000042 :=
  nodePacked 51 2 false
    [(0x7757f0bbddddeda4, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x14422021010, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))),
    (0x88800c0000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 28 22 (.fork 24 20 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20020000000102 : Winning 29 0x200209 0x20020000000102 :=
  nodePacked 51 2 false
    [(0xffd7fdbbddddecb4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021040, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20020000001002 : Winning 29 0x200209 0x20020000001002 :=
  nodePacked 15 2 false
    [(0xffdffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_20024000000002 : Winning 29 0x200209 0x20024000000002 :=
  nodePacked 15 2 false
    [(0xffdfedb7ffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20024800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20124000000002,
     True.intro⟩

public theorem win_200209_20060000000002 : Winning 29 0x200209 0x20060000000002 :=
  nodePacked 15 2 false
    [(0xffdff0ffffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x100, .force 6 12 (.force 7 11 (.fork 5 4 10)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_20070000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_200e0000000002,
     True.intro⟩

public theorem win_200209_28020000000040 : Winning 29 0x200209 0x28020000000040 :=
  nodePacked 15 1 false
    [(0x6426, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0xffd7fdffffdf1990, .force 1 2 (.fork 5 10 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_40020000000042 : Winning 29 0x200209 0x40020000000042 :=
  nodePacked 15 2 false
    [(0xffbffdbfff9f7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [22, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_40020000400042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_40024000000042,
     True.intro⟩

public theorem win_200209_40020000001002 : Winning 29 0x200209 0x40020000001002 :=
  nodePacked 15 2 false
    [(0xffbffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_80020000000042 : Winning 29 0x200209 0x80020000000042 :=
  nodePacked 15 2 false
    [(0xff7ffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_80020000000082 : Winning 29 0x200209 0x80020000000082 :=
  nodePacked 23 2 false
    [(0x7f7ff1ffff5ffd74, .fork 63 42 43),
    (0x40000000000, .force 12 6 (.force 4 8 (.force 20 22 (.force 43 63 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x80000000000, .force 12 6 (.force 4 8 (.force 20 22 (.force 42 63 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x8000000000000000, .force 12 6 (.force 4 8 (.force 20 22 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_80020000001002 : Winning 29 0x200209 0x80020000001002 :=
  nodePacked 15 2 false
    [(0xff7ffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_100020000000042 : Winning 29 0x200209 0x100020000000042 :=
  nodePacked 26 2 false
    [(0x70def9fffbdf7004, .force 42 63 (.force 10 58 (.force 15 5 (.fork 11 7 8)))),
    (0x8e20040000008cb0, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x1000000000100, .force 63 42 (.force 43 23 (.force 31 16 (.force 47 15 (.force 35 39 (.force 51 19 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_100020000000802 : Winning 29 0x200209 0x100020000000802 :=
  nodePacked 26 2 false
    [(0x7ade79de7bde75d4, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x421802180018020, .force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 42 63 (.fork 34 17 46)))))),
    (0x8000040000000000, .force 16 31 (.force 12 6 (.force 4 8 (.force 48 32 (.force 24 36 (.force 38 55 (.fork 25 27 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_100020000001002 : Winning 29 0x200209 0x100020000001002 :=
  nodePacked 26 2 false
    [(0x70deb9ffdbdf6054, .force 42 63 (.force 10 58 (.force 15 5 (.fork 11 7 8)))),
    (0x8e20440000008ca0, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x1000020000100, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 39 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_100020000010800 : Winning 29 0x200209 0x100020000010800 :=
  nodePacked 26 1 false
    [(0x2100200000a426, .force 63 42 (.force 12 6 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))),
    (0xfedefddffbde51d0, .force 1 2 (.force 5 13 (.force 37 53 (.fork 15 10 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200000000001042 : Winning 29 0x200209 0x200000000001042 :=
  nodePacked 15 2 false
    [(0xfdffffffffdf6004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200000000001402 : Winning 29 0x200209 0x200000000001402 :=
  nodePacked 48 2 false
    [(0x79defbde7bde09d4, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x842004200000e020, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))),
    (0x4000000, .force 32 16 (.force 33 18 (.force 42 63 (.force 37 47 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200000000001404 : Winning 29 0x200209 0x200000000001404 :=
  nodePacked 48 1 false
    [(0x79de7bde7bde0992, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084200000a020, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))),
    (0x4000000, .force 32 16 (.force 33 18 (.force 42 63 (.force 37 47 (.force 5 53 (.force 1 13 (.fork 41 45 61)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_1200400040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200201009_5200400000004,
     True.intro⟩

public theorem win_200209_200000000008042 : Winning 29 0x200209 0x200000000008042 :=
  nodePacked 51 2 false
    [(0x7577fbbbdddd0da4, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x8880044000007010, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x422020000, .force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200000000010042 : Winning 29 0x200209 0x200000000010042 :=
  nodePacked 15 2 false
    [(0xfdffffffffde7004, .force 10 5 (.fork 11 7 8)),
    (0x530, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x880, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200000200000042 : Winning 29 0x200209 0x200000200000042 :=
  nodePacked 17 2 false
    [(0x7dfff0fd0100fdb4, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))),
    (0x300f6550000, .force 51 34 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))),
    (0x80008880000, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x40000000000, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 23 43 (.force 22 20 (.fork 19 28 35)))))))),
    (0x8000000000000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 11 (.force 5 15 (.force 37 53 (.force 49 13 (.force 48 50 (.force 32 16 (.fork 42 47 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200004000000022 : Winning 29 0x200209 0x200004000000022 :=
  nodePacked 22 2 false
    [(0xedfffcbfff0ffdd4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 6 12 (.force 42 63 (.force 2 62 (.force 10 14 (.force 11 8 (.force 26 58 (.fork 41 56 60))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200004000000024 : Winning 29 0x200209 0x200004000000024 :=
  nodePacked 22 1 false
    [(0xedfffcbfff0ffdd2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 12 6 (.force 4 8 (.force 60 41 (.force 44 28 (.force 63 42 (.force 46 29 (.force 45 47 (.force 30 15 (.fork 62 14 61))))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200020000000042 : Winning 29 0x200209 0x200020000000042 :=
  nodePacked 15 2 false
    [(0xfdfffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200020000000102 : Winning 29 0x200209 0x200020000000102 :=
  nodePacked 51 2 false
    [(0xfdf7fdbbddddecb4, .force 17 34 (.force 25 29 (.fork 12 6 38))),
    (0x4422021040, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200020000001002 : Winning 29 0x200209 0x200020000001002 :=
  nodePacked 15 2 false
    [(0xfdfffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_200060000000002 : Winning 29 0x200209 0x200060000000002 :=
  nodePacked 15 2 false
    [(0xfdfff0ffffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x100, .force 6 12 (.force 7 11 (.fork 5 4 10)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_200070000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_2000e0000000002,
     True.intro⟩

public theorem win_200209_201000000000042 : Winning 29 0x200209 0x201000000000042 :=
  nodePacked 15 2 false
    [(0xfdfeffffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_400020000000042 : Winning 29 0x200209 0x400020000000042 :=
  nodePacked 51 2 false
    [(0x7377b9bbdddded04, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x4044220210b0, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))),
    (0x8880040000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 25 29 (.force 24 27 (.fork 28 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_400020000001002 : Winning 29 0x200209 0x400020000001002 :=
  nodePacked 51 2 false
    [(0x72777177f3576174, .force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 35 19 (.fork 39 15 47)))))),
    (0x98080800c008c80, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 63 42 43)))))),
    (0x800080000, .force 17 34 (.force 25 29 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 26 24 (.force 31 16 (.fork 15 39 47))))))))),
    (0xc0000800000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_800020000000042 : Winning 29 0x200209 0x800020000000042 :=
  nodePacked 15 2 false
    [(0xf7fffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_800020000001002 : Winning 29 0x200209 0x800020000001002 :=
  nodePacked 15 2 false
    [(0xf7fffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1000020000000042 : Winning 29 0x200209 0x1000020000000042 :=
  nodePacked 15 2 false
    [(0xeffffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1000020000001002 : Winning 29 0x200209 0x1000020000001002 :=
  nodePacked 15 2 false
    [(0xefffedffefdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_1000020010001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_1000120000001002,
     True.intro⟩

public theorem win_200209_1048000000000800 : Winning 29 0x200209 0x1048000000000800 :=
  nodePacked 57 1 false
    [(0x2000000000000006, .force 63 42 (.force 12 6 (.force 29 46 (.fork 25 17 41)))),
    (0xcdb7fdfffddff5f0, .force 1 2 (.fork 41 25 61)),
    (0x20002000000, .force 1 2 (.force 5 13 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1208000000000800 : Winning 29 0x200209 0x1208000000000800 :=
  nodePacked 54 1 false
    [(0x65b7f0bff70fe5b6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 6 12 38)))),
    (0x4000401040, .force 1 2 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x88000f0008900000, .force 6 12 (.force 1 2 (.force 5 13 (.force 4 7 (.fork 38 22 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_2000020000000042 : Winning 29 0x200209 0x2000020000000042 :=
  nodePacked 15 2 false
    [(0xdffffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_2000020000001002 : Winning 29 0x200209 0x2000020000001002 :=
  nodePacked 15 2 false
    [(0xdffffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_2000020004000800 : Winning 29 0x200209 0x2000020004000800 :=
  nodePacked 56 1 false
    [(0x677b9bbf9dde4a6, .force 42 63 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))),
    (0x2001150, .force 1 2 (.force 5 13 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x4888404400020000, .force 12 6 (.force 8 4 (.force 63 42 (.force 40 24 (.force 20 60 (.fork 23 22 43)))))),
    (0x1000040000000000, .force 12 6 (.force 1 2 (.force 13 5 (.force 14 15 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.fork 49 33 37))))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 2 1 (.force 48 36 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_2022000000000020 : Winning 29 0x200209 0x2022000000000020 :=
  nodePacked 57 1 false
    [(0xdd55fdbffddfec86, .force 25 41 (.force 12 6 (.force 4 8 (.fork 38 51 55)))),
    (0x88004002001150, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x20000000000, .force 12 6 (.force 4 8 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_2100020000000800 : Winning 29 0x200209 0x2100020000000800 :=
  nodePacked 26 1 false
    [(0x840004000000f446, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x5afff9fffbdf01b0, .force 6 12 (.force 2 1 (.force 10 14 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_2220000000000020 : Winning 29 0x200209 0x2220000000000020 :=
  nodePacked 49 1 false
    [(0x6, .force 63 42 (.force 12 6 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x9dcf8ffff0ffdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd401070000d00000, .force 1 2 (.force 17 33 (.force 25 29 (.force 12 6 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_4000020000000042 : Winning 29 0x200209 0x4000020000000042 :=
  nodePacked 15 2 false
    [(0xbffffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x990, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_4000020000001002 : Winning 29 0x200209 0x4000020000001002 :=
  nodePacked 15 2 false
    [(0xbffffdffffdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8000020000000042 : Winning 29 0x200209 0x8000020000000042 :=
  nodePacked 15 2 false
    [(0x7ffffdffffdf7004, .force 10 5 (.fork 11 7 8)),
    (0x190, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))]
    [5, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000000062,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000000442,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000000842,
     True.intro⟩

public theorem win_200209_8000020000001002 : Winning 29 0x200209 0x8000020000001002 :=
  nodePacked 15 2 false
    [(0x7fffbdffdfdf6054, .force 10 5 (.fork 11 7 8)),
    (0x100, .force 5 10 (.force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [5, 7, 10, 11, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000001022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000001082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000001402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020000001802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000020020001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208209_8000420000001002,
     True.intro⟩

public theorem win_200209_8008020000000040 : Winning 29 0x200209 0x8008020000000040 :=
  nodePacked 5 1 false
    [(0x2002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))),
    (0x4, .force 37 53 (.force 13 1 (.force 15 10 (.force 14 12 (.force 25 49 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 29))))))))),
    (0x7777fdffffdfdd90, .fork 1 2 13)]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200229_8088020000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200229_8808020000000040,
     True.intro⟩

end TicTacToe.Qubic
