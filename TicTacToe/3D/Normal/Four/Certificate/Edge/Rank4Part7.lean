module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1049_8080000000204 : Winning 29 0x1049 0x8080000000204 :=
  nodePacked 60 1 false
    [(0xeef6e6eeeeeeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 22 41 (.force 38 54 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56)))))))),
    (0x101101111010000, .force 22 41 (.force 38 54 (.force 4 8 (.force 21 55 (.fork 20 23 40))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_18000000000204 : Winning 29 0x1049 0x18000000000204 :=
  nodePacked 60 1 false
    [(0xeee6eeeeeeeeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))),
    (0x101101111010000, .force 22 41 (.force 38 54 (.force 20 40 (.force 21 23 (.fork 4 8 55))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_88000000000204 : Winning 29 0x1049 0x88000000000204 :=
  nodePacked 60 1 false
    [(0x6760eeeeeeeeeca2, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10001000000110, .force 44 28 (.force 41 22 (.force 38 35 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))),
    (0x7100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x10000100000, .force 22 41 (.force 38 54 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.force 63 21 (.fork 46 29 34))))))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_100b0000000020,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_100e0000000020,
     True.intro⟩

public theorem win_1049_208000000000204 : Winning 29 0x1049 0x208000000000204 :=
  nodePacked 60 1 false
    [(0xecf6eceeeceeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 40 20 (.force 44 28 (.force 41 22 (.force 42 43 (.force 38 35 (.force 46 34 (.fork 63 21 29))))))),
    (0x101011101110000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62))))))),
    (0x100012000000, .force 41 22 (.force 4 8 (.force 7 5 (.force 11 15 (.force 56 26 (.force 20 40 (.fork 52 36 48)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_111020000000020,
     True.intro⟩

public theorem win_1049_280000000000204 : Winning 29 0x1049 0x280000000000204 :=
  nodePacked 60 1 false
    [(0xed37edb7edb7edb2, .force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54)))),
    (0x48004800480000, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100012000000, .force 41 22 (.force 4 8 (.force 7 5 (.force 11 15 (.force 56 26 (.force 20 40 (.fork 52 36 48)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_111080000000020,
     True.intro⟩

public theorem win_1049_808000000000204 : Winning 29 0x1049 0x808000000000204 :=
  nodePacked 60 1 false
    [(0x6676eeeeeeeeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x1000000110, .force 40 20 (.force 44 28 (.force 41 22 (.force 42 43 (.force 38 35 (.force 46 34 (.fork 63 21 29))))))),
    (0x101110111110000, .force 22 41 (.force 38 54 (.force 4 8 (.force 7 5 (.force 55 21 (.force 37 52 (.fork 39 23 36)))))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_100b0000000020,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10070000000020,
     True.intro⟩

public theorem win_1049_1008000000008200 : Winning 29 0x1049 0x1008000000008200 :=
  nodePacked 63 1 false
    [(0x2022, .force 4 8 (.force 21 42 (.force 38 55 (.force 23 43 (.fork 22 20 54))))),
    (0xd00, .force 2 1 (.force 42 21 (.force 22 62 (.force 46 29 (.fork 38 34 54))))),
    (0x8a70940959d0090, .force 46 29 (.force 42 21 (.force 2 1 (.force 14 10 (.fork 62 22 30))))),
    (0x6510d03f20424004, .force 23 43 (.force 21 42 (.force 4 8 (.force 7 5 (.fork 55 38 39))))),
    (0x20000000000, .force 4 8 (.force 7 5 (.force 21 42 (.force 55 38 (.fork 23 39 43))))),
    (0x2000000, .force 2 1 (.force 14 10 (.force 42 21 (.force 62 22 (.fork 46 30 29)))))]
    [21, 42, 27, 45, 30, 39, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_24010208000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006480000_24010208000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_24010200010,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006480000_24010200010,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_24010200002,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006480000_24010200002,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006480000_24810200000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006480000_124010200000,
     True.intro⟩

public theorem win_104c_8000000400210 : Winning 29 0x104c 0x8000000400210 :=
  nodePacked 15 0 false
    [(0xfff7ffffffbf09a3, .fork 14 10 13),
    (0x2000, .force 10 14 (.fork 0 1 5))]
    [10, 14] (by decide +kernel)
    ⟨moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_11c9_8000000404230),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c9_8000000404210,
     True.intro⟩

public theorem win_1068_1000000008202 : Winning 29 0x1068 0x1000000008202 :=
  nodePacked 38 0 false
    [(0xedb6ed97f9b76d95, .force 51 25 (.force 35 19 (.force 22 54 (.fork 41 44 60)))),
    (0x1208120802080000, .force 22 54 (.force 4 7 (.force 21 55 (.force 23 20 (.force 63 43 (.fork 0 8 42)))))),
    (0x40000000400000, .force 4 7 (.force 0 8 (.force 21 55 (.force 63 42 (.force 29 46 (.fork 25 17 51))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_208061_1000020000004408,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_208061_1000000000404408,
     True.intro⟩

public theorem win_1089_40a010 : Winning 29 0x1089 0x40a010 :=
  nodePacked 63 1 false
    [(0x6240020000000246, .force 42 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.fork 46 29 38)))))),
    (0x1dbfb9bbdd9d4d20, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x440022200000, .force 2 1 (.force 9 6 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x4000000000, .force 6 9 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_108000000340000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8000000340800,
     True.intro⟩

public theorem win_1089_40a020 : Winning 29 0x1089 0x40a020 :=
  nodePacked 51 1 false
    [(0x2, .force 9 6 (.force 4 8 (.force 38 25 (.force 21 55 (.force 42 63 (.fork 34 17 46)))))),
    (0x3002b040d0004, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0xfff4ffd0fbb04d50, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020200, .force 1 2 (.force 4 8 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_40a040 : Winning 29 0x1089 0x40a040 :=
  nodePacked 51 1 false
    [(0x41000b04050006, .force 38 25 (.force 4 8 (.force 21 55 (.force 34 17 (.fork 42 46 63))))),
    (0xffb4ff90fbb04f30, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 38 25 (.force 4 8 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44)))))),
    (0x2002000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [19, 38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_5000040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_5000008088,
     True.intro⟩

public theorem win_1089_40a100 : Winning 29 0x1089 0x40a100 :=
  nodePacked 63 1 false
    [(0x57771333dd0d4e76, .force 46 29 (.force 42 21 (.force 38 34 (.force 23 43 (.force 55 39 (.fork 51 25 59)))))),
    (0x402020000, .force 46 29 (.force 6 9 (.force 4 5 (.force 1 2 (.force 23 43 (.force 55 39 (.fork 21 38 42))))))),
    (0x2800a80800900000, .force 6 9 (.force 29 46 (.force 21 42 (.force 25 17 (.force 38 51 (.fork 4 5 55)))))),
    (0x440020200000, .force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 25 38 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x4000000000, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x88008000000000, .force 43 23 (.force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_40a200 : Winning 29 0x1089 0x40a200 :=
  nodePacked 51 1 false
    [(0x3002b040d0004, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0xfff4ffd0fbb04d50, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020020, .force 1 2 (.force 4 8 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_10005000100008,
     True.intro⟩

public theorem win_1089_40c010 : Winning 29 0x1089 0x40c010 :=
  nodePacked 63 1 false
    [(0x77773333dd1d2f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x444020200000, .force 6 9 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x888888800800000, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x2000000, .force 6 9 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_108000000a40000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8000000a40800,
     True.intro⟩

public theorem win_1089_40c020 : Winning 29 0x1089 0x40c020 :=
  nodePacked 51 1 false
    [(0x3002b000d0006, .force 8 4 (.force 25 38 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0xfff4ffd0fbb02f50, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x404020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_40c100 : Winning 29 0x1089 0x40c100 :=
  nodePacked 63 1 false
    [(0x37777037f51f2e62, .force 21 42 (.force 23 43 (.force 55 39 (.force 38 4 (.fork 51 25 59))))),
    (0x4800030002000004, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.fork 21 38 42))))),
    (0x80000000000010, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x4000200000, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x88000800000, .force 6 9 (.force 4 5 (.force 29 46 (.force 21 42 (.force 25 17 (.fork 38 51 55)))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 23 43 (.fork 55 38 39))))),
    (0x40000000000, .force 46 29 (.force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_40c200 : Winning 29 0x1089 0x40c200 :=
  nodePacked 51 1 false
    [(0x3002b000d0006, .force 17 34 (.force 8 4 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0xfff4ffd0fbb02d70, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x404020000, .force 4 8 (.force 1 2 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_420810 : Winning 29 0x1089 0x420810 :=
  nodePacked 41 1 false
    [(0x6022040000006426, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))))),
    (0x240202000000240, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 38 35 (.fork 25 51 59))))))))))),
    (0x9d9dd99ddd9d8100, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 45 33 (.fork 61 21 29))))))),
    (0x20200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26)))))))),
    (0x202000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))),
    (0x4000000000, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.force 27 26 (.fork 9 6 57))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_420820 : Winning 29 0x1089 0x420820 :=
  nodePacked 38 1 false
    [(0x7777b3bbd59de646, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x80000000000110, .force 9 6 (.force 1 2 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 21 61 (.fork 42 43 63))))))))),
    (0x200000, .force 8 4 (.force 9 6 (.force 2 1 (.force 25 51 (.force 42 59 (.force 46 34 (.force 41 57 (.force 43 40 (.fork 63 23 29))))))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8800080028000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x440400000000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8000000000000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_420840 : Winning 29 0x1089 0x420840 :=
  nodePacked 38 1 false
    [(0x77f7b3bbd50de626, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x440400100000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x200000, .force 8 4 (.force 2 1 (.force 25 51 (.force 42 59 (.force 34 46 (.force 50 18 (.force 26 14 (.force 10 58 (.force 15 5 (.force 37 48 (.force 47 32 (.force 39 36 (.force 43 35 (.fork 23 55 63)))))))))))))),
    (0x8800080028800000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_402000000830,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_402000000920,
     True.intro⟩

public theorem win_1089_420a00 : Winning 29 0x1089 0x420a00 :=
  nodePacked 10 1 false
    [(0xffffffffffbd6006, .force 4 8 (.fork 5 6 15)),
    (0x110, .force 2 1 (.force 14 6 (.fork 15 5 13))),
    (0x8000, .force 4 8 (.force 6 5 (.fork 2 1 14)))]
    [5, 6] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_148b_420a24),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489_420a40,
     True.intro⟩

public theorem win_1089_420c00 : Winning 29 0x1089 0x420c00 :=
  nodePacked 25 1 false
    [(0x7777b3bbd59de266, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x110, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29)))))))),
    (0x4c0428000000, .force 9 6 (.force 4 8 (.force 41 57 (.force 38 51 (.force 21 55 (.fork 1 2 61)))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 41 61 (.fork 9 6 57)))))),
    (0x88000000000000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))),
    (0x800000000000000, .force 9 6 (.force 4 8 (.force 41 57 (.force 38 51 (.force 21 55 (.force 63 42 (.fork 1 2 61))))))),
    (0x8000000000000000, .force 8 4 (.force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_428010 : Winning 29 0x1089 0x428010 :=
  nodePacked 41 1 false
    [(0x6022202000006426, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x240000000000240, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 46 34 (.force 47 45 (.fork 32 36 37)))))))))),
    (0x9d9dd99ddd9d0900, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 45 33 (.fork 61 21 29))))))),
    (0x20200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 25 57 (.force 37 49 (.force 33 45 (.force 38 51 (.force 48 18 (.fork 36 24 39))))))))),
    (0x2000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 47 32 (.force 35 39 (.force 45 33 (.fork 44 38 46))))))))))),
    (0x4200000000, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57))))))))))),
    (0x40000000000, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 56 8 (.fork 26 11 27))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_428020 : Winning 29 0x1089 0x428020 :=
  nodePacked 38 1 false
    [(0x77577717d51d6e46, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x80000000000110, .force 9 6 (.force 1 2 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 21 61 (.fork 42 43 63))))))))),
    (0x200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 2 1 (.force 25 51 (.force 42 59 (.force 34 46 (.force 26 58 (.fork 50 14 18))))))))),
    (0x882088a828800000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x2000000, .force 4 8 (.force 6 9 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x8000000000000, .force 4 8 (.force 6 9 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_428040 : Winning 29 0x1089 0x428040 :=
  nodePacked 38 1 false
    [(0x77777737d51d6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x200000, .force 8 4 (.force 1 2 (.force 25 51 (.force 42 59 (.force 46 34 (.force 63 29 (.force 23 43 (.force 39 55 (.force 37 36 (.force 13 49 (.force 9 5 (.force 47 32 (.force 44 45 (.fork 41 35 57)))))))))))))),
    (0x8800008028800000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x80880800000000, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_402000000038,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_402000000128,
     True.intro⟩

public theorem win_1089_428100 : Winning 29 0x1089 0x428100 :=
  nodePacked 38 1 false
    [(0x422, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x77577717d51d4004, .force 6 9 (.force 4 5 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))),
    (0x8880880820a00810, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 51 (.force 37 49 (.force 41 57 (.force 33 45 (.force 48 18 (.fork 36 24 39))))))))),
    (0x2800a008002000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))),
    (0x2000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_402000000128,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_402000000508,
     True.intro⟩

public theorem win_1089_428200 : Winning 29 0x1089 0x428200 :=
  nodePacked 21 1 false
    [(0x373fb33bfd1d6022, .force 4 8 (.force 55 38 (.force 63 42 (.fork 23 39 43)))),
    (0xc0000c0000000004, .force 4 8 (.force 5 6 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))),
    (0x110, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 25 51 (.force 46 34 (.force 47 45 (.fork 32 36 37))))))))))),
    (0x8c040c402800c40, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_440810 : Winning 29 0x1089 0x440810 :=
  nodePacked 63 1 false
    [(0x777333339119e762, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x4000000000004, .force 46 29 (.force 42 21 (.force 23 43 (.force 34 38 (.force 55 39 (.fork 51 17 59)))))),
    (0x88808880a820000, .force 1 2 (.force 9 6 (.force 13 5 (.force 14 15 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))),
    (0x400420000000, .force 42 21 (.force 9 6 (.force 23 43 (.force 55 39 (.force 59 51 (.force 25 8 (.force 57 41 (.force 58 56 (.force 26 10 (.force 48 53 (.fork 24 27 36))))))))))),
    (0x4000000000, .force 46 29 (.force 6 9 (.force 2 1 (.force 10 14 (.force 23 43 (.force 42 21 (.force 55 39 (.force 59 51 (.force 25 8 (.force 26 58 (.force 27 24 (.force 31 19 (.fork 15 5 47))))))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [21, 26, 30, 42] (by decide +kernel)
    ⟨moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c02080_1200000810800c)),
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8808000020040000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_888000020040000,
     moveForcesPacked 46 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420080_818000020048000),
     True.intro⟩

public theorem win_1089_440820 : Winning 29 0x1089 0x440820 :=
  nodePacked 41 1 false
    [(0x3088000000000006, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))),
    (0x8800000000000110, .force 1 2 (.force 9 6 (.force 25 57 (.force 21 61 (.force 17 29 (.fork 51 34 38)))))),
    (0x240, .force 1 2 (.force 8 4 (.force 21 61 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))),
    (0x4537fdbfb99be400, .force 9 6 (.force 25 57 (.force 38 51 (.force 4 8 (.force 21 55 (.fork 1 2 61)))))),
    (0x200000, .force 2 1 (.force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x200000002000000, .force 1 2 (.force 4 8 (.force 21 61 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x40004000000000, .force 1 2 (.force 21 61 (.force 42 63 (.force 8 4 (.force 25 59 (.fork 9 6 57))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_44400000210,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_440400000210,
     True.intro⟩

public theorem win_1089_440840 : Winning 29 0x1089 0x440840 :=
  nodePacked 38 1 false
    [(0x7f77bbbb8990e626, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.fork 4 8 55))))),
    (0x80000000000110, .force 51 25 (.force 1 2 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x4404300b0000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x2000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 44 28 35)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x8000000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [21, 26, 30] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_206000000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_202200000820,
     True.intro⟩

public theorem win_1089_440a00 : Winning 29 0x1089 0x440a00 :=
  nodePacked 25 1 false
    [(0x77f7b3bb910be466, .force 8 4 (.force 42 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x80008900000, .force 8 4 (.force 51 38 (.force 17 34 (.force 21 29 (.fork 42 59 63))))),
    (0x20000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 41 61 (.force 43 40 (.force 51 38 (.force 35 19 (.force 47 39 (.force 37 32 (.force 13 49 (.force 15 14 (.fork 5 10 53))))))))))))),
    (0x404000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [4, 8, 21, 26, 30, 34, 42, 51, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_440001a0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_440000b0,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004008189_1060400000830)),
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_444000a0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_440400a0,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004008189_1040400040830)),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20c80b_2000c0020a4)),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209811_80000000440001a0),
     moveForcesPacked 51 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004628000_12000a0000011),
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_80000440000a0,
     True.intro⟩

public theorem win_1089_440c00 : Winning 29 0x1089 0x440c00 :=
  nodePacked 42 1 false
    [(0x77777377b11be066, .force 63 21 (.force 23 43 (.force 55 39 (.force 8 4 (.fork 59 25 51))))),
    (0x880000000000110, .force 9 6 (.force 63 21 (.force 46 29 (.force 38 34 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x888808000200, .force 8 4 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59))))),
    (0x200000, .force 2 1 (.force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x8000002800000, .force 1 2 (.force 8 4 (.force 21 63 (.force 41 61 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28)))))))))]
    [26, 30, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_222000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_2202000000a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_80000202000000a0,
     True.intro⟩

public theorem win_1089_442040 : Winning 29 0x1089 0x442040 :=
  nodePacked 38 1 false
    [(0x77f7bbbb990bce26, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x300110, .force 15 11 (.force 51 25 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x808000002800000, .force 4 8 (.force 11 15 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 28 60 (.force 26 56 (.force 16 31 (.force 24 20 (.fork 48 32 36))))))))))),
    (0x8000440420000000, .force 51 25 (.force 15 11 (.force 39 27 (.force 55 23 (.fork 4 8 21)))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000024,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_202200000024,
     True.intro⟩

public theorem win_1089_448010 : Winning 29 0x1089 0x448010 :=
  nodePacked 63 1 false
    [(0x7773333399196f62, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x4000000000004, .force 46 29 (.force 42 21 (.force 23 43 (.force 34 38 (.force 55 39 (.fork 51 17 59)))))),
    (0x888088802820000, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x400420000000, .force 42 21 (.force 6 9 (.force 2 1 (.force 10 14 (.force 23 43 (.force 55 39 (.force 51 59 (.force 25 38 (.force 26 58 (.force 27 24 (.fork 19 31 35))))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [21, 26, 30, 38, 42] (by decide +kernel)
    ⟨moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c00080_1000000820800c),
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8808000000240000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_888000000240000,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c80080_1800001820000c)),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006c40000_100004820000c),
     True.intro⟩

public theorem win_1089_448020 : Winning 29 0x1089 0x448020 :=
  nodePacked 21 1 false
    [(0x377ff03fb91b6e42, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4800030002000004, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8080088000800110, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4448020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_40448020,
     True.intro⟩

public theorem win_1089_448040 : Winning 29 0x1089 0x448040 :=
  nodePacked 38 1 false
    [(0x77777737b11b6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x80000000000110, .force 51 25 (.force 1 2 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))),
    (0x200000, .force 25 51 (.force 2 1 (.force 8 4 (.force 42 59 (.force 46 34 (.force 63 29 (.force 23 43 (.force 39 55 (.force 37 36 (.force 47 32 (.force 44 45 (.force 60 28 (.force 49 13 (.force 61 62 (.force 57 53 (.fork 41 9 35)))))))))))))))),
    (0x888808800000, .force 4 8 (.force 21 55 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x8800000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_202200000028,
     True.intro⟩

public theorem win_1089_448100 : Winning 29 0x1089 0x448100 :=
  nodePacked 38 1 false
    [(0x77773bbb09906c06, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9)))))),
    (0x80000000000270, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))),
    (0x4404b00b0000, .force 6 9 (.force 4 5 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))))),
    (0x200000, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 51 (.force 37 49 (.force 39 36 (.force 41 57 (.force 44 35 (.force 45 33 (.force 46 47 (.fork 29 61 63))))))))))),
    (0x2000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x8800800000000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0x8000000000000, .force 6 9 (.force 4 5 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_222000000108,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_202200000108,
     True.intro⟩

public theorem win_1089_448200 : Winning 29 0x1089 0x448200 :=
  nodePacked 21 1 false
    [(0x7f37f30fb31b6026, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x40003008000d50, .force 63 42 (.force 23 43 (.force 29 46 (.force 25 17 (.force 55 39 (.fork 51 38 59)))))),
    (0x8800c000800000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x80000c0000000000, .force 4 8 (.force 5 6 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_4448200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_40448200,
     True.intro⟩

public theorem win_1089_480810 : Winning 29 0x1089 0x480810 :=
  nodePacked 25 1 false
    [(0x4002000000000006, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x1d9db9bfdd90a120, .force 9 6 (.force 1 2 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x4600, .force 51 38 (.force 17 34 (.force 1 2 (.force 49 33 (.force 37 13 (.force 21 29 (.force 53 5 (.fork 61 41 57)))))))),
    (0xa260420020270000, .force 1 2 (.force 38 51 (.force 9 6 (.force 13 5 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 15 14 26)))))))),
    (0x40000000000, .force 9 6 (.force 2 1 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))))))]
    [6, 38] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_84000580,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_40084000180,
     True.intro⟩

