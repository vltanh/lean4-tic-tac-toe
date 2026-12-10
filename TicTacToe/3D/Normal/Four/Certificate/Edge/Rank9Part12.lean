module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_15000e88004_104800800010008b : Winning 24 0x15000e88004 0x104800800010008b :=
  nodePacked 57 4 false
    [(0x9b36022ff057f70, .force 42 62 (.force 41 43 (.fork 44 32 35))),
    (0xe4049e0900000000, .force 31 27 (.force 16 26 (.force 17 18 (.fork 25 28 29))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800104_800048110000120b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800104_800048110000104b,
     True.intro⟩

public theorem win_15000ea8000_100800840010008b : Winning 24 0x15000ea8000 0x100800840010008b :=
  nodePacked 2 4 false
    [(0xedb7fe2bcd057f70, .fork 25 28 29),
    (0x200000032000000, .force 54 6 (.force 31 27 (.fork 16 18 26)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15000ea8004_104800840010008b,
     True.intro⟩

public theorem win_15000ea8000_100800840010008d : Winning 24 0x15000ea8000 0x100800840010008d :=
  nodePacked 1 4 false
    [(0xedb3fe2bcd017f70, .fork 25 28 29),
    (0x200000032000000, .force 54 6 (.force 31 27 (.fork 16 18 26))),
    (0x4000000000000, .force 18 16 (.fork 25 28 29))]
    [18, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15000ea8002_100800840014008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15000ea8002_104800840010008d,
     True.intro⟩

public theorem win_15000ea8000_1048008400100089 : Winning 24 0x15000ea8000 0x1048008400100089 :=
  nodePacked 57 1 false
    [(0xedb7fe2bcd057f70, .fork 25 28 29),
    (0x32000000, .force 31 27 (.fork 16 18 26))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800300_800048110000104b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800300_800048110000104d,
     True.intro⟩

public theorem win_15001e88000_100800801010008b : Winning 24 0x15001e88000 0x100800801010008b :=
  nodePacked 2 4 false
    [(0xedb6ee0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x208c001000, .force 44 32 (.force 41 35 (.fork 42 43 62))),
    (0x201000000010000, .force 54 6 (.force 42 62 (.force 41 43 (.fork 44 32 35)))),
    (0x100000000000, .force 12 48 (.force 14 13 (.fork 6 10 54)))]
    [17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88004_100800801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88004_100800841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88004_104800801010008b,
     True.intro⟩

public theorem win_15001e88000_100800801010008d : Winning 24 0x15001e88000 0x100800801010008d :=
  nodePacked 1 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x201000100010000, .force 54 6 (.force 27 31 (.force 26 25 (.force 41 61 (.fork 56 8 11))))),
    (0x2000120800000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [17, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88002_100800801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88002_100800841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001e88002_104800801010008d,
     True.intro⟩

public theorem win_15001e88000_1008008010120089 : Winning 24 0x15001e88000 0x1008008010120089 :=
  nodePacked 34 1 false
    [(0xedb6ee0b62046f70, .force 31 27 (.force 26 16 (.fork 48 12 37))),
    (0x208c001000, .force 44 32 (.force 42 46 (.fork 41 35 43))),
    (0x201000000010000, .force 54 6 (.force 42 46 (.force 41 43 (.fork 44 32 35)))),
    (0x100000000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [1, 2, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88000_100800801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88000_100800801012008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88000_1048008010120089,
     True.intro⟩

public theorem win_15001e88000_1008008410100089 : Winning 24 0x15001e88000 0x1008008410100089 :=
  nodePacked 17 1 false
    [(0xedb6ee2062007f70, .force 44 32 (.force 31 27 (.fork 16 18 26))),
    (0x201000b00050000, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100004000000, .force 12 48 (.force 29 25 (.force 31 27 (.fork 63 46 47)))),
    (0x88000000, .force 18 16 (.force 26 30 (.force 29 25 (.fork 48 12 37))))]
    [1, 2, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8000_100800841010008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8000_100800841010008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8000_1048008410100089,
     True.intro⟩

public theorem win_15001e88000_1048008010100089 : Winning 24 0x15001e88000 0x1048008010100089 :=
  nodePacked 57 1 false
    [(0xeca0fe2862000f70, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50)))),
    (0x116000000047000, .force 44 32 (.force 41 35 (.force 27 31 (.fork 25 9 26)))),
    (0x1000300010000, .force 27 31 (.force 56 8 (.force 26 25 (.force 11 41 (.fork 59 43 58))))),
    (0x8c000000, .force 8 56 (.force 44 32 (.force 41 35 (.force 25 9 (.fork 42 43 59)))))]
    [1, 2, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800100_880048110000100b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800100_880048110000100d,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800100_8800481100001209,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800100_8800481100001049,
     True.intro⟩

public theorem win_15004688100_1000022240101011 : Winning 24 0x15004688100 0x1000022240101011 :=
  nodePacked 45 1 false
    [(0xeeeecc8da0876eee, .force 24 56 (.fork 25 27 28)),
    (0x11000001b000000, .force 44 32 (.force 47 46 (.fork 31 16 63))),
    (0x1100000000000, .force 28 25 (.force 16 31 (.force 18 17 (.force 54 6 (.force 50 14 (.force 62 58 (.fork 2 34 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15004688100_1000222040101011 : Winning 24 0x15004688100 0x1000222040101011 :=
  nodePacked 33 1 false
    [(0xeeeecc8da0876eee, .force 24 56 (.fork 25 27 28)),
    (0x11100000b000000, .force 16 31 (.force 18 17 (.force 50 14 (.force 34 2 (.fork 32 35 44))))),
    (0x10000000, .force 44 32 (.force 24 56 (.force 27 25 (.fork 31 16 23)))),
    (0x100000000000, .force 28 25 (.force 16 31 (.force 18 17 (.force 3 48 (.force 35 51 (.force 34 32 (.fork 50 2 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15006c00102_111000000810001d : Winning 24 0x15006c00102 0x111000000810001d :=
  nodePacked 48 5 false
    [(0xeeeefe0ff12f7ee0, .fork 37 15 39),
    (0xa000008000, .fork 12 24 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_15008621020_1008008440108011 : Winning 24 0x15008621020 0x1008008440108011 :=
  nodePacked 45 1 false
    [(0xefb6de2b008d6f8e, .force 54 6 (.force 25 29 (.fork 24 26 48))),
    (0x10000b7000040, .force 37 53 (.force 41 33 (.fork 44 32 35)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28642300028_1208210008028003,
     True.intro⟩

public theorem win_15008621020_1008208400108011 : Winning 24 0x15008621020 0x1008208400108011 :=
  nodePacked 30 1 false
    [(0xcdb7de2b90894fce, .force 25 29 (.fork 26 18 24)),
    (0x2200000020002000, .force 54 6 (.force 26 18 (.fork 24 25 48))),
    (0x5040000, .force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.fork 6 3 54))))),
    (0x2000000, .force 18 26 (.force 48 24 (.force 3 33 (.fork 6 9 54))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15048621020_1048208400108011,
     True.intro⟩

public theorem win_15008621020_1048008400108011 : Winning 24 0x15008621020 0x1048008400108011 :=
  nodePacked 57 1 false
    [(0xedb6de2b908d6fce, .force 25 29 (.fork 24 26 48)),
    (0x1000005000000, .force 25 29 (.force 41 9 (.fork 44 32 35))),
    (0x22000000, .force 24 48 (.force 56 8 (.force 59 58 (.force 43 11 (.force 41 42 (.fork 44 32 35))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1056248020400_1048208500008021,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1056248020400_1208208500008021,
     True.intro⟩

public theorem win_15048601020_1008208000128011 : Winning 24 0x15048601020 0x1008208000128011 :=
  nodePacked 34 1 false
    [(0xefb6de2bb0806f8e, .force 54 6 (.force 26 18 (.fork 24 25 48))),
    (0x10000070d0040, .force 32 44 (.force 37 53 (.fork 42 46 47)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15448601020_1048208000128011,
     True.intro⟩

public theorem win_15048601020_1008208400108011 : Winning 24 0x15048601020 0x1008208400108011 :=
  nodePacked 17 1 false
    [(0xcdb7de2b90894fce, .force 25 29 (.fork 26 18 24)),
    (0x2200000020002000, .force 54 6 (.force 26 18 (.fork 24 25 48))),
    (0x5040000, .force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.fork 6 3 54))))),
    (0x2000000, .force 18 26 (.force 48 24 (.force 3 33 (.fork 6 9 54))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15048621020_1048208400108011,
     True.intro⟩

public theorem win_15048601020_1048208000108011 : Winning 24 0x15048601020 0x1048208000108011 :=
  nodePacked 57 1 false
    [(0xedb6de2bb0896fce, .force 26 18 (.fork 24 25 48)),
    (0x7040000, .force 44 32 (.force 41 35 (.force 61 1 (.fork 53 37 49)))),
    (0x1000000000000, .force 26 18 (.force 25 24 (.force 28 19 (.fork 29 17 31))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_18443601020_1048000018128401,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_18443601020_1208000018128401,
     True.intro⟩

public theorem win_15048620020_1048208400108001 : Winning 24 0x15048620020 0x1048208400108001 :=
  nodePacked 57 1 false
    [(0xcdb7de2b90895fde, .force 25 29 (.fork 26 18 24)),
    (0x2000000027042000, .force 4 55 (.force 7 6 (.fork 37 52 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1504a600020_1008208000128401 : Winning 24 0x1504a600020 0x1008208000128401 :=
  nodePacked 34 1 false
    [(0xedb7de2bb0897bde, .fork 26 18 24),
    (0x200000005040000, .force 54 6 (.force 55 4 (.fork 53 37 52)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1544a600020_1048208000128401,
     True.intro⟩

public theorem win_1504a600020_1048208000108401 : Winning 24 0x1504a600020 0x1048208000108401 :=
  nodePacked 57 1 false
    [(0xedb7de2bb0897bde, .fork 26 18 24),
    (0x405040000, .force 17 29 (.force 41 9 (.fork 44 32 35)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1c443600020_1048200008128401,
     True.intro⟩

public theorem win_1504a600400_1008208000128021 : Winning 24 0x1504a600400 0x1008208000128021 :=
  nodePacked 34 1 false
    [(0xedb7de2bb0897bde, .fork 26 18 24),
    (0x200000005040000, .force 54 6 (.force 42 46 (.force 41 43 (.fork 44 32 35))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1544a600400_1048208000128021,
     True.intro⟩

public theorem win_1504a600400_1048208000108021 : Winning 24 0x1504a600400 0x1048208000108021 :=
  nodePacked 57 1 false
    [(0xedb7de2bb0897bde, .fork 26 18 24),
    (0x405040000, .force 17 29 (.force 41 9 (.fork 44 32 35)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym34 (by decide +kernel) (by decide +kernel) win_56021a40040_8021481200001208,
     True.intro⟩

public theorem win_15104608100_1000102000115011 : Winning 24 0x15104608100 0x1000102000115011 :=
  nodePacked 28 1 false
    [(0xeeeeee8ee0862eee, .force 24 56 (.fork 25 19 27)),
    (0x2080000, .force 6 54 (.force 18 30 (.force 56 24 (.force 11 41 (.force 3 7 (.force 33 48 (.force 34 35 (.force 2 50 (.fork 42 46 62))))))))),
    (0x111000009000000, .force 30 18 (.force 29 31 (.fork 25 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_15204688000_1000222040101011 : Winning 24 0x15204688000 0x1000222040101011 :=
  nodePacked 8 1 false
    [(0xeeeecc8da0876eee, .force 24 56 (.fork 25 27 28)),
    (0x11100000b000000, .force 16 31 (.force 18 17 (.force 50 14 (.force 34 2 (.fork 32 35 44))))),
    (0x10000000, .force 44 32 (.force 24 56 (.force 27 25 (.fork 31 16 23)))),
    (0x100000000000, .force 28 25 (.force 16 31 (.force 18 17 (.force 3 48 (.force 35 51 (.force 34 32 (.fork 50 2 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15400e88000_100800800012008b : Winning 24 0x15400e88000 0x100800800012008b :=
  nodePacked 2 4 false
    [(0xadb5ba29ff057f70, .fork 42 46 62),
    (0x4200440000000000, .force 54 6 (.force 18 50 (.force 26 30 (.fork 31 16 27))))]
    [33, 49, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88004_100800820012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88004_100a00800012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88004_104800800012008b,
     True.intro⟩

public theorem win_15400e88000_100800800012008d : Winning 24 0x15400e88000 0x100800800012008d :=
  nodePacked 1 4 false
    [(0x20004e0000005670, .force 28 25 (.force 31 27 (.force 30 29 (.fork 26 16 18)))),
    (0xcfb7b02bff052900, .force 54 6 (.force 42 46 (.fork 41 43 61)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88002_104800800012008d,
     True.intro⟩

public theorem win_15400e88000_1048008000120089 : Winning 24 0x15400e88000 0x1048008000120089 :=
  nodePacked 57 1 false
    [(0xedb72022ff057f70, .force 42 46 (.force 41 43 (.fork 44 32 35))),
    (0xde0900000000, .force 31 27 (.force 28 25 (.force 30 29 (.fork 26 16 18))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_1044c60c00200_880c480000041048,
     transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_1044c60c00200_808c480000041048,
     True.intro⟩

public theorem win_15408601020_1008008040128011 : Winning 24 0x15408601020 0x1008008040128011 :=
  nodePacked 45 1 false
    [(0xedb70a2ab78d6fce, .force 46 42 (.fork 44 32 47)),
    (0x900100000000, .force 37 53 (.force 41 33 (.fork 42 43 46))),
    (0x200440000000000, .force 54 6 (.force 37 53 (.force 41 33 (.fork 44 32 35))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_16048c20028_1048208400108081,
     True.intro⟩

public theorem win_15408601020_1008208000128011 : Winning 24 0x15408601020 0x1008208000128011 :=
  nodePacked 30 1 false
    [(0xefb6de2bb0806f8e, .force 54 6 (.force 26 18 (.fork 24 25 48))),
    (0x10000070d0040, .force 32 44 (.force 37 53 (.fork 42 46 47)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15448601020_1048208000128011,
     True.intro⟩

public theorem win_15408601020_1048008000128011 : Winning 24 0x15408601020 0x1048008000128011 :=
  nodePacked 57 1 false
    [(0xed970a0ab78d6fce, .force 32 44 (.force 42 46 (.fork 37 47 53))),
    (0x100000000, .force 42 46 (.force 41 43 (.force 9 25 (.fork 1 13 61)))),
    (0x20d42000000000, .force 24 48 (.force 26 25 (.force 50 14 (.fork 18 2 30))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1056248020020_1048208500008401,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1056248020020_1208208500008401,
     True.intro⟩

public theorem win_1540a600020_1008008040128401 : Winning 24 0x1540a600020 0x1008008040128401 :=
  nodePacked 45 1 false
    [(0xe9b70a2ab18d7bde, .force 46 42 (.fork 44 32 47)),
    (0x600d40104000000, .force 54 6 (.force 55 4 (.fork 53 37 52)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2646a100020_1208218000028401,
     True.intro⟩

public theorem win_1540a600020_1008208000128401 : Winning 24 0x1540a600020 0x1008208000128401 :=
  nodePacked 30 1 false
    [(0xedb7de2bb0897bde, .fork 26 18 24),
    (0x200000005040000, .force 54 6 (.force 55 4 (.fork 53 37 52)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1544a600020_1048208000128401,
     True.intro⟩

public theorem win_1540a600020_1048008000128401 : Winning 24 0x1540a600020 0x1048008000128401 :=
  nodePacked 57 1 false
    [(0xedb7902bb58d79de, .force 42 46 (.fork 41 9 43)),
    (0x4e0000000200, .force 19 28 (.force 31 23 (.fork 26 16 24)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5624c020020_1048208400108401,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_5624c020020_1208208400108401,
     True.intro⟩

public theorem win_1540a600400_1008008040128021 : Winning 24 0x1540a600400 0x1008008040128021 :=
  nodePacked 45 1 false
    [(0xabb79a2bb08d3b0e, .force 54 6 (.force 42 46 (.fork 26 24 58))),
    (0x44004400050040d0, .force 44 32 (.force 41 35 (.force 61 1 (.force 13 29 (.fork 37 33 49)))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2646a100400_1208218000028021,
     True.intro⟩

public theorem win_1540a600400_1008208000128021 : Winning 24 0x1540a600400 0x1008208000128021 :=
  nodePacked 30 1 false
    [(0xedb7de2bb0897bde, .fork 26 18 24),
    (0x200000005040000, .force 54 6 (.force 42 46 (.force 41 43 (.fork 44 32 35))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1544a600400_1048208000128021,
     True.intro⟩

public theorem win_1540a600400_1048008000128021 : Winning 24 0x1540a600400 0x1048008000128021 :=
  nodePacked 57 1 false
    [(0xe9b79a2bb08d7bde, .force 42 46 (.fork 26 24 58)),
    (0x400440005000000, .force 44 32 (.fork 41 9 35))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423840040_8021481200001208,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_26423840040_8401481200001208,
     True.intro⟩

public theorem win_15448600020_1048208000128001 : Winning 24 0x15448600020 0x1048208000128001 :=
  nodePacked 57 1 false
    [(0xedb70022b78d7fde, .force 42 46 (.force 41 43 (.fork 44 32 35))),
    (0xde0900000000, .force 4 55 (.force 7 6 (.fork 37 52 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_16002404043_400e0000803018 : Winning 24 0x16002404043 0x400e0000803018 :=
  nodePacked 63 2 false
    [(0x1000000008424, .force 60 20 (.force 62 61 (.force 30 46 (.fork 26 18 50)))),
    (0x7fbaf09ff93f0b80, .force 10 2 (.force 15 5 (.fork 26 48 50))),
    (0x4000004000000, .force 36 39 (.force 32 44 (.force 28 19 (.force 20 60 (.fork 16 24 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16002404043_80400e0000003018 : Winning 24 0x16002404043 0x80400e0000003018 :=
  nodePacked 23 2 false
    [(0x6fbfb09fdd0f8fa4, .fork 20 21 60),
    (0x1000000000300000, .force 10 2 (.force 15 5 (.fork 26 48 50)))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16002c04043_80400e0020003018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16002c04043_80404e0000003018,
     True.intro⟩

public theorem win_16004602108_80000e0020801011 : Winning 24 0x16004602108 0x80000e0020801011 :=
  nodePacked 46 1 false
    [(0x7efdb09fd01fcee6, .force 24 56 (.fork 25 27 49)),
    (0x10200000b000000, .force 14 50 (.fork 30 18 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_16004602108_80004e0000801011 : Winning 24 0x16004602108 0x80004e0000801011 :=
  nodePacked 29 1 false
    [(0x7ffdb09fd91dcee6, .fork 25 17 49),
    (0x2000002020000, .force 30 18 (.fork 31 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_16006c00022_100000800010848d : Winning 24 0x16006c00022 0x100000800010848d :=
  nodePacked 11 4 false
    [(0xedb5de1fb12f5110, .force 6 54 (.fork 13 9 49)),
    (0x40, .force 14 50 (.fork 13 9 49)),
    (0x24a000000002200, .force 27 24 (.fork 19 28 31)),
    (0x8000000, .force 51 12 (.fork 13 9 49)),
    (0x200000000000, .force 30 18 (.fork 13 9 49))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00822_100000804010848d,
     True.intro⟩

public theorem win_16006c00022_100000804010840d : Winning 24 0x16006c00022 0x100000804010840d :=
  nodePacked 45 4 false
    [(0x258000000000010, .force 27 24 (.fork 19 28 31)),
    (0x40, .force 14 50 (.fork 13 9 49)),
    (0xeda7de1fb12f7300, .force 6 54 (.fork 7 4 52)),
    (0x800, .force 7 52 (.fork 6 4 54)),
    (0x8000000, .force 51 12 (.fork 13 9 49))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426400030_820000802b501,
     True.intro⟩

public theorem win_16006c00402_10000080001080ad : Winning 24 0x16006c00402 0x10000080001080ad :=
  nodePacked 11 4 false
    [(0x91090010, .force 6 54 (.force 8 9 (.fork 42 58 59))),
    (0xefffde1f20267300, .force 27 24 (.fork 19 28 31)),
    (0x8000000, .force 51 12 (.force 56 41 (.fork 8 9 24))),
    (0x200000000000, .force 30 18 (.force 8 9 (.fork 24 27 56)))]
    [6, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00c02_10000080001080ed,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00c02_10000080401080ad,
     True.intro⟩

public theorem win_16006c00402_100000804010802d : Winning 24 0x16006c00402 0x100000804010802d :=
  nodePacked 45 4 false
    [(0xefffde1f20267350, .force 27 24 (.fork 19 28 31)),
    (0x91090800, .force 7 52 (.force 33 41 (.fork 49 13 17))),
    (0x8000000, .force 51 12 (.force 33 41 (.fork 49 13 17)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426400410_820000802b121,
     True.intro⟩

public theorem win_16006c00802_10000080001080ad : Winning 24 0x16006c00802 0x10000080001080ad :=
  nodePacked 10 4 false
    [(0x91090010, .force 6 54 (.force 8 9 (.fork 42 58 59))),
    (0xefffde1f20267300, .force 27 24 (.fork 19 28 31)),
    (0x8000000, .force 51 12 (.force 56 41 (.fork 8 9 24))),
    (0x200000000000, .force 30 18 (.force 8 9 (.fork 24 27 56)))]
    [6, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00c02_10000080001080ed,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00c02_10000080401080ad,
     True.intro⟩

public theorem win_16006c00802_100000800010848d : Winning 24 0x16006c00802 0x100000800010848d :=
  nodePacked 5 4 false
    [(0xedb5de1fb12f5110, .force 6 54 (.fork 13 9 49)),
    (0x40, .force 14 50 (.fork 13 9 49)),
    (0x24a000000002200, .force 27 24 (.fork 19 28 31)),
    (0x8000000, .force 51 12 (.fork 13 9 49)),
    (0x200000000000, .force 30 18 (.fork 13 9 49))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16006c00822_100000804010848d,
     True.intro⟩

public theorem win_16006c00802_100000804010808d : Winning 24 0x16006c00802 0x100000804010808d :=
  nodePacked 45 4 false
    [(0xeef7dc1db12f7350, .fork 41 33 56),
    (0x8000000, .force 51 12 (.fork 41 33 56)),
    (0x108020200000000, .force 27 24 (.fork 19 28 31))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426404010_820000802b121,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2a426404010_820000802b501,
     True.intro⟩

public theorem win_16008440a08_100020807001101 : Winning 24 0x16008440a08 0x100020807001101 :=
  nodePacked 4 1 false
    [(0xf6ee7407f0bb6466, .force 59 43 (.fork 7 15 52)),
    (0x11000000008080, .force 36 39 (.force 21 55 (.force 23 20 (.fork 43 59 63)))),
    (0x889000000000, .force 48 33 (.fork 7 15 52))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16008440a18_900020807001101,
     True.intro⟩

public theorem win_16008440a08_100020807001110 : Winning 24 0x16008440a08 0x100020807001110 :=
  nodePacked 0 1 false
    [(0xf6eef890f0bb6466, .force 48 33 (.fork 7 15 52)),
    (0x11000000008080, .force 36 39 (.force 2 1 (.force 42 62 (.fork 32 44 47)))),
    (0x40700000000, .force 59 43 (.fork 7 15 52))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16008440a09_900020807001110,
     True.intro⟩

public theorem win_16008440a08_900020807000140 : Winning 24 0x16008440a08 0x900020807000140 :=
  nodePacked 42 0 false
    [(0xf0eff897f0bb7437, .fork 7 15 52),
    (0x10000000008080, .force 2 62 (.fork 34 46 50))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_260083c0208_2d7410080,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_260083c0208_2b7410080,
     True.intro⟩

public theorem win_16008440a08_900020807001100 : Winning 24 0x16008440a08 0x900020807001100 :=
  nodePacked 42 0 false
    [(0xf0ff6006f0bbe4e6, .force 36 39 (.fork 32 44 47)),
    (0x989100000000, .force 48 33 (.force 34 46 (.fork 2 50 62)))]
    [0, 4, 57, 58] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_260083c0208_1000097410081,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_260083c0208_1000197410080,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_260083c0208_10000d7410080,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_260083c0208_10000b7410080,
     True.intro⟩

public theorem win_16008c20028_1008008440108081 : Winning 24 0x16008c20028 0x1008008440108081 :=
  nodePacked 45 1 false
    [(0x6fb7d010b72d7f16, .force 54 6 (.force 41 33 (.fork 43 42 63))),
    (0x80000e0b00000040, .force 21 53 (.force 25 29 (.fork 19 28 31)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_28642300028_1208210008028003,
     True.intro⟩

public theorem win_16008c20028_1008208400108081 : Winning 24 0x16008c20028 0x1008208400108081 :=
  nodePacked 30 1 false
    [(0xedb7de1b33207f56, .force 18 26 (.fork 19 16 31)),
    (0x80090000, .force 21 53 (.force 25 29 (.fork 26 18 24))),
    (0x200000004040000, .force 54 6 (.force 21 53 (.force 25 29 (.fork 19 28 31))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16048c20028_1048208400108081,
     True.intro⟩

public theorem win_16008c20028_1048008400108081 : Winning 24 0x16008c20028 0x1048008400108081 :=
  nodePacked 57 1 false
    [(0xed07de1b05057f56, .force 21 53 (.force 25 29 (.fork 19 28 31))),
    (0xb2080000, .force 63 43 (.force 53 21 (.force 49 61 (.force 48 58 (.fork 33 1 18))))),
    (0xb0000000200000, .force 19 31 (.force 25 28 (.force 41 9 (.fork 43 42 63))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym46 (by decide +kernel) (by decide +kernel) win_18443601400_1208000018128021,
     transportedSparse sym46 (by decide +kernel) (by decide +kernel) win_18443601400_1048000018128021,
     True.intro⟩

public theorem win_1600c200304_b000e0002004800 : Winning 24 0x1600c200304 0xb000e0002004800 :=
  nodePacked 58 0 false
    [(0x70def09ff1df34db, .force 53 5 (.fork 48 15 63)),
    (0x8021000000008020, .force 39 36 (.force 55 4 (.force 31 16 (.fork 23 7 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600c280300_b000e0082000800 : Winning 24 0x1600c280300 0xb000e0082000800 :=
  nodePacked 58 0 false
    [(0xf0f6f00f71d774ff, .force 39 36 (.fork 15 48 51)),
    (0x9009000008000, .force 50 14 (.force 55 4 (.force 53 5 (.fork 54 52 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16014c00012_100010800010104d : Winning 24 0x16014c00012 0x100010800010104d :=
  nodePacked 9 5 false
    [(0xa0000000202420, .force 14 50 (.force 19 25 (.force 31 27 (.fork 30 18 29)))),
    (0xef5fee1feb0f8980, .force 21 55 (.fork 5 13 53))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16014c00212_100010800010504d,
     True.intro⟩

public theorem win_1601c200300_b000e0002010800 : Winning 24 0x1601c200300 0xb000e0002010800 :=
  nodePacked 58 0 false
    [(0xf0f6f00fe1de74ff, .force 39 36 (.fork 15 48 51)),
    (0x9009000008000, .force 53 5 (.force 55 4 (.force 50 14 (.fork 54 52 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16042604800_10002e0000808088 : Winning 24 0x16042604800 0x10002e0000808088 :=
  nodePacked 63 0 false
    [(0x6ffbd00fb91b3777, .force 39 36 (.fork 26 18 50)),
    (0x4009004040000, .force 55 4 (.fork 51 12 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_16047400100_1100000018145001 : Winning 24 0x16047400100 0x1100000018145001 :=
  nodePacked 44 1 false
    [(0xeeefee0ea0ab0e7e, .force 52 7 (.fork 36 32 39)),
    (0x9100008080, .force 13 49 (.force 41 35 (.fork 42 43 59))),
    (0x2000, .force 15 48 (.force 52 7 (.fork 36 32 39))),
    (0x10000000000000, .force 48 15 (.force 13 49 (.fork 36 32 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_16048c20020_1048208400108001 : Winning 24 0x16048c20020 0x1048208400108001 :=
  nodePacked 57 1 false
    [(0xedb7de1b33207fde, .force 18 26 (.fork 19 16 31)),
    (0x840d0000, .force 7 52 (.force 4 6 (.fork 21 53 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1604a200440_1008208000128021 : Winning 24 0x1604a200440 0x1008208000128021 :=
  nodePacked 34 1 false
    [(0xadb79a1bb5cd3b9a, .force 46 42 (.fork 14 2 62)),
    (0x4000440000004004, .force 26 24 (.fork 22 18 54)),
    (0x200000000000000, .force 54 22 (.force 46 42 (.fork 14 2 62)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1644a200440_1048208000128021,
     True.intro⟩

end TicTacToe.Qubic
