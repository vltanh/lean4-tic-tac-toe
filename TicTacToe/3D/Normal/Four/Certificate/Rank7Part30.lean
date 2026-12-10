module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6204481000_1000022240048 : Winning 26 0x6204481000 0x1000022240048 :=
  nodePacked 17 0 false
    [(0x5ffe4000d911cfb7, .force 39 36 (.force 41 45 (.force 35 44 (.force 47 43 (.fork 32 34 42))))),
    (0x8000000000002000, .force 36 39 (.force 52 7 (.force 4 20 (.force 0 8 (.force 34 51 (.force 32 35 (.fork 42 46 47))))))),
    (0x9000800000, .force 14 50 (.force 15 13 (.force 45 41 (.force 30 60 (.force 46 62 (.force 47 44 (.fork 42 32 34))))))),
    (0x2000bf0d00000000, .force 7 52 (.force 39 36 (.force 23 55 (.force 27 31 (.force 15 51 (.fork 14 13 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6224001010_2020003220002 : Winning 26 0x6224001010 0x2020003220002 :=
  nodePacked 61 0 false
    [(0xddfcdd9dd8dd0ded, .force 13 45 (.fork 15 14 48)),
    (0x120000000e000, .force 36 39 (.force 20 52 (.force 0 8 (.force 63 46 (.fork 60 40 62)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym131 (by decide +kernel) (by decide +kernel) win_24001c15000_ae280200,
     transportedSparse sym131 (by decide +kernel) (by decide +kernel) win_24001c15000_8e2a0200,
     True.intro⟩

public theorem win_6304201000_1201402020001 : Winning 26 0x6304201000 0x1201402020001 :=
  nodePacked 51 1 false
    [(0x77665b8879c06eee, .force 55 4 (.force 31 16 (.force 47 42 (.fork 63 15 59)))),
    (0x90840000000010, .force 5 53 (.force 14 50 (.force 13 15 (.force 1 9 (.force 41 61 (.force 44 35 (.force 60 28 (.force 22 3 (.fork 54 6 57))))))))),
    (0x88000000801d8100, .force 50 14 (.force 4 55 (.force 42 47 (.force 5 53 (.force 58 10 (.force 6 7 (.fork 54 22 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6304201000_9201402000001 : Winning 26 0x6304201000 0x9201402000001 :=
  nodePacked 17 1 false
    [(0x73505b8879dc0efe, .force 31 16 (.force 47 42 (.force 15 63 (.fork 14 13 50)))),
    (0x8802000080012100, .force 50 14 (.force 42 47 (.force 55 4 (.force 58 10 (.force 54 62 (.fork 53 5 52)))))),
    (0x484000000c000, .force 49 1 (.force 4 55 (.force 5 53 (.force 6 7 (.force 16 31 (.force 18 19 (.fork 22 30 54))))))),
    (0x4a0000000000000, .force 14 50 (.force 49 1 (.force 47 42 (.force 31 16 (.fork 15 13 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7042280000_8008004470000 : Winning 26 0x7042280000 0x8008004470000 :=
  nodePacked 0 1 false
    [(0x7777fb0fb1106e6e, .force 4 55 (.force 8 12 (.fork 42 59 63))),
    (0x8880040000801190, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.force 45 29 (.fork 15 10 60))))))]
    [15, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7042280001_8008004478000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7042280001_800800c470000,
     True.intro⟩

public theorem win_10406288000_1008000018120001 : Winning 26 0x10406288000 0x1008000018120001 :=
  nodePacked 8 1 false
    [(0xe4a2aa0be0c50eee, .force 24 56 (.force 48 37 (.force 12 36 (.force 14 13 (.force 38 50 (.fork 42 46 59)))))),
    (0x80444c000004010, .force 37 48 (.force 49 13 (.force 53 5 (.force 57 61 (.force 56 24 (.force 16 31 (.fork 41 9 11))))))),
    (0x111003001002000, .force 16 31 (.force 42 59 (.force 38 46 (.force 43 41 (.force 50 14 (.force 2 18 (.force 58 10 (.fork 62 22 54))))))))]
    [12, 44, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10406288100_1008000018121001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10406288100_1008100018120001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10406288100_1048000018120001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10406288100_1208000018120001,
     True.intro⟩

public theorem win_10406288000_1008000088120001 : Winning 26 0x10406288000 0x1008000088120001 :=
  nodePacked 57 1 false
    [(0xe0f7f0fb71c570fe, .force 41 9 (.force 42 43 (.force 58 10 (.fork 59 8 56)))),
    (0xd000e0000000f00, .force 22 28 (.force 37 48 (.force 52 7 (.force 49 13 (.fork 53 5 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10406288000_1048000008120001 : Winning 26 0x10406288000 0x1048000008120001 :=
  nodePacked 57 1 false
    [(0xcc84fedaf1c45fde, .force 37 48 (.force 49 13 (.fork 53 5 61))),
    (0x2133002100012020, .force 41 9 (.force 42 43 (.force 59 8 (.force 38 46 (.force 50 14 (.force 2 18 (.fork 22 28 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10406288000_1208000008120001 : Winning 26 0x10406288000 0x1208000008120001 :=
  nodePacked 54 1 false
    [(0xedb3eebba0802bba, .force 22 28 (.force 38 6 (.force 50 14 (.fork 18 2 30)))),
    (0x4104041045444, .force 37 48 (.force 49 13 (.force 53 5 (.force 52 55 (.fork 22 7 28))))),
    (0x400000, .force 48 37 (.force 31 16 (.force 63 47 (.force 58 53 (.force 50 62 (.force 42 10 (.fork 38 14 46))))))),
    (0x10000000, .force 37 48 (.force 53 5 (.force 52 55 (.force 22 7 (.force 18 30 (.force 50 2 (.fork 38 6 14)))))))]
    [16] (by decide +kernel)
    ⟨moveForcesPacked 48 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym76 (by decide +kernel) (by decide +kernel) win_1062820808040_8000c80204001208),
     True.intro⟩

public theorem win_10802601100_164401000010 : Winning 26 0x10802601100 0x164401000010 :=
  nodePacked 46 0 false
    [(0x7fffa8b3dc9deeef, .fork 29 17 63),
    (0x8000000020020000, .force 20 23 (.force 0 60 (.force 19 28 (.force 3 51 (.force 9 6 (.force 1 2 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10802601100_564001000010 : Winning 26 0x10802601100 0x564001000010 :=
  nodePacked 34 0 false
    [(0x8000000000001, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0xfff708b3cc95eee6, .force 17 29 (.force 51 0 (.fork 19 3 28))),
    (0x10080008, .force 17 29 (.force 0 51 (.fork 20 23 60))),
    (0x20020000, .force 20 23 (.force 33 32 (.force 0 60 (.force 19 28 (.force 3 51 (.force 2 1 (.fork 18 48 50)))))))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c02601100_764001000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c02601100_d64001000010,
     True.intro⟩

public theorem win_10802701000_164401800000 : Winning 26 0x10802701000 0x164401800000 :=
  nodePacked 46 0 false
    [(0x7fffa8b3dc0defff, .fork 29 17 63),
    (0x8000000020020000, .force 0 60 (.force 4 8 (.force 52 36 (.force 37 7 (.force 13 49 (.force 5 53 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10802701000_564001800000 : Winning 26 0x10802701000 0x564001800000 :=
  nodePacked 34 0 false
    [(0xfff608b00c00eff7, .force 17 29 (.force 19 28 (.force 3 51 (.force 18 16 (.fork 33 32 48))))),
    (0x90003f00f0008, .force 0 60 (.force 4 8 (.force 52 36 (.force 37 7 (.force 5 53 (.force 13 49 (.fork 15 10 14)))))))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c02701000_764001800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c02701000_d64001800000,
     True.intro⟩

public theorem win_10812401100_164400080040 : Winning 26 0x10812401100 0x164400080040 :=
  nodePacked 46 0 false
    [(0x10800000003000b1, .force 24 56 (.force 26 27 (.force 30 18 (.fork 29 31 63)))),
    (0xee7fa8b3ec86ee0e, .force 0 4 (.force 20 60 (.fork 24 16 56))),
    (0x100000001010000, .force 29 63 (.force 0 4 (.force 20 60 (.fork 21 17 23))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10812401100_564000080040 : Winning 26 0x10812401100 0x564000080040 :=
  nodePacked 34 0 false
    [(0x1088000020b200b1, .force 33 32 (.force 24 56 (.force 48 36 (.force 18 3 (.fork 26 27 30))))),
    (0xef7708b3cd05ee0e, .force 0 4 (.force 17 51 (.force 21 29 (.fork 20 23 60))))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c12401100_764000080040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c12401100_d64000080040,
     True.intro⟩

public theorem win_10902401001_1164400000100 : Winning 26 0x10902401001 0x1164400000100 :=
  nodePacked 46 1 false
    [(0x6eeea8b2dd0deefe, .force 20 60 (.force 21 23 (.fork 29 17 63))),
    (0x110000000220000, .force 28 19 (.force 60 20 (.force 29 63 (.force 30 31 (.force 14 62 (.fork 15 13 45)))))),
    (0x1000000000900000, .force 29 63 (.force 17 21 (.force 19 28 (.force 3 51 (.force 1 2 (.force 9 6 (.force 13 5 (.fork 49 33 37)))))))),
    (0x8000000020000000, .force 20 60 (.force 21 23 (.force 19 28 (.force 3 51 (.force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12802401002_2000124000300010 : Winning 26 0x12802401002 0x2000124000300010 :=
  nodePacked 55 0 false
    [(0xdd40ec97ec86cd05, .force 52 7 (.force 19 28 (.force 3 51 (.force 13 49 (.fork 9 5 6))))),
    (0x88, .force 49 13 (.force 33 17 (.force 32 34 (.force 42 47 (.force 8 59 (.force 24 56 (.force 26 27 (.fork 48 15 36)))))))),
    (0x226000000002260, .force 19 28 (.force 3 51 (.force 2 0 (.force 42 62 (.force 47 32 (.force 39 43 (.fork 7 23 52))))))),
    (0x9000011090000, .force 13 49 (.force 9 5 (.force 15 14 (.force 3 6 (.fork 7 11 52)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1002482404010_840040042b0000,
     True.intro⟩

public theorem win_12802401002_2080124000300000 : Winning 26 0x12802401002 0x2080124000300000 :=
  nodePacked 4 0 false
    [(0x800001008010d, .force 7 52 (.force 5 6 (.fork 13 9 49))),
    (0xdf77ec97ed87eee0, .force 0 8 (.force 3 2 (.fork 19 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12802401010_80124000300002 : Winning 26 0x12802401010 0x80124000300002 :=
  nodePacked 61 0 false
    [(0x5707ec97ec86ed05, .force 7 52 (.force 19 28 (.force 3 51 (.fork 6 5 9)))),
    (0x88780000110902e8, .force 13 49 (.force 45 29 (.force 15 14 (.force 30 60 (.fork 26 18 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12802401010_2080124000300000 : Winning 26 0x12802401010 0x2080124000300000 :=
  nodePacked 1 0 false
    [(0x800001008010d, .force 7 52 (.force 5 6 (.fork 13 9 49))),
    (0xdf77ec97ed87eee0, .force 0 8 (.force 3 2 (.fork 19 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c04600000_7e4000000000 : Winning 26 0x12c04600000 0x7e4000000000 :=
  nodePacked 47 0 false
    [(0x7ffe00937b9e7fff, .force 31 16 (.fork 15 48 63)),
    (0x8000, .force 32 33 (.force 16 31 (.force 20 23 (.fork 0 48 60)))),
    (0x8000000080010000, .force 48 15 (.force 33 32 (.fork 18 3 30))),
    (0x1000000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c04600000_de4000000000 : Winning 26 0x12c04600000 0xde4000000000 :=
  nodePacked 45 0 false
    [(0x9000000080900001, .force 33 32 (.force 18 30 (.fork 48 3 15))),
    (0x6fff00933b0b7ffe, .force 30 18 (.force 60 15 (.fork 20 0 23))),
    (0x40048000, .force 32 33 (.force 20 23 (.force 0 60 (.fork 16 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14000691000_1008000010122001 : Winning 26 0x14000691000 0x1008000010122001 :=
  nodePacked 34 1 false
    [(0xefb3febb0b808bba, .force 54 6 (.force 26 31 (.force 50 14 (.fork 18 2 30)))),
    (0x4000040044004, .force 4 55 (.force 31 26 (.force 23 27 (.force 46 42 (.force 63 29 (.force 3 43 (.fork 6 9 54))))))),
    (0xa4000440, .force 42 46 (.force 2 62 (.force 18 50 (.force 41 43 (.force 35 44 (.force 33 32 (.force 48 3 (.force 36 24 (.fork 37 39 45)))))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14400691000_1048000010122001,
     True.intro⟩

public theorem win_14000691000_1008100010120001 : Winning 26 0x14000691000 0x1008100010120001 :=
  nodePacked 34 1 false
    [(0xedb3eebb0b80affa, .force 26 31 (.force 50 14 (.fork 18 2 30))),
    (0x4000040044004, .force 4 55 (.force 31 26 (.force 23 27 (.force 46 42 (.force 63 29 (.force 3 43 (.fork 6 9 54))))))),
    (0x4000000, .force 42 46 (.force 2 62 (.force 43 41 (.force 54 6 (.force 55 4 (.force 52 53 (.force 7 37 (.force 23 39 (.force 27 31 (.force 11 59 (.fork 3 15 63))))))))))),
    (0xa0000000, .force 42 46 (.force 2 62 (.force 50 18 (.force 14 26 (.fork 6 10 54))))),
    (0x200000000000000, .force 54 6 (.force 26 31 (.force 50 14 (.fork 18 2 30))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14400691000_1048100010120001,
     True.intro⟩

public theorem win_14000691000_1048000010102001 : Winning 26 0x14000691000 0x1048000010102001 :=
  nodePacked 57 1 false
    [(0xedb7febb0b80cffe, .force 26 31 (.fork 18 17 30)),
    (0x40000, .force 55 4 (.force 31 26 (.force 23 27 (.force 39 7 (.force 36 37 (.force 44 32 (.force 41 35 (.force 48 24 (.force 25 9 (.force 17 29 (.force 42 43 (.force 59 8 (.force 58 56 (.force 53 63 (.fork 61 1 49))))))))))))))),
    (0xc4000000, .force 17 18 (.force 29 25 (.force 46 63 (.force 42 34 (.force 41 43 (.force 61 1 (.force 44 35 (.force 32 36 (.fork 47 37 45))))))))),
    (0x20000000, .force 55 4 (.force 31 26 (.force 23 27 (.force 39 7 (.force 36 37 (.force 44 32 (.force 41 35 (.force 48 24 (.force 25 9 (.force 17 18 (.force 42 43 (.force 59 8 (.force 58 56 (.force 53 63 (.fork 61 1 49))))))))))))))),
    (0x400000000, .force 17 18 (.force 25 29 (.force 41 9 (.force 42 43 (.force 59 8 (.force 56 58 (.fork 26 11 31)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1002482280400_108000008038021,
     True.intro⟩

public theorem win_14000691000_1048100010100001 : Winning 26 0x14000691000 0x1048100010100001 :=
  nodePacked 57 1 false
    [(0xedb7eebb0b80effe, .force 26 31 (.fork 18 17 30)),
    (0x40000, .force 26 31 (.force 14 50 (.force 15 13 (.force 48 37 (.force 24 36 (.force 56 8 (.force 25 27 (.fork 41 9 11)))))))),
    (0xc4000000, .force 17 18 (.force 29 25 (.force 46 63 (.force 42 34 (.force 41 43 (.force 61 1 (.force 53 49 (.force 45 13 (.fork 37 5 33))))))))),
    (0x20000000, .force 26 31 (.force 30 18 (.force 14 50 (.force 15 13 (.force 48 37 (.force 24 36 (.force 56 8 (.force 25 27 (.fork 41 9 11))))))))),
    (0x400000000, .force 17 18 (.force 25 29 (.force 41 9 (.force 42 43 (.force 59 8 (.force 56 58 (.fork 26 11 31)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1002482280400_8000108038021,
     True.intro⟩

public theorem win_14001681000_1001000010112001 : Winning 26 0x14001681000 0x1001000010112001 :=
  nodePacked 32 1 false
    [(0xeee6eca6ec86cfe6, .force 44 36 (.force 35 41 (.fork 51 3 25))),
    (0x8000802000008, .force 54 6 (.force 36 44 (.force 37 39 (.force 52 7 (.fork 55 4 53))))),
    (0x10121000000010, .force 56 8 (.force 6 54 (.force 51 25 (.fork 3 9 35))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14101681000_1101000010112001,
     True.intro⟩

public theorem win_14001681000_1001100010110001 : Winning 26 0x14001681000 0x1001100010110001 :=
  nodePacked 32 1 false
    [(0xecb6eeb6ec86e0b6, .force 56 8 (.force 6 54 (.force 3 9 (.fork 51 25 35)))),
    (0x800000108, .force 25 51 (.force 26 27 (.force 18 30 (.force 50 14 (.force 54 6 (.force 62 58 (.fork 2 34 42))))))),
    (0x240000000000e40, .force 55 4 (.force 51 25 (.force 35 3 (.force 63 59 (.force 46 29 (.fork 34 33 42)))))),
    (0x2000000, .force 4 55 (.force 6 54 (.force 5 7 (.force 9 3 (.force 1 13 (.force 41 61 (.force 42 43 (.fork 37 47 53)))))))),
    (0x8000000000000, .force 54 6 (.force 55 4 (.force 52 53 (.force 7 37 (.force 23 39 (.force 27 31 (.force 26 25 (.force 56 8 (.force 11 41 (.force 3 15 (.fork 43 59 63)))))))))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14101681000_1101100010110001,
     True.intro⟩

public theorem win_14004200038_1080042000100041 : Winning 26 0x14004200038 0x1080042000100041 :=
  nodePacked 41 1 false
    [(0x2100000000002a02, .force 35 44 (.force 31 16 (.force 19 51 (.force 27 23 (.force 25 24 (.force 28 22 (.fork 29 17 30))))))),
    (0xce6a681eeb0f0504, .force 11 56 (.force 14 50 (.force 15 7 (.force 13 12 (.fork 1 9 61))))),
    (0x15108010c0d080, .force 1 61 (.force 9 13 (.force 25 57 (.force 24 27 (.fork 56 8 11)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_24004248202_2001000202480028,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_24004248202_2001000212400028,
     True.intro⟩

public theorem win_14004200038_1080042000100081 : Winning 26 0x14004200038 0x1080042000100081 :=
  nodePacked 22 1 false
    [(0xef775a1609006f46, .force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.fork 25 12 28))))),
    (0x2001000, .force 16 31 (.force 50 14 (.force 18 30 (.force 19 17 (.force 51 35 (.fork 48 33 49)))))),
    (0x200030008000, .force 6 54 (.force 12 9 (.force 51 25 (.force 16 31 (.force 19 35 (.fork 18 17 30)))))),
    (0x8c00f0000, .force 6 54 (.force 9 12 (.force 1 13 (.force 41 61 (.force 56 11 (.force 24 8 (.fork 25 27 57))))))),
    (0x8000000000000, .force 16 31 (.force 18 30 (.force 17 19 (.force 29 25 (.force 33 48 (.force 50 14 (.force 1 49 (.force 13 9 (.fork 61 41 45)))))))))]
    [23, 32, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004600038_1080042000900081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004600038_1080042100100081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004600038_108004a000100081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004600038_1080842000100081,
     True.intro⟩

public theorem win_14004200038_1080042100100001 : Winning 26 0x14004200038 0x1080042100100001 :=
  nodePacked 47 1 false
    [(0x6f7e7a9e7bce7706, .force 7 6 (.force 15 11 (.fork 31 16 63))),
    (0x8001000000008800, .force 16 31 (.force 6 7 (.force 12 9 (.force 22 54 (.force 51 25 (.force 19 35 (.fork 18 17 30))))))),
    (0x80000000, .force 14 50 (.force 6 7 (.force 12 9 (.force 51 25 (.force 35 19 (.force 39 43 (.fork 15 13 27)))))))]
    [6, 7, 16] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_24001288050_81001012401020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_24001288050_81001012401080,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_24001288050_81101012401000,
     True.intro⟩

public theorem win_14004200038_1080842000100001 : Winning 26 0x14004200038 0x1080842000100001 :=
  nodePacked 32 1 false
    [(0xee7f6006fbcf7706, .force 7 6 (.force 44 36 (.force 41 35 (.fork 11 15 56)))),
    (0x1000880000088c0, .force 50 14 (.force 44 36 (.force 35 41 (.force 33 34 (.force 51 19 (.fork 48 18 49)))))),
    (0x121800000000, .force 16 31 (.force 6 7 (.force 22 54 (.force 18 30 (.force 17 19 (.force 12 9 (.fork 25 29 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004200049_80000e0020801000 : Winning 26 0x14004200049 0x80000e0020801000 :=
  nodePacked 46 1 false
    [(0x4000000004406, .force 22 54 (.force 18 30 (.force 48 33 (.fork 16 31 32)))),
    (0x7ffbb0bfdb5fabb0, .force 14 50 (.fork 2 1 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004200049_80004e0000801000 : Winning 26 0x14004200049 0x80004e0000801000 :=
  nodePacked 29 1 false
    [(0x4000000004406, .force 22 54 (.force 30 18 (.fork 31 16 28))),
    (0x7ffbb0bfdb5fabb0, .force 2 1 (.fork 14 10 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004201408_b000040000100041 : Winning 26 0x14004201408 0xb000040000100041 :=
  nodePacked 62 1 false
    [(0xefbd8bfdacf0006, .force 14 50 (.force 15 13 (.force 11 7 (.force 56 41 (.fork 8 9 24))))),
    (0x10022000000abb0, .force 14 50 (.force 31 16 (.force 30 46 (.force 25 51 (.fork 29 17 28))))),
    (0x4000021004000, .force 51 25 (.force 35 19 (.force 41 44 (.force 11 56 (.force 15 7 (.force 39 27 (.fork 37 36 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004201408_d000040000100041 : Winning 26 0x14004201408 0xd000040000100041 :=
  nodePacked 61 1 false
    [(0x8120802080002, .force 55 4 (.force 14 50 (.force 15 13 (.force 7 11 (.force 39 23 (.fork 37 36 48)))))),
    (0xff7e8b7f987ebb0, .force 41 1 (.force 35 44 (.fork 51 19 25)))]
    [2, 22] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_1024008224008_a00820200b000,
     transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_1024008224008_800a20200b000,
     True.intro⟩

public theorem win_14004281004_4000040012500100 : Winning 26 0x14004281004 0x4000040012500100 :=
  nodePacked 59 0 false
    [(0xb7fbfabb0980aefb, .force 16 31 (.force 18 17 (.fork 50 14 34))),
    (0x40004e0064000, .force 55 4 (.force 51 63 (.force 35 3 (.force 41 44 (.force 56 11 (.force 61 1 (.force 57 58 (.force 54 60 (.fork 53 49 52)))))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1008482001408_8000008078021,
     True.intro⟩

public theorem win_14004281004_4000040012510000 : Winning 26 0x14004281004 0x4000040012510000 :=
  nodePacked 24 0 false
    [(0x180000000000011, .force 14 50 (.force 15 13 (.fork 48 36 37))),
    (0xbe7ffabfe886eeea, .force 8 56 (.fork 4 0 55))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14005281004_4000040012510100,
     True.intro⟩

public theorem win_14004281004_4800040012500000 : Winning 26 0x14004281004 0x4800040012500000 :=
  nodePacked 8 0 false
    [(0x780000001000011, .force 16 31 (.force 18 17 (.fork 50 14 34))),
    (0xb07ffabfe887eeea, .force 24 56 (.fork 4 0 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004281100_800040012500004 : Winning 26 0x14004281100 0x800040012500004 :=
  nodePacked 62 0 false
    [(0x800000e0010011, .force 24 56 (.force 14 50 (.force 15 13 (.fork 48 36 37)))),
    (0xb77ffabf0986eeea, .force 16 31 (.fork 4 0 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004281100_4800040012500000 : Winning 26 0x14004281100 0x4800040012500000 :=
  nodePacked 2 0 false
    [(0x780000001000011, .force 16 31 (.force 18 17 (.fork 50 14 34))),
    (0xb07ffabfe887eeea, .force 24 56 (.fork 4 0 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_14005281000_40012510004 : Winning 26 0x14005281000 0x40012510004 :=
  nodePacked 62 0 false
    [(0x180000000000011, .force 14 50 (.force 15 13 (.fork 48 36 37))),
    (0xbe7ffabfe886eeea, .force 8 56 (.fork 4 0 55))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000482081028_8000008078401,
     True.intro⟩

public theorem win_14005281000_40012510100 : Winning 26 0x14005281000 0x40012510100 :=
  nodePacked 59 0 false
    [(0xb7f8fa8fe8860efb, .force 14 50 (.force 15 13 (.fork 48 36 37))),
    (0x600200000e000, .force 55 4 (.force 36 48 (.force 51 63 (.force 35 3 (.fork 44 32 41))))),
    (0x1000000000, .force 4 55 (.force 14 50 (.force 15 13 (.force 37 48 (.force 5 53 (.force 6 7 (.fork 10 0 2))))))),
    (0x1000000000000, .force 55 4 (.force 51 63 (.force 3 35 (.force 14 50 (.force 15 13 (.force 39 27 (.fork 7 11 23)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1002482444000_840040042b0000,
     transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1002482444000_40040042b0010,
     True.intro⟩

public theorem win_14005281000_4000040012510000 : Winning 26 0x14005281000 0x4000040012510000 :=
  nodePacked 2 0 false
    [(0x180000000000011, .force 14 50 (.force 15 13 (.fork 48 36 37))),
    (0xbe7ffabfe886eeea, .force 8 56 (.fork 4 0 55))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14005281004_4000040012510100,
     True.intro⟩

public theorem win_14032081000_8101b00400000 : Winning 26 0x14032081000 0x8101b00400000 :=
  nodePacked 34 0 false
    [(0x7ff7aaa0cdb7efff, .fork 46 42 63),
    (0x8000440000000000, .force 31 30 (.force 27 23 (.force 26 24 (.fork 21 16 17))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14032081000_8101d00400000 : Winning 26 0x14032081000 0x8101d00400000 :=
  nodePacked 33 0 false
    [(0x1, .force 17 21 (.force 31 30 (.force 23 27 (.force 63 46 (.force 3 43 (.fork 18 16 48)))))),
    (0xfff7eea00000effe, .force 31 30 (.force 27 23 (.force 26 24 (.fork 21 16 17)))),
    (0xcd950000, .force 63 46 (.force 21 17 (.force 0 42 (.fork 4 8 55)))),
    (0x200000, .force 30 31 (.force 46 63 (.force 14 62 (.force 15 13 (.force 26 50 (.force 24 27 (.force 20 16 (.fork 60 0 45))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14232081000_8101d00420000,
     True.intro⟩

public theorem win_14044600800_1800000000148021 : Winning 26 0x14044600800 0x1800000000148021 :=
  nodePacked 10 1 false
    [(0xe6fffcbfba8b70de, .force 56 41 (.fork 8 9 24)),
    (0x100020001000300, .force 14 50 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14044600800_1800000000148401 : Winning 26 0x14044600800 0x1800000000148401 :=
  nodePacked 5 1 false
    [(0x6737febfbb8b730e, .force 4 55 (.fork 6 7 54)),
    (0x80c80000000000d0, .force 37 53 (.force 41 56 (.force 44 35 (.fork 36 32 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600c400100_8000e0002000a00 : Winning 26 0x1600c400100 0x8000e0002000a00 :=
  nodePacked 57 0 false
    [(0xe5b7f00ff1bf7437, .force 39 36 (.force 51 15 (.fork 54 6 60))),
    (0x10480000000000c8, .force 24 56 (.force 36 39 (.fork 48 12 15))),
    (0x9000008000, .force 56 24 (.force 54 6 (.force 60 51 (.fork 52 7 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600c400100_a000e0002000800 : Winning 26 0x1600c400100 0xa000e0002000800 :=
  nodePacked 9 0 false
    [(0xf0f6f00ff1bf74ff, .force 15 48 (.fork 39 36 51)),
    (0x1000000008000, .force 6 54 (.force 7 52 (.force 4 5 (.fork 12 0 3)))),
    (0x408009000000000, .force 56 24 (.force 52 7 (.fork 48 15 60)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1600c400300_b000e0002000800,
     True.intro⟩

public theorem win_20814200041_8004002480208 : Winning 26 0x20814200041 0x8004002480208 :=
  nodePacked 12 1 false
    [(0xf000140000002022, .force 16 31 (.force 24 20 (.fork 48 32 36))),
    (0xff7e9b7e997cd94, .force 61 1 (.force 60 44 (.fork 63 42 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814200201_8004002480028 : Winning 26 0x20814200201 0x8004002480028 :=
  nodePacked 12 1 false
    [(0xfeb7fdb7e997e086, .force 11 56 (.fork 8 4 10)),
    (0x100000000000d10, .force 16 31 (.force 20 24 (.fork 60 40 44)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_8004002480068,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_48004002480028,
     True.intro⟩

public theorem win_20814200201_8004002480408 : Winning 26 0x20814200201 0x8004002480408 :=
  nodePacked 12 1 false
    [(0xf000140000000002, .force 16 31 (.force 24 20 (.fork 48 32 36))),
    (0xfb7e9b7e997e9b4, .force 61 1 (.force 60 44 (.fork 63 42 62)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_8004002480448,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_48004002480408,
     True.intro⟩

public theorem win_20814200201_8004003480008 : Winning 26 0x20814200201 0x8004003480008 :=
  nodePacked 12 1 false
    [(0xfeb7fdb7e897e0a6, .force 8 4 (.fork 11 10 56)),
    (0x100000000000d10, .force 60 44 (.force 61 1 (.fork 63 42 62)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_8004003480048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_48004003480008,
     True.intro⟩

public theorem win_20814200201_8014002480008 : Winning 26 0x20814200201 0x8014002480008 :=
  nodePacked 12 1 false
    [(0xfeb7fcb7e997e0a6, .force 8 4 (.fork 11 10 56)),
    (0x100000000000d10, .force 16 31 (.force 24 20 (.fork 48 32 36)))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_8014002480048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201201_48014002480008,
     True.intro⟩

public theorem win_20814201040_1048004000480008 : Winning 26 0x20814201040 0x1048004000480008 :=
  nodePacked 57 0 false
    [(0x137113760060137, .force 25 9 (.force 16 31 (.fork 24 20 27))),
    (0xec80ec800990ec80, .force 25 9 (.force 31 16 (.fork 29 30 17))),
    (0x2000200, .force 31 16 (.force 61 1 (.force 29 30 (.force 13 45 (.force 15 14 (.fork 63 46 47)))))),
    (0x80000000, .force 61 1 (.force 49 53 (.force 25 9 (.force 29 17 (.fork 13 37 45))))),
    (0x10000, .force 56 11 (.force 59 58 (.force 25 9 (.force 24 27 (.fork 8 42 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814220001_80003000d0008 : Winning 26 0x20814220001 0x80003000d0008 :=
  nodePacked 48 1 false
    [(0x7bf679d4ebd07bd6, .force 15 37 (.force 10 5 (.fork 42 58 63))),
    (0x8400842000008420, .force 25 29 (.force 44 38 (.force 12 60 (.fork 24 27 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814220001_800400209000a : Winning 26 0x20814220001 0x800400209000a :=
  nodePacked 12 2 false
    [(0x6ff7e0b7e9c4eff4, .force 60 44 (.force 40 20 (.fork 42 43 63))),
    (0x1000190000100000, .force 8 4 (.force 11 56 (.force 10 9 (.fork 42 58 63)))),
    (0x8000040000000000, .force 56 11 (.force 8 4 (.force 40 24 (.fork 60 20 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814220001_90001000d0008 : Winning 26 0x20814220001 0x90001000d0008 :=
  nodePacked 33 1 false
    [(0x2, .force 29 25 (.force 44 38 (.force 12 60 (.fork 63 42 46)))),
    (0xdff0fdf4ebd0fff4, .fork 1 49 61),
    (0x2004000000000000, .force 49 1 (.force 25 29 (.fork 37 13 45)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14220001_b0001000d0008,
     True.intro⟩

public theorem win_20814220004_800010009000b : Winning 26 0x20814220004 0x800010009000b :=
  nodePacked 48 4 false
    [(0xeee6edb6ebd46770, .force 56 11 (.force 60 52 (.fork 44 12 38))),
    (0x110000000000880, .force 25 29 (.force 24 27 (.force 12 36 (.fork 44 38 60)))),
    (0x1000104000009000, .force 11 56 (.force 25 29 (.force 27 24 (.force 59 43 (.force 8 42 (.fork 9 10 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814220004_900000009000b : Winning 26 0x20814220004 0x900000009000b :=
  nodePacked 32 4 false
    [(0xfff0edb0ebd0bff0, .force 38 44 (.force 50 14 (.fork 34 18 33))),
    (0x44000, .force 33 34 (.force 37 45 (.force 38 44 (.force 47 42 (.fork 39 36 43))))),
    (0x104400000000, .force 25 29 (.force 9 57 (.force 27 24 (.force 11 56 (.force 59 43 (.fork 8 10 42))))))]
    [33, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20914220004_900020009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20914220004_b00000009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20914220004_d00000009000b,
     True.intro⟩

public theorem win_20814228000_90000000d0808 : Winning 26 0x20814228000 0x90000000d0808 :=
  nodePacked 33 0 false
    [(0x3, .force 32 34 (.force 29 25 (.force 30 31 (.fork 45 37 60)))),
    (0xdff0fdf4ebd077f4, .fork 1 49 61),
    (0x2004000000000000, .force 49 1 (.force 25 29 (.fork 37 13 45)))]
    [32, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14228000_90001000d0808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14228000_b0000000d0808,
     True.intro⟩

public theorem win_20814228000_90080000d0008 : Winning 26 0x20814228000 0x90080000d0008 :=
  nodePacked 33 0 false
    [(0x3, .force 32 34 (.force 29 25 (.force 30 31 (.fork 45 37 60)))),
    (0xdff0fd74ebd07ff4, .fork 1 49 61),
    (0x2004000000000000, .force 49 1 (.force 25 29 (.fork 37 13 45)))]
    [32, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14228000_90081000d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14228000_b0080000d0008,
     True.intro⟩

public theorem win_20814248000_80000000b0809 : Winning 26 0x20814248000 0x80000000b0809 :=
  nodePacked 34 1 false
    [(0x2, .force 2 50 (.force 22 30 (.force 38 44 (.fork 42 46 62)))),
    (0x4104000004004, .force 1 61 (.force 30 22 (.force 45 60 (.fork 33 32 37)))),
    (0xfff2ed93ebd037f0, .force 48 37 (.force 38 44 (.fork 50 2 14))),
    (0x1002000000000, .force 32 33 (.force 38 44 (.fork 50 2 14)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