public theorem win_1089_480820 : Winning 29 0x1089 0x480820 :=
  nodePacked 25 1 false
    [(0x7777f3bbd595e646, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x888080408000110, .force 9 6 (.force 41 57 (.force 1 2 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x40020020000, .force 9 6 (.force 4 8 (.force 41 57 (.force 38 51 (.force 21 55 (.fork 1 2 61)))))),
    (0x200000, .force 8 4 (.force 9 6 (.force 1 2 (.force 41 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 29 17 (.force 41 61 (.fork 9 6 57))))))),
    (0x8000000000000000, .force 4 8 (.force 9 6 (.force 1 2 (.force 41 57 (.force 38 51 (.fork 21 55 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_480840 : Winning 29 0x1089 0x480840 :=
  nodePacked 48 1 false
    [(0xefaeeeaeeca0e626, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x1010111001100110, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x60000, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))]
    [25, 28, 32, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_41000000040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000200040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000020040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000000048088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_40000000040888,
     True.intro⟩

public theorem win_1089_480a00 : Winning 29 0x1089 0x480a00 :=
  nodePacked 25 1 false
    [(0x7777b3bbd597e466, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8880080008000010, .force 1 2 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 21 29 (.force 53 5 (.fork 61 41 57)))))))),
    (0x20200000, .force 8 4 (.force 2 1 (.force 42 59 (.force 38 51 (.force 34 46 (.force 18 50 (.force 48 33 (.force 24 36 (.force 16 32 (.force 20 28 (.fork 40 56 60))))))))))),
    (0x404400000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [8, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_840000b0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_40840000a0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_80000000840000a0,
     True.intro⟩

public theorem win_1089_480c00 : Winning 29 0x1089 0x480c00 :=
  nodePacked 25 1 false
    [(0x7777b3bbd597e266, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8880080028200010, .force 1 2 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.fork 9 5 6)))))),
    (0x100, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61))))))))),
    (0x440400000000, .force 9 6 (.force 4 8 (.force 41 57 (.force 38 51 (.force 21 55 (.fork 1 2 61)))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 29 17 (.force 41 61 (.fork 9 6 57))))))),
    (0x8000000000000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_488010 : Winning 29 0x1089 0x488010 :=
  nodePacked 63 1 false
    [(0x77773333cd156f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x888088c00820000, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x400020200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 49 33 (.fork 25 37 38))))))))),
    (0x44000000000, .force 46 29 (.force 6 9 (.force 2 1 (.force 14 10 (.force 62 30 (.force 60 61 (.force 40 20 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 54 57 (.fork 50 18 58))))))))))))),
    (0x800000000000, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40)))))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_1208000000240000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_248000000240000,
     True.intro⟩

