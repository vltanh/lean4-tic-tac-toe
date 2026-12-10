module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_182400000_1000000010009 : Winning 29 0x182400000 0x1000000010009 :=
  nodePacked 18 1 false
    [(0xfff6fff609b2fff0, .force 28 19 (.fork 30 26 29)),
    (0x8000820000000, .force 19 28 (.force 26 30 (.fork 27 23 24)))]
    [1, 2, 19, 26, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182420000_d000000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182420000_b000000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182420000_9000000090001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182420000_9000000210001,
     moveForcesPacked 26 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182720000_9000030810001)),
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182420000_9000020010001,
     True.intro⟩

public theorem win_182400000_1000000010021 : Winning 29 0x182400000 0x1000000010021 :=
  nodePacked 26 1 false
    [(0x8cee8cee602608ce, .force 19 28 (.fork 27 23 24)),
    (0x7310731009907310, .force 28 19 (.fork 30 29 18))]
    [10, 15, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_421000000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_8401000000010001,
     moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182620000_401000020090001),
     moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_182620000_401000020090001),
     True.intro⟩

public theorem win_182400000_1000000010041 : Winning 29 0x182400000 0x1000000010041 :=
  nodePacked 21 1 false
    [(0xfffefffe0d90ffbe, .force 28 19 (.fork 29 17 30)),
    (0x60060000, .force 19 28 (.fork 23 20 27))]
    [19, 28] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182620000_1000020090041),
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182620000_1000020090201),
     True.intro⟩

public theorem win_182400000_1000000010081 : Winning 29 0x182400000 0x1000000010081 :=
  nodePacked 42 1 false
    [(0x500070006006404e, .force 59 8 (.force 19 28 (.force 27 23 (.force 47 37 (.force 43 11 (.force 15 63 (.fork 39 35 51))))))),
    (0x2ffe0bde09b03b30, .force 62 2 (.force 28 19 (.force 30 29 (.force 46 14 (.force 47 37 (.force 45 44 (.fork 15 60 63))))))),
    (0x800000000400, .force 19 28 (.force 27 23 (.force 24 26 (.force 8 59 (.force 40 56 (.force 41 43 (.force 44 36 (.force 35 38 (.fork 3 51 60))))))))),
    (0x8000000004008000, .force 62 2 (.force 28 19 (.force 30 29 (.force 37 47 (.force 46 14 (.force 38 34 (.force 36 39 (.force 44 40 (.fork 12 51 60)))))))))]
    [19, 28, 37] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2182400000_801000000090001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2182400000_801000010010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2182400000_801040000010001,
     True.intro⟩

public theorem win_182400000_1000000010401 : Winning 29 0x182400000 0x1000000010401 :=
  nodePacked 21 1 false
    [(0x8cee8cee640608ce, .force 19 28 (.fork 23 20 27)),
    (0x7310731009907310, .force 28 19 (.fork 29 17 30))]
    [5, 15, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182600000_1000000010421,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182600000_1000000018401,
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182620000_1000020090401),
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182620000_1000020090401),
     True.intro⟩

public theorem win_182400000_1000000010801 : Winning 29 0x182400000 0x1000000010801 :=
  nodePacked 26 1 false
    [(0xfffefffe6026f7fe, .force 19 28 (.fork 27 23 24)),
    (0x9900000, .force 28 19 (.fork 30 18 29))]
    [19, 28] (by decide +kernel)
    ⟨moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182620000_81000020090001),
     moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_182620000_2001000020090001),
     True.intro⟩

public theorem win_182400000_1000000018001 : Winning 29 0x182400000 0x1000000018001 :=
  nodePacked 26 1 false
    [(0x8cee8cee09b008ce, .force 28 19 (.fork 30 18 29)),
    (0x7310731060067310, .force 19 28 (.fork 27 24 23))]
    [5, 10, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_8401000000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_8021000000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_8001000000090001,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_182600000_8001000000090001,
     True.intro⟩

public theorem win_182400000_1000000090001 : Winning 29 0x182400000 0x1000000090001 :=
  nodePacked 37 1 false
    []
    [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 20, 21, 23, 24, 26, 27, 28, 29, 30, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24184200000_8000800800018080),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090005,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_24184200800_8108800800018000)),
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24184200000_800080080001a000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000090801,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2024004204810_218400000000b001))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000092001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000094001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000098001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_10000000b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_10000000d0001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2024004204810_218400000000b020))),
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24184200000_8000802800018000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000000890001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2024004204810_218400000000b020))),
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_24184200000_8000802800018000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000008090001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2024004204810_218400000000b002))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1000010810001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1000018010001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24184200000_8000800800818000),
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_24184200000_8000800800818000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000800090001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1000210010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1004000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1008000090001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1000410010001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1004010010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1040000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1080000090001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1000810010001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1008010010001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_1080010010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1800000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_3000000090001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_24184200000_8000800800018080),
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24184200800_8108800800018000)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_3000010010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_21000000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_41000000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_81000000090001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_24184200000_800080080001a000),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_41000010010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_401000000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_801000000090001,
     moveForcesPacked 42 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_2024004204810_218400000000b001))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_81000010010001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2182400000_801000010010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_8001000000090001,
     True.intro⟩

public theorem win_182400000_1000000210001 : Winning 29 0x182400000 0x1000000210001 :=
  nodePacked 42 1 false
    [(0xcce08ce09901b90, .force 62 2 (.force 28 19 (.force 30 29 (.force 46 14 (.force 47 37 (.force 45 44 (.fork 15 60 63))))))),
    (0x731073106006604e, .force 59 8 (.force 19 28 (.force 27 23 (.force 43 11 (.force 47 37 (.force 39 35 (.fork 15 51 63))))))),
    (0x20800000000420, .force 19 28 (.force 27 23 (.force 24 26 (.force 8 59 (.force 40 56 (.force 41 43 (.force 44 36 (.force 35 38 (.fork 3 51 60))))))))),
    (0x8000000004008000, .force 37 47 (.force 13 49 (.force 7 52 (.force 28 19 (.force 29 30 (.force 45 61 (.force 41 33 (.force 40 43 (.force 44 36 (.fork 60 3 12))))))))))]
    [19, 28, 37] (by decide +kernel)
    ⟨moveForcesPacked 37 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24184200000_8000802800018000),
     moveForcesPacked 37 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_24184200000_8000802800018000),
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2182400000_1040004010001,
     True.intro⟩

