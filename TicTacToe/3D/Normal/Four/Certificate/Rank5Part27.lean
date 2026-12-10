module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_609010_8021800080000000 : Winning 28 0x609010 0x8021800080000000 :=
  nodePacked 58 0 false
    [(0x33127fbf7b9f0faf, .force 14 13 (.force 38 55 (.force 54 6 (.fork 50 26 62)))),
    (0x48cc004004006040, .force 20 23 (.force 0 8 (.force 10 5 (.force 60 40 (.force 3 41 (.force 52 36 (.fork 7 11 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_8401002004000000 : Winning 28 0x609010 0x8401002004000000 :=
  nodePacked 53 0 false
    [(0x7b0ef30ffb0f6be7, .force 20 23 (.force 52 36 (.fork 55 38 54))),
    (0x10089000900008, .force 38 55 (.force 6 54 (.force 0 8 (.fork 5 7 10)))),
    (0xc0004000000000, .force 20 23 (.force 0 8 (.force 60 40 (.force 3 41 (.force 6 9 (.fork 5 7 10))))))]
    [10, 42] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_609140_8880040002000001,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_609140_8808040002000001,
     True.intro⟩

public theorem win_609010_8401800080000000 : Winning 28 0x609010 0x8401800080000000 :=
  nodePacked 53 0 false
    [(0x2000000521, .force 55 38 (.force 52 54 (.fork 20 23 36))),
    (0x7bde7fdf7f9f6ace, .force 0 8 (.fork 5 10 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_610110_100010001100001 : Winning 28 0x610110 0x100010001100001 :=
  nodePacked 60 1 false
    [(0xeeeed0dd3a8a7666, .force 3 41 (.force 26 31 (.force 30 18 (.force 15 45 (.force 7 11 (.fork 37 48 52)))))),
    (0x20000000008, .force 38 55 (.force 26 31 (.force 30 18 (.force 15 45 (.force 6 54 (.force 7 5 (.fork 37 48 52))))))),
    (0x112c22c4048880, .force 41 3 (.force 38 55 (.force 44 35 (.force 12 28 (.force 54 6 (.fork 51 25 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610401_440040004100000 : Winning 28 0x610401 0x440040004100000 :=
  nodePacked 17 1 false
    [(0xbbbbfbffc980fbfe, .force 19 18 (.fork 25 28 29)),
    (0xc0000, .force 5 15 (.force 37 53 (.force 48 32 (.force 51 34 (.force 25 29 (.fork 49 13 50)))))),
    (0x32000000, .force 34 51 (.force 48 32 (.force 18 19 (.force 3 33 (.fork 2 1 50)))))]
    [50, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_630401_444040004100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_630401_4440040004100000,
     True.intro⟩

public theorem win_610401_444040004000000 : Winning 28 0x610401 0x444040004000000 :=
  nodePacked 62 1 false
    [(0xb0000b000000000a, .force 23 20 (.force 5 15 (.force 48 32 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xbbbf0bffb0ebbf4, .force 20 23 (.force 60 40 (.force 41 3 (.fork 61 1 63)))),
    (0x900000, .force 5 15 (.force 48 32 (.force 37 53 (.force 52 7 (.force 60 56 (.force 61 63 (.fork 41 1 3)))))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_204018408_1000d00020001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_204018408_9000d00000001,
     True.intro⟩

public theorem win_610401_4440040004000000 : Winning 28 0x610401 0x4440040004000000 :=
  nodePacked 50 1 false
    [(0xbbb03b90c990fbfe, .force 48 32 (.force 51 49 (.force 17 34 (.force 19 18 (.fork 25 28 29))))),
    (0xac04e320e0000, .force 5 15 (.force 20 23 (.force 60 40 (.force 48 32 (.force 37 53 (.fork 52 7 56)))))),
    (0x1002100000000, .force 20 23 (.force 15 5 (.force 28 24 (.force 25 19 (.force 29 17 (.force 60 40 (.fork 30 31 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610801_101020004008000 : Winning 28 0x610801 0x101020004008000 :=
  nodePacked 37 1 false
    [(0xfe0efd8ffb0e770e, .force 52 7 (.force 53 5 (.force 55 54 (.force 20 23 (.fork 4 36 38))))),
    (0xe00050000000f0, .force 23 20 (.force 63 42 (.force 43 3 (.force 27 59 (.force 19 31 (.force 25 28 (.fork 17 18 29))))))),
    (0x900000, .force 52 7 (.force 53 5 (.force 55 54 (.force 63 42 (.force 51 59 (.force 17 34 (.force 19 18 (.fork 25 28 29))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104600088_1842080008000,
     True.intro⟩

public theorem win_611008_1000000014000011 : Winning 28 0x611008 0x1000000014000011 :=
  nodePacked 40 1 false
    [(0x6767326740006e66, .force 23 20 (.force 63 43 (.force 29 46 (.force 17 25 (.force 19 18 (.force 27 31 (.force 51 35 (.force 55 59 (.fork 39 7 15))))))))),
    (0x8090009080908080, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 41 44 (.force 61 1 (.force 42 43 (.force 2 62 (.force 34 46 (.force 33 32 (.fork 18 48 50))))))))))),
    (0x2b0e0100, .force 6 9 (.force 23 20 (.force 38 54 (.force 43 63 (.force 41 42 (.force 35 44 (.force 39 47 (.force 7 55 (.fork 37 36 52))))))))),
    (0x8800800000000, .force 6 9 (.force 23 20 (.force 54 38 (.force 63 43 (.force 29 46 (.force 17 25 (.force 18 19 (.force 48 33 (.force 53 58 (.force 37 5 (.fork 52 7 55))))))))))),
    (0x8004c0000000000, .force 6 9 (.force 23 20 (.force 38 54 (.force 51 25 (.force 19 35 (.force 27 31 (.force 39 15 (.force 7 55 (.fork 37 36 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614001_100000100b000 : Winning 28 0x614001 0x100000100b000 :=
  nodePacked 36 1 false
    [(0x3ffe3bed1a9a0ff2, .force 26 31 (.force 30 18 (.force 62 46 (.fork 42 2 63)))),
    (0xc000c4026004000c, .force 20 23 (.force 4 52 (.force 38 55 (.fork 26 31 50)))),
    (0x80000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202210801_1000004048088,
     True.intro⟩

public theorem win_614001_100000400b000 : Winning 28 0x614001 0x100000400b000 :=
  nodePacked 37 1 false
    [(0x90000a, .force 7 52 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 5 4 53))))),
    (0xb4000f0000000404, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x4bfef0cffa0e0bf0, .force 63 42 (.force 23 20 (.force 3 43 (.force 1 2 (.fork 41 60 61)))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_203009001_101222004000000,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_203009001_1222004000800,
     True.intro⟩

public theorem win_614001_100100000b000 : Winning 28 0x614001 0x100100000b000 :=
  nodePacked 24 1 false
    [(0xfffeffcfea0e0ffe, .fork 20 23 28),
    (0x2010900000, .force 26 31 (.force 30 18 (.force 62 46 (.fork 42 2 63))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1404049_400400e001000,
     True.intro⟩

public theorem win_614001_4004004040004 : Winning 28 0x614001 0x4004004040004 :=
  nodePacked 34 1 false
    [(0xfff3ffbb4000bffa, .force 20 23 (.force 28 24 (.force 25 19 (.fork 17 29 51)))),
    (0x80000bb0a0000, .force 63 42 (.force 20 23 (.force 60 40 (.force 41 3 (.fork 61 1 62))))),
    (0x900000, .force 32 48 (.force 33 35 (.force 17 51 (.force 49 1 (.force 25 29 (.force 37 13 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614001_4004004100004 : Winning 28 0x614001 0x4004004100004 :=
  nodePacked 18 1 false
    [(0x73407b8e69800eea, .force 19 17 (.force 25 28 (.force 32 48 (.force 42 63 (.force 8 59 (.force 12 4 (.force 13 15 (.fork 37 47 49)))))))),
    (0x8cb2843090000110, .force 17 19 (.force 25 29 (.force 48 32 (.force 3 33 (.force 41 60 (.force 9 57 (.force 12 6 (.force 13 15 (.fork 1 5 61))))))))),
    (0x2009000, .force 17 19 (.force 48 32 (.force 33 3 (.force 1 49 (.force 41 61 (.force 37 45 (.force 7 52 (.force 53 5 (.fork 63 42 58))))))))),
    (0x2000, .force 19 17 (.force 25 28 (.force 42 63 (.force 8 59 (.force 4 12 (.force 32 48 (.force 37 47 (.force 7 52 (.fork 5 6 53))))))))),
    (0x80000000a0000, .force 48 32 (.force 3 33 (.force 60 41 (.force 63 42 (.force 62 61 (.force 46 30 (.force 12 29 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 13))))))))))),
    (0x1000100000000, .force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 13 (.force 10 5 (.force 9 11 (.force 41 57 (.fork 3 6 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614001_4004004800004 : Winning 28 0x614001 0x4004004800004 :=
  nodePacked 18 1 false
    [(0x20000000a0002, .force 48 32 (.force 3 33 (.force 60 41 (.force 20 40 (.force 24 28 (.force 36 12 (.fork 52 4 56))))))),
    (0x100220e00000808, .force 19 17 (.force 28 25 (.force 24 20 (.force 48 32 (.force 12 36 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 44 61))))))))),
    (0xeef8c080e800b7f0, .force 19 17 (.force 48 32 (.force 3 33 (.force 60 41 (.force 20 40 (.fork 28 24 25)))))),
    (0x1000110013100000, .force 17 19 (.force 48 32 (.force 33 3 (.force 1 49 (.force 41 61 (.force 37 45 (.force 7 52 (.force 53 5 (.fork 63 42 58))))))))),
    (0x1002100000000, .force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 13 (.force 10 5 (.force 9 11 (.force 41 57 (.fork 3 6 60)))))))))),
    (0xc1000000000, .force 19 17 (.force 28 25 (.force 48 32 (.force 3 33 (.force 60 41 (.fork 20 24 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614001_4004404000004 : Winning 28 0x614001 0x4004404000004 :=
  nodePacked 18 1 false
    [(0xfffbbbbbe800bffa, .force 19 17 (.force 20 23 (.fork 28 24 25))),
    (0x4000130a0000, .force 42 63 (.force 48 32 (.force 20 23 (.force 60 40 (.fork 3 33 41))))),
    (0x900000, .force 19 17 (.force 25 28 (.force 32 48 (.force 42 63 (.force 8 59 (.force 12 4 (.force 13 15 (.fork 37 47 49))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_654001_4044404000004,
     True.intro⟩

public theorem win_614001_4004404040000 : Winning 28 0x614001 0x4004404040000 :=
  nodePacked 2 1 false
    [(0x3ffbfbbbfb9abffa, .fork 42 62 63),
    (0xc000000000000000, .force 3 1 (.force 20 23 (.fork 60 40 41)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614005_4044404040000,
     True.intro⟩

public theorem win_614001_400d004000000 : Winning 28 0x614001 0x400d004000000 :=
  nodePacked 37 1 false
    [(0x7ffa7b0efb9ebffe, .force 42 63 (.fork 32 47 48)),
    (0x8001840100000000, .force 5 53 (.force 10 15 (.force 6 2 (.fork 7 4 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614001_400e004000000 : Winning 28 0x614001 0x400e004000000 :=
  nodePacked 36 1 false
    [(0xef7aee0efb0e3f7e, .force 20 23 (.force 40 60 (.fork 32 44 48))),
    (0x80000000908080, .force 48 32 (.force 12 24 (.force 42 63 (.force 2 62 (.force 6 10 (.fork 3 1 9)))))),
    (0x1000110100000000, .force 20 23 (.force 4 52 (.force 12 8 (.fork 24 28 48))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202210801_101222004000000,
     True.intro⟩

public theorem win_614001_7004004000000 : Winning 28 0x614001 0x7004004000000 :=
  nodePacked 51 1 false
    [(0xfff0bb9bc9903ffa, .force 17 34 (.force 25 29 (.fork 19 18 28))),
    (0x440000040004, .force 20 23 (.force 28 24 (.force 25 19 (.fork 17 29 34)))),
    (0x4320a0000, .force 42 63 (.force 20 23 (.force 60 40 (.force 2 62 (.fork 3 1 41)))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_203401001_1002044040008,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_203401001_1000044048008,
     True.intro⟩

public theorem win_614001_44004004100000 : Winning 28 0x614001 0x44004004100000 :=
  nodePacked 2 1 false
    [(0x3bbbfbbffb8ebffa, .fork 42 62 63),
    (0x40000000000, .force 48 32 (.force 3 1 (.force 33 18 (.force 10 6 (.force 5 15 (.force 37 53 (.fork 41 45 60))))))),
    (0x8400000000000000, .force 62 42 (.force 10 6 (.force 3 1 (.force 15 5 (.force 60 41 (.fork 30 45 46))))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614005_4044004004100000,
     True.intro⟩

public theorem win_614001_44004004800000 : Winning 28 0x614001 0x44004004800000 :=
  nodePacked 2 1 false
    [(0x3bbbfbbffb1ebffa, .fork 42 62 63),
    (0x40000000000, .force 48 32 (.force 3 1 (.force 33 18 (.force 10 6 (.force 5 15 (.force 37 53 (.fork 41 45 60))))))),
    (0x8400000000000000, .force 62 42 (.force 10 6 (.force 3 1 (.force 15 5 (.force 60 41 (.fork 30 45 46))))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_614005_4044004004800000,
     True.intro⟩

public theorem win_614001_444004004000000 : Winning 28 0x614001 0x444004004000000 :=
  nodePacked 62 1 false
    [(0x3bbbfbbffb9ebffa, .fork 42 2 63),
    (0x8000000000000004, .force 30 46 (.force 20 23 (.force 28 24 (.force 25 19 (.fork 29 17 31)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_204028408_9000d00000001,
     True.intro⟩

public theorem win_614001_4044004004000000 : Winning 28 0x614001 0x4044004004000000 :=
  nodePacked 58 1 false
    [(0x3b9afbbefb9ebffe, .force 48 32 (.fork 63 42 53)),
    (0x21000100000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040000000000, .force 20 23 (.force 24 28 (.force 60 40 (.force 48 32 (.force 36 12 (.fork 52 4 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_4004007000 : Winning 28 0x618001 0x4004007000 :=
  nodePacked 50 1 false
    [(0x7bd23b9ed99e0b9a, .force 5 10 (.force 42 63 (.force 37 53 (.fork 32 47 48)))),
    (0x421c02120000404, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x8000040000000060, .force 20 23 (.force 28 24 (.force 25 19 (.force 29 17 (.force 60 40 (.fork 30 31 45))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202401201_1000044048008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202401201_1002044040008,
     True.intro⟩

public theorem win_618001_1000001007000 : Winning 28 0x618001 0x1000001007000 :=
  nodePacked 36 1 false
    [(0x7ffe7bef7a9e0ffe, .force 63 42 (.fork 31 26 47)),
    (0x8000840084000000, .force 20 23 (.force 52 4 (.force 5 10 (.fork 37 7 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_1001000007000 : Winning 28 0x618001 0x1001000007000 :=
  nodePacked 24 1 false
    [(0xfffeffefee0e0ffe, .fork 20 23 28),
    (0x10900000, .force 63 42 (.fork 31 26 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_1002006002000 : Winning 28 0x618001 0x1002006002000 :=
  nodePacked 49 1 false
    [(0x5020030000000006, .force 23 20 (.force 63 42 (.force 47 31 (.force 43 3 (.force 39 35 (.force 55 7 (.fork 51 27 59))))))),
    (0x8, .force 20 23 (.force 60 40 (.force 45 30 (.force 63 42 (.force 47 31 (.force 44 46 (.fork 28 12 24))))))),
    (0x2bdcf0dff00e5ff0, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x80000900000, .force 10 5 (.force 42 63 (.force 2 62 (.force 6 14 (.force 3 1 (.force 9 12 (.fork 11 7 8))))))),
    (0x40000000000, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.force 30 45 (.force 57 53 (.force 63 62 (.force 51 54 (.force 28 24 (.force 27 39 (.fork 31 29 47))))))))))),
    (0x8400000000000000, .force 20 23 (.force 24 28 (.force 10 5 (.force 60 40 (.force 3 41 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204201021_1002000048088,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204201021_1002000048808,
     True.intro⟩

public theorem win_618001_100b004000000 : Winning 28 0x618001 0x100b004000000 :=
  nodePacked 38 1 false
    [(0xfb3efb0ffa9e6b0e, .force 6 54 (.force 5 10 (.fork 4 7 55))),
    (0xc00000000004f0, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.fork 20 23 40))))),
    (0x400040000000000, .force 6 54 (.force 4 55 (.fork 5 7 10)))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000441009_100400400e000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000441009_500000400e000,
     True.intro⟩

public theorem win_618001_100e004000000 : Winning 28 0x618001 0x100e004000000 :=
  nodePacked 36 1 false
    [(0xee6aee0fea0e2e6e, .force 20 23 (.force 4 52 (.force 12 8 (.force 60 40 (.fork 28 24 44))))),
    (0x190100011001190, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 5 10 (.force 42 63 (.force 2 62 (.force 3 1 (.force 7 11 (.force 4 6 (.force 8 12 (.force 25 59 (.force 19 28 (.fork 17 18 29)))))))))),
    (0x1000010000000000, .force 5 10 (.force 20 23 (.force 28 24 (.force 25 19 (.force 29 17 (.force 31 30 (.fork 63 42 47)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202218001_1222004000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202218001_101222004000000,
     True.intro⟩

public theorem win_618001_3002004002000 : Winning 28 0x618001 0x3002004002000 :=
  nodePacked 25 1 false
    [(0xfff0ffdfe8065ffe, .force 28 19 (.fork 20 23 24)),
    (0x11980000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2408049_800d008001000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2408049_800e008001000,
     True.intro⟩

public theorem win_618001_4000004007000 : Winning 28 0x618001 0x4000004007000 :=
  nodePacked 38 1 false
    [(0xbb0bffbffb9e0b0e, .force 6 54 (.force 4 55 (.fork 5 7 10))),
    (0x44f00000000004f0, .force 20 23 (.force 48 32 (.force 28 24 (.force 60 40 (.force 3 41 (.force 18 33 (.fork 19 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_800800d000000 : Winning 28 0x618001 0x800800d000000 :=
  nodePacked 25 1 false
    [(0xfff7ff7fc0907ffe, .force 19 28 (.fork 17 18 29)),
    (0x300e0000, .force 5 10 (.force 53 37 (.force 48 32 (.fork 63 42 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_800800e000000 : Winning 28 0x618001 0x800800e000000 :=
  nodePacked 24 1 false
    [(0xfff7ff3fe00e6ffe, .fork 20 23 28),
    (0x10900000, .force 5 10 (.force 32 48 (.force 37 53 (.fork 42 47 63))))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1618001_800800e001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1618001_800c00e000000,
     True.intro⟩

public theorem win_618001_b008008000000 : Winning 28 0x618001 0xb008008000000 :=
  nodePacked 50 1 false
    [(0x7ff07b7f739e7ffe, .force 63 42 (.fork 31 26 47)),
    (0x84000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x8000840000000000, .force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_d008008000000 : Winning 28 0x618001 0xd008008000000 :=
  nodePacked 49 1 false
    [(0x7ff07b7f739e7ffe, .force 63 42 (.fork 31 26 47)),
    (0x84000000, .force 5 10 (.force 37 53 (.force 25 13 (.force 19 28 (.fork 17 18 29))))),
    (0x8000840000000000, .force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_1000202240000000 : Winning 28 0x618001 0x1000202240000000 :=
  nodePacked 41 1 false
    [(0x6fff59dd3b9e7ffe, .force 31 26 (.fork 63 42 47)),
    (0x800084000000, .force 1 61 (.force 2 3 (.fork 42 62 63))),
    (0x8000040000000000, .force 26 31 (.force 11 56 (.force 3 7 (.fork 1 2 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_1000222040000000 : Winning 28 0x618001 0x1000222040000000 :=
  nodePacked 33 1 false
    [(0xbffd9dd3b9e7bde, .force 10 5 (.force 42 63 (.fork 26 31 58))),
    (0xe400040084000420, .force 32 48 (.force 34 35 (.force 17 51 (.force 19 18 (.fork 25 28 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_9000002080100000 : Winning 28 0x618001 0x9000002080100000 :=
  nodePacked 3 1 false
    [(0x6, .force 5 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 12 9 51))))))))),
    (0xfffffdf7f8e0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x7fe0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_618009_b000002080100000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_618009_d000002080100000,
     True.intro⟩

public theorem win_618001_b000000080100000 : Winning 28 0x618001 0xb000000080100000 :=
  nodePacked 62 1 false
    [(0xfdeffde7b8e7bde, .force 5 10 (.force 48 32 (.fork 37 26 53))),
    (0x20000000000420, .force 2 42 (.force 3 1 (.force 7 11 (.force 48 32 (.fork 37 26 52))))),
    (0x1002104000000, .force 10 5 (.force 2 42 (.force 6 14 (.force 3 1 (.force 11 7 (.fork 9 8 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_d000000080100000 : Winning 28 0x618001 0xd000000080100000 :=
  nodePacked 61 1 false
    [(0xfdeffde7b8e7bde, .force 5 10 (.force 48 32 (.fork 37 26 53))),
    (0x20000000000420, .force 1 41 (.force 3 2 (.force 7 11 (.force 48 32 (.fork 37 26 52))))),
    (0x1002104000000, .force 1 41 (.force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_620401_400044044 : Winning 28 0x620401 0x400044044 :=
  nodePacked 50 1 false
    [(0x7bfafbda7b983b0a, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x4010021840180b0, .force 20 23 (.force 63 42 (.force 60 40 (.force 61 62 (.fork 41 1 3))))),
    (0x8000040000000000, .force 20 23 (.force 25 29 (.force 15 5 (.force 28 19 (.force 16 24 (.force 48 32 (.fork 26 31 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_620401_4000400004044 : Winning 28 0x620401 0x4000400004044 :=
  nodePacked 18 1 false
    [(0xfffbffbbc990bbba, .force 19 16 (.fork 25 28 29)),
    (0x4032090000, .force 26 30 (.fork 42 58 63))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_660208_2000202002022,
     True.intro⟩

public theorem win_620401_400044004004000 : Winning 28 0x620401 0x400044004004000 :=
  nodePacked 50 1 false
    [(0xfbf3fbbbc990bbfa, .force 34 51 (.force 25 29 (.force 18 2 (.fork 19 16 28)))),
    (0x80000320d0004, .force 5 15 (.force 20 23 (.force 37 53 (.force 60 40 (.force 41 3 (.force 1 61 (.fork 33 45 49)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200602048_2222002000200,
     True.intro⟩

public theorem win_620401_404040004004000 : Winning 28 0x620401 0x404040004004000 :=
  nodePacked 38 1 false
    [(0xbbb3fbbbd99dabfe, .force 25 29 (.fork 51 12 34)),
    (0x4008000422001000, .force 54 6 (.force 55 4 (.force 53 52 (.fork 5 15 37))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_202600048_2222020002000,
     True.intro⟩

public theorem win_624001_400040444 : Winning 28 0x624001 0x400040444 :=
  nodePacked 50 1 false
    [(0xfb73fbbbd999aaaa, .force 25 29 (.force 38 26 (.force 4 55 (.fork 12 8 51)))),
    (0x488004026000110, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x40000001000, .force 23 20 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 26 16 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_40004000444 : Winning 28 0x624001 0x40004000444 :=
  nodePacked 58 1 false
    [(0xebf7e0aa4105abba, .force 20 23 (.force 25 29 (.force 28 19 (.force 60 40 (.force 12 44 (.fork 51 34 38)))))),
    (0x8000400001000, .force 20 23 (.force 25 29 (.force 19 28 (.force 60 40 (.force 41 3 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))))))),
    (0x1011ba080000, .force 20 23 (.force 51 34 (.force 60 40 (.force 54 57 (.force 41 3 (.force 61 1 (.fork 62 50 63))))))),
    (0x10000b4000900000, .force 25 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 53 63 (.force 37 5 (.force 49 13 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4000400000444 : Winning 28 0x624001 0x4000400000444 :=
  nodePacked 18 1 false
    [(0xfffbfffbcd90bbba, .force 19 16 (.fork 25 28 29)),
    (0x32090000, .force 20 23 (.force 30 26 (.force 62 46 (.force 60 40 (.fork 63 42 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_400040000000444 : Winning 28 0x624001 0x400040000000444 :=
  nodePacked 26 1 false
    [(0xfbfffbff3b90bbba, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 20 23 (.force 50 38 (.force 60 40 (.force 41 3 (.force 56 11 (.force 48 52 (.fork 51 34 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4000400440100000 : Winning 28 0x624001 0x4000400440100000 :=
  nodePacked 38 1 false
    [(0xbf77bfbb9d8daeee, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x88000022001110, .force 63 42 (.force 26 50 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4000400440800000 : Winning 28 0x624001 0x4000400440800000 :=
  nodePacked 38 1 false
    [(0xbf77bf3b9d1dae6e, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x88008002000190, .force 6 54 (.force 10 2 (.force 42 63 (.fork 26 50 58)))),
    (0x20001000, .force 6 54 (.force 10 2 (.force 5 15 (.fork 4 7 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4000440040100000 : Winning 28 0x624001 0x4000440040100000 :=
  nodePacked 38 1 false
    [(0xbff7bbbb9d8daffe, .force 51 34 (.fork 25 12 29)),
    (0x8000422001000, .force 6 54 (.force 4 55 (.force 10 2 (.fork 5 7 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4000440040800000 : Winning 28 0x624001 0x4000440040800000 :=
  nodePacked 38 1 false
    [(0xbff7bbbb9d1daffe, .force 51 34 (.fork 25 12 29)),
    (0x8000422001000, .force 6 54 (.force 4 55 (.force 10 2 (.fork 5 7 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4000440440000000 : Winning 28 0x624001 0x4000440440000000 :=
  nodePacked 38 1 false
    [(0xbf77bbbb9d9daeee, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x88000022001110, .force 6 54 (.force 20 23 (.force 2 10 (.force 3 1 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_c000440040000000 : Winning 28 0x624001 0xc000440040000000 :=
  nodePacked 60 1 false
    [(0x2fffbabb9f0daffe, .fork 20 23 40),
    (0x1000, .force 29 25 (.fork 20 23 40)),
    (0x4000900000, .force 34 51 (.force 3 41 (.force 1 2 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))),
    (0x10000000000, .force 29 25 (.force 23 20 (.force 41 3 (.force 61 1 (.force 13 45 (.force 12 15 (.force 44 28 (.force 38 35 (.fork 4 8 55)))))))))]
    [29, 34] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002809100_8800c000000090,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002809100_88800c000000080,
     True.intro⟩

public theorem win_701008_40000808021 : Winning 28 0x701008 0x40000808021 :=
  nodePacked 10 1 false
    [(0x248200000002242, .force 60 41 (.force 28 44 (.force 16 24 (.force 26 31 (.force 18 30 (.fork 19 17 25)))))),
    (0xedb7c9b7bd074994, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x42080000, .force 9 6 (.force 8 11 (.force 60 41 (.force 28 44 (.force 24 16 (.force 48 36 (.fork 56 40 52))))))),
    (0x1000120800000000, .force 6 9 (.force 14 2 (.force 38 54 (.force 26 50 (.force 16 31 (.force 24 28 (.fork 25 27 51))))))),
    (0x4000000000, .force 9 6 (.force 11 8 (.force 41 60 (.force 25 57 (.force 26 56 (.force 16 31 (.fork 24 27 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701008_40000808401 : Winning 28 0x701008 0x40000808401 :=
  nodePacked 5 1 false
    [(0xfb0ffbdffb0f6906, .force 37 53 (.force 7 52 (.fork 6 4 9))),
    (0xf00020000002d0, .force 60 41 (.force 28 44 (.force 16 24 (.force 25 19 (.force 29 17 (.fork 31 26 30))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_701028_40004808401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_701028_400040000808401,
     True.intro⟩

public theorem win_701008_1000004848000 : Winning 28 0x701008 0x1000004848000 :=
  nodePacked 37 0 false
    [(0xff2eff0ffb0b6d27, .force 6 9 (.force 52 7 (.force 4 36 (.fork 38 54 55)))),
    (0xd000d0000002d0, .force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701008_1002000848000 : Winning 28 0x701008 0x1002000848000 :=
  nodePacked 26 0 false
    [(0xeffecd956a0a6ff7, .force 60 41 (.force 28 44 (.fork 16 24 31))),
    (0x104891010000, .force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))),
    (0x1000220200000000, .force 16 31 (.force 28 24 (.force 6 9 (.force 38 54 (.fork 25 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_901009_80018000200100 : Winning 28 0x901009 0x80018000200100 :=
  nodePacked 38 1 false
    [(0x6477ec37e40f6cb6, .force 25 51 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 44 28 35))))),
    (0x9200120018408240, .force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x808000802000000, .force 6 9 (.force 22 54 (.force 2 1 (.force 42 62 (.force 46 34 (.fork 63 29 43))))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000608006_2022000000004401,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000608006_2220000000004401,
     True.intro⟩

public theorem win_901009_80018001000100 : Winning 28 0x901009 0x80018001000100 :=
  nodePacked 56 1 false
    [(0x7e7ff27ffe0feef6, .force 21 22 (.fork 63 42 43)),
    (0x200000, .force 9 6 (.force 1 2 (.force 13 5 (.force 63 43 (.force 29 46 (.force 61 45 (.force 60 62 (.force 48 52 (.force 53 58 (.force 57 49 (.fork 41 22 25))))))))))),
    (0x400000, .force 9 6 (.force 1 2 (.force 13 5 (.force 63 43 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x80000c0000000000, .force 22 21 (.force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_901009_180018000000100 : Winning 28 0x901009 0x180018000000100 :=
  nodePacked 24 1 false
    [(0xfe7efe6eee6eeef6, .force 16 28 (.fork 48 32 36)),
    (0x1001110010000, .force 21 22 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048009_1003000001002 : Winning 28 0x1048009 0x1003000001002 :=
  nodePacked 27 2 false
    [(0x77667707763b6774, .force 11 7 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))),
    (0x810880000000880, .force 10 5 (.force 26 25 (.force 42 58 (.force 22 30 (.force 2 62 (.force 50 34 (.fork 14 6 38))))))),
    (0x4000400000, .force 39 51 (.force 25 26 (.force 10 5 (.force 7 11 (.force 23 55 (.force 31 19 (.fork 63 43 47))))))),
    (0x8088000880800000, .force 25 26 (.force 11 7 (.force 59 43 (.force 8 42 (.fork 10 5 9)))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2600882_1110020024000000,
     True.intro⟩

public theorem win_1048009_1003000001080 : Winning 28 0x1048009 0x1003000001080 :=
  nodePacked 22 1 false
    [(0xeffedd0fbabb6f76, .force 30 26 (.fork 60 41 45)),
    (0x1000220044000000, .force 2 1 (.force 10 5 (.force 6 14 (.force 34 50 (.force 38 54 (.fork 42 46 62))))))]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1448009_1007000001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1448009_100b000001080,
     True.intro⟩

end TicTacToe.Qubic
