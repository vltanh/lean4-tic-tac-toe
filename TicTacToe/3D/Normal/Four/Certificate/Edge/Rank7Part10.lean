module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_502403002_200044e000000200 : Winning 26 0x502403002 0x200044e000000200 :=
  nodePacked 36 0 false
    [(0xcfffaa0aedb7cdfd, .force 28 19 (.fork 44 40 60)),
    (0x1000110000080000, .force 48 24 (.force 0 16 (.force 3 2 (.fork 33 18 35)))),
    (0x10000000, .force 33 35 (.force 48 24 (.force 3 18 (.fork 0 2 16))))]
    [] (by decide +kernel)
    True.intro

public theorem win_502c40008_d0000000b0001 : Winning 26 0x502c40008 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xb730030000300202, .force 37 13 (.force 42 47 (.force 46 38 (.force 62 2 (.fork 30 14 26))))),
    (0x48c0fcfafd00fdf4, .force 41 60 (.force 57 9 (.force 61 53 (.fork 21 1 20))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504001089_47000010c00 : Winning 26 0x504001089 0x47000010c00 :=
  nodePacked 39 1 false
    [(0xff67fb00fbc0e266, .force 8 4 (.force 51 17 (.fork 35 19 33))),
    (0x90000000340110, .force 9 6 (.force 35 33 (.fork 51 17 19))),
    (0x8000a000a0000, .force 2 1 (.force 4 8 (.force 9 6 (.force 18 50 (.force 23 55 (.force 22 30 (.force 20 21 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504001089_4e000010c00 : Winning 26 0x504001089 0x4e000010c00 :=
  nodePacked 36 1 false
    [(0xfe7eea0afadee266, .force 8 4 (.force 24 48 (.fork 40 44 56))),
    (0x181110001200110, .force 9 6 (.force 51 17 (.fork 35 19 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504001089_447000000c00 : Winning 26 0x504001089 0x447000000c00 :=
  nodePacked 39 1 false
    [(0xfff7bb00fbf5e076, .force 51 17 (.fork 35 19 33)),
    (0x80000000a0100, .force 9 6 (.force 48 16 (.fork 33 18 35))),
    (0xa00000200, .force 8 4 (.force 2 1 (.force 17 51 (.force 18 50 (.fork 16 19 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504001089_44e000000c00 : Winning 26 0x504001089 0x44e000000c00 :=
  nodePacked 36 1 false
    [(0xffbebb0afabea132, .force 9 6 (.fork 48 16 24)),
    (0x41000001414244, .force 8 4 (.force 35 33 (.fork 51 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504009005_847000004008 : Winning 26 0x504009005 0x847000004008 :=
  nodePacked 39 1 false
    [(0xfff77b0af3fd2ff2, .fork 51 17 27),
    (0x8000008020000, .force 10 5 (.force 8 4 (.force 11 9 (.force 48 16 (.force 56 41 (.force 40 24 (.fork 60 20 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504009005_84e000004008 : Winning 26 0x504009005 0x84e000004008 :=
  nodePacked 36 1 false
    [(0xfffe5900fafe2ff2, .force 35 33 (.fork 48 16 24)),
    (0x1220201010000, .force 4 8 (.force 20 52 (.fork 40 44 60)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504009005_84e800004008,
     True.intro⟩

public theorem win_504009005_4047000004008 : Winning 26 0x504009005 0x4047000004008 :=
  nodePacked 39 1 false
    [(0xfff3fb0af3fd2ff2, .fork 51 17 27),
    (0x8000008020000, .force 10 5 (.force 8 4 (.force 11 9 (.force 48 16 (.force 56 41 (.force 40 24 (.fork 60 20 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504009005_404e000004008 : Winning 26 0x504009005 0x404e000004008 :=
  nodePacked 36 1 false
    [(0xfffafb0afafe2ff2, .fork 48 16 24),
    (0x1000001010000, .force 40 44 (.force 20 60 (.fork 4 8 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504009201_447000000408 : Winning 26 0x504009201 0x447000000408 :=
  nodePacked 39 1 false
    [(0xfff7bb0af3fd69f6, .fork 51 17 27),
    (0x8000008020000, .force 16 48 (.force 31 21 (.force 47 63 (.fork 35 33 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504009201_44e000000408 : Winning 26 0x504009201 0x44e000000408 :=
  nodePacked 36 1 false
    [(0xfffebb0afafe69f6, .fork 48 16 24),
    (0x1000001010000, .force 4 8 (.force 20 52 (.fork 40 44 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_504081408_b000000070001 : Winning 26 0x504081408 0xb000000070001 :=
  nodePacked 50 1 false
    [(0x4000004246, .force 33 35 (.force 42 58 (.force 37 47 (.force 41 45 (.force 11 56 (.force 7 15 (.fork 22 52 60))))))),
    (0xfff0ffb8fbf0a9b0, .force 14 38 (.fork 6 2 9))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_200a15000a_d4e80000,
     True.intro⟩

public theorem win_504081408_d000000070001 : Winning 26 0x504081408 0xd000000070001 :=
  nodePacked 49 1 false
    [(0x3b90bbbabbb0a9b2, .force 42 58 (.force 38 46 (.force 6 9 (.force 2 14 (.fork 22 54 62))))),
    (0xc460444040404004, .force 33 35 (.force 9 6 (.force 11 8 (.force 41 56 (.force 37 45 (.fork 25 13 57)))))),
    (0x240, .force 42 58 (.force 35 33 (.force 46 38 (.force 63 29 (.force 43 23 (.fork 47 37 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_504408009_1444000000444 : Winning 26 0x504408009 0x1444000000444 :=
  nodePacked 14 1 false
    [(0xfff6bbb0fbb53bb2, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 30 18 (.fork 60 41 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_504408009_1444000004404 : Winning 26 0x504408009 0x1444000004404 :=
  nodePacked 6 1 false
    [(0xeffe99babbbb3bb2, .force 30 18 (.fork 60 41 45)),
    (0x1000220000040000, .force 35 33 (.fork 51 17 19))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_504408049_1444040004404,
     True.intro⟩

public theorem win_506200021_8847000000100 : Winning 26 0x506200021 0x8847000000100 :=
  nodePacked 39 1 false
    [(0xfff67b0a79defede, .fork 16 31 48),
    (0x80010000, .force 17 29 (.force 33 35 (.force 1 49 (.force 9 13 (.fork 41 57 61))))),
    (0x1000000000000, .force 17 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_506200021_884e000000100 : Winning 26 0x506200021 0x884e000000100 :=
  nodePacked 36 1 false
    [(0xfff6590071de7ede, .force 35 33 (.fork 16 31 48)),
    (0x220200008000, .force 27 24 (.fork 16 31 48)),
    (0x1000088010000, .force 15 10 (.force 40 44 (.force 60 20 (.force 45 30 (.force 29 17 (.force 61 13 (.force 41 1 (.force 11 56 (.fork 3 7 22)))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1506200021_884e800000100,
     True.intro⟩

public theorem win_50a440008_d0000000b0001 : Winning 26 0x50a440008 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xfff0fffab0b0fff6, .fork 26 24 30),
    (0x45000000, .force 33 35 (.force 37 13 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600208019_222000401082 : Winning 26 0x600208019 0x222000401082 :=
  nodePacked 52 2 false
    [(0xffe7ddd0ff956f64, .force 51 17 (.fork 35 19 32)),
    (0x80009000a0000, .force 42 63 (.fork 38 46 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_600208019_10222000001082 : Winning 26 0x600208019 0x10222000001082 :=
  nodePacked 22 2 false
    [(0x7fefd1d9ff0f6f64, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 51 17 (.fork 35 19 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_602200209_222002000002022 : Winning 26 0x602200209 0x222002000002022 :=
  nodePacked 61 2 false
    [(0xddd5ffd9ddddddd4, .fork 17 29 51),
    (0x8000020020000, .force 48 18 (.fork 32 16 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_606001009_8222000000700 : Winning 26 0x606001009 0x8222000000700 :=
  nodePacked 11 1 false
    [(0xfff6ddd0f9fae0f6, .force 48 18 (.fork 32 16 35)),
    (0x1000900050000, .force 27 24 (.force 43 59 (.force 63 23 (.force 29 46 (.fork 21 17 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_606001009_8222000000b00 : Winning 26 0x606001009 0x8222000000b00 :=
  nodePacked 10 1 false
    [(0xfff6ddc9f0fbe0f6, .force 48 18 (.fork 24 27 36)),
    (0x1001009040000, .force 2 1 (.force 14 6 (.fork 15 5 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_620209001_20722000000020 : Winning 26 0x620209001 0x20722000000020 :=
  nodePacked 47 1 false
    [(0xffd70d91dddd6fde, .fork 17 25 51),
    (0x8004002020000, .force 35 32 (.fork 63 31 42))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2260018009_200000122e0020,
     True.intro⟩

public theorem win_620209001_20e22000000020 : Winning 26 0x620209001 0x20e22000000020 :=
  nodePacked 44 1 false
    [(0x7bd609d9dddd6fde, .force 42 63 (.fork 17 25 51)),
    (0x8409040002020000, .force 32 35 (.force 40 36 (.fork 60 20 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_900201029_1164400000002 : Winning 26 0x900201029 0x1164400000002 :=
  nodePacked 46 2 false
    [(0xf7fea0b2fddfec04, .force 4 8 (.fork 6 7 9)),
    (0x8000000020003d0, .force 15 10 (.force 63 29 (.force 43 23 (.fork 47 31 39))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2081089028_800000005e400080,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2081089028_800000001e440080,
     True.intro⟩

public theorem win_900201029_1164400000010 : Winning 26 0x900201029 0x1164400000010 :=
  nodePacked 46 1 false
    [(0x40000000402246, .force 15 10 (.force 63 29 (.force 43 23 (.fork 47 31 39)))),
    (0xffbea0b2ff9fcd80, .force 9 6 (.fork 1 2 13))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2081089028_800000005e402000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2081089028_800000001e442000,
     True.intro⟩

public theorem win_900201029_1174000000002 : Winning 26 0x900201029 0x1174000000002 :=
  nodePacked 43 2 false
    [(0xfff4c090ffd5efd4, .force 34 33 (.fork 51 17 19)),
    (0xa2022000a0000, .force 6 9 (.fork 4 7 8))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20800c9028_800000005e400080,
     True.intro⟩

public theorem win_900201029_1174000000010 : Winning 26 0x900201029 0x1174000000010 :=
  nodePacked 43 1 false
    [(0xfff6c090ffd5efc6, .force 34 33 (.fork 51 17 19)),
    (0x82022000a0000, .force 9 6 (.fork 1 2 13))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20800c9028_800000005e402000,
     True.intro⟩

public theorem win_900201029_11e4000000002 : Winning 26 0x900201029 0x11e4000000002 :=
  nodePacked 40 2 false
    [(0xfff4c090ffd5efd4, .force 34 33 (.fork 51 17 19)),
    (0xa2022000a0000, .force 6 9 (.fork 4 7 8))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2098009028_8000000047482000,
     True.intro⟩

public theorem win_900201029_11e4000000010 : Winning 26 0x900201029 0x11e4000000010 :=
  nodePacked 40 1 false
    [(0xfff6c090ffd5efc6, .force 34 33 (.fork 51 17 19)),
    (0x82022000a0000, .force 1 2 (.fork 9 6 13))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2098009028_8000000047480080,
     True.intro⟩

public theorem win_90020a009_2842002000120 : Winning 26 0x90020a009 0x2842002000120 :=
  nodePacked 59 1 false
    [(0xf7fc7bd0fdda5ed6, .force 48 16 (.fork 33 18 34)),
    (0x1000600050000, .force 51 19 (.force 27 39 (.fork 11 7 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_90020a009_802842002000020 : Winning 26 0x90020a009 0x802842002000020 :=
  nodePacked 8 1 false
    [(0xf7fd7bd6fddf0ec6, .fork 12 4 14),
    (0x5010, .force 48 16 (.fork 33 18 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_120020900c_e000060022 : Winning 26 0x120020900c 0xe000060022 :=
  nodePacked 16 0 false
    [(0xeffa0d050ac80fd1, .force 13 14 (.force 24 48 (.force 28 20 (.force 60 44 (.force 30 45 (.fork 31 26 29)))))),
    (0xe008e4006000, .force 9 6 (.force 7 11 (.force 24 48 (.force 20 28 (.force 4 52 (.force 0 8 (.force 22 23 (.fork 42 62 63)))))))),
    (0x1005120011100000, .force 9 6 (.force 14 13 (.force 31 26 (.force 63 47 (.force 42 0 (.force 46 29 (.fork 62 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120020900c_100e000020022 : Winning 26 0x120020900c 0x100e000020022 :=
  nodePacked 22 0 false
    [(0x900201, .force 13 14 (.force 60 41 (.force 45 30 (.force 61 29 (.fork 62 42 63))))),
    (0x3ffef30dff0d4dd0, .force 23 20 (.force 42 62 (.fork 63 0 43))),
    (0xc0000c0000002000, .force 9 6 (.force 20 23 (.force 4 52 (.force 0 8 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1200409018_226800000081 : Winning 26 0x1200409018 0x226800000081 :=
  nodePacked 44 1 false
    [(0xfffecd85febb6f66, .fork 48 18 24),
    (0x1000001040000, .force 6 9 (.force 14 13 (.force 2 10 (.force 60 28 (.force 62 42 (.force 46 30 (.fork 63 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1200409018_326000000081 : Winning 26 0x1200409018 0x326000000081 :=
  nodePacked 35 1 false
    [(0xfffe0d85febb6f66, .fork 48 18 24),
    (0x1000001040000, .force 19 51 (.force 20 52 (.force 23 21 (.force 31 27 (.fork 63 43 47)))))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a00409018_726000000081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a00409018_b26000000081,
     True.intro⟩

public theorem win_120440004c_2e800040800 : Winning 26 0x120440004c 0x2e800040800 :=
  nodePacked 44 0 false
    [(0xbbff6105fbbbb3b3, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 0 1 (.force 12 9 (.force 8 4 (.force 24 48 (.fork 40 32 56)))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a06001300_726001004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a06001300_b26001004000,
     True.intro⟩

public theorem win_120440004c_12e000040800 : Winning 26 0x120440004c 0x12e000040800 :=
  nodePacked 35 0 false
    [(0xbbffe905fbbbb3b3, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 0 1 (.force 51 19 (.fork 34 17 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1206400048_102e000080800 : Winning 26 0x1206400048 0x102e000080800 :=
  nodePacked 42 0 false
    [(0xbbfee905f9b7b3b3, .force 2 62 (.fork 10 14 58)),
    (0x4, .force 8 59 (.force 12 9 (.force 0 4 (.force 21 63 (.force 20 23 (.force 40 60 (.fork 24 27 56))))))),
    (0x400000000004400, .force 8 59 (.force 12 9 (.force 0 4 (.fork 2 1 62)))),
    (0x4000000000000000, .force 8 59 (.force 10 58 (.force 12 9 (.force 0 4 (.fork 2 1 14)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5204601200_222012006008,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5204601200_2222012004008,
     True.intro⟩

public theorem win_1206400048_102e010000800 : Winning 26 0x1206400048 0x102e010000800 :=
  nodePacked 42 0 false
    [(0xbbfee905e9bfb3b3, .force 2 62 (.fork 10 14 58)),
    (0x4, .force 8 59 (.force 12 9 (.force 0 4 (.force 21 63 (.force 20 23 (.force 40 60 (.fork 24 27 56))))))),
    (0x400000000004400, .force 2 62 (.force 0 1 (.force 8 59 (.fork 12 4 9)))),
    (0x4000000000000000, .force 8 59 (.force 10 58 (.force 12 9 (.force 0 4 (.fork 2 1 14)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5204601200_4222012002008,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5204601200_6222012000008,
     True.intro⟩

public theorem win_1206400048_102e800000800 : Winning 26 0x1206400048 0x102e800000800 :=
  nodePacked 44 0 false
    [(0xeffe6505e9b7e5b7, .force 28 19 (.fork 12 9 60)),
    (0x1000000000001200, .force 18 30 (.force 27 24 (.force 19 28 (.force 16 17 (.fork 31 21 23))))),
    (0x10080000, .force 24 27 (.force 40 32 (.force 8 56 (.force 12 9 (.force 0 4 (.force 2 1 (.fork 42 59 62)))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a06401200_1726000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a06401200_1b26000004000,
     True.intro⟩

public theorem win_1206400048_112e000000800 : Winning 26 0x1206400048 0x112e000000800 :=
  nodePacked 35 0 false
    [(0xfff6ed05e9b7f7b7, .fork 19 28 51),
    (0x10080000, .force 18 30 (.force 34 32 (.force 2 50 (.force 10 14 (.fork 42 58 62))))),
    (0x8000000000000, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120a610000_1000001141048 : Winning 26 0x120a610000 0x1000001141048 :=
  nodePacked 9 0 false
    [(0xeffeefed6002edb7, .force 19 28 (.fork 31 23 26)),
    (0x1000100094880000, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_120a610000_1000001141208 : Winning 26 0x120a610000 0x1000001141208 :=
  nodePacked 6 0 false
    [(0xeffeefed6002edb7, .force 19 28 (.fork 31 23 26)),
    (0x1000100094880000, .force 38 54 (.force 4 55 (.force 37 39 (.fork 7 5 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c600200_1000001141048 : Winning 26 0x120c600200 0x1000001141048 :=
  nodePacked 28 0 false
    [(0x180810001, .force 25 19 (.force 17 29 (.force 41 57 (.fork 1 49 61)))),
    (0xfffeffec6002edb6, .force 31 16 (.fork 19 23 25))]
    [19, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600200_10000011c1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600200_1000003141048,
     True.intro⟩

public theorem win_120c600200_1000001841048 : Winning 26 0x120c600200 0x1000001841048 :=
  nodePacked 37 0 false
    [(0x5bded5cdf21bcd95, .force 5 53 (.force 41 45 (.fork 1 13 61))),
    (0x2420220000002022, .force 52 7 (.force 4 20 (.fork 38 39 55)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_320c600200_1080001841048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_320c600200_8001000001841048,
     True.intro⟩

public theorem win_120c608000_1000041041048 : Winning 26 0x120c608000 0x1000041041048 :=
  nodePacked 9 0 false
    [(0xfffeffed22026db7, .force 23 20 (.fork 31 16 19)),
    (0x90090000, .force 20 23 (.force 4 52 (.force 38 55 (.fork 39 37 51)))),
    (0x800000, .force 31 16 (.force 63 47 (.force 0 42 (.force 5 10 (.force 37 53 (.fork 39 38 51))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c608200_1000041141048,
     True.intro⟩

public theorem win_120c608000_1000041041208 : Winning 26 0x120c608000 0x1000041041208 :=
  nodePacked 6 0 false
    [(0xffb6ff0db29b6db7, .force 38 54 (.fork 39 37 51)),
    (0x4800e000000000, .force 23 20 (.fork 31 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_121c600000_1000001141048 : Winning 26 0x121c600000 0x1000001141048 :=
  nodePacked 9 0 false
    [(0x180810001, .force 25 19 (.force 17 29 (.force 41 57 (.fork 1 49 61)))),
    (0xfffeffec6002edb6, .force 31 16 (.fork 19 23 25))]
    [19, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600200_10000011c1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c600200_1000003141048,
     True.intro⟩

public theorem win_121c600000_1000001141208 : Winning 26 0x121c600000 0x1000001141208 :=
  nodePacked 6 0 false
    [(0x182890001, .force 38 54 (.force 4 55 (.force 37 39 (.fork 7 5 52)))),
    (0xfffeffec6002edb6, .force 31 16 (.fork 19 23 25))]
    [] (by decide +kernel)
    True.intro

public theorem win_121c600000_10000011c1008 : Winning 26 0x121c600000 0x10000011c1008 :=
  nodePacked 17 0 false
    [(0x1c2010001, .force 1 49 (.force 41 61 (.force 37 45 (.force 7 52 (.force 38 39 (.force 4 55 (.fork 5 6 53))))))),
    (0xfff6ffe40080edb6, .force 31 16 (.fork 29 25 30)),
    (0x20000000, .force 1 49 (.force 41 61 (.force 11 56 (.force 43 59 (.force 40 42 (.force 32 44 (.force 35 34 (.force 39 47 (.fork 37 38 45)))))))))]
    [6, 9, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c620000_10000011c1048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c620000_10000011c1208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c620000_10008011c1008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_121c620000_90000011c1008,
     True.intro⟩

public theorem win_121c600000_1000003141008 : Winning 26 0x121c600000 0x1000003141008 :=
  nodePacked 38 0 false
    [(0xff0eff0de08bef07, .force 6 54 (.force 4 55 (.force 7 5 (.fork 37 39 52)))),
    (0x8000a000000090, .force 6 54 (.force 14 50 (.force 2 10 (.force 31 16 (.force 19 23 (.force 30 29 (.fork 62 42 46))))))),
    (0x70000000000020, .force 31 16 (.force 39 37 (.force 55 4 (.fork 23 7 19))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_521c600000_1000003141048,
     True.intro⟩

public theorem win_1402001019_446100000102 : Winning 26 0x1402001019 0x446100000102 :=
  nodePacked 47 2 false
    [(0xedaf388afdafec24, .force 9 6 (.force 41 57 (.force 20 52 (.fork 60 22 40)))),
    (0x12500000001002c0, .force 48 24 (.force 18 33 (.force 50 2 (.fork 51 17 49)))),
    (0x30000400000, .force 17 51 (.force 24 48 (.force 26 27 (.force 21 29 (.force 16 31 (.fork 20 28 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1402001019_c46000000102 : Winning 26 0x1402001019 0xc46000000102 :=
  nodePacked 32 2 false
    [(0xfff50b80fdf5eee4, .force 51 17 (.fork 35 19 33)),
    (0xa200a000a0000, .force 44 40 (.fork 48 16 24))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1502001019_d46000000102,
     True.intro⟩

public theorem win_1402009005_446100002008 : Winning 26 0x1402009005 0x446100002008 :=
  nodePacked 47 1 false
    [(0xfff63b0af0fd4ff2, .force 51 17 (.force 27 39 (.fork 24 26 48))),
    (0x800800c020000, .force 4 8 (.force 24 48 (.force 20 52 (.force 28 16 (.fork 60 40 44))))),
    (0x1000001000000, .force 17 51 (.force 21 29 (.force 31 63 (.force 16 26 (.fork 18 19 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1402009005_c46000002008 : Winning 26 0x1402009005 0xc46000002008 :=
  nodePacked 32 1 false
    [(0xfffe0b8afcfe4ff2, .fork 48 16 24),
    (0x1000001010000, .force 4 8 (.force 20 52 (.fork 40 44 60))),
    (0x200000000000, .force 44 40 (.fork 48 16 24))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1502009005_d46000002008,
     True.intro⟩

public theorem win_1402205001_446100002010 : Winning 26 0x1402205001 0x446100002010 :=
  nodePacked 47 1 false
    [(0xfff73b8adddd8fee, .fork 17 29 51),
    (0x8000020020000, .force 24 48 (.force 26 27 (.force 31 16 (.force 15 63 (.force 10 5 (.force 6 2 (.force 9 3 (.force 11 8 (.fork 41 56 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1402205001_c46000002010 : Winning 26 0x1402205001 0xc46000002010 :=
  nodePacked 32 1 false
    [(0xfffe0b8afcde8fee, .fork 48 16 24),
    (0x1200001010000, .force 44 40 (.fork 17 29 51))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1502205001_d46000002010,
     True.intro⟩

public theorem win_1404005009_446100008400 : Winning 26 0x1404005009 0x446100008400 :=
  nodePacked 47 1 false
    [(0x4000200040006, .force 4 8 (.force 24 48 (.force 20 52 (.force 28 16 (.fork 60 40 44))))),
    (0xfffa3b88fafb2bf0, .force 2 1 (.force 18 50 (.fork 48 24 33))),
    (0x1000001000000, .force 4 8 (.force 2 1 (.force 9 6 (.force 20 52 (.force 18 50 (.force 22 30 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404005009_c46000008400 : Winning 26 0x1404005009 0xc46000008400 :=
  nodePacked 32 1 false
    [(0x7ffe0b8a7afe2bf6, .fork 48 16 24),
    (0x1200001010000, .force 44 40 (.force 51 17 (.fork 35 19 33)))]
    [31, 44, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504005009_c46080008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504005009_d46000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504005009_8000c46000008400,
     True.intro⟩

public theorem win_1404009005_4e100004008 : Winning 26 0x1404009005 0x4e100004008 :=
  nodePacked 47 1 false
    [(0xfff07b0afaf92ff2, .force 48 24 (.force 50 18 (.fork 51 17 49))),
    (0xf000001060000, .force 63 31 (.force 4 8 (.force 46 29 (.force 45 44 (.force 20 52 (.fork 60 30 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404009005_84e000004008 : Winning 26 0x1404009005 0x84e000004008 :=
  nodePacked 32 1 false
    [(0xfffe5900fafe2ff2, .force 35 33 (.fork 48 16 24)),
    (0x1220201010000, .force 4 8 (.force 20 52 (.fork 40 44 60)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1504009005_84e800004008,
     True.intro⟩

end TicTacToe.Qubic