public theorem win_1089_488020 : Winning 29 0x1089 0x488020 :=
  nodePacked 25 1 false
    [(0x77777bbb5d956e46, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x8880800080000110, .force 1 2 (.force 51 38 (.force 17 34 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))),
    (0x40420020000, .force 9 6 (.force 4 8 (.force 41 57 (.force 38 51 (.force 21 55 (.fork 1 2 61)))))),
    (0x8000000200000, .force 8 4 (.force 9 6 (.force 11 10 (.force 41 57 (.force 26 56 (.force 27 24 (.fork 59 42 43))))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 29 17 (.force 41 61 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_488040 : Winning 29 0x1089 0x488040 :=
  nodePacked 48 1 false
    [(0xeeaefeaeeca66e26, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1110011001100110, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [25, 28, 32, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1004000040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4200040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4020040088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4000048088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4000040888,
     True.intro⟩

public theorem win_1089_488100 : Winning 29 0x1089 0x488100 :=
  nodePacked 25 1 false
    [(0x60002, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x6262020000004004, .force 6 9 (.force 4 5 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46)))))),
    (0x1d9db9bfdd902830, .force 9 6 (.force 1 2 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x200, .force 1 2 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 21 29 (.force 61 41 (.fork 53 5 57)))))))),
    (0x8000000020210400, .force 1 2 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.fork 9 5 6)))))),
    (0x440000000000, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 27 26 (.force 37 39 (.force 33 45 (.force 49 13 (.fork 1 2 17)))))))))))))]
    [6, 38] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_84000418,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_40084000018,
     True.intro⟩

