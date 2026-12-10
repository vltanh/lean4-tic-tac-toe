module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_18019_80404400200000 : Winning 28 0x18019 0x80404400200000 :=
  nodePacked 42 1 false
    [(0xfb5ebb9afbde7bc6, .force 10 5 (.force 26 58 (.fork 48 32 37))),
    (0x421002104000420, .force 2 1 (.force 8 12 (.force 11 7 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 59 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18019_88004000201000 : Winning 28 0x18019 0x88004000201000 :=
  nodePacked 25 1 false
    [(0x7777ffbffdde6306, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 1 2 (.force 48 32 (.force 37 26 (.force 49 13 (.fork 33 17 18)))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28900c_e000040000400001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28900c_d000040000400001,
     True.intro⟩

public theorem win_18019_888004000200000 : Winning 28 0x18019 0x888004000200000 :=
  nodePacked 63 1 false
    [(0x7777ffbffdde6306, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 31 47 (.force 48 32 (.force 18 33 (.force 19 17 (.fork 23 27 43)))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_200c600400_800d002008000,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_200e600400_800d001009000),
     True.intro⟩

public theorem win_18019_8088004000200000 : Winning 28 0x18019 0x8088004000200000 :=
  nodePacked 59 1 false
    [(0x7777ffbffdde6306, .force 7 11 (.fork 5 6 10)),
    (0x2000ce0, .force 12 8 (.force 14 13 (.force 48 32 (.force 24 36 (.force 28 20 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 60 22 44)))))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_246200400_1000222000408000,
     True.intro⟩

public theorem win_18109_4084200010 : Winning 28 0x18109 0x4084200010 :=
  nodePacked 55 1 false
    [(0xff7bffbf7bde3006, .force 11 7 (.fork 10 5 9)),
    (0xee0, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_242600040_1000001041208,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_242600040_1001000041208,
     True.intro⟩

public theorem win_18109_4084204000 : Winning 28 0x18109 0x4084204000 :=
  nodePacked 50 1 false
    [(0xff7bffbf7bde3046, .force 11 7 (.fork 10 5 9)),
    (0x80000000000ea0, .force 4 12 (.force 48 32 (.force 18 33 (.fork 2 1 34))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20a600200_1000001041048,
     True.intro⟩

public theorem win_18109_20084200002 : Winning 28 0x18109 0x20084200002 :=
  nodePacked 61 2 false
    [(0xdffffdff7bde7054, .force 11 7 (.fork 10 5 9)),
    (0x6a0, .force 12 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_206500040_1000001041208,
     True.intro⟩

public theorem win_18109_40102000804 : Winning 28 0x18109 0x40102000804 :=
  nodePacked 22 1 false
    [(0xecff6086e8ae64e2, .force 12 4 (.force 60 41 (.force 28 44 (.fork 20 24 40)))),
    (0x105811001010, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x13000b0000100200, .force 4 12 (.force 5 10 (.force 6 7 (.force 38 54 (.force 21 55 (.force 26 31 (.fork 37 48 53)))))))]
    [26, 37, 47] (by decide +kernel)
    ⟨moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408920b_1020802202844))),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281809_24804000102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281809_120804000102,
     True.intro⟩

public theorem win_18109_40102000810 : Winning 28 0x18109 0x40102000810 :=
  nodePacked 17 1 false
    [(0xfff77bd2fdf076e6, .force 19 18 (.fork 51 34 35)),
    (0x80000, .force 1 2 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.force 21 61 (.fork 5 10 53))))))),
    (0x8000c00000000, .force 18 19 (.force 33 48 (.fork 1 2 49)))]
    [18, 37, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38109_40102040810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38109_42102000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38109_840102000810,
     True.intro⟩

public theorem win_18109_40102000820 : Winning 28 0x18109 0x40102000820 :=
  nodePacked 47 1 false
    [(0x2fff0aee0ddc0606, .force 63 31 (.force 12 4 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x10, .force 63 31 (.force 43 23 (.force 35 39 (.force 19 51 (.force 18 17 (.force 48 33 (.force 26 37 (.force 22 30 (.force 41 60 (.force 38 44 (.force 50 14 (.fork 2 1 34)))))))))))),
    (0x2000400260c0, .force 1 2 (.force 4 12 (.force 31 63 (.force 21 26 (.force 41 61 (.force 38 55 (.force 35 44 (.force 39 43 (.fork 51 19 27))))))))),
    (0x200000, .force 2 1 (.force 12 4 (.force 63 31 (.force 43 23 (.force 35 39 (.force 19 51 (.force 46 29 (.force 17 18 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))))))),
    (0x111010000000, .force 1 2 (.force 12 4 (.force 6 9 (.force 13 14 (.force 63 31 (.force 29 46 (.force 61 45 (.force 41 21 (.fork 60 22 62))))))))),
    (0x5000400000000000, .force 12 4 (.force 14 13 (.force 31 63 (.force 26 21 (.force 38 50 (.force 37 48 (.force 39 36 (.force 35 43 (.fork 51 19 27)))))))))]
    [12, 29, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_4000211480,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_404000210480,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_804000210480,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_8000004000210480,
     True.intro⟩

public theorem win_18109_40102000840 : Winning 28 0x18109 0x40102000840 :=
  nodePacked 48 1 false
    [(0xe0006000e0006, .force 12 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))),
    (0xfff07bd8fdf076b0, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))),
    (0x800000000000, .force 37 26 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2006a00020_8021000018000008,
     True.intro⟩

public theorem win_18109_40102000a00 : Winning 28 0x18109 0x40102000a00 :=
  nodePacked 41 1 false
    [(0xafff68ceecae64e2, .force 12 4 (.force 60 22 (.force 28 44 (.fork 20 24 40)))),
    (0x4000000000000004, .force 5 10 (.force 4 12 (.force 6 7 (.force 22 60 (.force 38 54 (.force 21 55 (.force 26 31 (.fork 37 48 53)))))))),
    (0x1000111011101010, .force 1 2 (.force 21 61 (.force 5 10 (.force 26 31 (.fork 37 48 53)))))]
    [22, 37, 47] (by decide +kernel)
    ⟨moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10040901b_240002101c4)),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408019_40042100c0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408019_40802100c0,
     True.intro⟩

public theorem win_18109_40102001800 : Winning 28 0x18109 0x40102001800 :=
  nodePacked 51 1 false
    [(0xfff77bd0fdf066f6, .force 19 35 (.fork 17 18 34)),
    (0x40000, .force 27 39 (.force 10 5 (.force 19 35 (.force 2 1 (.force 31 23 (.force 26 21 (.force 14 6 (.force 50 38 (.fork 48 37 49))))))))),
    (0x800080000, .force 10 5 (.force 34 17 (.force 2 1 (.force 50 18 (.force 14 6 (.force 26 38 (.fork 48 37 49)))))))]
    [17, 33, 34, 37, 47] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20001081028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20001011028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20011001028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_1020001001028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_21001001028,
     True.intro⟩

public theorem win_18109_40102002800 : Winning 28 0x18109 0x40102002800 :=
  nodePacked 37 1 false
    [(0xffdefbde79de52d6, .force 5 10 (.force 26 48 (.fork 21 31 53))),
    (0x20000080200020, .force 12 4 (.force 48 26 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x400, .force 1 2 (.force 26 48 (.force 21 31 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x1000000000000, .force 1 2 (.force 4 12 (.force 5 10 (.force 21 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008019_6000214080,
     True.intro⟩

public theorem win_18109_40102004800 : Winning 28 0x18109 0x40102004800 :=
  nodePacked 48 1 false
    [(0xeefe6aceeca626e6, .force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))),
    (0x1100111011501010, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))),
    (0x800000080000, .force 37 26 (.force 1 2 (.force 33 18 (.force 17 49 (.force 41 45 (.force 21 61 (.fork 5 10 53)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2006a00020_8021000048000008,
     True.intro⟩

public theorem win_18109_42102000800 : Winning 28 0x18109 0x42102000800 :=
  nodePacked 47 1 false
    [(0x666, .force 12 4 (.force 63 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0xfffd7bdefdfe0080, .force 12 4 (.force 13 14 (.force 9 6 (.fork 5 1 10)))),
    (0x4000, .force 1 2 (.force 4 12 (.force 31 63 (.force 21 26 (.force 41 61 (.force 38 55 (.force 35 44 (.force 39 43 (.fork 51 19 27)))))))))]
    [4, 12, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_4004210180,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_4004211080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_4004214080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_4004004210080,
     True.intro⟩

public theorem win_18109_840102000800 : Winning 28 0x18109 0x840102000800 :=
  nodePacked 37 1 false
    [(0xffde7bde79de72d6, .force 5 10 (.force 26 48 (.fork 21 31 53))),
    (0x420, .force 1 2 (.force 4 12 (.force 26 48 (.force 21 31 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x21000084200000, .force 2 1 (.force 10 5 (.force 6 14 (.fork 12 4 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002000402 : Winning 28 0x18109 0x1040002000402 :=
  nodePacked 26 2 false
    [(0x51101000115010f4, .force 31 21 (.force 63 47 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35)))))),
    (0xaeeee8dfe8ae6200, .force 11 7 (.force 12 4 (.force 41 56 (.force 60 22 (.force 28 44 (.fork 20 24 40)))))),
    (0x10000000800, .force 31 21 (.force 63 47 (.force 12 4 (.force 29 46 (.force 30 28 (.force 22 18 (.fork 60 41 45))))))),
    (0x22000000000, .force 7 11 (.force 4 12 (.force 6 5 (.force 21 31 (.force 38 55 (.force 22 54 (.force 20 23 (.force 24 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002000802 : Winning 28 0x18109 0x1040002000802 :=
  nodePacked 60 2 false
    [(0xeffeeaffecee66e4, .force 12 4 (.force 28 44 (.fork 20 24 40))),
    (0x100011001010, .force 30 45 (.force 22 41 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x10000100000, .force 30 45 (.force 10 5 (.force 12 4 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002000804 : Winning 28 0x18109 0x1040002000804 :=
  nodePacked 22 1 false
    [(0xecfee0b7e8ae64e2, .force 12 4 (.force 60 41 (.force 28 44 (.fork 20 24 40)))),
    (0x104811001010, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x300090000100200, .force 4 12 (.force 5 10 (.force 6 7 (.force 38 54 (.force 21 55 (.force 26 31 (.force 30 18 (.fork 60 41 45)))))))),
    (0x4000000, .force 10 5 (.force 12 4 (.force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 33 32 (.force 37 45 (.fork 39 27 36))))))))))),
    (0x20000000000, .force 5 10 (.force 4 12 (.force 6 7 (.force 38 54 (.force 21 55 (.force 26 31 (.force 30 18 (.force 60 45 (.fork 20 23 40))))))))),
    (0x1000000000000000, .force 4 12 (.force 5 10 (.force 6 7 (.force 38 54 (.force 21 55 (.force 23 20 (.force 63 43 (.fork 31 26 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002000810 : Winning 28 0x18109 0x1040002000810 :=
  nodePacked 13 1 false
    [(0x4, .force 5 10 (.force 9 1 (.fork 12 6 14))),
    (0xbffefbfffdbe50c0, .force 1 2 (.fork 5 9 10)),
    (0x4000000000400200, .force 2 1 (.force 10 5 (.fork 14 6 12))),
    (0x400, .force 1 2 (.force 9 5 (.fork 12 6 14)))]
    [1, 5] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19085_1040000404012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19085_1040000404022,
     True.intro⟩

public theorem win_18109_1040002000820 : Winning 28 0x18109 0x1040002000820 :=
  nodePacked 60 1 false
    [(0xeffeeaffecee6606, .force 12 4 (.force 28 44 (.fork 20 24 40))),
    (0x1000110010d0, .force 30 45 (.force 22 41 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x10000100000, .force 30 45 (.force 12 4 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002000840 : Winning 28 0x18109 0x1040002000840 :=
  nodePacked 60 1 false
    [(0xeffeeaffecee6606, .force 12 4 (.force 28 44 (.fork 20 24 40))),
    (0x1000110010b0, .force 30 45 (.force 22 41 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x10000100000, .force 12 4 (.force 28 44 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002000a00 : Winning 28 0x18109 0x1040002000a00 :=
  nodePacked 41 1 false
    [(0xaffee8ffecae64e2, .force 12 4 (.force 60 22 (.force 28 44 (.fork 20 24 40)))),
    (0x4000000000100004, .force 5 10 (.force 4 12 (.force 6 7 (.force 22 60 (.force 38 54 (.force 21 55 (.force 26 31 (.force 18 30 (.force 19 17 (.fork 35 44 51)))))))))),
    (0x110011001010, .force 1 2 (.force 10 5 (.force 22 60 (.force 21 61 (.force 23 20 (.force 63 43 (.fork 31 26 47))))))),
    (0x1000000000000000, .force 1 2 (.force 4 12 (.force 5 10 (.force 21 61 (.force 38 55 (.force 37 53 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))]
    [22] (by decide +kernel)
    ⟨moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10040901b_10240002001c4)),
     True.intro⟩

public theorem win_18109_1040002000c00 : Winning 28 0x18109 0x1040002000c00 :=
  nodePacked 26 1 false
    [(0x6f7e099a099862e6, .force 12 4 (.force 31 21 (.force 63 47 (.force 29 46 (.force 30 28 (.force 22 18 (.fork 60 41 45))))))),
    (0x6400001010, .force 1 2 (.force 21 31 (.force 41 61 (.force 22 60 (.force 18 30 (.force 19 17 (.force 23 20 (.force 51 35 (.force 39 27 (.force 55 7 (.fork 63 43 59))))))))))),
    (0x8080d001b0220000, .force 12 4 (.force 6 9 (.force 14 13 (.force 38 50 (.force 22 54 (.force 30 18 (.fork 60 41 45))))))),
    (0x20000440000, .force 31 21 (.force 63 47 (.force 12 4 (.force 29 46 (.force 28 30 (.force 20 24 (.fork 60 40 44))))))),
    (0x1000200040000000, .force 2 1 (.force 12 4 (.force 14 13 (.force 50 38 (.force 34 18 (.force 51 17 (.force 19 35 (.force 27 39 (.fork 31 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_1040002001800 : Winning 28 0x18109 0x1040002001800 :=
  nodePacked 51 1 false
    [(0xfff6fbe3fcf066f6, .force 19 35 (.fork 17 18 34))]
    [17, 18, 19, 24, 34, 35, 36] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20004081028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20084001028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20004801028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20004001828,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20014001028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_20004101028,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_200a600200_100020004001028,
     True.intro⟩

public theorem win_18109_1040002004800 : Winning 28 0x18109 0x1040002004800 :=
  nodePacked 60 1 false
    [(0xeffeeaffecee26e6, .force 12 4 (.force 28 44 (.fork 20 24 40))),
    (0x100011001010, .force 30 45 (.force 22 41 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x10000100000, .force 5 10 (.force 41 22 (.force 45 30 (.force 37 33 (.force 21 53 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_4004084200000 : Winning 28 0x18109 0x4004084200000 :=
  nodePacked 14 1 false
    [(0xff7bffbf7bde0ee6, .fork 12 4 13),
    (0x3000, .force 11 7 (.fork 10 5 9)),
    (0x80000000000000, .force 4 12 (.force 11 7 (.fork 10 5 9)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19805_100020084200002,
     True.intro⟩

public theorem win_18109_800040102000400 : Winning 28 0x18109 0x800040102000400 :=
  nodePacked 26 1 false
    [(0x2600000080200006, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0xd0ff79de79de7270, .force 11 7 (.force 21 31 (.force 41 56 (.fork 1 2 61)))),
    (0x100820000000880, .force 37 48 (.force 1 2 (.force 12 4 (.force 21 31 (.force 5 53 (.fork 9 6 13))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081809_100024804000200,
     True.intro⟩

public theorem win_18109_800042102000000 : Winning 28 0x18109 0x800042102000000 :=
  nodePacked 47 1 false
    [(0xf7ed7bdefdbe5056, .force 11 7 (.fork 10 5 9)),
    (0x10000000400ea0, .force 2 1 (.force 12 4 (.force 63 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_80004004214000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008019_84004004210000,
     True.intro⟩

public theorem win_18109_800840102000000 : Winning 28 0x18109 0x800840102000000 :=
  nodePacked 37 1 false
    [(0xf7ff7bdefdfe7056, .force 10 5 (.fork 11 7 9)),
    (0xea0, .force 1 2 (.force 4 12 (.force 26 48 (.force 21 31 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_801040002000400 : Winning 28 0x18109 0x801040002000400 :=
  nodePacked 26 1 false
    [(0x1600020000000006, .force 7 11 (.force 4 12 (.force 6 5 (.force 21 31 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0xc0eef9ff79de7270, .force 11 7 (.force 21 31 (.force 41 56 (.fork 1 2 61)))),
    (0x2110000080200880, .force 12 4 (.force 6 9 (.force 14 13 (.force 38 50 (.force 22 54 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18109_2000000084200002 : Winning 28 0x18109 0x2000000084200002 :=
  nodePacked 41 2 false
    [(0xdffffdff7bde7054, .force 11 7 (.fork 10 5 9)),
    (0xea0, .force 60 22 (.force 20 40 (.force 28 24 (.fork 12 4 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1840c_2000000084200002 : Winning 28 0x1840c 0x2000000084200002 :=
  nodePacked 41 0 false
    [(0xdffffdff7bde2031, .force 11 7 (.force 9 8 (.fork 6 12 14))),
    (0x48c0, .force 0 5 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x1300, .force 5 0 (.force 7 11 (.fork 6 4 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18809_40102000082 : Winning 28 0x18809 0x40102000082 :=
  nodePacked 47 2 false
    [(0x77f7737075767674, .force 63 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))),
    (0x8088c08880000, .force 31 63 (.force 26 21 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))),
    (0x200000000, .force 31 63 (.force 26 21 (.force 41 56 (.force 60 22 (.force 20 40 (.force 30 45 (.fork 28 24 29)))))))]
    [8, 31, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18000800b_802002002804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18000800b_802002010804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18000800b_2802002000804,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18000800b_1802002000804,
     True.intro⟩

public theorem win_19009_4100200014 : Winning 28 0x19009 0x4100200014 :=
  nodePacked 55 1 false
    [(0xf777e530f7006762, .force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.fork 17 18 34))))),
    (0x100000420000, .force 6 9 (.force 7 11 (.force 23 39 (.force 13 14 (.force 63 43 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))))),
    (0x8020e001c0000, .force 6 9 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))))),
    (0x8000000, .force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 59 51 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0x80000000000, .force 6 9 (.force 7 11 (.force 39 23 (.force 51 27 (.force 59 63 (.force 19 35 (.fork 17 18 34)))))))]
    [7, 11, 23, 39, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_41000000160008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_41000020140008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_4100000014000a,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_43000000140008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_41200000140008,
     True.intro⟩

public theorem win_19009_4100200024 : Winning 28 0x19009 0x4100200024 :=
  nodePacked 37 1 false
    [(0xef6add9cfb9a2742, .force 7 11 (.force 22 52 (.force 41 60 (.force 48 26 (.fork 33 18 45))))),
    (0x10220200440880, .force 48 26 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x5000004004000, .force 4 8 (.force 7 11 (.force 52 22 (.force 20 36 (.force 28 24 (.fork 60 40 44)))))),
    (0x1080000000000000, .force 4 8 (.force 48 26 (.force 36 24 (.force 52 20 (.fork 7 11 22)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104009009_40000410414,
     True.intro⟩

public theorem win_19009_4100200044 : Winning 28 0x19009 0x4100200044 :=
  nodePacked 22 1 false
    [(0x20800004002, .force 10 5 (.force 7 11 (.force 37 52 (.force 26 48 (.force 42 58 (.force 18 30 (.force 19 17 (.force 25 28 (.fork 8 4 59))))))))),
    (0xcf7fe0a6ee8e0fa0, .force 14 13 (.force 60 41 (.force 20 40 (.fork 28 24 44)))),
    (0x80080011002000, .force 4 8 (.force 7 11 (.force 52 37 (.force 60 41 (.fork 20 36 40))))),
    (0x3000151000100000, .force 7 11 (.force 37 52 (.force 48 26 (.force 18 33 (.force 19 17 (.force 25 28 (.fork 13 14 49)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_289009_28004000a2,
     True.intro⟩

public theorem win_19009_4100200084 : Winning 28 0x19009 0x4100200084 :=
  nodePacked 60 1 false
    [(0xef7feeaeeece6f62, .force 20 40 (.fork 28 24 44)),
    (0x11001100000, .force 30 45 (.force 22 41 (.force 18 26 (.force 19 17 (.fork 28 25 44))))),
    (0x10000000, .force 4 8 (.force 20 40 (.force 30 45 (.force 22 41 (.force 26 18 (.force 36 52 (.fork 48 24 37))))))),
    (0x80100000000000, .force 4 8 (.force 20 40 (.force 36 52 (.fork 24 28 48))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006600040_8040000048800008,
     True.intro⟩

public theorem win_19009_4100200104 : Winning 28 0x19009 0x4100200104 :=
  nodePacked 60 1 false
    [(0xee7feeaeeece6ee2, .force 20 40 (.fork 28 24 44)),
    (0x100011011100000, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x100000000000, .force 41 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006600040_8040000040900008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006600040_8040080040100008,
     True.intro⟩

public theorem win_19009_4100200204 : Winning 28 0x19009 0x4100200204 :=
  nodePacked 60 1 false
    [(0xef7feeaeeece6de2, .force 20 40 (.fork 28 24 44)),
    (0x11011100000, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x80100000000000, .force 4 8 (.force 20 40 (.force 36 52 (.fork 24 28 48))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006600040_8040000040810008,
     True.intro⟩

public theorem win_19009_4100200404 : Winning 28 0x19009 0x4100200404 :=
  nodePacked 60 1 false
    [(0xef7feeaeeece0be2, .force 14 13 (.force 20 40 (.fork 28 24 44))),
    (0x80100000002000, .force 4 8 (.force 20 40 (.force 36 52 (.fork 24 28 48)))),
    (0x11011104000, .force 6 9 (.force 30 45 (.force 22 41 (.force 26 18 (.force 37 48 (.fork 7 11 52))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006600040_8040000050800008,
     True.intro⟩

public theorem win_19009_4100200804 : Winning 28 0x19009 0x4100200804 :=
  nodePacked 60 1 false
    [(0xeeeefeaeeece60e2, .force 4 8 (.force 20 40 (.force 36 52 (.fork 24 28 48)))),
    (0x111011001100700, .force 30 45 (.force 14 13 (.force 46 62 (.force 29 63 (.fork 28 31 44))))),
    (0x10000000, .force 4 8 (.force 20 40 (.force 30 45 (.force 22 41 (.force 26 18 (.force 37 48 (.fork 52 7 36)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006600040_8040000041800008,
     True.intro⟩

public theorem win_19009_4010001200100 : Winning 28 0x19009 0x4010001200100 :=
  nodePacked 56 1 false
    [(0x6666, .force 11 7 (.force 48 32 (.fork 26 37 41))),
    (0xfefbfefffede0890, .force 9 6 (.force 5 10 (.fork 13 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_19009_8004002200010 : Winning 28 0x19009 0x8004002200010 :=
  nodePacked 55 1 false
    [(0x2666, .force 48 32 (.force 37 26 (.force 7 11 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0xff77ffbfdddc0980, .force 5 10 (.force 1 2 (.fork 13 9 14))),
    (0x4000, .force 48 32 (.force 18 33 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_1002000048088,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206600040_1002000048808,
     True.intro⟩

public theorem win_19009_8004002220000 : Winning 28 0x19009 0x8004002220000 :=
  nodePacked 29 1 false
    [(0xf7f7fbbfdddc6006, .force 4 8 (.force 5 10 (.fork 6 7 9))),
    (0x800040000000fe0, .force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 46 47)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189009_8000040000e00004,
     True.intro⟩

public theorem win_19009_8004022200000 : Winning 28 0x19009 0x8004022200000 :=
  nodePacked 17 1 false
    [(0xff76ffbcddd06fe6, .force 48 32 (.fork 18 19 33)),
    (0x810003000c0000, .force 4 8 (.force 5 10 (.fork 6 7 9)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39009_8004022200010,
     True.intro⟩

public theorem win_19009_104000400200004 : Winning 28 0x19009 0x104000400200004 :=
  nodePacked 18 1 false
    [(0xfefafff8ffda6ff2, .fork 48 32 33),
    (0x1000300000000, .force 5 10 (.force 6 9 (.fork 4 7 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1000102000021 : Winning 28 0x1900a 0x1000102000021 :=
  nodePacked 60 2 false
    [(0xcefefdfe69966754, .force 41 22 (.force 21 61 (.force 26 31 (.fork 11 7 56)))),
    (0x2100020004680880, .force 28 44 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))),
    (0x90000000, .force 30 45 (.force 14 13 (.force 62 46 (.force 61 63 (.fork 41 21 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1000102000041 : Winning 28 0x1900a 0x1000102000041 :=
  nodePacked 41 2 false
    [(0xdefefdfe79de6734, .force 21 61 (.force 26 31 (.fork 11 7 56))),
    (0x100000084000880, .force 13 14 (.force 60 22 (.force 61 21 (.fork 45 29 30)))),
    (0x2000000000200000, .force 11 7 (.force 14 13 (.force 26 56 (.force 38 50 (.force 60 22 (.fork 44 28 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1000102000201 : Winning 28 0x1900a 0x1000102000201 :=
  nodePacked 41 2 false
    [(0xdefefdfe79de6574, .force 11 7 (.force 21 61 (.fork 26 31 56))),
    (0x100000084000880, .force 13 14 (.force 60 22 (.force 61 21 (.fork 45 29 30)))),
    (0x2000000000200000, .force 14 13 (.force 60 22 (.force 11 7 (.force 26 56 (.force 38 50 (.fork 44 28 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900a_1000102002001 : Winning 28 0x1900a 0x1000102002001 :=
  nodePacked 63 2 false
    [(0x77f4775075764774, .force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0x808088e08880880, .force 31 47 (.force 26 21 (.force 29 46 (.force 30 28 (.force 22 18 (.fork 60 41 45)))))),
    (0x80000000, .force 29 46 (.force 23 43 (.force 6 9 (.force 7 11 (.force 4 5 (.force 55 39 (.force 21 38 (.force 22 20 (.fork 41 60 61))))))))),
    (0x800000000000, .force 29 46 (.force 23 43 (.force 7 11 (.force 39 55 (.force 27 51 (.force 31 19 (.force 28 30 (.force 20 24 (.fork 21 22 26)))))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_200a600400_8400040004800008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_200a600400_4000c0004800008,
     True.intro⟩

public theorem win_1900a_1000102004001 : Winning 28 0x1900a 0x1000102004001 :=
  nodePacked 21 2 false
    [(0xdefefdfe79de2774, .force 11 7 (.force 26 31 (.fork 41 56 61))),
    (0x100000084000880, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x2000020000000000, .force 31 26 (.force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_84200041 : Winning 28 0x1900c 0x84200041 :=
  nodePacked 51 1 false
    [(0x7ff0fbf059d06fb2, .force 19 35 (.force 18 17 (.force 50 34 (.fork 48 33 49)))),
    (0x7000720060000, .force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))),
    (0x80000, .force 27 39 (.force 25 38 (.force 11 7 (.force 59 43 (.force 55 63 (.force 42 8 (.force 22 62 (.force 60 41 (.force 54 57 (.force 52 53 (.force 48 56 (.force 18 33 (.fork 50 34 49)))))))))))))]
    [25, 35, 42, 63] (by decide +kernel)
    ⟨moveForcesPacked 19 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2004620220_20000002019048),
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2004620200_20000002011048,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2004620200_8000002011048,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2004620200_4002011048,
     True.intro⟩

public theorem win_1900c_84200201 : Winning 28 0x1900c 0x84200201 :=
  nodePacked 38 1 false
    [(0x6db7e8b7400409b2, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.fork 14 10 13)))))),
    (0x40000000006040, .force 7 11 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 37 52 (.fork 39 27 36))))))),
    (0x1200000000400400, .force 13 14 (.force 11 7 (.force 25 51 (.force 37 49 (.force 36 39 (.force 48 24 (.force 18 33 (.force 34 50 (.force 42 46 (.force 32 47 (.force 59 8 (.force 43 27 (.fork 40 41 44))))))))))))),
    (0x81108199a0000, .force 14 13 (.force 6 10 (.force 22 54 (.force 60 41 (.force 30 45 (.fork 62 42 46)))))),
    (0x22000000, .force 14 13 (.force 6 10 (.force 22 54 (.force 42 62 (.force 34 46 (.force 41 60 (.force 35 44 (.force 33 32 (.fork 18 48 50))))))))),
    (0x20000000000, .force 14 13 (.force 6 10 (.force 22 54 (.force 42 62 (.force 34 46 (.force 25 51 (.force 19 28 (.fork 18 17 50))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100409018_842000200201,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100409018_8000842000000201,
     True.intro⟩

public theorem win_1900c_84200401 : Winning 28 0x1900c 0x84200401 :=
  nodePacked 42 1 false
    [(0xdb7f8b7098669b2, .force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x248000000000240, .force 22 62 (.force 13 14 (.force 60 41 (.force 28 44 (.force 25 19 (.force 37 49 (.fork 7 11 52))))))),
    (0xa000030830180000, .force 6 9 (.force 13 14 (.force 22 62 (.force 38 54 (.force 25 51 (.force 37 49 (.fork 7 11 52))))))),
    (0x2000000, .force 22 62 (.force 60 41 (.force 28 44 (.force 24 20 (.force 48 36 (.force 18 33 (.force 34 50 (.force 38 46 (.fork 6 9 54))))))))),
    (0x4040000000, .force 9 6 (.force 11 7 (.force 22 62 (.force 41 60 (.force 25 57 (.force 59 8 (.fork 43 27 40))))))),
    (0x1000000000000000, .force 22 62 (.force 7 11 (.force 37 52 (.force 13 14 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10020900a_862000000021,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10020900a_2000842000000021,
     True.intro⟩

public theorem win_1900c_84202001 : Winning 28 0x1900c 0x84202001 :=
  nodePacked 42 1 false
    [(0x1644120408820002, .force 9 6 (.force 11 7 (.force 8 10 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))))),
    (0xa9b3e9bb61144d90, .force 6 9 (.force 22 62 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))),
    (0x8004012080260, .force 7 11 (.force 22 62 (.force 37 52 (.force 32 47 (.force 41 60 (.force 33 45 (.force 34 35 (.fork 18 48 50)))))))),
    (0x4000000000400000, .force 9 6 (.force 11 7 (.force 8 10 (.force 25 59 (.force 41 57 (.force 40 43 (.force 38 51 (.force 34 46 (.force 35 44 (.force 33 32 (.fork 18 48 50)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_84204001 : Winning 28 0x1900c 0x84204001 :=
  nodePacked 38 1 false
    [(0x29b3bbbb09902db2, .force 6 9 (.force 22 54 (.force 42 62 (.force 25 51 (.force 19 28 (.force 18 17 (.fork 34 46 50))))))),
    (0x40000000000240, .force 7 11 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 37 52 (.fork 39 27 36))))))),
    (0x56044004700e0000, .force 6 9 (.force 7 11 (.force 4 5 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 51 25 27))))))),
    (0x400000, .force 9 6 (.force 11 7 (.force 8 10 (.force 25 51 (.force 42 59 (.force 34 46 (.force 41 57 (.force 40 43 (.force 44 35 (.force 36 32 (.fork 24 48 56))))))))))),
    (0x2000000, .force 6 9 (.force 11 7 (.force 22 54 (.force 42 62 (.force 41 60 (.force 35 44 (.force 51 19 (.force 27 39 (.fork 43 40 59))))))))),
    (0x8000000000000, .force 6 9 (.force 11 7 (.force 22 54 (.force 60 41 (.force 28 44 (.force 24 20 (.force 48 36 (.force 18 33 (.fork 19 17 25)))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100409018_842000200081,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100409018_8000842000000081,
     True.intro⟩

public theorem win_1900c_20084200002 : Winning 28 0x1900c 0x20084200002 :=
  nodePacked 61 0 false
    [(0xdefffdff7bde0191, .force 14 13 (.fork 6 9 10)),
    (0x100000000000020, .force 11 7 (.force 13 14 (.force 29 45 (.force 6 9 (.force 63 46 (.force 62 60 (.force 22 42 (.force 43 23 (.force 27 59 (.force 38 54 (.fork 51 25 39))))))))))),
    (0x640, .force 13 14 (.force 45 29 (.force 60 30 (.force 28 44 (.force 24 20 (.force 48 36 (.force 18 33 (.force 50 34 (.force 49 51 (.force 25 37 (.fork 19 17 22)))))))))))]
    [11, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_246200040_1000001041208,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_246200040_1000000061208,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_246200040_1000020041208,
     True.intro⟩

public theorem win_1900c_20084200040 : Winning 28 0x1900c 0x20084200040 :=
  nodePacked 48 0 false
    [(0x100000001, .force 18 33 (.force 19 17 (.force 24 36 (.force 28 20 (.force 51 35 (.force 34 50 (.fork 25 22 38))))))),
    (0x20000000000000b0, .force 1 0 (.force 18 33 (.force 50 34 (.force 51 49 (.fork 19 17 35))))),
    (0xdffefdfe7bde6700, .force 11 7 (.fork 0 1 32))]
    [1, 11] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2006c00020_1000000000188401,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2006c00020_1000000040088401,
     True.intro⟩

public theorem win_1900c_20084200800 : Winning 28 0x1900c 0x20084200800 :=
  nodePacked 56 0 false
    [(0xdefffdff7bde01b1, .force 14 13 (.fork 6 9 10)),
    (0x200, .force 14 13 (.force 10 6 (.fork 0 1 5))),
    (0x2000000000000400, .force 1 0 (.force 9 6 (.fork 13 5 14))),
    (0x2000, .force 6 9 (.force 10 14 (.fork 0 1 5)))]
    [1, 6, 14] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20c600200_1000001041048,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20c600200_1000080041048,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20c600200_1000000841048,
     True.intro⟩

public theorem win_1900c_40084200001 : Winning 28 0x1900c 0x40084200001 :=
  nodePacked 63 1 false
    [(0x7bfffbff7bde09b2, .force 14 13 (.fork 6 9 10)),
    (0x240, .force 14 13 (.force 11 7 (.force 46 29 (.force 30 62 (.force 43 23 (.force 27 59 (.force 39 51 (.force 47 35 (.fork 45 44 60))))))))),
    (0x2000, .force 6 9 (.force 11 7 (.force 46 29 (.force 43 23 (.force 27 59 (.force 39 51 (.force 47 35 (.force 45 44 (.force 30 60 (.fork 14 10 62))))))))))]
    [10, 14, 58] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002640400_1000004018021,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002640400_1000004028021,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002640400_1000104008021,
     True.intro⟩

public theorem win_1900c_1004100000041 : Winning 28 0x1900c 0x1004100000041 :=
  nodePacked 22 1 false
    [(0xffa89b60bbe0fb2, .force 13 14 (.force 60 41 (.force 45 30 (.force 61 29 (.fork 62 42 63))))),
    (0x4000010006000, .force 62 42 (.force 60 41 (.force 30 45 (.force 26 18 (.force 31 21 (.fork 63 47 61)))))),
    (0x1000120004000000, .force 11 7 (.force 14 13 (.force 62 42 (.force 46 30 (.force 63 29 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0xe0006408e0000000, .force 7 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 28 19 (.fork 60 41 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900c_1004100000201 : Winning 28 0x1900c 0x1004100000201 :=
  nodePacked 26 1 false
    [(0x5464220040446062, .force 7 11 (.force 31 21 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))),
    (0x2b9ad9bebbba0990, .force 14 13 (.force 10 6 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x8000040000000400, .force 11 7 (.force 41 56 (.force 60 22 (.force 30 45 (.force 28 44 (.fork 31 21 29))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
