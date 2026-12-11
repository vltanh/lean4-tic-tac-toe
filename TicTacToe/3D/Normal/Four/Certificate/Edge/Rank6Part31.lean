module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002e00002_1011200c : Winning 27 0x2002e00002 0x1011200c :=
  nodePacked 24 0 false
    [(0xdffddddd0c0cdff1, .force 17 29 (.force 33 49 (.fork 41 45 61))),
    (0x20022202e0020000, .force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00002_1110200c : Winning 27 0x2002e00002 0x1110200c :=
  nodePacked 16 0 false
    [(0xffffffdf4000dff1, .force 31 26 (.force 19 27 (.fork 17 18 29))),
    (0xac0e0000, .force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00004_44004101002 : Winning 27 0x2002e00004 0x44004101002 :=
  nodePacked 50 0 false
    [(0x6bfbab9b0800ebf9, .force 17 29 (.force 19 28 (.fork 18 16 34))),
    (0x90005000d0090000, .force 34 18 (.force 49 13 (.force 51 48 (.fork 17 0 29)))),
    (0x20060000, .force 19 28 (.force 49 13 (.force 51 48 (.force 3 35 (.force 7 52 (.force 39 55 (.fork 27 15 31))))))),
    (0x1000000, .force 34 18 (.force 17 29 (.force 51 0 (.fork 49 13 48))))]
    [10, 34, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_1044404100002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_1044004100402,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_1444004100002,
     True.intro⟩

public theorem win_2002e00004_44004101400 : Winning 27 0x2002e00004 0x44004101400 :=
  nodePacked 58 0 false
    [(0xdbd99999d90d89d9, .force 5 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2000020000000002, .force 17 29 (.force 19 28 (.force 52 7 (.force 53 5 (.force 54 55 (.force 50 62 (.fork 18 16 34))))))),
    (0x20000000000020, .force 49 13 (.force 17 29 (.force 1 33 (.force 0 3 (.force 34 51 (.force 19 28 (.fork 18 16 50))))))),
    (0x2200220022200, .force 53 5 (.force 63 48 (.force 3 43 (.force 41 60 (.fork 1 0 61)))))]
    [14, 34, 46, 50] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14044600800_8080e0002040000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14044600800_80e0002040200,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14044600800_2080e0002040000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14044600800_80e0002040100,
     True.intro⟩

public theorem win_2002e00004_44004105000 : Winning 27 0x2002e00004 0x44004105000 :=
  nodePacked 50 0 false
    [(0x6bfbab9b08000bfb, .force 17 29 (.force 19 28 (.fork 18 16 34))),
    (0x80001000f10f8000, .force 13 49 (.force 5 53 (.force 1 9 (.force 3 0 (.fork 41 60 61))))),
    (0x1000400000000000, .force 34 18 (.force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))]
    [10, 13, 34, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_5044404100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_7044004100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_5044004100400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_5444004100000,
     True.intro⟩

public theorem win_2002e00004_44404101000 : Winning 27 0x2002e00004 0x44404101000 :=
  nodePacked 46 0 false
    [(0xd9d9b999d90d09d9, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x200202020000a002, .force 5 53 (.force 7 52 (.force 28 19 (.force 29 17 (.force 30 31 (.force 14 62 (.fork 6 4 10))))))),
    (0x220000000000220, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 0 (.fork 41 60 61))))),
    (0x20020000, .force 13 49 (.force 5 53 (.force 1 9 (.force 19 28 (.force 3 0 (.force 51 35 (.fork 41 60 61)))))))]
    [10, 14, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600800_e0002040201,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600800_e0002040101,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600800_8000e0002040001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14044600800_2000e0002040001,
     True.intro⟩

public theorem win_2002e00004_444004101000 : Winning 27 0x2002e00004 0x444004101000 :=
  nodePacked 34 0 false
    [(0x8009001201048001, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x7bf0bb89d8090bf2, .force 49 13 (.force 50 18 (.force 51 48 (.fork 17 0 29)))),
    (0x4008, .force 50 18 (.force 19 28 (.force 5 53 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))))),
    (0x2000000022000, .force 19 28 (.force 7 52 (.force 39 55 (.force 27 31 (.force 15 51 (.force 3 11 (.force 0 1 (.fork 5 10 53))))))))]
    [10, 29, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_401044404100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_421044004100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_401044004104000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_401444004100000,
     True.intro⟩

public theorem win_2002e00004_1044004104000 : Winning 27 0x2002e00004 0x1044004104000 :=
  nodePacked 50 0 false
    [(0xfbfabb9b0800bbfb, .force 17 29 (.force 19 28 (.fork 18 16 34))),
    (0x400000010000, .force 34 18 (.force 17 29 (.force 0 51 (.force 49 13 (.fork 1 3 33))))),
    (0xf10e0000, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61)))))]
    [10, 34, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_4044404101000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_4044004101400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e04004_4444004101000,
     True.intro⟩

public theorem win_2002e00004_1444004100000 : Winning 27 0x2002e00004 0x1444004100000 :=
  nodePacked 34 0 false
    [(0x7bfabb9b0800abfb, .force 17 29 (.force 19 28 (.fork 18 16 50))),
    (0x80000000d10d1000, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x20024000, .force 50 18 (.force 19 28 (.force 5 53 (.force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61)))))))]
    [10, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_400044404101000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_400044004105000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e00404_400444004101000,
     True.intro⟩

public theorem win_2002e00020_2000000410008a : Winning 27 0x2002e00020 0x2000000410008a :=
  nodePacked 0 2 false
    [(0x7bdf7bdf60067b54, .force 15 10 (.force 19 28 (.force 31 27 (.fork 63 42 47)))),
    (0x40000000400, .force 19 28 (.force 31 27 (.force 17 29 (.force 16 18 (.force 48 32 (.force 49 13 (.fork 51 34 50))))))),
    (0x8400800099090000, .force 17 29 (.force 13 49 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00021_2000000410808a,
     True.intro⟩

public theorem win_2002e00040_1004000180028 : Winning 27 0x2002e00040 0x1004000180028 :=
  nodePacked 51 0 false
    [(0x40000000001, .force 7 52 (.force 55 39 (.force 13 49 (.force 29 17 (.force 61 45 (.force 63 59 (.force 60 62 (.force 57 54 (.fork 41 1 9))))))))),
    (0x6666fb09dd01ff06, .force 17 29 (.force 7 52 (.force 55 39 (.force 63 59 (.fork 0 34 42))))),
    (0x10, .force 17 29 (.force 0 34 (.force 49 13 (.force 42 63 (.force 2 62 (.force 32 47 (.force 8 59 (.force 10 14 (.force 33 1 (.force 9 11 (.fork 41 45 57))))))))))),
    (0x10001000000080, .force 17 29 (.force 0 34 (.force 42 63 (.force 2 62 (.force 32 47 (.force 8 59 (.force 13 49 (.force 14 10 (.fork 12 4 15))))))))),
    (0x800000420020000, .force 7 52 (.force 39 55 (.force 13 49 (.force 15 27 (.force 14 12 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31))))))))),
    (0x1180008000000000, .force 17 29 (.force 0 34 (.force 42 63 (.force 8 59 (.force 12 4 (.force 13 49 (.force 14 15 (.fork 2 10 62)))))))),
    (0x8000000000000000, .force 7 52 (.force 39 55 (.force 13 49 (.force 15 27 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 33 41 (.force 62 42 (.fork 30 46 60)))))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e48000_41210c8,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e48000_4121288,
     True.intro⟩

public theorem win_2002e00040_60000004100088 : Winning 27 0x2002e00040 0x60000004100088 :=
  nodePacked 15 0 false
    [(0xcd05dfd509005f35, .force 28 19 (.force 13 49 (.force 29 17 (.force 30 31 (.fork 45 60 61))))),
    (0x1008200a60060002, .force 13 49 (.force 19 28 (.force 31 27 (.force 63 47 (.force 0 42 (.force 10 5 (.fork 14 2 12))))))),
    (0x2202000000002000, .force 17 29 (.force 19 28 (.force 31 27 (.force 63 47 (.force 0 42 (.force 51 34 (.force 38 12 (.fork 55 4 59)))))))),
    (0x90090000, .force 13 49 (.force 12 14 (.force 29 17 (.force 61 45 (.force 63 46 (.force 42 0 (.fork 62 2 60)))))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e08040_70000004100088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e08040_e0000004100088,
     True.intro⟩

public theorem win_2002e00040_8000004000110028 : Winning 27 0x2002e00040 0x8000004000110028 :=
  nodePacked 15 0 false
    [(0x1d00000300040001, .force 7 52 (.force 48 26 (.force 39 55 (.force 51 27 (.fork 49 13 50))))),
    (0x6206ff0ce00a7f06, .force 7 52 (.force 26 48 (.force 39 55 (.fork 27 24 51)))),
    (0xd900900c000090, .force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 62 42 46))))))),
    (0x20000001000000, .force 28 19 (.force 52 7 (.force 48 26 (.force 60 56 (.force 12 44 (.force 30 45 (.fork 29 17 31)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e08040_8000004010110028,
     True.intro⟩

public theorem win_2002e00040_8000004000140028 : Winning 27 0x2002e00040 0x8000004000140028 :=
  nodePacked 48 0 false
    [(0x7ffeff9f60027f97, .force 19 28 (.force 31 27 (.fork 26 15 16))),
    (0x99098000, .force 17 29 (.force 49 13 (.force 1 33 (.force 51 50 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 52 7 56)))))))),
    (0x4000000, .force 19 28 (.force 49 13 (.force 7 52 (.force 39 55 (.force 27 31 (.fork 51 15 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004000180028 : Winning 27 0x2002e00040 0x8000004000180028 :=
  nodePacked 51 0 false
    [(0x7f00ff0ff1071f07, .force 7 52 (.force 39 55 (.force 15 27 (.force 48 26 (.fork 49 13 50))))),
    (0xf0009008000090, .force 17 29 (.force 0 34 (.force 49 13 (.force 48 50 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000000002000, .force 17 29 (.force 34 0 (.force 7 52 (.force 39 55 (.force 15 27 (.force 26 48 (.force 18 30 (.force 2 50 (.force 10 14 (.fork 42 58 62)))))))))),
    (0x4004000, .force 17 29 (.force 0 34 (.force 49 13 (.force 1 33 (.force 52 7 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 48 50 56))))))))),
    (0x8000, .force 17 29 (.force 0 34 (.force 49 13 (.force 1 33 (.force 48 50 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 52 7 56))))))))),
    (0x5000000000000, .force 7 52 (.force 39 55 (.force 13 49 (.force 15 27 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 33 41 (.force 62 42 (.fork 30 46 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004004100028 : Winning 27 0x2002e00040 0x8000004004100028 :=
  nodePacked 51 0 false
    [(0x7f03ff0f60063f07, .force 19 28 (.force 7 52 (.force 39 55 (.fork 27 15 31)))),
    (0xf0009009008090, .force 17 29 (.force 0 34 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 49 13 50)))))),
    (0x90090000, .force 17 29 (.force 49 13 (.force 1 33 (.force 52 7 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 48 50 56))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e48000_8004004004120008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e48000_8000004004124008,
     True.intro⟩

public theorem win_2002e00040_8000004004104008 : Winning 27 0x2002e00040 0x8000004004104008 :=
  nodePacked 50 0 false
    [(0x7fcbff8ff90fbf07, .force 7 52 (.fork 5 4 53)),
    (0x100010000000b0, .force 17 29 (.force 19 28 (.force 49 13 (.force 51 48 (.force 34 0 (.fork 18 2 16)))))),
    (0x20000000000000, .force 19 28 (.force 7 52 (.force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 4 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004008100028 : Winning 27 0x2002e00040 0x8000004008100028 :=
  nodePacked 48 0 false
    [(0x7ffebf9f01006f97, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 15 31)))),
    (0x4000f00f1000, .force 49 13 (.force 51 50 (.force 52 7 (.force 60 56 (.force 57 54 (.force 61 53 (.fork 41 1 9))))))),
    (0x4008000, .force 17 29 (.force 19 28 (.force 16 18 (.force 0 32 (.force 49 13 (.fork 51 34 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004010100028 : Winning 27 0x2002e00040 0x8000004010100028 :=
  nodePacked 15 0 false
    [(0x6206ff0de00a7f07, .force 7 52 (.force 26 48 (.force 39 55 (.fork 27 24 51)))),
    (0xd9009008000090, .force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 62 42 (.fork 30 46 60))))))),
    (0x1d00000200040000, .force 48 26 (.force 7 52 (.force 39 55 (.force 51 27 (.fork 49 13 50))))),
    (0x4000000, .force 7 52 (.force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 39 55 (.force 42 62 (.force 27 51 (.force 59 8 (.force 47 32 (.fork 43 11 35))))))))))),
    (0x20000000000000, .force 13 49 (.force 14 12 (.force 29 17 (.force 48 26 (.force 52 7 (.force 60 56 (.fork 45 30 61)))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e08040_8000004010110028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e08040_8000004011100028,
     True.intro⟩

public theorem win_2002e00040_8000004010110008 : Winning 27 0x2002e00040 0x8000004010110008 :=
  nodePacked 24 0 false
    [(0x7fcfff8fec0eff07, .force 7 52 (.fork 5 4 53)),
    (0x30001000000090, .force 17 29 (.force 26 27 (.force 30 18 (.force 49 13 (.force 33 1 (.force 45 41 (.fork 15 48 60))))))),
    (0x20, .force 13 49 (.force 26 27 (.force 15 48 (.force 12 14 (.force 29 17 (.force 45 61 (.fork 30 18 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004011100008 : Winning 27 0x2002e00040 0x8000004011100008 :=
  nodePacked 16 0 false
    [(0x7fcfff8fec0eff07, .force 7 52 (.fork 5 4 53)),
    (0x300010000000b0, .force 31 26 (.force 19 27 (.fork 17 18 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004020100028 : Winning 27 0x2002e00040 0x8000004020100028 :=
  nodePacked 42 0 false
    [(0xbfbbb9f0006ab93, .force 2 62 (.force 10 14 (.force 19 28 (.force 31 27 (.fork 26 16 58))))),
    (0x7404000045014004, .force 7 52 (.force 39 55 (.force 47 32 (.force 43 35 (.force 59 8 (.force 27 11 (.fork 19 28 31))))))),
    (0x400, .force 7 52 (.force 19 28 (.force 39 55 (.force 47 32 (.force 43 35 (.force 59 8 (.fork 27 11 31))))))),
    (0x90080000, .force 2 62 (.force 10 14 (.force 8 59 (.force 11 9 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))),
    (0x8000000, .force 2 62 (.force 7 52 (.force 10 14 (.force 39 55 (.force 47 32 (.force 43 35 (.force 41 40 (.force 9 57 (.fork 8 11 59)))))))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004700020_1000002040808041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004700020_1000202040800041,
     True.intro⟩

public theorem win_2002e00040_8000004020101008 : Winning 27 0x2002e00040 0x8000004020101008 :=
  nodePacked 46 0 false
    [(0x7fcfbf8fdd0fef07, .force 7 52 (.fork 5 4 53)),
    (0x10001000000090, .force 53 5 (.force 19 28 (.force 31 27 (.force 49 13 (.force 61 57 (.force 1 41 (.force 17 33 (.fork 16 18 26))))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a620400_8000024808021,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a620400_8000024108021,
     True.intro⟩

public theorem win_2002e00040_8000004080100028 : Winning 27 0x2002e00040 0x8000004080100028 :=
  nodePacked 15 0 false
    [(0x6206ff0d700b7f07, .force 7 52 (.force 26 48 (.force 39 55 (.fork 27 24 51)))),
    (0x9d0009009000090, .force 13 49 (.force 26 48 (.force 29 17 (.force 45 61 (.fork 30 18 60))))),
    (0x1400000200040000, .force 7 52 (.force 49 13 (.force 39 55 (.force 51 27 (.fork 48 26 50))))),
    (0x8000004000000, .force 7 52 (.force 13 49 (.force 14 12 (.force 2 10 (.force 29 17 (.force 45 61 (.force 30 60 (.fork 62 42 46)))))))),
    (0x21000000000000, .force 7 52 (.force 13 49 (.force 12 14 (.force 28 19 (.force 29 17 (.force 60 44 (.fork 45 30 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004080108008 : Winning 27 0x2002e00040 0x8000004080108008 :=
  nodePacked 47 0 false
    [(0x7fcf7f8f7d0f7f07, .force 7 52 (.fork 5 4 53)),
    (0x10001000000030, .force 13 49 (.force 42 32 (.force 8 59 (.force 2 62 (.force 10 14 (.force 11 9 (.force 26 58 (.force 56 41 (.fork 24 27 40))))))))),
    (0x20000000000000, .force 29 17 (.force 13 49 (.force 61 45 (.force 7 52 (.force 1 41 (.fork 5 4 9))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_200a620004_800002408000b,
     True.intro⟩

public theorem win_2002e00040_8000004200140008 : Winning 27 0x2002e00040 0x8000004200140008 :=
  nodePacked 48 0 false
    [(0x7fceff9dfd0bff07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 19 28 (.force 31 27 (.fork 26 15 16)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8000004800180008 : Winning 27 0x2002e00040 0x8000004800180008 :=
  nodePacked 51 0 false
    [(0x7fc7ed87fd07ff07, .force 7 52 (.fork 5 4 53)),
    (0x10001000000090, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41))))),
    (0x20000000000020, .force 17 29 (.force 0 34 (.force 49 13 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e48000_8000020004100888,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e48000_8100000004100888,
     True.intro⟩

public theorem win_2002e00040_8000404020100008 : Winning 27 0x2002e00040 0x8000404020100008 :=
  nodePacked 12 0 false
    [(0x7fcfbb8bdd0fef07, .force 7 52 (.fork 5 4 53)),
    (0x300010000000b0, .force 19 28 (.force 13 49 (.force 31 27 (.force 15 14 (.fork 26 16 48)))))]
    [34, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e01040_8000404420100008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e01040_8000444020100008,
     True.intro⟩

public theorem win_2002e00040_8000804080100008 : Winning 27 0x2002e00040 0x8000804080100008 :=
  nodePacked 15 0 false
    [(0x7fcf7f8f7d0f7f07, .force 7 52 (.fork 5 4 53)),
    (0x300010000000b0, .force 28 19 (.force 13 49 (.force 29 17 (.force 12 14 (.force 60 44 (.fork 45 30 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8001004000140008 : Winning 27 0x2002e00040 0x8001004000140008 :=
  nodePacked 33 0 false
    [(0x7bdcff9ddd09dfb5, .force 49 13 (.fork 17 1 29)),
    (0x2000020022002, .force 7 52 (.fork 5 4 53)),
    (0x400000000000000, .force 53 5 (.force 49 13 (.fork 17 1 29)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e40200_8000000024101048,
     True.intro⟩

public theorem win_2002e00040_8004004004100008 : Winning 27 0x2002e00040 0x8004004004100008 :=
  nodePacked 14 0 false
    [(0x7fcbff8ff90fbf07, .force 7 52 (.fork 5 4 53)),
    (0x300010000000b0, .force 2 10 (.force 28 19 (.force 29 17 (.force 30 31 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00040_8008004000180008 : Winning 27 0x2002e00040 0x8008004000180008 :=
  nodePacked 35 0 false
    [(0x7747ff87fd07ff07, .force 7 52 (.fork 5 4 53)),
    (0x10001000000090, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x20000000000000, .force 7 52 (.force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 4 9))))))]
    [5, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e40800_8000000004128088,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e40800_8000000084108088,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e40800_8000800004108088,
     True.intro⟩

public theorem win_2002e00040_8020004020100008 : Winning 27 0x2002e00040 0x8020004020100008 :=
  nodePacked 48 0 false
    [(0x7fdebf9f40066fb7, .force 19 28 (.force 31 27 (.fork 26 15 16))),
    (0x8000, .force 49 13 (.force 19 28 (.force 31 27 (.force 16 26 (.force 0 32 (.force 17 18 (.fork 51 34 50))))))),
    (0x89010000, .force 52 7 (.force 13 49 (.force 15 26 (.force 28 19 (.force 60 56 (.fork 12 14 44)))))),
    (0x10080000, .force 7 52 (.force 4 5 (.force 26 15 (.force 24 27 (.force 12 36 (.force 0 8 (.fork 16 31 32)))))))]
    [12, 26, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e41000_8021000024100008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e41000_8020004024100008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002e41000_8420000024100008,
     True.intro⟩

public theorem win_2002e00200_8000000020101048 : Winning 27 0x2002e00200 0x8000000020101048 :=
  nodePacked 46 0 false
    [(0x7fddbfdfdd0fcd95, .force 13 49 (.fork 5 1 53)),
    (0x22000000002022, .force 7 52 (.force 55 39 (.force 41 57 (.force 45 33 (.force 44 47 (.fork 38 4 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003c08000_4014110008 : Winning 27 0x2003c08000 0x4014110008 :=
  nodePacked 21 0 false
    [(0xdfd9dd9dc8001dd5, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x20022202200e2202, .force 7 52 (.force 55 39 (.force 5 53 (.force 0 10 (.force 42 63 (.force 8 59 (.fork 4 6 12))))))),
    (0x20, .force 52 7 (.force 13 49 (.force 29 17 (.force 45 61 (.force 60 30 (.force 48 56 (.fork 12 14 36))))))),
    (0x20000000000000, .force 7 52 (.force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.force 5 9 (.force 0 10 (.force 4 6 (.fork 12 8 14)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e08000_4014114008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e08000_4004014110008,
     True.intro⟩

public theorem win_2003e00000_20008181010 : Winning 27 0x2003e00000 0x20008181010 :=
  nodePacked 0 1 false
    [(0x222200000000222e, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 7 39 52))))),
    (0x5dcdf1cff407cdc0, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 63 42 43))))),
    (0x1000000000, .force 52 7 (.force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 63 42 43)))))),
    (0x80000c0000000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.force 15 10 (.fork 7 11 52))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e00001_10020008181010,
     True.intro⟩

public theorem win_2003e00000_20008181020 : Winning 27 0x2003e00000 0x20008181020 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 32 47 (.force 7 52 (.force 8 59 (.force 40 56 (.force 36 44 (.fork 39 38 55)))))),
    (0x7767f94ff4076e4e, .force 59 8 (.force 7 52 (.force 55 39 (.fork 63 0 51)))),
    (0x898009000008190, .force 62 2 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 63 0 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00000_20008181040 : Winning 27 0x2003e00000 0x20008181040 :=
  nodePacked 3 0 false
    [(0x1, .force 7 52 (.force 53 5 (.force 63 43 (.force 48 58 (.fork 15 11 26))))),
    (0x2222040000006626, .force 7 52 (.force 15 11 (.force 26 48 (.force 31 16 (.fork 63 43 47))))),
    (0x5dddf1dff4078990, .force 5 53 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 63 42 43))))),
    (0x8000080000000000, .force 5 53 (.force 7 52 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 15 10 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00000_20008181080 : Winning 27 0x2003e00000 0x20008181080 :=
  nodePacked 63 0 false
    [(0x50000010001, .force 53 5 (.force 48 58 (.force 49 13 (.force 51 50 (.force 55 59 (.force 54 52 (.fork 38 4 6))))))),
    (0x7fde70df70066b5e, .force 5 53 (.force 0 42 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x21880084008420, .force 29 17 (.force 42 0 (.force 13 49 (.force 61 45 (.fork 62 2 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00000_10020008181000 : Winning 27 0x2003e00000 0x10020008181000 :=
  nodePacked 0 1 false
    [(0x7bcef0ce70066bce, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x200c0000000020, .force 17 29 (.force 49 13 (.force 51 34 (.force 48 50 (.force 16 32 (.fork 26 15 31)))))),
    (0x401010184018400, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 63 42 43))))),
    (0x8000000000000000, .force 5 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 49 13 (.force 51 50 (.fork 17 29 34)))))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e00001_10020008181010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e00001_10021008181000,
     True.intro⟩

public theorem win_2003e00000_20020008181000 : Winning 27 0x2003e00000 0x20020008181000 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 32 47 (.force 7 52 (.force 8 59 (.force 40 56 (.force 36 44 (.fork 39 38 55)))))),
    (0x7747f94ff4076e6e, .force 59 8 (.force 7 52 (.force 55 39 (.fork 63 0 51)))),
    (0x898009000008190, .force 62 2 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 63 0 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00000_80020008181000 : Winning 27 0x2003e00000 0x80020008181000 :=
  nodePacked 63 0 false
    [(0x1008200200042001, .force 53 5 (.force 48 58 (.force 15 26 (.force 3 43 (.fork 7 11 52))))),
    (0x6002050420030116, .force 53 5 (.force 48 58 (.force 26 15 (.force 18 30 (.fork 3 33 43))))),
    (0xf75d8d9d400cee8, .force 29 17 (.force 13 49 (.force 61 45 (.force 42 0 (.fork 62 2 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004001089_45400000c00 : Winning 27 0x2004001089 0x45400000c00 :=
  nodePacked 46 1 false
    [(0xffeebb89bbab2122, .force 9 6 (.force 22 52 (.force 18 30 (.fork 48 15 33)))),
    (0x10000040544054, .force 63 29 (.force 48 15 (.force 16 32 (.force 53 58 (.fork 21 5 31))))),
    (0x1000200008200, .force 8 4 (.force 63 29 (.force 23 43 (.force 22 52 (.force 20 21 (.force 55 39 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004001089_4c400000c00 : Winning 27 0x2004001089 0x4c400000c00 :=
  nodePacked 46 1 false
    [(0xffeebb19bbbb2132, .force 9 6 (.force 22 52 (.force 18 30 (.fork 48 15 33)))),
    (0x10000040444004, .force 48 15 (.force 16 32 (.force 21 31 (.force 5 53 (.fork 4 6 8))))),
    (0x1000200008240, .force 8 4 (.force 29 63 (.force 22 52 (.force 60 41 (.force 2 1 (.force 30 18 (.fork 28 31 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004001089_445000000c00 : Winning 27 0x2004001089 0x445000000c00 :=
  nodePacked 34 1 false
    [(0xfffebb80fbfa6076, .force 48 15 (.force 32 16 (.fork 33 18 35))),
    (0x1000b00018100, .force 9 6 (.force 2 1 (.force 18 50 (.fork 22 30 52)))),
    (0x40200, .force 8 4 (.force 48 15 (.force 32 16 (.force 35 33 (.fork 51 17 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004001089_44c000000c00 : Winning 27 0x2004001089 0x44c000000c00 :=
  nodePacked 34 1 false
    [(0x54000040440246, .force 8 4 (.force 48 15 (.force 32 16 (.force 35 33 (.fork 51 17 19))))),
    (0xffabbb1bbbbbe130, .force 9 6 (.force 2 1 (.force 18 50 (.fork 22 30 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400800b_10000002100a4 : Winning 27 0x200400800b 0x10000002100a4 :=
  nodePacked 51 4 false
    [(0xff74ff1fe04e0f00, .force 27 39 (.force 25 24 (.force 12 38 (.fork 13 14 49)))),
    (0x82004013107000, .force 35 19 (.force 39 27 (.force 47 43 (.force 32 42 (.fork 34 17 33))))),
    (0x8008800000, .force 17 34 (.force 33 49 (.force 41 45 (.force 35 19 (.force 38 44 (.force 12 25 (.fork 14 13 50)))))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_1002002628000_22a00002c000000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_1002002628000_202a00002c000000,
     True.intro⟩

public theorem win_2004008029_1040000440480 : Winning 27 0x2004008029 0x1040000440480 :=
  nodePacked 62 1 false
    [(0x6, .force 21 53 (.force 31 16 (.force 63 47 (.force 60 61 (.force 30 45 (.force 29 28 (.fork 46 12 14))))))),
    (0xace79df7b907b50, .force 21 53 (.force 31 16 (.force 63 47 (.force 61 60 (.fork 1 2 41))))),
    (0xb5308200802b0000, .force 1 2 (.force 13 9 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 12 14 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080a8_111020200000800 : Winning 27 0x20040080a8 0x111020200000800 :=
  nodePacked 60 0 false
    [(0x401, .force 4 6 (.force 30 45 (.force 22 18 (.force 21 53 (.force 23 20 (.fork 55 38 39)))))),
    (0x7356, .force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42)))),
    (0xeeeefdddfbff0000, .force 0 10 (.force 1 2 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080c8_1004010400820 : Winning 27 0x20040080c8 0x1004010400820 :=
  nodePacked 63 0 false
    [(0x7776771f61177707, .force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51)))),
    (0x888088008a00010, .force 47 31 (.force 42 32 (.force 10 58 (.force 14 2 (.fork 12 9 13))))),
    (0x800080000000, .force 23 43 (.force 39 55 (.force 27 51 (.force 12 9 (.force 13 14 (.fork 25 24 49))))))]
    [19, 25] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004809088_4001008000600804,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004809088_4001048000600800,
     True.intro⟩

public theorem win_20040080c8_1004010480800 : Winning 27 0x20040080c8 0x1004010480800 :=
  nodePacked 25 0 false
    [(0xfff0ff9fe9b70537, .force 13 49 (.fork 12 9 14)),
    (0xe000000007200, .force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080c8_1004012400800 : Winning 27 0x20040080c8 0x1004012400800 :=
  nodePacked 19 0 false
    [(0x4000040000003707, .force 51 35 (.force 27 39 (.force 31 23 (.force 5 4 (.fork 21 16 53))))),
    (0x10, .force 12 9 (.force 14 13 (.force 10 2 (.force 42 58 (.force 47 32 (.force 63 31 (.fork 0 5 21))))))),
    (0x200020000004000, .force 5 4 (.force 0 10 (.force 1 2 (.fork 9 12 13)))),
    (0xbdfef99fe9b70000, .force 12 9 (.force 14 13 (.force 10 2 (.fork 5 0 4))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040880c8_1004012400820,
     True.intro⟩

public theorem win_200400900a_1000002400284 : Winning 27 0x200400900a 0x1000002400284 :=
  nodePacked 41 0 false
    [(0xa080898180a10001, .force 45 33 (.force 14 13 (.force 38 50 (.force 60 30 (.fork 44 28 35))))),
    (0x1f7e705e69166d70, .force 21 61 (.force 31 16 (.force 63 47 (.force 43 23 (.fork 42 0 40)))))]
    [19, 28, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1024800000842,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1124000000842,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1024000200842,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_2001024000000842,
     True.intro⟩

public theorem win_200400900a_1040002400280 : Winning 27 0x200400900a 0x1040002400280 :=
  nodePacked 41 0 false
    [(0xa000000000200001, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.fork 35 19 44))))),
    (0x11dcf9dfe9976850, .force 21 61 (.force 5 53 (.fork 0 2 10))),
    (0x4622000000000420, .force 2 0 (.force 13 14 (.force 45 33 (.fork 61 21 29))))]
    [2, 8, 19, 28, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1024000200842,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1024000200850,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1024800200840,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_1124000200840,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200440900c_81024000200840,
     True.intro⟩

public theorem win_2004009088_1024810000800 : Winning 27 0x2004009088 0x1024810000800 :=
  nodePacked 44 0 false
    [(0x200000002000677, .force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.fork 45 47 60))))),
    (0xfdfeed97e9ff0100, .force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))),
    (0x6000, .force 6 9 (.force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004009088_1124010000800 : Winning 27 0x2004009088 0x1124010000800 :=
  nodePacked 35 0 false
    [(0x200000002006677, .force 22 52 (.force 51 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0xfdfeed97e9ff0100, .force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040180a0_1040180200001 : Winning 27 0x20040180a0 0x1040180200001 :=
  nodePacked 63 1 false
    [(0x6eeed9de3b9a7756, .force 22 52 (.force 30 18 (.force 3 11 (.fork 60 41 45)))),
    (0x20000000808, .force 22 52 (.force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))),
    (0x1110200040440000, .force 3 11 (.force 23 43 (.force 39 55 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 51 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040180a0_8001000180200001 : Winning 27 0x20040180a0 0x8001000180200001 :=
  nodePacked 42 1 false
    [(0x6aeed9dc3b9a7356, .force 58 10 (.force 22 52 (.force 30 18 (.force 60 45 (.fork 3 11 41))))),
    (0xc08, .force 22 52 (.force 2 62 (.force 18 30 (.force 6 4 (.force 34 50 (.fork 38 46 54)))))),
    (0x1110220240440000, .force 3 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 2 58)))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2104208c00_8021840000010001,
     True.intro⟩

public theorem win_2004018c00_1840100200001 : Winning 27 0x2004018c00 0x1840100200001 :=
  nodePacked 63 1 false
    [(0x6eee59d0bb9e7376, .force 41 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))),
    (0x400088, .force 41 56 (.force 9 8 (.force 25 57 (.force 13 49 (.force 12 14 (.force 51 38 (.fork 27 24 39))))))),
    (0x1110220e40000000, .force 3 7 (.force 43 23 (.force 27 59 (.force 25 24 (.force 13 49 (.force 12 14 (.fork 51 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004041401_1220200400008 : Winning 27 0x2004041401 0x1220200400008 :=
  nodePacked 60 1 false
    [(0x6bde48cce9a3ebf6, .force 44 28 (.force 42 58 (.force 32 47 (.fork 40 20 36)))),
    (0x8420951112180000, .force 15 5 (.force 14 13 (.force 2 6 (.fork 50 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004048c00_1820200400008 : Winning 27 0x2004048c00 0x1820200400008 :=
  nodePacked 60 0 false
    [(0xb3, .force 42 58 (.force 8 9 (.force 25 59 (.force 27 24 (.force 51 39 (.force 12 38 (.fork 13 14 49))))))),
    (0x61dc79ddf9bb0004, .force 8 9 (.force 0 5 (.force 12 4 (.force 13 14 (.force 42 58 (.fork 25 49 59)))))),
    (0x5040, .force 5 0 (.force 21 53 (.force 16 31 (.force 17 19 (.force 25 29 (.force 13 49 (.fork 9 1 8))))))),
    (0x2000100, .force 0 5 (.force 45 30 (.force 42 58 (.force 63 21 (.force 61 62 (.force 29 13 (.force 46 12 (.force 34 38 (.force 51 17 (.force 27 39 (.fork 59 43 55))))))))))),
    (0x202000000002200, .force 5 0 (.force 21 53 (.force 16 31 (.force 17 19 (.force 25 29 (.force 27 24 (.force 59 43 (.fork 42 8 58)))))))),
    (0x8c20040000000000, .force 8 9 (.force 0 5 (.force 12 4 (.force 13 14 (.force 25 49 (.force 24 27 (.fork 40 20 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200023_421040100000400 : Winning 27 0x2004200023 0x421040100000400 :=
  nodePacked 63 2 false
    [(0x59dcd9dcd9ddd9dc, .force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))),
    (0x202200222022200, .force 3 2 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x2000020000000000, .force 9 13 (.force 31 16 (.force 15 47 (.force 3 2 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208088_1000000460820 : Winning 27 0x2004208088 0x1000000460820 :=
  nodePacked 51 0 false
    [(0xfff6775773107757, .force 19 35 (.force 27 39 (.fork 31 16 23))),
    (0x800080010000, .force 19 35 (.force 39 27 (.force 55 23 (.fork 38 4 36)))),
    (0x80800880000, .force 16 31 (.force 27 39 (.force 25 24 (.force 12 38 (.fork 13 14 49))))),
    (0x8008000000, .force 19 35 (.force 31 16 (.force 63 47 (.force 43 23 (.force 55 59 (.force 38 4 (.force 12 25 (.fork 14 13 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208088_1024800080800 : Winning 27 0x2004208088 0x1024800080800 :=
  nodePacked 44 0 false
    [(0x80208c8100000421, .force 22 52 (.force 30 18 (.force 60 45 (.force 28 12 (.fork 31 16 29))))),
    (0x7fde61167bd07356, .force 31 16 (.force 5 53 (.force 63 47 (.fork 0 10 42)))),
    (0x80070000, .force 5 53 (.force 0 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