public theorem win_1089_488200 : Winning 29 0x1089 0x488200 :=
  nodePacked 25 1 false
    [(0x7777bb3bd5976c66, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8880008008000110, .force 1 2 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 21 29 (.force 53 5 (.fork 61 41 57)))))))),
    (0x20200000, .force 8 4 (.force 2 1 (.force 42 59 (.force 38 51 (.force 34 46 (.force 18 50 (.force 48 33 (.force 24 36 (.force 16 32 (.force 20 28 (.fork 40 56 60))))))))))),
    (0x440400000000, .force 4 8 (.force 5 6 (.force 38 51 (.force 21 55 (.force 17 29 (.force 37 53 (.force 49 13 (.fork 1 2 33)))))))),
    (0x4000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57))))))))),
    (0x8000000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_608010 : Winning 29 0x1089 0x608010 :=
  nodePacked 38 1 false
    [(0xfff4ff9069006f60, .force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x4000f0000, .force 9 6 (.force 1 2 (.force 13 5 (.force 25 51 (.force 37 49 (.force 39 36 (.force 41 57 (.force 45 33 (.force 35 44 (.force 43 47 (.fork 23 55 63))))))))))),
    (0x94000000, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000b00000000, .force 6 9 (.force 2 1 (.force 14 10 (.force 50 26 (.force 51 25 (.fork 34 17 18)))))),
    (0x2000000000, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 6 9 (.force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.force 48 33 (.force 36 24 (.force 39 37 (.force 23 55 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 58 53 54)))))))))))))]
    [1, 2, 20, 23, 25, 48] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_6000004018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_6000002018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_7000000018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_e000000018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_46000000018,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1000006000000018,
     True.intro⟩