public theorem win_182400000_1000000810001 : Winning 29 0x182400000 0x1000000810001 :=
  nodePacked 12 1 false
    [(0xece6fcb66c26edb6, .force 19 28 (.force 51 38 (.force 3 35 (.force 41 60 (.fork 9 6 57))))),
    (0x318034801100248, .force 28 19 (.force 29 30 (.force 60 44 (.force 63 46 (.force 47 15 (.force 62 61 (.fork 42 2 37))))))),
    (0x80000, .force 38 51 (.force 6 54 (.force 3 9 (.force 60 41 (.force 28 44 (.force 29 30 (.force 63 46 (.force 47 15 (.force 62 61 (.fork 42 2 37)))))))))),
    (0x1000000000000000, .force 28 19 (.force 29 30 (.force 51 38 (.force 63 46 (.force 59 55 (.force 42 8 (.fork 47 15 37)))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182400008_1000020090001,
     True.intro⟩

public theorem win_182400000_1000800010001 : Winning 29 0x182400000 0x1000800010001 :=
  nodePacked 37 1 false
    [(0x5dd00bd60db04bd6, .force 13 49 (.force 28 19 (.force 29 30 (.force 45 61 (.force 47 42 (.force 63 15 (.fork 46 12 44))))))),
    (0x2226600060060008, .force 7 52 (.force 19 28 (.force 23 27 (.force 47 42 (.force 55 39 (.force 63 15 (.force 51 59 (.force 38 12 (.fork 21 4 20))))))))),
    (0x8420, .force 7 52 (.force 13 49 (.force 28 19 (.force 29 30 (.force 45 61 (.force 41 33 (.force 47 42 (.force 44 46 (.fork 60 3 12))))))))),
    (0x8000100000003000, .force 7 52 (.force 28 19 (.force 30 29 (.force 42 47 (.force 62 2 (.force 46 14 (.force 38 34 (.force 6 54 (.force 4 5 (.force 55 21 (.fork 39 23 36))))))))))),
    (0x8000000000000, .force 7 52 (.force 19 28 (.force 23 27 (.force 39 55 (.force 36 38 (.force 44 40 (.force 47 42 (.force 46 45 (.force 63 15 (.force 29 12 (.fork 21 17 20)))))))))))]
    [19, 28, 42, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000800090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1000810010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1040800010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1800800010001,
     True.intro⟩

public theorem win_182400000_1002000010001 : Winning 29 0x182400000 0x1002000010001 :=
  nodePacked 26 1 false
    [(0x8cee8cce09b08cee, .force 28 19 (.fork 30 18 29)),
    (0x7310731060067310, .force 19 28 (.fork 27 24 23))]
    [19, 28] (by decide +kernel)
    ⟨moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182620000_1040020090001),
     moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_182620000_1040020090001),
     True.intro⟩

public theorem win_182400000_1004000010001 : Winning 29 0x182400000 0x1004000010001 :=
  nodePacked 21 1 false
    [(0xfffeffbe6406fffe, .force 19 28 (.fork 23 20 27)),
    (0x9900000, .force 28 19 (.fork 29 17 30))]
    [19, 28] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182620000_1004020090001),
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182620000_1020020090001),
     True.intro⟩

public theorem win_182400000_1008000010001 : Winning 29 0x182400000 0x1008000010001 :=
  nodePacked 37 1 false
    [(0x5dd00b5e0d904ffe, .force 13 49 (.force 28 19 (.force 29 30 (.force 45 61 (.force 47 42 (.force 46 44 (.fork 63 12 15))))))),
    (0x100000001000, .force 13 49 (.force 28 19 (.force 29 30 (.force 47 42 (.force 61 45 (.force 63 15 (.force 60 62 (.force 41 3 (.fork 21 1 17))))))))),
    (0xa00200006026a000, .force 7 52 (.force 19 28 (.force 27 23 (.force 42 47 (.force 59 8 (.force 43 11 (.force 41 40 (.force 33 45 (.force 35 34 (.force 51 3 (.fork 38 12 44))))))))))),
    (0x200000000000, .force 7 52 (.force 28 19 (.force 30 29 (.force 18 26 (.force 42 47 (.force 2 62 (.force 34 50 (.force 35 33 (.force 38 46 (.force 44 41 (.fork 12 51 60))))))))))),
    (0x400000000000, .force 13 49 (.force 7 52 (.force 28 19 (.force 29 30 (.force 45 61 (.force 41 33 (.force 42 47 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 3 15 60))))))))))),
    (0x22c800000000000, .force 28 19 (.force 29 30 (.force 17 21 (.force 49 13 (.force 33 1 (.force 35 34 (.force 41 45 (.force 44 38 (.fork 60 3 12)))))))))]
    [19, 28, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1008000090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1008010010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182400000_1048000010001,
     True.intro⟩

public theorem win_182400000_1800000010001 : Winning 29 0x182400000 0x1800000010001 :=
  nodePacked 21 1 false
    [(0x8cee0cee0d908cee, .force 28 19 (.fork 29 17 30)),
    (0x7310731060067310, .force 19 28 (.fork 23 20 27))]
    [19, 28] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182620000_1800020090001),
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182620000_1800020090001),
     True.intro⟩

