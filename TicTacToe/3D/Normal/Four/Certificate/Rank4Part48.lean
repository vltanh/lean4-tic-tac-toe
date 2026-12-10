module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208028_2004004004000 : Winning 29 0x208028 0x2004004004000 :=
  nodePacked 50 0 false
    [(0x400040000000407, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0x100020000003bd0, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 42 63 (.force 32 47 (.fork 48 16 33))))))),
    (0xfaf9f9bffbdf0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_4000004005000 : Winning 29 0x208028 0x4000004005000 :=
  nodePacked 38 0 false
    [(0xff7bffbffbdf2707, .force 4 55 (.fork 7 6 11)),
    (0x800000000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_4004004001000 : Winning 29 0x208028 0x4004004001000 :=
  nodePacked 14 0 false
    [(0x400040405, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xfff3ffbbf9db2202, .force 10 0 (.force 6 2 (.fork 7 4 11))),
    (0x9d0, .force 0 10 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020004400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_1100020004000008,
     True.intro⟩

public theorem win_208028_4004004002000 : Winning 29 0x208028 0x4004004002000 :=
  nodePacked 14 0 false
    [(0x400040405, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))),
    (0xfffbffbbfbdb1302, .force 10 0 (.force 6 2 (.fork 7 4 11))),
    (0x8d0, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_4004005000000 : Winning 29 0x208028 0x4004005000000 :=
  nodePacked 14 0 false
    [(0xfffbffbff0df0507, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x3ad0, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020004440000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020044040000,
     True.intro⟩

public theorem win_208028_4004006000000 : Winning 29 0x208028 0x4004006000000 :=
  nodePacked 14 0 false
    [(0x8000400040405, .force 12 13 (.force 7 11 (.fork 6 4 9))),
    (0xfff3ffbbf0db2302, .force 10 0 (.force 6 2 (.fork 7 4 11))),
    (0x8d0, .force 0 10 (.force 1 2 (.fork 13 9 12)))]
    [12, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020004400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020004440000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020044400000,
     True.intro⟩

public theorem win_208028_400400c000000 : Winning 29 0x208028 0x400400c000000 :=
  nodePacked 14 0 false
    [(0xfffbffbff0df0507, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x3ad0, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [24, 25] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020044040000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100020044400000,
     True.intro⟩

public theorem win_208028_4005004000000 : Winning 29 0x208028 0x4005004000000 :=
  nodePacked 14 0 false
    [(0x8400040cd5, .force 37 53 (.force 13 12 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 1 9 41)))))),
    (0xfffbff0bfbdb3302, .force 10 0 (.force 6 2 (.fork 7 4 11)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100022204000000,
     True.intro⟩

public theorem win_208028_4006004000000 : Winning 29 0x208028 0x4006004000000 :=
  nodePacked 14 0 false
    [(0xfff9ff0ff9df0507, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x2000002003ad0, .force 0 10 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100022204000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100222004000000,
     True.intro⟩

public theorem win_208028_400c004000000 : Winning 29 0x208028 0x400c004000000 :=
  nodePacked 14 0 false
    [(0xfffbff0ffbdf0507, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x1000003ad0, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_100222004000000,
     True.intro⟩

public theorem win_208028_5004004000000 : Winning 29 0x208028 0x5004004000000 :=
  nodePacked 14 0 false
    [(0xfff0ffbffbdf0507, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x3ad0, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_111020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_1101020004000000,
     True.intro⟩

public theorem win_208028_6004004000000 : Winning 29 0x208028 0x6004004000000 :=
  nodePacked 14 0 false
    [(0x405, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x2003202, .force 10 0 (.force 6 2 (.fork 7 4 11))),
    (0xfff0ffbff9df09d0, .force 13 12 (.force 1 9 (.fork 0 2 10)))]
    [48, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_111020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_1110020004000000,
     True.intro⟩

public theorem win_208028_8000002001002 : Winning 29 0x208028 0x8000002001002 :=
  nodePacked 38 0 false
    [(0xff77ffbffddf6705, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8000002003000 : Winning 29 0x208028 0x8000002003000 :=
  nodePacked 38 0 false
    [(0xff75ff9ffddf4707, .force 7 11 (.fork 4 6 55)),
    (0x820000000008d0, .force 37 53 (.force 0 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004002020001,
     True.intro⟩

public theorem win_208028_8000002005000 : Winning 29 0x208028 0x8000002005000 :=
  nodePacked 38 0 false
    [(0xff77ffbffddf2707, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8000003001000 : Winning 29 0x208028 0x8000003001000 :=
  nodePacked 38 0 false
    [(0xff76ffaff0df6707, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [26, 27, 36, 48] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8808004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_888004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_808004002000100,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_808044002000000,
     True.intro⟩

public theorem win_208028_8000006001000 : Winning 29 0x208028 0x8000006001000 :=
  nodePacked 38 0 false
    [(0x7777ffbff0df6707, .force 4 55 (.fork 7 6 11)),
    (0x80000000000890, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x8800000000000040, .force 37 53 (.force 39 36 (.force 7 11 (.fork 55 4 23))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8808004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8088004002000000,
     True.intro⟩

public theorem win_208028_800000a001000 : Winning 29 0x208028 0x800000a001000 :=
  nodePacked 38 0 false
    [(0xf777f7bff0df6707, .force 7 11 (.fork 4 6 55)),
    (0x8800800000008d0, .force 37 53 (.force 0 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [24, 26] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_888004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8088004002000000,
     True.intro⟩

public theorem win_208028_8001001001000 : Winning 29 0x208028 0x8001001001000 :=
  nodePacked 48 0 false
    [(0xffd6ff8ff8df6fd7, .fork 37 26 53),
    (0x20002004000000, .force 18 33 (.force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004200088_c004002004000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004200088_4004002005000,
     True.intro⟩

public theorem win_208028_8004000001002 : Winning 29 0x208028 0x8004000001002 :=
  nodePacked 25 0 false
    [(0x8400c40480010401, .force 37 53 (.force 13 49 (.force 7 11 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x7bd63b9b79de6bd4, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4000000, .force 37 53 (.force 13 49 (.force 7 11 (.force 0 10 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))),
    (0x21002000000000, .force 0 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8004000003000 : Winning 29 0x208028 0x8004000003000 :=
  nodePacked 25 0 false
    [(0x8404840100014401, .force 37 53 (.force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))),
    (0x7bd27b9ef9de0bd6, .force 37 53 (.force 0 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x21002004000000, .force 29 17 (.force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8004000005000 : Winning 29 0x208028 0x8004000005000 :=
  nodePacked 25 0 false
    [(0x200000000000605, .force 17 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 26))))),
    (0x2023002000002002, .force 11 7 (.force 10 0 (.force 8 9 (.force 42 59 (.force 26 58 (.force 56 41 (.fork 24 27 40))))))),
    (0xddd0ff9ff9df09d0, .force 37 53 (.force 13 49 (.force 1 9 (.fork 0 2 10))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8021002004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_421002004000000,
     True.intro⟩

public theorem win_208028_8004001001000 : Winning 29 0x208028 0x8004001001000 :=
  nodePacked 25 0 false
    [(0x401, .force 17 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 26))))),
    (0x2200020000006246, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xddf6fdaffcdf0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1802104000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1842004000000,
     True.intro⟩

public theorem win_208028_8004004001000 : Winning 29 0x208028 0x8004004001000 :=
  nodePacked 25 0 false
    [(0x400040000002647, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 19 27 28))))))),
    (0xd9f3f9bff9df0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57)))),
    (0x2200020000000000, .force 37 53 (.force 0 10 (.force 1 2 (.fork 13 9 49))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8021002004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8401002004000000,
     True.intro⟩

public theorem win_208028_8004004004000 : Winning 29 0x208028 0x8004004004000 :=
  nodePacked 50 0 false
    [(0x40000000401, .force 7 11 (.force 6 4 (.force 37 53 (.force 22 52 (.force 41 60 (.force 1 61 (.fork 9 12 13))))))),
    (0x400000000002346, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.fork 0 10 42)))))),
    (0x100020000000890, .force 37 53 (.force 0 10 (.force 2 1 (.force 18 34 (.force 48 33 (.force 32 16 (.fork 42 47 63))))))),
    (0xfaf3f9bff9df0000, .force 7 11 (.force 6 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000000001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_842000200001,
     True.intro⟩

public theorem win_208028_8004006000000 : Winning 29 0x208028 0x8004006000000 :=
  nodePacked 12 0 false
    [(0xffb3ffbff09f0d95, .force 9 6 (.fork 13 1 14)),
    (0x40000000402002, .force 7 11 (.fork 6 4 9)),
    (0x4000000000240, .force 14 13 (.force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.fork 7 11 52)))))))]
    [14, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209028_8004006004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209028_8004007000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209028_800400e000000,
     True.intro⟩

public theorem win_208028_8004008001000 : Winning 29 0x208028 0x8004008001000 :=
  nodePacked 25 0 false
    [(0x401, .force 37 53 (.force 49 13 (.force 48 26 (.force 33 18 (.fork 17 1 29))))),
    (0x2200020000006246, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xddf7fdbff5df0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8008002001000 : Winning 29 0x208028 0x8008002001000 :=
  nodePacked 38 0 false
    [(0xff77ff3ffddf6707, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 0 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_800c000001000 : Winning 29 0x208028 0x800c000001000 :=
  nodePacked 25 0 false
    [(0x401, .force 37 53 (.force 17 29 (.force 49 13 (.force 33 1 (.fork 48 18 26))))),
    (0x2200021000006246, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xddf7fd0ffddf0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1002004010001,
     True.intro⟩

public theorem win_208028_8040002001000 : Winning 29 0x208028 0x8040002001000 :=
  nodePacked 38 0 false
    [(0xf777fbbffddf6607, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.fork 0 2 10))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_1208004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_1048004002000000,
     True.intro⟩

public theorem win_208028_8044000001000 : Winning 29 0x208028 0x8044000001000 :=
  nodePacked 25 0 false
    [(0x2000000000002607, .force 37 53 (.force 7 11 (.force 4 6 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))))),
    (0xddd0bb9bfddf49d0, .force 37 53 (.force 13 49 (.force 1 9 (.fork 0 2 10)))),
    (0x227002000000000, .force 29 17 (.force 0 10 (.force 1 2 (.force 13 9 (.fork 61 41 45)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_d002004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_b002004000000,
     True.intro⟩

public theorem win_208028_9000001001000 : Winning 29 0x208028 0x9000001001000 :=
  nodePacked 36 0 false
    [(0x7bc0ff0ffc8f6707, .force 37 53 (.force 7 11 (.force 52 22 (.force 38 39 (.fork 4 6 20))))),
    (0x30002000000890, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x40, .force 37 53 (.force 7 11 (.force 52 22 (.force 38 39 (.fork 4 20 55))))),
    (0x100000, .force 37 53 (.force 7 11 (.force 52 22 (.force 38 39 (.fork 4 6 55))))),
    (0x8400008000400000, .force 53 37 (.force 7 11 (.force 4 6 (.force 52 20 (.fork 55 38 54)))))]
    [25, 38, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_842004008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_1842004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_842004000400,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_100601010_400842004000000,
     True.intro⟩

public theorem win_208028_9000002001000 : Winning 29 0x208028 0x9000002001000 :=
  nodePacked 38 0 false
    [(0xff70ffaffcdf6707, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 0 10 (.force 63 42 (.force 47 31 (.force 43 23 (.fork 39 35 36))))))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_808044002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8044002000100,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8044402000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8444002000000,
     True.intro⟩

public theorem win_208028_9001000001000 : Winning 29 0x208028 0x9001000001000 :=
  nodePacked 24 0 false
    [(0x6a00ff0ffc0f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x11f00000005008d0, .force 0 10 (.force 63 42 (.force 23 43 (.force 31 47 (.force 26 16 (.fork 27 19 25)))))),
    (0x840000a000800000, .force 0 10 (.force 1 2 (.force 9 13 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 25 27 57)))))))]
    [25, 38, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1001000200400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1001020200000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1011000200000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249020_1101000200000008,
     True.intro⟩

public theorem win_208028_9004000001000 : Winning 29 0x208028 0x9004000001000 :=
  nodePacked 25 0 false
    [(0x2200020000006647, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 19 27 28))))))),
    (0xddf0fdaffcdf0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [24, 36, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1842004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1042104000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1042004000400,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_401042004000000,
     True.intro⟩

public theorem win_208028_a000002001000 : Winning 29 0x208028 0xa000002001000 :=
  nodePacked 38 0 false
    [(0xff70ff9ffddf4707, .force 7 11 (.fork 4 6 55)),
    (0x800000000028d0, .force 37 53 (.force 0 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [37, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004402000001,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8044402000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8404402000000,
     True.intro⟩

public theorem win_208028_a004000001000 : Winning 29 0x208028 0xa004000001000 :=
  nodePacked 25 0 false
    [(0x401, .force 37 53 (.force 7 11 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))),
    (0x2200020000006246, .force 0 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xddf0fdbffddf0990, .force 0 10 (.force 1 2 (.force 9 13 (.fork 41 57 61))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1042004000400,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_401002004000400,
     True.intro⟩

public theorem win_208028_b000000001000 : Winning 29 0x208028 0xb000000001000 :=
  nodePacked 50 0 false
    [(0x5140ff0ffc8f6707, .force 7 11 (.force 4 6 (.force 38 55 (.force 37 53 (.force 52 22 (.fork 36 20 39)))))),
    (0x8c90008000100890, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))),
    (0x40, .force 0 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 37 52 53)))))),
    (0x2220002000400000, .force 0 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 4 6 (.fork 55 38 39))))))]
    [24, 25, 36, 38] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8021000000010001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8001000000210001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8401000000010001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_10a008008_8001040000010001,
     True.intro⟩

public theorem win_208028_c000002001000 : Winning 29 0x208028 0xc000002001000 :=
  nodePacked 38 0 false
    [(0xff70ffbffddf6707, .force 7 11 (.fork 4 6 55)),
    (0x800000000008d0, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8444002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8404402000000,
     True.intro⟩

public theorem win_208028_c004000001000 : Winning 29 0x208028 0xc004000001000 :=
  nodePacked 25 0 false
    [(0x2200020400042647, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 19 27 28))))))),
    (0xddf0fdbbf9db0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [14, 26, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_421002004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_8401002004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_401042004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_401002004000400,
     True.intro⟩

public theorem win_208028_c004004000000 : Winning 29 0x208028 0xc004004000000 :=
  nodePacked 14 0 false
    [(0xfff0ffbffbdf0507, .force 12 13 (.force 6 9 (.fork 7 4 11))),
    (0x2ad0, .force 0 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [12, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_1100020004000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_1101020004000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209820_1110020004000000,
     True.intro⟩

public theorem win_208028_d000000001000 : Winning 29 0x208028 0xd000000001000 :=
  nodePacked 49 0 false
    [(0x3200020000000407, .force 37 53 (.force 7 11 (.force 4 6 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0xcd90fd8ffcdf6bd0, .force 53 37 (.force 61 57 (.force 0 10 (.fork 1 2 41)))),
    (0x60002000000000, .force 0 10 (.force 1 2 (.force 41 61 (.force 9 13 (.force 17 33 (.fork 25 29 57))))))]
    [24, 25, 36, 38] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_400842004000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_400042004008000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_400042104000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_601410_401042004000000,
     True.intro⟩

public theorem win_208028_e000000001000 : Winning 29 0x208028 0xe000000001000 :=
  nodePacked 48 0 false
    [(0xffd0ff9ff9df6fd7, .fork 37 26 53),
    (0x4000000, .force 53 37 (.force 0 10 (.fork 63 42 58))),
    (0x20002000000000, .force 0 10 (.force 16 32 (.force 31 26 (.fork 63 42 47))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004200088_800400b000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004200088_400b001000,
     True.intro⟩

public theorem win_208028_20000004000042 : Winning 29 0x208028 0x20000004000042 :=
  nodePacked 63 0 false
    [(0x40000000401, .force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0x7fdffbfffbdf7b94, .fork 0 10 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_40004000000050 : Winning 29 0x208028 0x40004000000050 :=
  nodePacked 22 0 false
    [(0xff8fff9fff9f7707, .force 7 11 (.fork 37 52 53)),
    (0x30002000000880, .force 0 10 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_40004000400010 : Winning 29 0x208028 0x40004000400010 :=
  nodePacked 6 0 false
    [(0x401, .force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 1 61 (.fork 9 12 13)))))),
    (0xffbfffbfff9f0982, .force 10 0 (.force 12 9 (.fork 14 2 13))),
    (0x7204, .force 0 10 (.force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_88000002001000 : Winning 29 0x208028 0x88000002001000 :=
  nodePacked 38 0 false
    [(0x7707ff0ffd8f6707, .force 37 53 (.force 7 11 (.force 36 39 (.force 4 6 (.fork 52 20 22))))),
    (0x500090005008d0, .force 0 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x20002000000000, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_48004002000040,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004002400040,
     True.intro⟩

public theorem win_208028_88004000001000 : Winning 29 0x208028 0x88004000001000 :=
  nodePacked 25 0 false
    [(0x401, .force 17 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 26))))),
    (0x2200020000006246, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x5577fdbffddf0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_100200d000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1002007000000,
     True.intro⟩

public theorem win_208028_400040000080400 : Winning 29 0x208028 0x400040000080400 :=
  nodePacked 26 0 false
    [(0xfbdefbdffbd77bd7, .fork 37 48 53),
    (0x21002000000000, .force 31 16 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 47 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_808000002001000 : Winning 29 0x208028 0x808000002001000 :=
  nodePacked 38 0 false
    [(0x7777f3bff5df6607, .force 7 11 (.fork 4 6 55)),
    (0x80008000890, .force 37 53 (.force 0 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000000000000040, .force 55 4 (.force 37 53 (.force 7 11 (.fork 39 23 36))))]
    [8, 42, 55] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_248004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_1048004002000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_48004002000040,
     True.intro⟩

public theorem win_208028_808004000001000 : Winning 29 0x208028 0x808004000001000 :=
  nodePacked 25 0 false
    [(0x401, .force 17 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 26))))),
    (0x2200020000006246, .force 37 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x5577fdbffddf0990, .force 0 10 (.force 1 2 (.force 41 61 (.fork 9 13 57))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_100200d000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_100200e000000,
     True.intro⟩

public theorem win_208028_888000000001000 : Winning 29 0x208028 0x888000000001000 :=
  nodePacked 63 0 false
    [(0x40000000401, .force 31 47 (.force 26 16 (.fork 37 48 53))),
    (0x7777fbbffddf6bd6, .fork 0 10 42)]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501009_1000004008880,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501009_1002000008880,
     True.intro⟩

public theorem win_208028_8000040020001000 : Winning 29 0x208028 0x8000040020001000 :=
  nodePacked 46 0 false
    [(0x7f07bb0fdd0f6707, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))),
    (0xf800d002900010, .force 11 7 (.force 0 10 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x8c0, .force 37 53 (.force 10 0 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))),
    (0x400000, .force 7 11 (.force 37 53 (.force 4 6 (.force 38 55 (.force 39 36 (.force 51 27 (.force 35 19 (.force 44 41 (.fork 47 43 45))))))))),
    (0x2000000000, .force 7 11 (.force 0 10 (.force 2 1 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208028_8008000002001000 : Winning 29 0x208028 0x8008000002001000 :=
  nodePacked 38 0 false
    [(0x7777bfbfdddf6707, .force 7 11 (.fork 4 6 55)),
    (0x890, .force 37 53 (.force 0 10 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x800000000000040, .force 55 4 (.force 7 11 (.force 39 23 (.fork 37 36 53))))]
    [29, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004002480000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004012400000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200020100a_8004002400040,
     True.intro⟩

public theorem win_208028_8008000020001000 : Winning 29 0x208028 0x8008000020001000 :=
  nodePacked 46 0 false
    [(0x7306bf0fdd8f6707, .force 7 11 (.force 4 6 (.force 37 53 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))),
    (0x500090001008d0, .force 0 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x400000000400000, .force 0 10 (.force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.fork 37 48 53)))))),
    (0x21002000000000, .force 7 11 (.force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 34 (.fork 4 6 55)))))))))]
    [25, 38, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200501001_1000004048008,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200501001_1002000048008,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200501001_1000000048088,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200501001_1000000048808,
     True.intro⟩

public theorem win_208028_8008004000001000 : Winning 29 0x208028 0x8008004000001000 :=
  nodePacked 25 0 false
    [(0x2200020000000645, .force 37 53 (.force 48 26 (.force 33 18 (.force 49 13 (.fork 17 1 29))))),
    (0x400000006002, .force 29 17 (.force 37 53 (.force 7 11 (.force 22 52 (.force 28 19 (.force 31 30 (.fork 26 16 48))))))),
    (0x5577bdbfdddf0990, .force 0 10 (.force 1 2 (.force 9 13 (.fork 41 57 61))))]
    [29, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1002006002000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_1002007000000,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_609010_100200e000000,
     True.intro⟩

public theorem win_208028_8008400000001000 : Winning 29 0x208028 0x8008400000001000 :=
  nodePacked 29 0 false
    [(0x2000000000002607, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 4 6 (.fork 55 38 39)))))),
    (0x57779dbfdddf0990, .force 0 10 (.force 1 2 (.force 61 41 (.fork 13 9 45)))),
    (0x224000004040, .force 25 17 (.force 0 10 (.force 37 53 (.force 13 49 (.fork 1 2 9)))))]
    [25, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_509040_9000010000200001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_509040_d000010000000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_509040_b000010000000001,
     True.intro⟩

public theorem win_208028_8088000000001000 : Winning 29 0x208028 0x8088000000001000 :=
  nodePacked 59 0 false
    [(0x66069d9d999b6757, .force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))),
    (0x100000004040880, .force 37 53 (.force 0 10 (.force 1 2 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x71002240400000, .force 0 10 (.force 1 2 (.force 9 13 (.force 11 7 (.force 41 61 (.force 56 26 (.fork 57 25 58))))))),
    (0x1000220000000000, .force 37 53 (.force 48 26 (.force 33 18 (.force 0 10 (.force 1 2 (.force 49 17 (.fork 13 9 25)))))))]
    [25, 29, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501801_1000004008088,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501801_1000000048088,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501801_1002000008088,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501801_1000200008088,
     True.intro⟩

public theorem win_208028_8800000020001000 : Winning 29 0x208028 0x8800000020001000 :=
  nodePacked 46 0 false
    [(0x7707b70fd50f6707, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))),
    (0x5008d00a9008d0, .force 0 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.fork 37 48 53)))))),
    (0x20002000000000, .force 0 10 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 44 47 (.force 40 20 (.force 38 35 (.fork 42 34 43)))))))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200501001_1000000048808,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_200501001_1000000040888,
     True.intro⟩

public theorem win_208028_8800400000001000 : Winning 29 0x208028 0x8800400000001000 :=
  nodePacked 29 0 false
    [(0x2000220000006647, .force 7 11 (.force 25 17 (.force 37 53 (.force 22 52 (.force 28 19 (.force 30 31 (.fork 26 18 48))))))),
    (0x57779dffdfdf0990, .force 0 10 (.force 1 2 (.force 61 41 (.fork 13 9 45))))]
    [51, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_509040_b000010000000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_509040_7000010000000001,
     True.intro⟩

public theorem win_208028_8808000000001000 : Winning 29 0x208028 0x8808000000001000 :=
  nodePacked 55 0 false
    [(0x7777b7bfd5df6707, .force 7 11 (.fork 4 6 38)),
    (0x80008000890, .force 37 53 (.force 0 10 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x2000040, .force 38 4 (.force 7 11 (.force 39 23 (.fork 37 36 53))))]
    [29, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501081_1000000048808,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501081_1002000008808,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501081_1000200008808,
     True.intro⟩

public theorem win_208028_8880000000001000 : Winning 29 0x208028 0x8880000000001000 :=
  nodePacked 51 0 false
    [(0x8008000981, .force 35 19 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.fork 49 17 50))))))),
    (0x7777377053506056, .force 7 11 (.force 27 39 (.force 19 35 (.force 31 23 (.force 0 10 (.force 17 34 (.fork 16 18 26))))))),
    (0x880f848f0600, .force 7 11 (.force 27 39 (.force 37 53 (.force 6 4 (.force 22 52 (.force 54 38 (.fork 60 41 57)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1000000040888,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_509001_1000200000888,
     True.intro⟩

public theorem win_208041_20000005020 : Winning 29 0x208041 0x20000005020 :=
  nodePacked 22 1 false
    [(0x7727f92ff70f2f0e, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 51 27 (.fork 63 42 59)))))),
    (0x8d800d008000090, .force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 63 42 47)))))),
    (0x900000, .force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 16 31 (.fork 48 32 37))))))),
    (0x8000040000000000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 27 51 (.force 31 19 (.force 26 16 (.fork 37 36 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208041_10020000001020 : Winning 29 0x208041 0x10020000001020 :=
  nodePacked 26 1 false
    [(0xffeefdde7bde6f9e, .force 16 31 (.fork 48 32 37)),
    (0x80010000, .force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 20 23 (.force 30 18 (.fork 60 40 45))))))),
    (0x1002100000000, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