public theorem win_1089_608040 : Winning 29 0x1089 0x608040 :=
  nodePacked 48 1 false
    [(0xee2efeaeee0e6e26, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1190011011000110, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [20, 23, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_400000008b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_400000008d,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4000008089,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_4000000889,
     True.intro⟩

public theorem win_1089_608100 : Winning 29 0x1089 0x608100 :=
  nodePacked 48 1 false
    [(0x200e0206000e0006, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 5 9)))))),
    (0xdff0fdf8ff006e70, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 6 9 (.force 4 5 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))))]
    [20, 23, 32] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2000400000000b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2000400000000d,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_20004020000009,
     True.intro⟩

public theorem win_1089_608200 : Winning 29 0x1089 0x608200 :=
  nodePacked 48 1 false
    [(0xee6efeaeee0e6c66, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1190015011000110, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1000400000000b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_1000400000000d,
     True.intro⟩

public theorem win_1089_708000 : Winning 29 0x1089 0x708000 :=
  nodePacked 23 1 false
    [(0xffffffffff0f6c06, .force 6 9 (.fork 4 5 8)),
    (0x370, .force 2 1 (.force 55 39 (.force 63 43 (.force 29 46 (.force 51 59 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_c08010 : Winning 29 0x1089 0xc08010 :=
  nodePacked 17 1 false
    [(0x2, .force 51 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 16 18 (.force 26 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x4, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 21 29 (.force 33 48 (.force 1 49 (.force 41 61 (.fork 9 6 57))))))))),
    (0xfff2ff78f7006f60, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x1008308090000, .force 51 34 (.force 1 2 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))),
    (0xc000400040000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61)))))))]
    [20, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21089_d08010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21089_e08010,
     True.intro⟩

public theorem win_1089_c08020 : Winning 29 0x1089 0xc08020 :=
  nodePacked 21 1 false
    [(0x7777bbbbed156e46, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888000410080110, .force 1 2 (.force 41 61 (.force 9 6 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000400000020000, .force 1 2 (.force 4 8 (.force 9 6 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x2000000, .force 1 2 (.force 4 8 (.force 6 9 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_c08040 : Winning 29 0x1089 0xc08040 :=
  nodePacked 38 1 false
    [(0x7777bb3bd50f6e26, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880448028000110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19)))))))),
    (0x8000400000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [20, 21] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_b000000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_e000000028,
     True.intro⟩

public theorem win_1089_c08100 : Winning 29 0x1089 0xc08100 :=
  nodePacked 48 1 false
    [(0xe0006000e0006, .force 36 24 (.force 32 16 (.force 6 9 (.force 40 44 (.force 20 60 (.fork 4 5 52)))))),
    (0xfff0fff8ff006e70, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 36 24 (.force 6 9 (.force 1 2 (.force 4 5 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 40 44 (.fork 20 52 60)))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 25 37 (.fork 51 38 50)))))))]
    [20, 21] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2000400000000e,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_2000400000000d,
     True.intro⟩