public theorem win_184008000_2e00000000 : Winning 29 0x184008000 0x2e00000000 :=
  nodePacked 41 0 false
    [(0xffd05503b987ff5, .force 63 47 (.force 21 16 (.force 61 1 (.force 60 62 (.force 30 45 (.fork 22 3 18)))))),
    (0xe002f88000020002, .force 11 56 (.force 3 7 (.force 16 21 (.force 22 60 (.force 30 18 (.force 28 29 (.force 25 19 (.fork 24 20 27)))))))),
    (0x1000000040440008, .force 56 11 (.force 63 47 (.force 21 16 (.force 42 0 (.force 58 10 (.force 59 57 (.force 8 25 (.fork 40 24 43)))))))),
    (0x210000, .force 11 56 (.force 63 47 (.force 3 7 (.force 43 23 (.force 42 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184008000_1000e00000000 : Winning 29 0x184008000 0x1000e00000000 :=
  nodePacked 3 0 false
    [(0x7776777073777777, .force 7 11 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x880008008080880, .force 21 16 (.force 63 47 (.force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62))))))),
    (0x8008800000800000, .force 11 7 (.force 21 16 (.force 41 56 (.force 1 61 (.force 0 2 (.force 10 5 (.force 60 22 (.force 40 20 (.fork 42 43 58))))))))),
    (0x80000000000, .force 11 7 (.force 21 16 (.force 41 56 (.force 1 61 (.force 0 2 (.force 10 5 (.force 60 22 (.force 40 20 (.fork 42 58 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008001_470000 : Winning 29 0x204008001 0x470000 :=
  nodePacked 19 1 false
    [(0x7bde7bdc7b907bde, .force 10 5 (.force 37 48 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0x20040000200420, .force 37 48 (.force 41 45 (.force 11 56 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))),
    (0x8400800180000000, .force 5 10 (.force 37 48 (.force 41 45 (.force 11 56 (.force 3 7 (.force 1 2 (.fork 21 53 61))))))),
    (0x1000000000000, .force 10 5 (.force 42 58 (.force 63 21 (.force 47 31 (.force 37 32 (.force 41 45 (.force 11 56 (.force 3 7 (.fork 43 23 40)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204088001_2000470000,
     True.intro⟩

public theorem win_204008001_4d0000 : Winning 29 0x204008001 0x4d0000 :=
  nodePacked 17 1 false
    [(0xe000400000006, .force 37 48 (.force 10 5 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0xfff0ffd9e9b07ff8, .force 49 1 (.force 51 34 (.fork 48 37 50))),
    (0x1002000000000, .force 1 49 (.force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204028001_24d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204028001_104d0000,
     True.intro⟩

public theorem win_204008001_2000440100 : Winning 29 0x204008001 0x2000440100 :=
  nodePacked 51 1 false
    [(0x600c00b005006, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 34 17 (.fork 32 35 48)))))),
    (0xffe0ff19f0b92e78, .force 17 34 (.force 49 1 (.force 50 48 (.force 38 14 (.force 27 39 (.fork 25 12 24)))))),
    (0x400020000, .force 10 5 (.force 42 58 (.force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.force 48 49 (.force 16 32 (.fork 21 31 63))))))))),
    (0x1000000000000, .force 34 17 (.force 10 5 (.force 42 58 (.force 27 39 (.force 38 46 (.fork 25 12 24))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8021000080000040,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8401000080000040,
     True.intro⟩

public theorem win_204008001_2000440200 : Winning 29 0x204008001 0x2000440200 :=
  nodePacked 51 1 false
    [(0x7bc6fbd07b90795e, .force 34 17 (.force 32 35 (.force 16 48 (.force 21 31 (.force 42 63 (.fork 10 5 58)))))),
    (0x8420040980290420, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.force 17 34 (.fork 49 1 48)))))),
    (0x1000400020000, .force 27 39 (.force 25 24 (.force 10 5 (.force 42 58 (.force 59 8 (.fork 63 21 55))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8021000080000002,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8401000080000002,
     True.intro⟩

public theorem win_204008001_2000441000 : Winning 29 0x204008001 0x2000441000 :=
  nodePacked 51 1 false
    [(0x7bc6bbd05b986b5e, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 34 17 (.fork 32 35 48)))))),
    (0x421000000000420, .force 27 39 (.force 34 17 (.force 35 32 (.force 19 3 (.force 31 23 (.force 21 16 (.fork 63 42 47))))))),
    (0x400da0030000, .force 10 5 (.force 42 58 (.force 27 39 (.force 25 24 (.force 59 8 (.fork 63 21 55)))))),
    (0x8000040000200000, .force 27 39 (.force 25 24 (.force 17 34 (.force 1 49 (.force 5 10 (.force 9 13 (.force 41 57 (.force 11 56 (.fork 3 2 7)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8021004080000000,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8401004080000000,
     True.intro⟩

public theorem win_204008001_2000450000 : Winning 29 0x204008001 0x2000450000 :=
  nodePacked 17 1 false
    [(0x3000000005002, .force 51 34 (.force 27 39 (.force 25 24 (.force 21 29 (.force 10 5 (.fork 42 58 63)))))),
    (0xffe0ff19f0b82f7c, .force 49 1 (.force 51 34 (.force 50 48 (.force 27 39 (.force 38 14 (.fork 25 12 24)))))),
    (0xc00c409000000, .force 1 49 (.force 10 5 (.force 42 58 (.force 21 63 (.force 41 61 (.force 11 56 (.fork 3 2 7))))))),
    (0x2000000, .force 10 5 (.force 34 51 (.force 42 58 (.force 38 46 (.force 14 50 (.force 2 6 (.fork 1 3 49)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204028001_2000450080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204028001_10002000450000,
     True.intro⟩

public theorem win_204008001_12000440000 : Winning 29 0x204008001 0x12000440000 :=
  nodePacked 51 1 false
    [(0x7bc6fad07b987b5e, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 34 17 (.fork 32 35 48)))))),
    (0x8420040980210420, .force 17 34 (.force 49 1 (.force 50 48 (.force 38 14 (.force 27 39 (.fork 25 12 24)))))),
    (0x1000400020000, .force 10 5 (.force 42 58 (.force 27 39 (.force 25 24 (.force 8 59 (.fork 12 4 38))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8021000080000004,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8401000080000004,
     True.intro⟩

public theorem win_204008001_82000440000 : Winning 29 0x204008001 0x82000440000 :=
  nodePacked 51 1 false
    [(0x600d00b005006, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 34 17 (.fork 32 35 48)))))),
    (0xffe0f709f0b92f78, .force 17 34 (.force 49 1 (.force 50 48 (.force 38 14 (.force 25 12 (.fork 27 24 39)))))),
    (0x1000400020000, .force 10 5 (.force 42 58 (.force 27 39 (.force 25 24 (.force 8 59 (.fork 12 4 38))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8021000080000002,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2002418000_8401000080000002,
     True.intro⟩

public theorem win_204008001_8002000440000 : Winning 29 0x204008001 0x8002000440000 :=
  nodePacked 12 1 false
    [(0x66a, .force 4 8 (.force 14 13 (.force 38 50 (.force 21 55 (.force 31 16 (.fork 63 42 47)))))),
    (0x6004, .force 8 4 (.force 10 5 (.force 42 58 (.force 25 59 (.force 24 27 (.force 56 40 (.fork 11 9 41))))))),
    (0x110, .force 14 13 (.force 38 50 (.force 10 5 (.force 42 58 (.force 34 46 (.force 21 63 (.force 16 31 (.fork 32 35 48)))))))),
    (0xffe7ffddfbbb0800, .force 4 8 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009001_8002000440080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204009001_18002000440000,
     True.intro⟩

public theorem win_204008001_200002000440000 : Winning 29 0x204008001 0x200002000440000 :=
  nodePacked 51 1 false
    [(0x600d00b005002, .force 34 17 (.force 32 35 (.force 16 48 (.force 21 31 (.force 10 5 (.fork 42 58 63)))))),
    (0xfde0ff09f0b92f7c, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.force 17 34 (.fork 49 1 48)))))),
    (0x1000400020000, .force 27 39 (.force 25 24 (.force 10 5 (.force 42 58 (.force 59 8 (.fork 63 21 55))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8021000080000004,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8401000080000004,
     True.intro⟩

public theorem win_204008001_800002000440000 : Winning 29 0x204008001 0x800002000440000 :=
  nodePacked 51 1 false
    [(0x73e6fbd07b907b5e, .force 34 17 (.force 32 35 (.force 16 48 (.force 21 31 (.force 10 5 (.fork 42 58 63)))))),
    (0x8400040980290420, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.force 17 34 (.fork 49 1 48)))))),
    (0x400020000, .force 27 39 (.force 25 24 (.force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.force 48 32 (.force 50 49 (.fork 38 12 14))))))))),
    (0x1000000000000, .force 17 34 (.force 27 39 (.force 25 24 (.force 10 5 (.force 21 29 (.fork 42 58 63))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8021000080000040,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8401000080000040,
     True.intro⟩

public theorem win_204008001_8000002000440000 : Winning 29 0x204008001 0x8000002000440000 :=
  nodePacked 51 1 false
    [(0x6400420024002, .force 27 39 (.force 25 24 (.force 10 5 (.force 42 58 (.force 8 59 (.fork 12 4 38)))))),
    (0x7fe0bf09d0b92f7c, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.force 17 34 (.fork 49 1 48)))))),
    (0x4002001000, .force 10 5 (.force 42 58 (.force 34 17 (.force 35 32 (.force 39 27 (.force 43 47 (.force 41 40 (.force 11 56 (.fork 3 7 19))))))))),
    (0x1009009000000, .force 10 5 (.force 17 34 (.force 1 49 (.force 2 3 (.force 14 6 (.force 38 50 (.fork 12 13 25)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8021004080000000,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002418000_8401004080000000,
     True.intro⟩

public theorem win_204008001_8001000000440000 : Winning 29 0x204008001 0x8001000000440000 :=
  nodePacked 41 1 false
    [(0x6bced0ddbb0b7b5e, .force 10 5 (.force 45 37 (.force 60 30 (.force 40 20 (.fork 42 43 58))))),
    (0x420, .force 37 45 (.force 11 56 (.force 3 7 (.force 1 2 (.force 49 17 (.force 25 13 (.force 57 9 (.fork 61 21 53)))))))),
    (0x1010002000000080, .force 56 11 (.force 10 5 (.force 58 42 (.force 57 59 (.force 25 9 (.force 27 24 (.force 51 39 (.force 17 34 (.force 1 49 (.fork 21 29 61)))))))))),
    (0x2d0040b00000, .force 11 56 (.force 3 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000418001_8100020084000000,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000418001_8000020084000800,
     True.intro⟩

public theorem win_204008008_20000060800 : Winning 29 0x204008008 0x20000060800 :=
  nodePacked 51 0 false
    [(0xfff0fd1df0f027f7, .force 27 39 (.force 25 24 (.force 38 12 (.force 48 37 (.fork 50 14 49))))),
    (0x6000003005000, .force 19 35 (.force 27 39 (.force 31 23 (.force 37 48 (.force 21 16 (.force 5 53 (.force 0 10 (.fork 63 42 47)))))))),
    (0x1002000010000, .force 19 35 (.force 27 39 (.force 31 23 (.force 47 63 (.force 25 24 (.force 28 22 (.force 30 29 (.force 60 45 (.fork 12 38 44))))))))),
    (0x8008000000, .force 19 35 (.force 48 37 (.force 50 49 (.force 38 14 (.force 25 12 (.force 22 28 (.force 54 6 (.force 58 62 (.force 63 53 (.force 59 55 (.fork 42 8 10))))))))))),
    (0x4000000000, .force 27 39 (.force 37 48 (.force 25 24 (.force 13 49 (.force 12 14 (.force 9 6 (.force 5 1 (.force 10 0 (.force 42 58 (.force 32 47 (.fork 35 19 34)))))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204008009_20400040804,
     True.intro⟩

public theorem win_204008008_22000020800 : Winning 29 0x204008008 0x22000020800 :=
  nodePacked 51 0 false
    [(0xfff0fd0df0f927f7, .force 27 39 (.force 25 24 (.force 38 12 (.force 50 14 (.fork 48 18 49))))),
    (0x200d00b005000, .force 35 19 (.force 34 32 (.force 18 48 (.force 22 30 (.force 2 50 (.force 0 1 (.force 10 5 (.fork 42 58 62)))))))),
    (0x5000000040000, .force 19 35 (.force 27 39 (.force 31 23 (.force 25 24 (.force 28 22 (.force 30 29 (.force 60 45 (.fork 12 38 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204008008_1020000020800 : Winning 29 0x204008008 0x1020000020800 :=
  nodePacked 0 1 false
    [(0x400400004, .force 10 5 (.force 42 58 (.force 63 21 (.force 23 43 (.force 31 47 (.force 27 19 (.force 25 24 (.force 59 8 (.fork 51 39 55))))))))),
    (0x1b9ab9b9bb991190, .force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 18 30 (.force 50 34 (.fork 14 6 38))))))),
    (0x6044404040046240, .force 1 2 (.force 10 5 (.force 42 58 (.force 63 21 (.force 43 23 (.force 47 31 (.force 35 39 (.fork 32 34 37)))))))),
    (0x8020000000000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 50 38 (.force 18 34 (.force 22 30 (.fork 42 58 62)))))))]
    [1, 5, 10, 21, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204008009_1020000020802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204008009_1020000020820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204008009_1020000020c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204008009_1020000220800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204008009_1060000020800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204008009_401020000020800,
     True.intro⟩

public theorem win_204200001_2000440080 : Winning 29 0x204200001 0x2000440080 :=
  nodePacked 52 1 false
    [(0xeeee7acc6a8aee0e, .force 16 31 (.force 48 32 (.force 60 56 (.force 20 40 (.force 36 4 (.fork 24 12 28)))))),
    (0x1010, .force 16 31 (.force 48 32 (.force 56 60 (.force 41 11 (.force 42 63 (.force 40 43 (.force 8 24 (.force 58 10 (.fork 59 25 57))))))))),
    (0x1100011011100060, .force 16 31 (.force 32 48 (.force 34 35 (.force 51 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25)))))))),
    (0x800000000100, .force 42 63 (.force 10 58 (.force 16 31 (.force 15 5 (.force 48 32 (.force 60 56 (.force 20 40 (.force 24 28 (.fork 36 4 12)))))))))]
    [16, 31, 32, 42, 48] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008404008_400c004000080,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008404008_1400c004000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008404008_400c004000800,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008404008_402c004000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008404008_400c004008000,
     True.intro⟩

public theorem win_204200001_2000441000 : Winning 29 0x204200001 0x2000441000 :=
  nodePacked 25 1 false
    [(0xffe6ffc05898ef7e, .force 16 31 (.force 32 48 (.force 34 35 (.fork 17 29 51)))),
    (0x9000d80030000, .force 42 63 (.force 58 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43)))))),
    (0x1001000000, .force 17 29 (.force 34 51 (.force 32 35 (.fork 16 31 48)))),
    (0x20000000, .force 16 31 (.force 24 27 (.force 32 48 (.force 34 35 (.force 42 63 (.force 46 38 (.force 8 59 (.force 40 56 (.fork 20 28 60)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200001_2000441080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200001_10002000441000,
     True.intro⟩

public theorem win_204200001_2000450000 : Winning 29 0x204200001 0x2000450000 :=
  nodePacked 17 1 false
    [(0x3000002000002, .force 34 51 (.force 35 32 (.force 42 63 (.force 38 46 (.force 41 44 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 4 12 55))))))))),
    (0xffe0ff99d998af7c, .force 25 29 (.force 49 1 (.force 51 34 (.force 50 48 (.fork 38 12 14))))),
    (0xc004420005000, .force 1 49 (.force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 5 15 (.fork 9 8 13)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204220001_2000450080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204220001_10002000450000,
     True.intro⟩

public theorem win_204200001_2002440000 : Winning 29 0x204200001 0x2002440000 :=
  nodePacked 41 1 false
    [(0x2009000d00020002, .force 42 63 (.force 16 31 (.force 56 11 (.force 40 43 (.force 24 8 (.fork 20 28 60)))))),
    (0xdfe4fdd06990df7c, .force 1 61 (.force 16 31 (.force 32 48 (.force 34 35 (.fork 17 49 51))))),
    (0x80010000, .force 1 61 (.force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 11 7 56))))))]
    [7, 13, 19, 28, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408040_24800200200,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408040_80024000200200,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408040_24000200202,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408040_2000024000200200,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408040_24000200210,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2002408040_124000200200,
     True.intro⟩

public theorem win_204200001_2080440000 : Winning 29 0x204200001 0x2080440000 :=
  nodePacked 38 1 false
    [(0x7767bb9d5990ee6e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000002000110, .force 50 14 (.force 42 63 (.force 34 46 (.force 32 35 (.force 51 17 (.fork 48 16 49)))))),
    (0x1000, .force 50 14 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 49 1 48)))))),
    (0x8084000200b0000, .force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 10 5 (.fork 42 58 63)))))),
    (0x8000040000000000, .force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 10 5 (.force 2 6 (.force 1 3 (.force 17 49 (.fork 25 29 51)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_10000004210020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_10000084200020,
     True.intro⟩

public theorem win_204200001_2100440000 : Winning 29 0x204200001 0x2100440000 :=
  nodePacked 38 1 false
    [(0x77673b9cd990ee6e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x880800000000010, .force 42 63 (.force 34 46 (.force 51 17 (.force 10 58 (.force 15 5 (.force 27 39 (.fork 25 12 24))))))),
    (0x4000220b1100, .force 4 55 (.force 42 63 (.force 10 58 (.force 5 15 (.force 14 50 (.fork 6 2 7)))))),
    (0x8000000000000, .force 16 31 (.force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 10 5 (.fork 42 58 63))))))),
    (0x8000000000000000, .force 16 31 (.force 50 14 (.force 4 55 (.force 12 8 (.force 51 25 (.force 49 48 (.fork 17 1 34)))))))]
    [7, 42, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_4210820,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_20004200820,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_84200820,
     True.intro⟩

public theorem win_204200001_2400440000 : Winning 29 0x204200001 0x2400440000 :=
  nodePacked 50 1 false
    [(0xff607b98799aae6e, .force 38 14 (.force 16 31 (.force 48 32 (.force 4 55 (.force 12 8 (.fork 51 25 49)))))),
    (0x80004000005110, .force 16 31 (.force 48 32 (.force 49 51 (.force 1 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x10000, .force 63 42 (.force 38 14 (.force 4 55 (.force 12 8 (.force 25 51 (.fork 29 17 46)))))),
    (0x2000000, .force 16 31 (.force 48 32 (.force 49 51 (.force 1 17 (.force 2 3 (.force 42 63 (.force 10 58 (.fork 14 6 38)))))))),
    (0x3800180000000, .force 38 14 (.force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x40000000000, .force 16 31 (.force 38 14 (.force 4 55 (.force 12 8 (.force 25 51 (.force 24 27 (.fork 48 32 36))))))),
    (0x8000000000000, .force 16 31 (.force 48 32 (.force 38 14 (.force 4 55 (.force 12 8 (.force 24 36 (.force 25 27 (.force 29 17 (.fork 63 42 46)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2000402408_4210220,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2000402408_84200220,
     True.intro⟩

public theorem win_204200001_2800440000 : Winning 29 0x204200001 0x2800440000 :=
  nodePacked 38 1 false
    [(0x7767bb91f999ee6e, .force 4 55 (.force 42 63 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x8880400000000110, .force 16 31 (.force 50 14 (.force 48 32 (.force 51 49 (.force 17 34 (.fork 25 12 29)))))),
    (0x400021000, .force 16 31 (.force 50 14 (.force 48 32 (.force 51 49 (.force 55 4 (.fork 63 42 59)))))),
    (0x2000000, .force 16 31 (.force 48 32 (.force 42 63 (.force 34 46 (.force 50 14 (.fork 51 17 49)))))),
    (0x40000000000, .force 16 31 (.force 50 14 (.force 4 55 (.force 12 8 (.force 25 51 (.force 24 27 (.fork 48 32 36))))))),
    (0x8000000000000, .force 16 31 (.force 4 55 (.force 14 50 (.force 12 8 (.force 15 13 (.force 10 5 (.fork 42 58 63)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_4210120,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_84200120,
     True.intro⟩

public theorem win_204200001_42000440000 : Winning 29 0x204200001 0x42000440000 :=
  nodePacked 38 1 false
    [(0xbf667b907998ee6a, .force 16 31 (.force 32 48 (.force 34 35 (.force 51 17 (.force 4 55 (.fork 12 8 25)))))),
    (0x80000000000110, .force 16 31 (.force 32 48 (.force 35 34 (.force 41 44 (.force 1 61 (.force 17 49 (.force 25 29 (.force 51 12 (.fork 3 2 19))))))))),
    (0x1000, .force 16 31 (.force 32 48 (.force 35 34 (.force 41 44 (.force 1 61 (.force 2 3 (.force 11 56 (.force 14 50 (.force 10 6 (.force 9 8 (.fork 5 13 15))))))))))),
    (0x880010000, .force 14 50 (.force 4 55 (.force 12 8 (.force 15 13 (.force 10 5 (.force 2 6 (.force 1 3 (.force 17 49 (.fork 25 29 51))))))))),
    (0x8000002020000, .force 16 31 (.force 32 48 (.force 35 34 (.force 50 14 (.force 4 55 (.force 44 41 (.force 40 36 (.force 60 20 (.fork 12 8 28))))))))),
    (0x1000400000000, .force 16 31 (.force 50 14 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 1 49 (.force 24 27 (.force 41 61 (.force 28 20 (.fork 44 35 60)))))))))))]
    [2, 7, 32, 47, 52, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_20004200022,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_20004210020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_20004200820,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_100020004200020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_20084200020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_2000020004200020,
     True.intro⟩

public theorem win_204200001_1002000440000 : Winning 29 0x204200001 0x1002000440000 :=
  nodePacked 38 1 false
    [(0x7346bb99f999ee6e, .force 4 55 (.force 42 63 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x880000002000110, .force 16 31 (.force 42 63 (.force 34 46 (.force 35 32 (.force 41 44 (.force 1 61 (.fork 17 49 51))))))),
    (0x1000, .force 16 31 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 1 49 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))))),
    (0x8000000020000, .force 42 63 (.force 34 46 (.force 35 32 (.force 41 44 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 4 12 55)))))))),
    (0x40400000000, .force 16 31 (.force 50 14 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 1 49 (.force 24 27 (.force 41 61 (.force 28 20 (.fork 44 35 60))))))))))),
    (0x8420400000000000, .force 16 31 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 35 32 (.force 41 44 (.force 1 61 (.fork 3 2 19)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_4218020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_84208020,
     True.intro⟩

public theorem win_204200001_8002000440000 : Winning 29 0x204200001 0x8002000440000 :=
  nodePacked 38 1 false
    [(0x7fe0bb907b92ff76, .force 16 31 (.force 32 48 (.force 34 35 (.fork 42 46 63)))),
    (0x400d80090008, .force 42 63 (.force 10 58 (.force 15 5 (.force 14 50 (.force 2 6 (.force 12 13 (.fork 4 8 55))))))),
    (0x8000040000000000, .force 16 31 (.force 32 48 (.force 35 34 (.force 44 41 (.force 40 36 (.force 60 20 (.force 12 28 (.fork 4 8 55)))))))),
    (0x7000000000000, .force 42 63 (.force 34 46 (.force 35 32 (.force 41 44 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 4 12 55))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_4211020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_84201020,
     True.intro⟩

public theorem win_204200001_10002000440000 : Winning 29 0x204200001 0x10002000440000 :=
  nodePacked 7 1 false
    [(0x60cef0ddf01b7056, .force 42 63 (.force 10 58 (.force 15 5 (.force 11 3 (.force 41 56 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))))),
    (0x13000b000b800b08, .force 42 63 (.force 10 58 (.force 5 15 (.force 4 6 (.force 38 55 (.force 34 46 (.force 32 35 (.fork 16 31 48)))))))),
    (0x800000000000420, .force 16 31 (.force 32 48 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 51 17 (.fork 12 8 25)))))))),
    (0x8000, .force 16 31 (.force 32 48 (.force 34 35 (.force 51 17 (.force 63 42 (.force 55 59 (.force 23 39 (.force 38 4 (.force 25 12 (.force 24 27 (.force 20 28 (.force 60 40 (.force 54 57 (.force 62 61 (.fork 50 14 58))))))))))))))),
    (0x420000000000000, .force 16 31 (.force 32 48 (.force 34 35 (.force 51 17 (.force 63 42 (.force 55 59 (.force 38 4 (.force 14 50 (.force 25 12 (.force 39 23 (.fork 27 15 24)))))))))))]
    [42, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204200081_10042000440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204200081_11002000440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204200081_8010002000440000,
     True.intro⟩

public theorem win_204200001_80000000450000 : Winning 29 0x204200001 0x80000000450000 :=
  nodePacked 17 1 false
    [(0x7773bbb9d998eeea, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x880c444400001114, .force 49 1 (.force 25 29 (.force 37 13 (.force 15 48 (.fork 5 10 53))))),
    (0x22000000, .force 42 63 (.force 1 49 (.force 10 58 (.force 5 15 (.force 41 61 (.fork 37 45 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204200001_8000002000440000 : Winning 29 0x204200001 0x8000002000440000 :=
  nodePacked 38 1 false
    [(0x7fe07b9859980f7e, .force 16 31 (.force 50 14 (.force 48 32 (.force 51 49 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 16 31 (.force 32 48 (.force 35 34 (.force 41 44 (.force 1 61 (.force 2 3 (.force 11 56 (.force 14 50 (.force 10 6 (.force 9 8 (.fork 5 13 15))))))))))),
    (0x6000420026000, .force 16 31 (.force 4 55 (.force 12 8 (.force 48 32 (.force 24 36 (.fork 25 27 51)))))),
    (0x800180018000, .force 4 55 (.force 12 8 (.force 50 14 (.force 51 25 (.force 49 48 (.fork 17 1 34)))))),
    (0x8040000000000, .force 16 31 (.force 32 48 (.force 35 34 (.force 44 41 (.force 40 36 (.force 60 20 (.force 12 28 (.fork 4 8 55)))))))),
    (0x1000000000000, .force 16 31 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 35 32 (.force 41 44 (.force 1 61 (.fork 3 2 19)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_1000000004210020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2002400408_1000000084200020,
     True.intro⟩

public theorem win_204200001_8080000000440000 : Winning 29 0x204200001 0x8080000000440000 :=
  nodePacked 51 1 false
    [(0x7f76fff07b90fffe, .force 34 17 (.force 32 35 (.fork 16 31 48))),
    (0x980090000, .force 17 34 (.force 49 1 (.force 50 48 (.force 38 14 (.fork 25 12 29))))),
    (0x400020000, .force 16 31 (.force 48 32 (.force 50 49 (.force 38 14 (.force 12 25 (.force 36 24 (.fork 37 15 39))))))),
    (0x1000000000000, .force 17 34 (.force 1 49 (.force 25 29 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 3 2 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600000_222000010000 : Winning 29 0x204600000 0x222000010000 :=
  nodePacked 42 0 false
    [(0x8001090111900009, .force 10 58 (.force 2 62 (.force 14 6 (.force 18 30 (.fork 50 34 38))))),
    (0x6ffed0dcaa0afff6, .force 23 20 (.force 63 0 (.force 3 43 (.fork 18 30 48)))),
    (0x1000000040040000, .force 58 10 (.force 62 2 (.force 50 54 (.force 63 0 (.force 48 53 (.force 51 49 (.force 55 59 (.fork 38 4 14))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600000_222000040000 : Winning 29 0x204600000 0x222000040000 :=
  nodePacked 42 0 false
    [(0x8000800000008009, .force 58 10 (.force 62 2 (.force 50 54 (.force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.fork 14 38 46))))))))),
    (0x91819883b9b0302, .force 0 63 (.force 2 62 (.force 10 58 (.force 6 14 (.force 5 15 (.force 4 7 (.fork 38 54 55))))))),
    (0x6e6405500006cf4, .force 0 63 (.force 16 31 (.force 20 23 (.force 24 28 (.force 40 60 (.force 8 56 (.fork 25 27 59))))))),
    (0x3001000000000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 58 10 (.force 62 2 (.force 50 54 (.force 14 38 (.force 30 46 (.fork 28 25 29))))))))),
    (0x40001000, .force 16 31 (.force 0 63 (.force 32 48 (.force 34 35 (.force 17 51 (.force 2 62 (.fork 1 3 49))))))),
    (0x4000000000000000, .force 58 10 (.force 63 0 (.force 48 53 (.force 16 31 (.force 20 23 (.force 24 28 (.force 12 36 (.force 29 46 (.fork 25 17 27))))))))),
    (0x80000000, .force 23 20 (.force 63 0 (.force 3 43 (.force 2 62 (.force 10 58 (.force 6 14 (.force 12 9 (.force 46 29 (.fork 38 34 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600000_222040000000 : Winning 29 0x204600000 0x222040000000 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.force 2 62 (.force 34 50 (.force 35 32 (.fork 3 48 51))))))))),
    (0x888188aa0a7ad6, .force 58 10 (.force 63 0 (.force 48 53 (.force 3 18 (.fork 23 20 43))))),
    (0x6b56505511010120, .force 23 20 (.force 63 0 (.force 3 43 (.force 48 18 (.fork 58 10 53))))),
    (0x421000000000400, .force 16 31 (.force 0 63 (.force 2 62 (.force 1 3 (.force 17 49 (.force 18 19 (.fork 34 50 51))))))),
    (0x80000900008, .force 2 62 (.force 0 63 (.force 16 31 (.force 32 48 (.force 34 35 (.force 18 50 (.fork 17 19 51))))))),
    (0x40000, .force 16 31 (.force 0 63 (.force 32 48 (.force 34 35 (.force 17 51 (.force 2 62 (.fork 1 3 49)))))))]
    [15, 60] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_2406200000_444020001000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2406200000_444020001000,
     True.intro⟩

public theorem win_2002400002_1000060000002000 : Winning 29 0x2002400002 0x1000060000002000 :=
  nodePacked 20 0 false
    [(0xef0ff00ffd0fdf4d, .force 52 7 (.force 4 36 (.force 21 23 (.force 53 5 (.fork 55 38 54))))),
    (0xf000d0000000b0, .force 28 19 (.force 16 24 (.force 21 23 (.force 29 17 (.fork 31 26 30))))),
    (0xa00000, .force 28 19 (.force 24 16 (.force 52 7 (.force 36 4 (.force 12 48 (.fork 38 39 51))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002410020_40004088400,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002410020_400040004088000,
     True.intro⟩

public theorem win_2002400002_1000060000200000 : Winning 29 0x2002400002 0x1000060000200000 :=
  nodePacked 0 2 false
    [(0xc, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0xe410b000ed90dff0, .force 49 13 (.force 3 2 (.force 17 33 (.force 51 34 (.fork 19 28 35))))),
    (0xbed40df100f0000, .force 13 49 (.force 3 2 (.force 5 9 (.force 15 10 (.fork 7 52 11))))),
    (0x2000, .force 3 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400003_1000070000200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400003_10000e0000200000,
     True.intro⟩

public theorem win_2002400002_1000060000800000 : Winning 29 0x2002400002 0x1000060000800000 :=
  nodePacked 0 2 false
    [(0xe110e000ed30cffc, .force 19 28 (.force 49 13 (.force 17 33 (.force 16 18 (.force 48 32 (.fork 51 34 50)))))),
    (0xeec10df100f0000, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0x3000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 6 4 (.force 21 53 (.force 17 29 (.force 33 49 (.fork 48 18 26))))))))),
    (0x3000000000000, .force 3 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 21 29 (.force 5 53 (.force 9 13 (.fork 12 6 38)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400003_1000070000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400003_10000e0000800000,
     True.intro⟩

public theorem win_2002400002_1000070000000000 : Winning 29 0x2002400002 0x1000070000000000 :=
  nodePacked 43 0 false
    [(0xc2f0c0cc0100c3f4, .force 19 28 (.force 49 13 (.force 17 33 (.force 21 29 (.force 16 18 (.force 31 26 (.fork 23 20 27))))))),
    (0x100000001008, .force 49 13 (.force 17 33 (.force 21 29 (.force 53 5 (.force 52 7 (.force 55 54 (.force 20 23 (.fork 4 36 38)))))))),
    (0xc0c2013fc0f0c00, .force 7 52 (.force 13 49 (.force 5 9 (.force 21 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))),
    (0x101000000000000, .force 13 49 (.force 5 9 (.force 21 53 (.force 29 17 (.force 28 19 (.force 31 30 (.force 20 23 (.fork 16 24 26)))))))),
    (0x2000000000000000, .force 19 28 (.force 13 49 (.force 5 9 (.force 53 21 (.force 52 7 (.force 54 55 (.force 38 6 (.force 39 36 (.force 35 47 (.fork 51 3 12))))))))))]
    [0, 13, 49, 20, 21, 23] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082400400_8401040004000000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400400_401040004080000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082400400_401040004080000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082400400_421040004000000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082400400_401040004200000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082400400_401040004000020,
     True.intro⟩

public theorem win_2002400002_10000e0000000000 : Winning 29 0x2002400002 0x10000e0000000000 :=
  nodePacked 40 0 false
    [(0xc8007002fd0fdd0d, .force 13 49 (.force 5 9 (.force 21 53 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x7fd80dd000002f0, .force 49 13 (.force 17 33 (.force 21 29 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))),
    (0x2000000000100000, .force 28 19 (.force 49 13 (.force 17 33 (.force 29 21 (.force 30 31 (.force 26 18 (.force 48 15 (.force 51 50 (.force 12 38 (.fork 24 27 36))))))))))]
    [13, 49, 21, 23] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002410400_400040004088000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002410400_400040004088000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002410400_400040004208000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2002410400_420040004008000,
     True.intro⟩

public theorem win_2002400002_9000020000002000 : Winning 29 0x2002400002 0x9000020000002000 :=
  nodePacked 26 0 false
    [(0x10008a00001, .force 18 30 (.force 19 28 (.force 17 16 (.force 33 49 (.fork 48 3 15))))),
    (0xffffcdf0002dffc, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0x10190000, .force 24 27 (.force 48 15 (.force 12 36 (.force 51 38 (.force 49 50 (.force 33 17 (.fork 18 3 30))))))),
    (0xe0040000, .force 15 48 (.force 19 28 (.force 27 24 (.force 51 39 (.force 3 35 (.fork 7 11 52)))))),
    (0x1000000, .force 15 48 (.force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.force 27 23 (.force 51 39 (.force 3 35 (.fork 7 11 52)))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400002_b000020000002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400002_d000020000002000,
     True.intro⟩

public theorem win_2002400002_9000020000200000 : Winning 29 0x2002400002 0x9000020000200000 :=
  nodePacked 0 2 false
    [(0xc, .force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 12 8 (.fork 15 10 14)))))),
    (0x10fd00ed90dff0, .force 49 13 (.force 3 2 (.force 17 33 (.force 51 34 (.fork 19 28 35))))),
    (0xfed00df100f0000, .force 13 49 (.force 3 2 (.force 5 9 (.force 15 10 (.fork 7 52 11))))),
    (0x2000, .force 3 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400003_b000020000200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400003_d000020000200000,
     True.intro⟩

public theorem win_2002400002_9000020000800000 : Winning 29 0x2002400002 0x9000020000800000 :=
  nodePacked 3 0 false
    [(0x8fd48f9385775, .force 7 52 (.force 15 11 (.force 49 13 (.force 33 17 (.fork 48 18 26))))),
    (0xff5009704078880, .force 19 28 (.force 51 35 (.force 13 49 (.force 9 5 (.fork 12 6 38))))),
    (0x2000, .force 0 2 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 0 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200240000a_b000020000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200240000a_d000020000800000,
     True.intro⟩

public theorem win_2002400002_b000020000000000 : Winning 29 0x2002400002 0xb000020000000000 :=
  nodePacked 62 0 false
    [(0x200009, .force 42 2 (.force 8 59 (.force 32 47 (.force 13 49 (.force 9 5 (.force 10 11 (.force 26 58 (.force 30 18 (.force 14 46 (.fork 15 12 48)))))))))),
    (0x90000100004, .force 49 13 (.force 17 33 (.force 29 21 (.force 28 19 (.force 30 31 (.force 26 18 (.force 14 46 (.force 50 38 (.fork 48 15 51))))))))),
    (0xcf006fd8f1900, .force 7 52 (.force 13 49 (.force 5 9 (.force 6 4 (.force 2 42 (.force 10 14 (.fork 0 3 15))))))),
    (0xff100d90000c6f0, .force 19 28 (.force 49 13 (.force 17 33 (.force 18 16 (.force 2 42 (.force 34 50 (.fork 0 3 51)))))))]
    [13, 49, 42] (by decide +kernel)
    ⟨moveForcesPacked 42 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_24184200000_8000802800018000),
     moveForcesPacked 42 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_24184200000_8000802800018000),
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2182400000_1040004010001,
     True.intro⟩

public theorem win_2002400002_d000020000000000 : Winning 29 0x2002400002 0xd000020000000000 :=
  nodePacked 61 0 false
    [(0x248dd029d905ddd, .force 13 49 (.force 29 45 (.force 21 17 (.fork 5 9 53)))),
    (0xd9520dd400d8200, .force 49 13 (.force 53 57 (.force 21 5 (.fork 17 33 29)))),
    (0x20000000000020, .force 19 28 (.force 49 13 (.force 17 33 (.force 21 29 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))),
    (0x20020000, .force 7 52 (.force 13 49 (.force 5 9 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x200000, .force 49 13 (.force 53 57 (.force 52 7 (.force 54 55 (.force 38 6 (.force 51 12 (.force 39 36 (.force 15 27 (.fork 48 26 50)))))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082410000_1000104080001,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082410000_1000104080001,
     True.intro⟩

public theorem win_2002400080_1000008c000000 : Winning 29 0x2002400080 0x1000008c000000 :=
  nodePacked 21 0 false
    [(0xff0fff0f710fff0f, .force 23 20 (.force 5 53 (.force 4 6 (.fork 55 38 39)))),
    (0xc000d000900050, .force 19 28 (.force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))),
    (0x20000000000000, .force 23 20 (.force 13 49 (.force 29 17 (.force 55 39 (.force 4 38 (.force 61 45 (.force 1 41 (.fork 5 6 9))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600080_1000008c000020,
     True.intro⟩

public theorem win_2004000028_40000000444 : Winning 29 0x2004000028 0x40000000444 :=
  nodePacked 14 0 false
    [(0xaeeed9ddbbbf3313, .force 15 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0x1110220240000880, .force 38 50 (.force 39 36 (.force 15 48 (.force 51 27 (.fork 12 13 25))))),
    (0x1000000008000, .force 38 50 (.force 39 36 (.force 21 53 (.force 31 16 (.force 55 4 (.force 23 7 (.force 19 27 (.force 51 35 (.fork 63 43 59)))))))))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004001480_4000200070,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004001480_80000000200070,
     True.intro⟩

public theorem win_2004000028_40000004440 : Winning 29 0x2004000028 0x40000004440 :=
  nodePacked 2 0 false
    [(0x20000180210003, .force 15 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xffdefbde7bde3b90, .force 0 1 (.force 21 53 (.force 16 31 (.fork 48 15 32)))),
    (0x1000000008000, .force 21 53 (.force 1 0 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
