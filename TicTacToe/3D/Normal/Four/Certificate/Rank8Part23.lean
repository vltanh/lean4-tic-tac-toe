module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100060220a004_800a00000082000b : Winning 25 0x100060220a004 0x800a00000082000b :=
  nodePacked 43 4 false
    [(0x7774f7c1f0550ff0, .force 26 37 (.force 12 14 (.fork 24 27 36))),
    (0x1009005000, .force 37 26 (.force 41 45 (.force 42 40 (.fork 32 35 47)))),
    (0x4080000, .force 35 32 (.force 39 47 (.force 12 14 (.force 36 24 (.force 38 37 (.force 42 46 (.fork 41 40 44))))))),
    (0x2000000000, .force 14 12 (.force 35 32 (.force 50 18 (.force 38 26 (.force 41 44 (.fork 42 40 46))))))]
    [35, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248040_80000000b120d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248040_80000000b1309,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248040_80000000b1219,
     True.intro⟩

public theorem win_100060220a004_800a00000402000b : Winning 25 0x100060220a004 0x800a00000402000b :=
  nodePacked 22 4 false
    [(0x7770e6a0e8000ff0, .force 12 14 (.force 24 36 (.force 28 19 (.force 35 32 (.fork 20 16 23))))),
    (0x5000, .force 19 28 (.force 32 35 (.force 42 62 (.force 37 47 (.force 45 41 (.force 52 7 (.fork 60 30 56))))))),
    (0x41110111d0000, .force 35 32 (.force 42 62 (.force 14 12 (.force 6 10 (.fork 38 46 54))))),
    (0x80100000000, .force 23 20 (.force 14 12 (.force 6 10 (.force 42 62 (.fork 38 46 54))))),
    (0x800000000, .force 19 28 (.force 14 12 (.force 6 10 (.force 42 62 (.fork 38 46 54))))),
    (0x4000000000, .force 14 12 (.force 28 19 (.force 35 32 (.force 62 42 (.force 30 46 (.force 29 31 (.fork 45 60 61)))))))]
    [23, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060260a004_800a00000482000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060260a004_808a00000402000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060260a004_880a00000402000b,
     True.intro⟩

public theorem win_100060220a004_800a00080002000b : Winning 25 0x100060220a004 0x800a00080002000b :=
  nodePacked 19 4 false
    [(0x7774f7d170545ff0, .force 26 37 (.force 27 24 (.fork 31 16 23))),
    (0x208d010000, .force 14 12 (.force 6 10 (.force 22 28 (.force 38 54 (.fork 42 46 62)))))]
    [23, 43, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060228a004_800a00080082000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060228a004_800a08080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060228a004_808a00080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100060228a004_880a00080002000b,
     True.intro⟩

public theorem win_100060220a004_800a08000002000b : Winning 25 0x100060220a004 0x800a08000002000b :=
  nodePacked 23 4 false
    [(0x7774f7d170545ff0, .force 26 37 (.force 27 24 (.fork 31 16 19))),
    (0x208d090000, .force 35 32 (.force 14 12 (.force 6 10 (.force 18 50 (.force 22 20 (.force 38 54 (.fork 42 46 62)))))))]
    [35, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a0a004_800a08080002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a0a004_808a08000002000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000602a0a004_880a08000002000b,
     True.intro⟩

public theorem win_100060220a004_808a00000002000b : Winning 25 0x100060220a004 0x808a00000002000b :=
  nodePacked 59 4 false
    [(0x7774f7c1f0550ff0, .force 26 37 (.force 24 27 (.fork 12 14 36))),
    (0x85000, .force 35 32 (.force 18 50 (.force 26 37 (.force 22 30 (.fork 42 8 62))))),
    (0x300d000000, .force 42 8 (.force 62 22 (.force 46 38 (.fork 14 12 30))))]
    [23, 35, 43] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248010_80000000b1309,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248010_80000000b110d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248010_80000000b1149,
     True.intro⟩

public theorem win_100060220a004_880a00000002000b : Winning 25 0x100060220a004 0x880a00000002000b :=
  nodePacked 55 4 false
    [(0x7774f7c1f0550ff0, .force 12 14 (.force 26 37 (.fork 24 27 36))),
    (0x1009085000, .force 35 32 (.force 37 26 (.force 41 45 (.fork 38 4 44)))),
    (0x2004000000, .force 38 4 (.force 42 46 (.force 22 62 (.force 6 54 (.fork 14 10 12)))))]
    [23, 35, 43] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248100_80000000b1219,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248100_80000000b101d,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000c82248100_80000000b1059,
     True.intro⟩

public theorem win_1000802611800_1100124014004000 : Winning 25 0x1000802611800 0x1100124014004000 :=
  nodePacked 50 0 false
    [(0xeef0edb7c990a7f7, .force 51 49 (.force 19 3 (.fork 17 18 29))),
    (0xa0000200e0008, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802611800_1104124014000000 : Winning 25 0x1000802611800 0x1104124014000000 :=
  nodePacked 14 0 false
    [(0x8800051100000111, .force 15 13 (.force 3 7 (.force 18 33 (.fork 17 19 29)))),
    (0x66fae8a6e99ea6ee, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802614800_104124014001000 : Winning 25 0x1000802614800 0x104124014001000 :=
  nodePacked 60 0 false
    [(0x100000001, .force 17 29 (.force 19 18 (.force 3 51 (.force 15 7 (.force 23 20 (.force 31 27 (.fork 63 43 47))))))),
    (0xeefaecb6e90ea7fe, .force 20 23 (.fork 0 32 40)),
    (0x10000900000, .force 17 29 (.force 18 19 (.force 33 3 (.fork 32 0 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802614800_104124104080000 : Winning 25 0x1000802614800 0x104124104080000 :=
  nodePacked 36 0 false
    [(0xeefaeda6e806a7ff, .force 24 12 (.fork 20 23 28)),
    (0x1000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 13 49 (.force 9 1 (.force 10 8 (.force 0 15 (.force 2 6 (.fork 42 62 63)))))))))),
    (0x1000000010900000, .force 12 24 (.force 13 15 (.force 29 17 (.force 37 49 (.force 53 5 (.fork 63 46 58)))))),
    (0x1000000, .force 20 23 (.force 29 17 (.force 52 4 (.force 37 7 (.force 13 49 (.force 12 15 (.force 63 46 (.fork 53 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802614800_1104124014000000 : Winning 25 0x1000802614800 0x1104124014000000 :=
  nodePacked 12 0 false
    [(0x8800051100000111, .force 15 13 (.force 3 7 (.force 18 33 (.fork 17 19 29)))),
    (0x66fae8a6e99ea6ee, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802615000_1004124014000800 : Winning 25 0x1000802615000 0x1004124014000800 :=
  nodePacked 56 0 false
    [(0x8000e40520020001, .force 36 24 (.force 20 23 (.force 52 4 (.force 37 7 (.fork 13 15 49))))),
    (0x6efa09b2c99ca7fe, .force 29 17 (.force 63 46 (.fork 0 32 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802615000_1104124014000000 : Winning 25 0x1000802615000 0x1104124014000000 :=
  nodePacked 11 0 false
    [(0x8800051100000111, .force 15 13 (.force 3 7 (.force 18 33 (.fork 17 19 29)))),
    (0x66fae8a6e99ea6ee, .force 0 32 (.force 8 4 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000806301008_1000124010400041 : Winning 25 0x1000806301008 0x1000124010400041 :=
  nodePacked 54 1 false
    [(0xefbeeda7e08fefb6, .fork 24 27 36),
    (0x1009000000, .force 51 19 (.force 49 50 (.fork 37 13 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000808429001_8080080b80008 : Winning 25 0x1000808429001 0x8080080b80008 :=
  nodePacked 63 1 false
    [(0x7fd6f7c770056fd6, .force 26 37 (.fork 24 25 36)),
    (0x20000000000020, .force 24 36 (.fork 26 25 37)),
    (0x3007000000, .force 16 32 (.force 53 58 (.force 14 13 (.force 46 29 (.force 10 5 (.force 2 6 (.fork 62 30 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000808429001_8008000080b80008 : Winning 25 0x1000808429001 0x8008000080b80008 :=
  nodePacked 43 1 false
    [(0x7756f7c770056fd6, .force 26 37 (.fork 24 25 36)),
    (0x20002000000020, .force 8 4 (.force 59 11 (.force 25 42 (.fork 24 26 36)))),
    (0x7000000, .force 16 32 (.force 8 4 (.force 10 5 (.fork 11 9 59)))),
    (0x80001000000000, .force 59 11 (.force 26 37 (.force 25 24 (.fork 8 4 42))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1028400889001_80888d0800000008,
     True.intro⟩

public theorem win_100080e504000_8000001289048 : Winning 25 0x100080e504000 0x8000001289048 :=
  nodePacked 9 0 false
    [(0xfdf2edb7f0872537, .force 38 50 (.fork 41 44 57)),
    (0x4104000000000, .force 41 57 (.force 11 56 (.force 8 10 (.fork 59 42 43)))),
    (0x200020000000000, .force 30 18 (.force 62 46 (.force 42 2 (.force 10 58 (.fork 8 11 59)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504200_80000012890c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504200_8000001289848,
     True.intro⟩

public theorem win_100080e504000_8000001289088 : Winning 25 0x100080e504000 0x8000001289088 :=
  nodePacked 11 0 false
    [(0xfef2edb7f0872537, .force 38 50 (.fork 41 44 56)),
    (0x104124000000000, .force 30 18 (.force 59 43 (.force 62 46 (.fork 42 2 8))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504800_80000012890c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504800_8000001289288,
     True.intro⟩

public theorem win_100080e504000_8000001289208 : Winning 25 0x100080e504000 0x8000001289208 :=
  nodePacked 6 0 false
    [(0xffb2ffb7f0872537, .fork 38 50 54),
    (0x44004000000000, .force 2 10 (.force 62 42 (.fork 30 18 46)))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504040_8000001289288,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504040_8000001289a08,
     True.intro⟩

public theorem win_100080e504000_8000001289808 : Winning 25 0x100080e504000 0x8000001289808 :=
  nodePacked 7 0 false
    [(0xff82ff87f0872507, .force 38 50 (.force 52 37 (.force 4 36 (.fork 6 5 54)))),
    (0x30003000000030, .force 30 18 (.force 62 46 (.force 2 42 (.force 38 50 (.fork 6 10 54))))),
    (0x4000000000, .force 30 18 (.force 52 37 (.force 60 56 (.force 62 46 (.force 42 2 (.force 58 10 (.fork 63 53 61))))))),
    (0x44000000000000, .force 52 37 (.force 30 18 (.force 62 46 (.force 2 42 (.force 4 36 (.fork 6 5 10))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504080_8000001289848,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504080_8000001289a08,
     True.intro⟩

public theorem win_100080e504000_c000001289008 : Winning 25 0x100080e504000 0xc000001289008 :=
  nodePacked 11 0 false
    [(0x300020000000401, .force 30 18 (.force 59 43 (.force 62 46 (.fork 42 2 8)))),
    (0x74f2f1f7f00720b6, .force 59 43 (.force 8 42 (.force 41 56 (.fork 9 10 57)))),
    (0x100, .force 30 18 (.force 62 46 (.force 2 42 (.force 6 10 (.force 38 54 (.fork 41 44 56)))))),
    (0x88000c0000800000, .force 41 56 (.force 38 44 (.force 6 54 (.force 10 2 (.fork 9 8 57)))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504800_c000001289048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080e504800_c000001289208,
     True.intro⟩

public theorem win_1000814601200_248124082000000 : Winning 25 0x1000814601200 0x248124082000000 :=
  nodePacked 60 0 false
    [(0xedb6edb5299bedb7, .force 18 30 (.fork 3 6 33)),
    (0x240040048, .force 20 23 (.fork 24 16 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000814601200_1208124082000000 : Winning 25 0x1000814601200 0x1208124082000000 :=
  nodePacked 54 0 false
    [(0xedb6edb5299bedb7, .force 3 6 (.fork 18 30 33)),
    (0x240040048, .force 20 23 (.fork 24 16 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000816010048_1048124000401000 : Winning 25 0x1000816010048 0x1048124000401000 :=
  nodePacked 57 0 false
    [(0xedb6edb7e0aeefb7, .fork 24 20 27),
    (0x9100000, .force 33 18 (.fork 32 0 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000816500040_1008000000291208 : Winning 25 0x1000816500040 0x1008000000291208 :=
  nodePacked 42 0 false
    [(0xa9b6dbf7a98229b3, .force 18 30 (.force 10 58 (.fork 2 14 62))),
    (0x4400000000000404, .force 37 15 (.force 47 32 (.force 39 43 (.fork 38 36 54)))),
    (0x20020004000c000, .force 54 38 (.force 62 2 (.fork 58 10 50)))]
    [18, 54] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1008011205009_1004007006100010,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1008011205009_1004007006102000,
     True.intro⟩

public theorem win_1000816500040_1048000000281208 : Winning 25 0x1000816500040 0x1048000000281208 :=
  nodePacked 57 0 false
    [(0xedb6fff7e086edb7, .fork 24 16 27),
    (0x1000000, .force 37 15 (.force 7 52 (.force 13 49 (.force 30 18 (.force 29 31 (.force 45 61 (.force 41 33 (.force 38 44 (.force 14 50 (.force 62 46 (.fork 2 10 42))))))))))),
    (0x8000000, .force 18 30 (.force 16 24 (.force 32 0 (.force 34 33 (.force 2 50 (.force 10 14 (.fork 42 58 62)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_200a203204001_902100800b002,
     True.intro⟩

public theorem win_1000816500200_1008000000291048 : Winning 25 0x1000816500200 0x1008000000291048 :=
  nodePacked 42 0 false
    [(0xe1b6dbf7a98260b7, .force 18 30 (.force 10 58 (.fork 8 11 59))),
    (0xc00000000000500, .force 37 15 (.force 32 47 (.force 33 34 (.fork 41 45 57)))),
    (0x40200040008800, .force 57 41 (.force 59 8 (.fork 58 10 56)))]
    [18, 57] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1026c10200200_1008141100001048,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1026c10200200_1208140100001048,
     True.intro⟩

public theorem win_1000816500200_1208000000281048 : Winning 25 0x1000816500200 0x1208000000281048 :=
  nodePacked 54 0 false
    [(0xedb6fff7e086edb7, .fork 24 16 27),
    (0x8000000, .force 16 24 (.force 32 0 (.force 34 33 (.force 18 30 (.force 2 50 (.force 42 62 (.fork 37 15 47)))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_200320a204001_902800100b002,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_200320a204001_902800102b000,
     True.intro⟩

public theorem win_1000880620102_8000000091059 : Winning 25 0x1000880620102 0x8000000091059 :=
  nodePacked 9 2 false
    [(0xddf6fdb75d94ec04, .force 41 61 (.fork 25 29 57)),
    (0x20000080, .force 5 13 (.force 33 49 (.force 37 53 (.fork 41 45 61)))),
    (0x2200024000000000, .force 25 29 (.force 49 33 (.fork 13 5 37)))]
    [5, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620302_8000000091079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620302_8000002091059,
     True.intro⟩

public theorem win_1000880620102_8000000091219 : Winning 25 0x1000880620102 0x8000000091219 :=
  nodePacked 6 2 false
    [(0xcdb6edb77f94eca4, .force 38 54 (.fork 41 44 61)),
    (0x40004000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 61 41 (.fork 53 5 57))))),
    (0x3200120000000000, .force 33 49 (.force 34 32 (.force 25 29 (.force 42 59 (.fork 38 46 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880620102_8000002091019 : Winning 25 0x1000880620102 0x8000002091019 :=
  nodePacked 38 2 false
    [(0xdff6edb77d94eca4, .fork 41 44 61),
    (0x2000120000000200, .force 6 54 (.force 33 49 (.force 34 32 (.force 42 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620102_8000002091059,
     True.intro⟩

public theorem win_1000880620202_8000000091059 : Winning 25 0x1000880620202 0x8000000091059 :=
  nodePacked 8 2 false
    [(0xddf6fdb75d94ec04, .force 41 61 (.fork 25 29 57)),
    (0x20000080, .force 5 13 (.force 33 49 (.force 37 53 (.fork 41 45 61)))),
    (0x2200024000000000, .force 25 29 (.force 49 33 (.fork 13 5 37)))]
    [5, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620302_8000000091079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620302_8000002091059,
     True.intro⟩

public theorem win_1000880620202_8000000091149 : Winning 25 0x1000880620202 0x8000000091149 :=
  nodePacked 4 2 false
    [(0xdf76edb77d94eca4, .force 41 61 (.fork 38 44 55)),
    (0x2000000, .force 38 55 (.fork 41 44 61)),
    (0x2080124000000000, .force 25 29 (.force 13 5 (.fork 49 33 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000880620202_8000002091049 : Winning 25 0x1000880620202 0x8000002091049 :=
  nodePacked 38 2 false
    [(0xdff6edb77d94eca4, .fork 41 44 61),
    (0x2000120000000100, .force 4 55 (.force 20 23 (.force 36 52 (.force 5 13 (.fork 37 39 53)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620202_8000002091059,
     True.intro⟩

public theorem win_1000880620480_800000009802b : Winning 25 0x1000880620480 0x800000009802b :=
  nodePacked 2 4 false
    [(0xbbb2fb7701905950, .force 42 62 (.force 26 58 (.force 30 18 (.fork 29 25 28)))),
    (0x4404040076040000, .force 6 14 (.force 38 54 (.force 55 4 (.fork 23 20 39)))),
    (0x40000000000000, .force 14 6 (.force 62 42 (.force 30 46 (.fork 29 25 28))))]
    [9, 13, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620484_800000009822b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620484_800000009a02b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620484_800000809802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620484_800800009802b,
     True.intro⟩

public theorem win_1000880620480_800000009802d : Winning 25 0x1000880620480 0x800000009802d :=
  nodePacked 1 4 false
    [(0xffe4ff5555945b50, .force 25 29 (.force 37 52 (.fork 49 13 33))),
    (0x12002222002000, .force 41 61 (.force 38 44 (.force 55 4 (.fork 23 20 39))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620482_800000809802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620482_800800009802d,
     True.intro⟩

public theorem win_1000880620480_8000008098029 : Winning 25 0x1000880620480 0x8000008098029 :=
  nodePacked 39 1 false
    [(0xff76ff7777047b50, .fork 23 20 55),
    (0x100000, .force 55 23 (.force 37 52 (.fork 38 4 36))),
    (0x80000000800000, .force 37 52 (.force 38 36 (.force 41 44 (.force 1 61 (.fork 33 45 49)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_10044084040a2_c00880000840d,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_10044084040a2_c00800008840d,
     True.intro⟩

public theorem win_1000880620480_8008000098029 : Winning 25 0x1000880620480 0x8008000098029 :=
  nodePacked 27 1 false
    [(0x8010083000801010, .force 25 29 (.force 26 24 (.force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38))))))),
    (0x7fe6f74750046b40, .force 20 23 (.force 25 29 (.force 24 26 (.force 52 37 (.fork 36 4 12))))),
    (0x4100000, .force 29 25 (.force 28 30 (.force 52 37 (.force 60 56 (.force 12 44 (.force 63 46 (.force 53 58 (.force 54 55 (.force 62 61 (.force 2 42 (.fork 6 14 38))))))))))),
    (0x23000000, .force 20 23 (.force 52 37 (.force 4 36 (.force 38 55 (.force 41 44 (.force 56 60 (.force 26 11 (.force 14 50 (.fork 6 2 54)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620480_800800009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620480_800800009802d,
     True.intro⟩

public theorem win_1000880620480_18000000098029 : Winning 25 0x1000880620480 0x18000000098029 :=
  nodePacked 1 2 false
    [(0xdf66ed2777046a44, .force 41 61 (.force 38 44 (.force 55 4 (.fork 23 20 39)))),
    (0x105000101110, .force 49 33 (.force 61 41 (.force 53 57 (.force 58 63 (.force 26 42 (.force 30 18 (.fork 29 25 28))))))),
    (0x2080020000800000, .force 29 25 (.force 33 49 (.force 30 28 (.force 26 18 (.force 34 32 (.force 42 58 (.force 62 2 (.fork 46 14 38))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620482_18000008098029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000880620482_18008000098029,
     True.intro⟩

public theorem win_1000888620080_800800009800b : Winning 25 0x1000888620080 0x800800009800b :=
  nodePacked 2 4 false
    [(0x10002000000010, .force 42 62 (.force 25 29 (.force 26 24 (.force 10 58 (.force 14 6 (.force 18 30 (.fork 50 34 38))))))),
    (0x7fe6f74750046b40, .force 20 23 (.force 25 29 (.force 24 26 (.force 52 37 (.fork 36 4 12))))),
    (0x8000081027901000, .force 37 52 (.force 5 53 (.force 42 62 (.force 32 47 (.force 34 33 (.force 38 46 (.fork 4 6 55)))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620084_800800009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620084_800800009840b,
     True.intro⟩

public theorem win_1000888620080_800800009800d : Winning 25 0x1000888620080 0x800800009800d :=
  nodePacked 1 4 false
    [(0xffe4ff5555945b50, .force 25 29 (.force 37 52 (.fork 49 13 33))),
    (0x12002222002000, .force 41 61 (.force 38 44 (.force 6 54 (.fork 4 5 55))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620082_800800009802d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620082_800800009840d,
     True.intro⟩

public theorem win_1000888620080_8008000098029 : Winning 25 0x1000888620080 0x8008000098029 :=
  nodePacked 10 1 false
    [(0x8010083000801010, .force 25 29 (.force 26 24 (.force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38))))))),
    (0x7fe6f74750046b40, .force 20 23 (.force 25 29 (.force 24 26 (.force 52 37 (.fork 36 4 12))))),
    (0x4100000, .force 29 25 (.force 28 30 (.force 52 37 (.force 60 56 (.force 12 44 (.force 63 46 (.force 53 58 (.force 54 55 (.force 62 61 (.force 2 42 (.fork 6 14 38))))))))))),
    (0x23000000, .force 20 23 (.force 52 37 (.force 4 36 (.force 38 55 (.force 41 44 (.force 56 60 (.force 26 11 (.force 14 50 (.fork 6 2 54)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620480_800800009802b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620480_800800009802d,
     True.intro⟩

public theorem win_1000888620080_8008000098409 : Winning 25 0x1000888620080 0x8008000098409 :=
  nodePacked 5 1 false
    [(0xffc6ff5777947b50, .fork 37 52 53),
    (0x30002000000000, .force 4 6 (.force 20 23 (.force 25 29 (.force 38 55 (.force 41 44 (.force 1 61 (.fork 9 13 57)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886200a0_800800009840b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10008886200a0_800800009840d,
     True.intro⟩

public theorem win_1000888620080_18008000098009 : Winning 25 0x1000888620080 0x18008000098009 :=
  nodePacked 1 2 false
    [(0xcd06ed3777947b04, .force 41 61 (.force 38 44 (.force 6 54 (.fork 4 5 55)))),
    (0x10c0104000000050, .force 49 33 (.force 25 29 (.force 37 13 (.force 61 41 (.fork 53 5 57))))),
    (0x2200020000000000, .force 25 29 (.force 26 24 (.force 18 30 (.force 33 49 (.force 34 32 (.force 50 2 (.force 38 14 (.force 4 55 (.fork 6 5 54))))))))),
    (0x20000000000000, .force 49 33 (.force 25 29 (.force 13 37 (.force 41 61 (.fork 9 5 57)))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620082_18008000098029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000888620082_18008000098409,
     True.intro⟩

public theorem win_100140a002009_800e00400d000 : Winning 25 0x100140a002009 0x800e00400d000 :=
  nodePacked 50 1 false
    [(0xfff2ff00b1ba0ff6, .force 33 18 (.fork 32 16 35)),
    (0xb40450000, .force 1 2 (.force 9 5 (.force 41 57 (.force 21 61 (.force 42 63 (.force 43 40 (.fork 59 8 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1001802614000_4124104080800 : Winning 25 0x1001802614000 0x4124104080800 :=
  nodePacked 56 0 false
    [(0xeeeaeda67106b7ef, .force 20 23 (.fork 52 4 60)),
    (0x1010000088900010, .force 12 24 (.force 13 15 (.force 49 37 (.force 29 17 (.force 63 46 (.force 53 58 (.fork 61 45 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1001802614000_4124104081000 : Winning 25 0x1001802614000 0x4124104081000 :=
  nodePacked 28 0 false
    [(0xfefaeda6e806a7ff, .fork 20 23 24),
    (0x1100000, .force 29 17 (.force 30 31 (.force 62 46 (.force 42 2 (.force 63 0 (.force 53 58 (.force 37 5 (.force 60 61 (.fork 52 7 56)))))))))]
    [11, 23, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001812614000_4124104081800,
     moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10018b2614000_41241448a1000)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001812614000_104124104081000,
     True.intro⟩

public theorem win_1001802614000_104124104080000 : Winning 25 0x1001802614000 0x104124104080000 :=
  nodePacked 11 0 false
    [(0xeefaeda6e806a7ff, .force 24 12 (.fork 20 23 28)),
    (0x1000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 13 49 (.force 9 1 (.force 10 8 (.force 0 15 (.force 2 6 (.fork 42 62 63)))))))))),
    (0x1000000010900000, .force 12 24 (.force 13 15 (.force 29 17 (.force 37 49 (.force 53 5 (.fork 63 46 58)))))),
    (0x1000000, .force 20 23 (.force 29 17 (.force 52 4 (.force 37 7 (.force 13 49 (.force 12 15 (.force 63 46 (.fork 53 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000605810_1114024804000000 : Winning 25 0x1002000605810 0x1114024804000000 :=
  nodePacked 44 0 false
    [(0x11101010101, .force 15 13 (.force 7 3 (.fork 5 6 53))),
    (0xeeeaec86fa9ea6ee, .force 0 8 (.force 32 16 (.fork 36 24 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000605810_1114124004000000 : Winning 25 0x1002000605810 0x1114124004000000 :=
  nodePacked 35 0 false
    [(0xeecaed97fb9f0707, .force 15 13 (.force 7 3 (.fork 5 6 53))),
    (0x2000000000a0e8, .force 0 8 (.force 32 16 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000704801_104024804800020 : Winning 25 0x1002000704801 0x104024804800020 :=
  nodePacked 44 1 false
    [(0xeefaec86fb0eb7de, .force 32 16 (.fork 40 36 60)),
    (0x1000011100010000, .force 7 52 (.force 3 15 (.force 2 1 (.fork 42 62 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002000704801_104124004800020 : Winning 25 0x1002000704801 0x104124004800020 :=
  nodePacked 35 1 false
    [(0x7efa6996fb0eb7de, .force 32 16 (.fork 42 47 63)),
    (0x8000840100010000, .force 7 52 (.force 3 15 (.force 1 2 (.force 19 51 (.force 25 28 (.force 17 29 (.fork 33 18 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002001619000_800d00e004000 : Winning 25 0x1002001619000 0x800d00e004000 :=
  nodePacked 50 0 false
    [(0xfff2ff0fe00e2fff, .fork 20 23 28),
    (0x10900000, .force 5 53 (.fork 0 10 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002418003_8002000104a00028 : Winning 25 0x1002002418003 0x8002000104a00028 :=
  nodePacked 43 2 false
    [(0x6ee4e6c660067e54, .force 28 19 (.force 20 24 (.force 60 40 (.fork 52 7 56)))),
    (0x1110110081100180, .force 19 28 (.force 17 18 (.force 51 34 (.force 39 27 (.fork 38 12 36))))),
    (0x8001818080000, .force 52 7 (.force 60 56 (.force 40 20 (.force 45 30 (.fork 41 33 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002418003_8002080104200028 : Winning 25 0x1002002418003 0x8002080104200028 :=
  nodePacked 23 2 false
    [(0x7ff4f75a01107fd4, .force 19 28 (.force 17 18 (.force 27 31 (.fork 51 34 39)))),
    (0x80084e8060000, .force 52 7 (.force 60 56 (.force 20 40 (.fork 28 19 24)))),
    (0x10080000, .force 7 52 (.force 39 55 (.force 51 27 (.fork 38 12 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002e08020_80200000041010c8 : Winning 25 0x1002002e08020 0x80200000041010c8 :=
  nodePacked 9 0 false
    [(0x7fdcbfdfd90f4d15, .fork 13 1 49),
    (0x2000000002002, .force 0 10 (.force 16 32 (.force 19 28 (.fork 17 18 29)))),
    (0x400000000000, .force 29 17 (.fork 13 1 49))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002002e08220_80200000241010c8,
     True.intro⟩

public theorem win_1002002e08020_8020000004101288 : Winning 25 0x1002002e08020 0x8020000004101288 :=
  nodePacked 6 0 false
    [(0x7f90bf0fd10f0d17, .force 49 13 (.force 51 50 (.force 39 27 (.fork 38 36 54)))),
    (0x4e00d008006000, .force 0 10 (.force 16 32 (.force 19 28 (.fork 17 18 29)))),
    (0x400000000000, .force 29 17 (.force 19 28 (.force 27 31 (.force 49 13 (.fork 51 39 50)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002002e08060_8020000024101288,
     True.intro⟩

public theorem win_1002002e08020_8020000024101088 : Winning 25 0x1002002e08020 0x8020000024101088 :=
  nodePacked 46 0 false
    [(0x5fd09f1f41070d17, .force 49 13 (.force 51 50 (.force 27 39 (.fork 19 28 31)))),
    (0x2002204000006000, .force 0 10 (.force 16 32 (.force 19 28 (.force 17 18 (.force 51 34 (.fork 27 31 39)))))),
    (0x8088080000, .force 0 10 (.force 32 16 (.force 42 47 (.force 34 38 (.force 49 13 (.fork 51 17 50)))))),
    (0x10000000, .force 49 13 (.force 51 50 (.force 39 27 (.force 38 36 (.force 4 55 (.force 34 42 (.fork 0 10 17))))))),
    (0xc000000000000, .force 13 49 (.force 9 1 (.force 0 10 (.force 32 16 (.force 42 47 (.force 38 34 (.force 36 39 (.force 44 40 (.fork 41 35 57)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1004044e08200_80000020a0141048,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1004044e08200_8000402080141048,
     True.intro⟩

public theorem win_1002004602804_4000004d0c8 : Winning 25 0x1002004602804 0x4000004d0c8 :=
  nodePacked 9 0 false
    [(0xffdefbdffb9b0511, .fork 5 1 53),
    (0x20000000000002, .force 25 49 (.fork 41 56 57))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002004602a04_4000004d0e8,
     True.intro⟩

public theorem win_1002004602804_4000004d288 : Winning 25 0x1002004602804 0x4000004d288 :=
  nodePacked 6 0 false
    [(0xdefed9dddb9b0531, .force 41 56 (.force 45 33 (.fork 61 1 29))),
    (0x2100220220000002, .force 23 20 (.force 25 49 (.force 27 24 (.fork 19 28 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002004604804_4000004b0c8 : Winning 25 0x1002004604804 0x4000004b0c8 :=
  nodePacked 9 0 false
    [(0xd4d4f99ff99b0401, .force 41 56 (.force 57 25 (.force 61 1 (.fork 53 5 49)))),
    (0x2a0a024002000012, .force 5 53 (.force 8 10 (.force 16 31 (.force 0 32 (.force 20 23 (.force 24 28 (.fork 40 56 60))))))),
    (0x120000000000100, .force 16 31 (.force 0 32 (.force 20 23 (.force 24 28 (.force 50 38 (.force 51 49 (.force 60 40 (.force 57 54 (.fork 25 27 41)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002004604a04_4000004b0e8,
     True.intro⟩

public theorem win_1002005401804_400000d008048008 : Winning 25 0x1002005401804 0x400000d008048008 :=
  nodePacked 51 0 false
    [(0xae66fd0ff23b6773, .force 52 7 (.fork 56 41 60)),
    (0x1090000000800080, .force 56 41 (.force 49 50 (.force 8 40 (.force 25 13 (.force 42 59 (.fork 10 9 58)))))),
    (0x100020000000000, .force 49 50 (.force 25 13 (.force 28 19 (.force 16 20 (.force 0 32 (.force 17 34 (.fork 21 29 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208000940a_8000000104210221 : Winning 25 0x100208000940a 0x8000000104210221 :=
  nodePacked 42 2 false
    [(0x7ff4fb0e60ce09d4, .force 36 24 (.force 38 39 (.force 13 14 (.fork 25 49 51)))),
    (0xa00d01b106000, .force 7 11 (.force 33 18 (.force 22 52 (.fork 41 45 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10022c2801000_20000047d0000 : Winning 25 0x10022c2801000 0x20000047d0000 :=
  nodePacked 17 0 false
    [(0xfff4ff052800eff7, .force 38 51 (.fork 36 24 39)),
    (0x800d801000008, .force 28 29 (.force 60 44 (.fork 45 15 41))),
    (0x10000000, .force 24 36 (.force 41 45 (.force 9 57 (.force 3 6 (.force 63 43 (.force 46 29 (.force 14 62 (.fork 15 13 47))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