public theorem win_1089_c08200 : Winning 29 0x1089 0xc08200 :=
  nodePacked 51 1 false
    [(0x7737fbbbdd0d6c26, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x88c0044022000150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [20, 21] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1000400000000e,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600040_1000400000000d,
     True.intro⟩

public theorem win_1089_d08000 : Winning 29 0x1089 0xd08000 :=
  nodePacked 21 1 false
    [(0xffffffffff0f6c06, .force 4 8 (.fork 6 5 9)),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))),
    (0x260, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_e08000 : Winning 29 0x1089 0xe08000 :=
  nodePacked 20 1 false
    [(0xffffffffff0f6c06, .force 4 8 (.fork 6 5 9)),
    (0x260, .force 40 60 (.force 4 8 (.force 36 52 (.force 32 44 (.fork 48 16 24))))),
    (0x100, .force 60 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 6 9 (.fork 4 5 52))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23009_22208002,
     True.intro⟩

public theorem win_1089_1408010 : Winning 29 0x1089 0x1408010 :=
  nodePacked 63 1 false
    [(0x6000b00040006426, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x1040464020200240, .force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))),
    (0xfbf09bf9e9f0900, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1408020 : Winning 29 0x1089 0x1408020 :=
  nodePacked 51 1 false
    [(0x7737fbbbdc9d6e06, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x88c0044022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_1408040 : Winning 29 0x1089 0x1408040 :=
  nodePacked 38 1 false
    [(0x7777bb3bd49f6e26, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880448020200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x40a000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8000012000000028,
     True.intro⟩

end TicTacToe.Qubic
