module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2402608040_8004000021031 : Winning 26 0x2402608040 0x8004000021031 :=
  nodePacked 8 1 false
    [(0x3376bb9bb99d2a8a, .force 42 59 (.force 2 62 (.force 10 14 (.fork 26 48 58)))),
    (0xcc80440040004404, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 31 48)))),
    (0x1000004000000, .force 42 59 (.force 2 62 (.force 7 52 (.force 11 3 (.fork 10 9 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402608040_8004000021121 : Winning 26 0x2402608040 0x8004000021121 :=
  nodePacked 4 1 false
    [(0xffe7ff8bfd0d6e0e, .force 20 23 (.fork 52 7 36)),
    (0x10001000900080, .force 26 48 (.force 24 27 (.force 18 30 (.force 2 50 (.force 49 13 (.force 10 14 (.fork 42 58 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402608040_18004000021011 : Winning 26 0x2402608040 0x18004000021011 :=
  nodePacked 8 1 false
    [(0xeee0ff9a60046eae, .force 20 23 (.force 26 48 (.force 24 27 (.fork 16 28 31)))),
    (0x1106000199890000, .force 42 59 (.force 2 62 (.force 10 14 (.fork 26 48 58)))),
    (0x4000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 42 59 (.force 32 47 (.force 33 35 (.fork 41 45 61))))))),
    (0x1000000000000, .force 42 59 (.force 2 62 (.force 10 14 (.force 26 58 (.fork 18 30 50)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608140_18004000121011,
     True.intro⟩

public theorem win_2402608040_18004000021101 : Winning 26 0x2402608040 0x18004000021101 :=
  nodePacked 4 1 false
    [(0xffc7ff9bfd9d6e0e, .fork 5 7 53),
    (0x200000000000a0, .force 19 28 (.force 23 20 (.force 31 27 (.fork 26 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402641000_8040004020411 : Winning 26 0x2402641000 0x8040004020411 :=
  nodePacked 58 1 false
    [(0x40e4000000004006, .force 52 7 (.force 28 19 (.force 60 44 (.force 48 56 (.fork 3 33 41))))),
    (0x8, .force 13 49 (.force 53 5 (.force 15 14 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 63 47 48))))))),
    (0x100000000080c0, .force 5 53 (.force 20 23 (.force 13 49 (.force 1 9 (.force 28 19 (.force 60 44 (.fork 41 3 61))))))),
    (0xbb03fbdbf9992b00, .force 52 7 (.force 50 2 (.force 54 62 (.fork 53 5 55))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_14604608000_10e0000840088,
     True.intro⟩

public theorem win_2402641000_408040004020011 : Winning 26 0x2402641000 0x408040004020011 :=
  nodePacked 10 1 false
    [(0x300820800a002, .force 28 19 (.force 60 44 (.force 3 41 (.force 6 9 (.fork 2 14 50))))),
    (0x4000000004044, .force 28 19 (.force 60 44 (.force 3 41 (.force 48 33 (.fork 52 7 56))))),
    (0xfbf0fb59f1990ba8, .force 13 49 (.force 14 15 (.fork 2 6 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402648000_800000402008d : Winning 26 0x2402648000 0x800000402008d :=
  nodePacked 1 4 false
    [(0xffd5ffd3f9915d50, .force 5 53 (.fork 13 9 49)),
    (0x22000800002220, .force 19 28 (.force 23 20 (.force 31 27 (.force 41 61 (.force 45 33 (.force 47 63 (.force 42 32 (.fork 46 38 44))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402648002_80000040a008d,
     True.intro⟩

public theorem win_2402648000_80000040a0089 : Winning 26 0x2402648000 0x80000040a0089 :=
  nodePacked 35 1 false
    [(0x300000002, .force 2 50 (.force 49 13 (.force 42 62 (.force 38 46 (.force 39 36 (.force 43 47 (.fork 41 40 44))))))),
    (0xbff17bd0f9917f70, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x4004840000000000, .force 5 53 (.force 33 32 (.force 41 45 (.force 1 61 (.fork 13 9 49)))))]
    [2, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02648000_80000040a008d,
     moveForcesPacked 50 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15104608100_1000102000115011),
     True.intro⟩

public theorem win_2402648000_8040004020029 : Winning 26 0x2402648000 0x8040004020029 :=
  nodePacked 61 1 false
    [(0x20000000002, .force 2 50 (.force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 29 49)))))))),
    (0x4, .force 1 41 (.force 23 20 (.force 13 49 (.force 45 29 (.force 12 14 (.force 60 30 (.fork 28 19 44))))))),
    (0xd9d5f9d3f99159d0, .force 49 13 (.force 57 53 (.fork 41 1 9))),
    (0x222000800002200, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 41 1 33)))))))]
    [10, 19, 58] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15004688000_1000222040101001,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15004688000_1000022040101011,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15004688000_1000022240101001,
     True.intro⟩

public theorem win_2402648000_8040004020421 : Winning 26 0x2402648000 0x8040004020421 :=
  nodePacked 58 1 false
    [(0xeae0d9d8f9987056, .force 7 52 (.force 3 11 (.force 33 48 (.fork 41 45 60)))),
    (0x1001000200010008, .force 19 28 (.force 52 7 (.force 20 23 (.force 4 36 (.force 55 38 (.force 54 53 (.fork 50 2 62))))))),
    (0x116220100000b80, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 48 53 (.fork 3 33 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402648000_408040004020021 : Winning 26 0x2402648000 0x408040004020021 :=
  nodePacked 10 1 false
    [(0x7000200007156, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 3 43 (.fork 7 11 52)))))),
    (0xfbf0fbd9f9990a88, .force 13 49 (.force 14 12 (.fork 2 6 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2404201030_8021444020000000 : Winning 26 0x2404201030 0x8021444020000000 :=
  nodePacked 58 0 false
    [(0xf07, .force 16 31 (.force 7 6 (.force 22 52 (.force 20 23 (.force 28 24 (.force 18 30 (.fork 19 17 25))))))),
    (0xc8, .force 0 8 (.force 16 31 (.force 15 10 (.force 51 17 (.force 27 39 (.force 25 24 (.fork 13 14 49))))))),
    (0x73debb9bd9df2000, .force 6 7 (.force 3 9 (.force 0 8 (.force 2 1 (.fork 10 14 15))))),
    (0x80000000200c000, .force 8 0 (.force 6 7 (.force 9 3 (.force 11 10 (.force 1 13 (.fork 41 56 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2404284004_4000444040400040 : Winning 26 0x2404284004 0x4000444040400040 :=
  nodePacked 54 0 false
    [(0xbfbbbb9b3b90bfbb, .force 18 50 (.fork 16 17 31)),
    (0x4000080070000, .force 15 48 (.force 5 53 (.force 13 12 (.force 0 10 (.fork 1 3 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2404318000_9008080020081 : Winning 26 0x2404318000 0x9008080020081 :=
  nodePacked 38 1 false
    [(0x4080000a, .force 55 4 (.force 42 46 (.force 58 10 (.force 50 14 (.force 62 54 (.fork 2 18 22)))))),
    (0x444044, .force 24 28 (.force 25 27 (.force 42 46 (.force 10 58 (.force 8 59 (.force 11 9 (.fork 56 40 41))))))),
    (0xff72ff1b3b083b30, .force 50 14 (.force 18 2 (.fork 22 23 30))),
    (0x80000000000400, .force 23 22 (.force 24 28 (.force 25 27 (.force 42 46 (.force 32 47 (.force 35 33 (.force 44 41 (.force 40 36 (.fork 8 56 59)))))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6202c81000_b001010040018,
     True.intro⟩

public theorem win_2404408011_1011444000200000 : Winning 26 0x2404408011 0x1011444000200000 :=
  nodePacked 56 1 false
    [(0xeeeeb99bfb9f3302, .force 5 10 (.force 7 6 (.fork 11 3 41))),
    (0x20000004cec, .force 51 17 (.force 27 39 (.force 8 12 (.fork 24 25 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406200011_440000280a8 : Winning 26 0x2406200011 0x440000280a8 :=
  nodePacked 11 1 false
    [(0xf0fff99bf9dd6046, .force 41 56 (.force 9 57 (.fork 8 10 12))),
    (0x1100, .force 41 56 (.force 33 45 (.force 32 35 (.fork 16 31 48)))),
    (0xf00020000000600, .force 12 8 (.force 16 31 (.force 48 32 (.fork 24 27 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406200011_44000028828 : Winning 26 0x2406200011 0x44000028828 :=
  nodePacked 7 1 false
    [(0xffeffb9b60047746, .force 27 24 (.force 22 52 (.force 19 28 (.fork 23 20 31)))),
    (0x88010000, .force 12 8 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 28 19 44))))),
    (0x10000010d80000, .force 12 8 (.force 16 31 (.force 48 32 (.fork 24 27 36)))),
    (0x1000000, .force 22 52 (.force 20 23 (.force 60 40 (.force 28 19 (.fork 12 8 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406200021_421444000000400 : Winning 26 0x2406200021 0x421444000000400 :=
  nodePacked 63 1 false
    [(0x7bd6bb9bd9ddfbde, .fork 17 29 51),
    (0x20000, .force 31 16 (.force 13 49 (.force 1 9 (.force 3 2 (.force 23 43 (.fork 27 19 24)))))),
    (0x20000000, .force 16 31 (.force 24 27 (.force 28 20 (.force 19 22 (.fork 17 18 51))))),
    (0x8000000000000, .force 16 31 (.force 24 27 (.force 28 20 (.force 19 22 (.fork 17 18 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406200021_8021444000000400 : Winning 26 0x2406200021 0x8021444000000400 :=
  nodePacked 58 1 false
    [(0x7bd6bb9bd9ddebde, .fork 17 29 51),
    (0x8000000001000, .force 29 17 (.force 31 16 (.force 28 30 (.force 19 22 (.fork 27 23 24))))),
    (0x20000, .force 16 31 (.force 24 27 (.force 20 28 (.force 40 60 (.force 56 8 (.force 57 59 (.fork 41 9 11)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_700c401200_248028003008000,
     True.intro⟩

public theorem win_2406222000_2444020001002 : Winning 26 0x2406222000 0x2444020001002 :=
  nodePacked 63 0 false
    [(0x7bdcbb9bd9dd4fdd, .force 53 5 (.fork 48 15 58)),
    (0x421000000008020, .force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406222000_8002444020000002 : Winning 26 0x2406222000 0x8002444020000002 :=
  nodePacked 12 0 false
    [(0x7ffcbb9bd9dd0ffd, .fork 15 14 48),
    (0x4000, .force 27 24 (.force 51 0 (.fork 15 39 48))),
    (0x8000, .force 0 51 (.force 4 8 (.force 5 53 (.force 7 6 (.force 22 52 (.force 18 30 (.fork 16 19 31))))))),
    (0x1000000000000, .force 27 24 (.force 51 0 (.fork 15 14 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400011_111444000010000 : Winning 26 0x2406400011 0x111444000010000 :=
  nodePacked 60 1 false
    [(0xeeeeaa9be8b6eeee, .force 12 8 (.fork 28 19 44)),
    (0x110011081100, .force 18 30 (.force 2 50 (.fork 3 1 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400011_1011444000010000 : Winning 26 0x2406400011 0x1011444000010000 :=
  nodePacked 56 1 false
    [(0xeeeeba9bf0beeeee, .force 24 27 (.fork 8 12 40)),
    (0x10009001100, .force 41 11 (.force 17 51 (.force 49 13 (.fork 33 1 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400041_1444000200018 : Winning 26 0x2406400041 0x1444000200018 :=
  nodePacked 55 1 false
    [(0xbf76bb9b0990bfa6, .force 18 30 (.force 19 28 (.fork 17 16 51))),
    (0x40000000f0094000, .force 51 17 (.force 27 24 (.force 39 15 (.fork 7 23 52)))),
    (0x8000000020000, .force 19 28 (.force 7 52 (.force 23 39 (.fork 27 24 31))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220208_200020002488021,
     True.intro⟩

public theorem win_2406400041_1444000240008 : Winning 26 0x2406400041 0x1444000240008 :=
  nodePacked 33 1 false
    [(0xa000000022002, .force 24 27 (.force 7 52 (.force 4 5 (.force 41 45 (.force 56 11 (.fork 8 12 40)))))),
    (0xff74bb99f999dfa4, .force 49 13 (.fork 17 1 51))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606400041_1444000240018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606400041_81444000240008,
     True.intro⟩

public theorem win_2406400041_81444000200008 : Winning 26 0x2406400041 0x81444000200008 :=
  nodePacked 4 1 false
    [(0xff6ebb99f99bff06, .fork 7 5 52),
    (0x100002000000a0, .force 18 30 (.force 19 28 (.fork 17 16 51)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400051_81444000240008,
     True.intro⟩

public theorem win_2406400401_8000444000200030 : Winning 26 0x2406400401 0x8000444000200030 :=
  nodePacked 55 1 false
    [(0xf00000002a242, .force 7 52 (.force 23 39 (.force 27 24 (.fork 19 28 31)))),
    (0x7f70bb9bd99d490c, .force 51 17 (.force 49 13 (.fork 48 15 50)))]
    [7, 12, 29] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200208_12000200024d0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200208_12080200024c0000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214200208_12400200024c0000,
     True.intro⟩

public theorem win_2406400401_8000444000201020 : Winning 26 0x2406400401 0x8000444000201020 :=
  nodePacked 29 1 false
    [(0x7f7fbb9b0993ebce, .force 28 19 (.fork 30 18 31)),
    (0xd00c0000, .force 27 24 (.force 51 17 (.fork 15 39 48)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426400401_8000444000201030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426400401_8080444000201020,
     True.intro⟩

public theorem win_2406400401_8000444020200020 : Winning 26 0x2406400401 0x8000444020200020 :=
  nodePacked 12 1 false
    [(0x7ffcbb9bd99f0ace, .force 4 8 (.force 13 49 (.fork 15 14 48))),
    (0x300000000e100, .force 17 51 (.force 19 28 (.fork 18 16 30)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406401401_8000444020200030,
     True.intro⟩

public theorem win_2406400401_8080444000200020 : Winning 26 0x2406400401 0x8080444000200020 :=
  nodePacked 4 1 false
    [(0x7f76bb1bd09d6bce, .force 51 17 (.force 27 24 (.fork 15 39 48))),
    (0x1008029028000, .force 12 8 (.force 18 30 (.force 2 50 (.force 3 1 (.fork 6 9 14)))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400411_8080444000201020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400411_8088444000200020,
     True.intro⟩

public theorem win_2406400410_80444000200021 : Winning 26 0x2406400410 0x80444000200021 :=
  nodePacked 63 1 false
    [(0x7f6fbb0be006fb4e, .force 52 7 (.force 28 19 (.force 20 36 (.fork 24 16 27)))),
    (0x10009019990080, .force 18 30 (.force 50 2 (.force 49 13 (.fork 48 15 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406400410_8080444000200020 : Winning 26 0x2406400410 0x8080444000200020 :=
  nodePacked 0 1 false
    [(0x7f76bb1bd09d6bce, .force 51 17 (.force 27 24 (.fork 15 39 48))),
    (0x1008029028000, .force 12 8 (.force 18 30 (.force 2 50 (.force 3 1 (.fork 6 9 14)))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400411_8080444000201020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400411_8088444000200020,
     True.intro⟩

public theorem win_2406600040_8004000021091 : Winning 26 0x2406600040 0x8004000021091 :=
  nodePacked 8 1 false
    [(0x3377fb9bf99daa2a, .force 42 59 (.force 2 62 (.fork 10 14 58))),
    (0xcc80040000004404, .force 16 31 (.force 28 19 (.fork 20 23 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406600040_8004000021181 : Winning 26 0x2406600040 0x8004000021181 :=
  nodePacked 4 1 false
    [(0xfff7ff936004ee26, .force 16 31 (.force 28 19 (.fork 20 23 24))),
    (0x899990008, .force 18 30 (.force 2 50 (.force 42 62 (.fork 10 14 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2406c00004_40080000100a0009 : Winning 26 0x2406c00004 0x40080000100a0009 :=
  nodePacked 35 1 false
    [(0xbff3ffd3a931fff2, .fork 18 30 50),
    (0x4000040000000, .force 7 52 (.force 32 33 (.force 47 42 (.fork 39 43 55))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c06c00004_40080000100e0009,
     True.intro⟩

public theorem win_2406c00004_4008000810020009 : Winning 26 0x2406c00004 0x4008000810020009 :=
  nodePacked 19 1 false
    [(0xbff3ffd3a931fff2, .fork 18 30 50),
    (0x4000040040000, .fork 27 24 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_2407201000_44d008008000 : Winning 26 0x2407201000 0x44d008008000 :=
  nodePacked 51 0 false
    [(0x20020001, .force 13 49 (.force 16 31 (.force 28 20 (.force 60 44 (.force 57 54 (.force 41 9 (.fork 22 3 19))))))),
    (0xfff7bb0bd0dd6ffe, .fork 17 0 29)]
    [] (by decide +kernel)
    True.intro

public theorem win_2407201000_8445008008000 : Winning 26 0x2407201000 0x8445008008000 :=
  nodePacked 39 0 false
    [(0x7ff73b0b00806fff, .force 17 29 (.force 16 31 (.force 19 18 (.fork 28 20 22)))),
    (0x80008000d05d0000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x20000, .force 16 31 (.force 5 53 (.force 20 28 (.force 23 22 (.force 7 55 (.force 6 4 (.force 9 3 (.fork 13 1 49)))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 6 3 (.force 7 4 (.force 23 55 (.fork 22 20 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240a601000_8020004820801 : Winning 26 0x240a601000 0x8020004820801 :=
  nodePacked 56 1 false
    [(0xeee6ed93e110e776, .force 28 19 (.force 60 44 (.fork 52 7 48))),
    (0x10011008100d0008, .force 53 5 (.force 49 13 (.force 57 61 (.force 59 58 (.force 42 8 (.force 38 46 (.force 54 6 (.fork 52 7 55)))))))),
    (0x10000000000080, .force 53 5 (.force 49 13 (.force 57 61 (.force 59 58 (.force 28 19 (.force 44 60 (.force 42 8 (.force 46 38 (.fork 47 32 45))))))))),
    (0x4000000000, .force 52 7 (.force 28 19 (.fork 60 44 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_240a601000_108020004820001 : Winning 26 0x240a601000 0x108020004820001 :=
  nodePacked 11 1 false
    [(0x100700020000e002, .force 5 53 (.force 19 28 (.force 59 43 (.force 42 8 (.force 38 46 (.force 4 55 (.fork 6 7 54))))))),
    (0xeee0fdd9f11d0774, .force 7 52 (.force 13 49 (.fork 15 3 14))),
    (0x8, .force 13 49 (.force 5 53 (.force 7 52 (.force 6 4 (.force 14 15 (.force 2 10 (.force 42 62 (.fork 38 46 54)))))))),
    (0x10000000000080, .force 5 53 (.force 13 49 (.force 14 15 (.force 59 43 (.force 42 8 (.force 46 38 (.fork 62 2 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2412019000_444081880000 : Winning 26 0x2412019000 0x444081880000 :=
  nodePacked 27 0 false
    [(0xfffdbb9b64760fff, .fork 13 14 49),
    (0x2000000006000, .force 51 39 (.force 0 17 (.fork 48 26 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2412019000_444089080000 : Winning 26 0x2412019000 0x444089080000 :=
  nodePacked 23 0 false
    [(0xfffdbb9b64760fff, .fork 13 14 49),
    (0x2000000002000, .force 60 44 (.force 45 30 (.force 41 33 (.force 9 57 (.fork 3 6 22))))),
    (0x4000, .force 49 13 (.force 48 26 (.force 50 51 (.force 18 2 (.force 32 0 (.fork 33 3 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2414200044_4040444000404000 : Winning 26 0x2414200044 0x4040444000404000 :=
  nodePacked 30 0 false
    [(0xbfbbbb9b0b9abfbb, .force 50 18 (.fork 31 16 29)),
    (0xa0050000, .force 5 53 (.force 7 4 (.force 15 48 (.force 0 10 (.fork 3 1 11)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200044_4044444000404000,
     True.intro⟩

public theorem win_2414200044_4044444000400000 : Winning 26 0x2414200044 0x4044444000400000 :=
  nodePacked 58 0 false
    [(0x3b9abb9bab9f3f9b, .force 48 15 (.fork 53 5 63)),
    (0x8020000040000020, .force 14 10 (.force 16 31 (.force 24 20 (.force 25 27 (.force 29 17 (.force 13 49 (.fork 15 12 48))))))),
    (0x1000000008000, .force 16 31 (.force 24 20 (.force 25 27 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 0 3 51)))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_603c100004_82eb0000,
     True.intro⟩

public theorem win_2414204004_4000444040400040 : Winning 26 0x2414204004 0x4000444040400040 :=
  nodePacked 54 0 false
    [(0xbfbbbb9b0000bfbb, .force 16 31 (.force 24 20 (.force 18 50 (.force 25 27 (.fork 17 19 29))))),
    (0x40000ab9b0000, .force 5 53 (.force 15 48 (.force 0 10 (.force 1 3 (.fork 13 9 12))))),
    (0x40000, .force 16 31 (.force 24 20 (.force 25 27 (.force 13 49 (.fork 15 12 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2424201100_888444002000000 : Winning 26 0x2424201100 0x888444002000000 :=
  nodePacked 63 0 false
    [(0x7356bb9bd9df6edf, .force 53 5 (.fork 48 15 58)),
    (0x421000000008020, .force 31 16 (.force 30 28 (.force 0 4 (.force 22 18 (.force 20 23 (.force 60 40 (.force 61 62 (.fork 41 1 3))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2424201100_8808444002000000 : Winning 26 0x2424201100 0x8808444002000000 :=
  nodePacked 55 0 false
    [(0x421000000008431, .force 31 16 (.force 30 28 (.force 22 18 (.force 7 52 (.fork 23 20 39))))),
    (0x7356bb9bd9df6ace, .force 5 53 (.force 0 4 (.fork 15 10 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426000011_8088444000200000 : Winning 26 0x2426000011 0x8088444000200000 :=
  nodePacked 59 1 false
    [(0x7776bb0bd0df6eee, .force 24 27 (.force 12 8 (.fork 48 15 36))),
    (0x9009009100, .force 13 49 (.force 45 61 (.force 41 33 (.force 56 11 (.fork 57 9 58))))),
    (0x1000000000000, .force 24 27 (.force 8 12 (.force 56 40 (.force 41 11 (.fork 57 9 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426400020_8000018028401 : Winning 26 0x2426400020 0x8000018028401 :=
  nodePacked 39 1 false
    [(0xff07ff5bc10d7b5e, .force 7 52 (.force 21 53 (.fork 23 20 55))),
    (0xf0000000b00080, .force 18 30 (.force 38 36 (.fork 50 2 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426400400_8000018028021 : Winning 26 0x2426400400 0x8000018028021 :=
  nodePacked 39 1 false
    [(0xffb0ff0bc1bd3b9a, .force 38 36 (.force 14 50 (.fork 6 2 54))),
    (0x47005000004044, .force 7 52 (.force 42 58 (.force 8 59 (.force 11 9 (.force 32 47 (.force 33 35 (.fork 41 45 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2426404000_800001002a021 : Winning 26 0x2426404000 0x800001002a021 :=
  nodePacked 10 1 false
    [(0xfbf3bb1bc1bd19dc, .force 42 58 (.fork 38 46 50)),
    (0x4404000000000, .force 42 58 (.fork 2 6 62)),
    (0x400048000000000, .force 27 24 (.force 18 30 (.fork 50 2 38)))]
    [1, 9, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404400_800001002a023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404400_800001002a221,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404400_800001802a021,
     True.intro⟩

public theorem win_2426404000_800001002a401 : Winning 26 0x2426404000 0x800001002a401 :=
  nodePacked 5 1 false
    [(0xfff3ff1b81b91bda, .force 50 38 (.fork 18 2 30)),
    (0x8040040004, .force 27 24 (.force 7 52 (.force 38 50 (.fork 6 4 54)))),
    (0x4004000000000, .force 21 53 (.force 20 23 (.force 30 18 (.force 46 62 (.force 12 63 (.force 52 7 (.force 36 4 (.fork 24 27 48))))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2426404020_800001802a401,
     True.intro⟩

public theorem win_2426404000_800001802a001 : Winning 26 0x2426404000 0x800001802a001 :=
  nodePacked 39 1 false
    [(0xfff3ff0bc1bd1bde, .fork 38 36 50),
    (0x4005000000000, .force 30 18 (.force 62 46 (.force 42 2 (.force 10 58 (.force 8 59 (.force 11 9 (.force 32 47 (.force 33 35 (.fork 41 45 56)))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246202000_1000081045048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5246202000_1000081045208,
     True.intro⟩

public theorem win_2426600000_8088000040020081 : Winning 26 0x2426600000 0x8088000040020081 :=
  nodePacked 59 1 false
    [(0x6777fedb0004ff7e, .force 23 20 (.force 19 28 (.fork 27 24 31))),
    (0x1000010099190000, .force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_14006e00002_100400000814000d,
     True.intro⟩

public theorem win_2426600000_8808000040020081 : Winning 26 0x2426600000 0x8808000040020081 :=
  nodePacked 55 1 false
    [(0x7777ffdb0004ff7e, .force 19 28 (.force 27 24 (.fork 23 20 31))),
    (0x99990000, .force 53 5 (.force 54 52 (.fork 38 4 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2442604000_444004009400 : Winning 26 0x2442604000 0x444004009400 :=
  nodePacked 58 0 false
    [(0x90080001, .force 5 53 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))),
    (0xfbffbb9b09952bde, .force 29 17 (.fork 28 19 31)),
    (0x20000, .force 5 53 (.force 52 7 (.force 28 19 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 31 45)))))))]
    [5, 29] (by decide +kernel)
    ⟨transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_26018340000_1000200047401000,
     transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_26018340000_1000001047401000,
     True.intro⟩

public theorem win_2442604000_444024009000 : Winning 26 0x2442604000 0x444024009000 :=
  nodePacked 63 0 false
    [(0x7222000000002223, .force 7 52 (.force 23 20 (.force 3 43 (.force 55 39 (.force 51 59 (.fork 19 28 35)))))),
    (0x9ddb99b999f09d4, .force 53 5 (.force 49 13 (.force 61 57 (.force 60 62 (.fork 41 1 3))))),
    (0x20000000008, .force 7 52 (.force 23 20 (.force 55 39 (.force 51 59 (.force 49 13 (.force 53 5 (.fork 48 50 58)))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26001a88000_800800e440008,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26001a88000_800804e400008,
     True.intro⟩

public theorem win_2442604000_400444004009000 : Winning 26 0x2442604000 0x400444004009000 :=
  nodePacked 10 0 false
    [(0xfbffbb9b09952bff, .force 29 17 (.fork 28 19 31)),
    (0x900a0000, .force 6 2 (.force 7 52 (.fork 5 4 53)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2442604400_400444024009000,
     True.intro⟩

public theorem win_2444280004_4000444000404040 : Winning 26 0x2444280004 0x4000444000404040 :=
  nodePacked 54 0 false
    [(0xbfbfbb9b0004bfbb, .force 31 16 (.force 27 23 (.force 25 24 (.fork 29 17 28)))),
    (0xbb930000, .force 15 48 (.force 5 53 (.force 45 60 (.force 41 33 (.force 0 10 (.fork 1 3 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2444280004_4040444000404000 : Winning 26 0x2444280004 0x4040444000404000 :=
  nodePacked 6 0 false
    [(0xbfbbbb9b0000bfbb, .force 50 18 (.force 31 16 (.force 27 23 (.force 25 24 (.fork 29 17 28))))),
    (0xbb970000, .force 5 53 (.force 7 4 (.force 15 48 (.force 0 10 (.fork 3 1 11)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2444280044_4044444000404000,
     True.intro⟩

public theorem win_2454200004_4000444000404040 : Winning 26 0x2454200004 0x4000444000404040 :=
  nodePacked 54 0 false
    [(0xbfbfbb9b0b9ebfbb, .fork 31 16 29),
    (0xa0010000, .force 15 48 (.force 60 45 (.force 51 57 (.force 0 17 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2454200004_4000444000410040 : Winning 26 0x2454200004 0x4000444000410040 :=
  nodePacked 54 0 false
    [(0x11000000008001, .force 29 31 (.force 5 53 (.force 25 17 (.force 24 27 (.force 13 49 (.force 61 45 (.fork 1 9 41))))))),
    (0x31002203a000200a, .force 50 18 (.force 53 5 (.force 55 52 (.force 48 15 (.force 51 49 (.fork 63 58 59)))))),
    (0x8eae99980b9e5fb0, .force 29 31 (.force 15 48 (.force 45 60 (.force 61 13 (.fork 41 1 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2454200004_4040444000404000 : Winning 26 0x2454200004 0x4040444000404000 :=
  nodePacked 6 0 false
    [(0xbfbbbb9b0b9abfbb, .force 50 18 (.fork 31 16 29)),
    (0xa0050000, .force 5 53 (.force 7 4 (.force 15 48 (.force 0 10 (.fork 3 1 11)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200044_4044444000404000,
     True.intro⟩

public theorem win_2454200004_4040444000410000 : Winning 26 0x2454200004 0x4040444000410000 :=
  nodePacked 6 0 false
    [(0x420000100004421, .force 50 18 (.force 29 31 (.force 48 15 (.force 49 51 (.fork 25 13 17))))),
    (0xbb9abb9aab9e3b9a, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 5 53 (.force 29 31 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200044_4044444000410000,
     True.intro⟩

end TicTacToe.Qubic
