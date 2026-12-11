module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_50100c_1000111000000001 : Winning 28 0x50100c 0x1000111000000001 :=
  nodePacked 32 1 false
    [(0xadb7a8a0fda7edb2, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.force 34 33 (.fork 42 46 62)))))),
    (0x240, .force 23 21 (.force 42 62 (.force 63 43 (.force 46 29 (.force 34 38 (.force 18 50 (.fork 33 35 48))))))),
    (0x248024e02080000, .force 21 23 (.force 6 9 (.force 42 62 (.force 37 47 (.force 5 53 (.fork 7 4 52)))))),
    (0x4000440000000000, .force 6 9 (.force 14 10 (.force 15 13 (.force 21 23 (.force 38 54 (.force 4 55 (.fork 7 5 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50100c_1004010000000041 : Winning 28 0x50100c 0x1004010000000041 :=
  nodePacked 25 1 false
    [(0x2bb3b2bbdd0fefb2, .force 23 21 (.force 42 62 (.force 63 43 (.force 46 29 (.fork 38 34 51))))),
    (0xc4484c4420a00000, .force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50100c_1004010000000201 : Winning 28 0x50100c 0x1004010000000201 :=
  nodePacked 25 1 false
    [(0x2bb3b2bbdd0fedf2, .force 23 21 (.force 42 62 (.force 63 43 (.force 46 29 (.fork 38 34 51))))),
    (0xc4484c4420a00000, .force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50100c_1100010001000001 : Winning 28 0x50100c 0x1100010001000001 :=
  nodePacked 8 1 false
    [(0xe6fab7eca7eef2, .force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38)))),
    (0xee08044812080000, .force 6 9 (.force 14 10 (.force 15 13 (.force 7 11 (.force 5 4 (.force 21 23 (.fork 37 52 53)))))))]
    [48, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50110c_1101010001000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50110c_1110010001000001,
     True.intro⟩

public theorem win_501088_1000010001800100 : Winning 28 0x501088 0x1000010001800100 :=
  nodePacked 56 0 false
    [(0xeeefee0efe2fec07, .force 52 37 (.force 4 36 (.fork 6 5 9))),
    (0x70, .force 37 52 (.force 15 11 (.force 13 14 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))),
    (0x200, .force 11 15 (.force 52 37 (.force 4 36 (.force 6 5 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 26 44)))))))),
    (0x1010f100000000, .force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1000011000800800 : Winning 28 0x501088 0x1000011000800800 :=
  nodePacked 38 0 false
    [(0xefbfeeaeff2fe537, .fork 6 9 54),
    (0x240, .force 37 52 (.force 25 51 (.force 28 19 (.force 13 49 (.force 15 14 (.force 24 16 (.fork 26 27 48))))))),
    (0x40000000000000, .force 37 52 (.force 9 6 (.force 25 51 (.force 57 41 (.force 28 19 (.force 13 49 (.force 15 14 (.force 24 16 (.fork 26 27 48)))))))))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200040804a_2040020020002004,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200040804a_2040220000002004,
     True.intro⟩

public theorem win_501088_1000011100800000 : Winning 28 0x501088 0x1000011100800000 :=
  nodePacked 44 0 false
    [(0xedb7eca6fd27ed37, .force 6 9 (.force 38 54 (.force 51 25 (.fork 35 19 41)))),
    (0x240, .force 15 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))),
    (0x248024802080000, .force 6 9 (.force 5 4 (.force 15 11 (.force 14 13 (.fork 10 0 2)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1000110100800000 : Winning 28 0x501088 0x1000110100800000 :=
  nodePacked 36 0 false
    [(0xefefeeeeff2fed07, .force 6 9 (.fork 4 5 52)),
    (0x10000000000270, .force 15 11 (.force 48 24 (.force 18 33 (.fork 26 30 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1000111000800000 : Winning 28 0x501088 0x1000111000800000 :=
  nodePacked 32 0 false
    [(0x275, .force 15 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))),
    (0xefffeeeeff2f0102, .force 6 9 (.force 5 4 (.force 15 11 (.force 10 0 (.fork 14 2 13))))),
    (0xec00, .force 37 52 (.force 42 47 (.force 2 62 (.force 0 1 (.force 4 8 (.fork 6 5 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1011001000000010 : Winning 28 0x501088 0x1011001000000010 :=
  nodePacked 56 0 false
    [(0x66267707fd0fed27, .force 23 21 (.force 63 43 (.force 55 39 (.force 6 9 (.force 38 54 (.fork 51 25 59)))))),
    (0x40002002000240, .force 23 21 (.force 15 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))),
    (0x888888c800a00000, .force 11 15 (.force 9 6 (.force 8 10 (.force 24 40 (.force 28 16 (.force 25 19 (.fork 26 27 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501088_1100010000800100 : Winning 28 0x501088 0x1100010000800100 :=
  nodePacked 24 0 false
    [(0xeeeffecffe2fe007, .force 52 37 (.force 6 9 (.fork 4 5 36))),
    (0x10000000000670, .force 48 36 (.force 18 33 (.force 26 30 (.fork 15 11 37)))),
    (0x3000000800, .force 28 16 (.force 25 19 (.force 38 51 (.fork 6 9 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_505008_14004802000 : Winning 28 0x505008 0x14004802000 :=
  nodePacked 0 1 false
    [(0x666, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 41 44))))),
    (0xfffffebffb2f8990, .force 2 1 (.fork 6 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_508009_1024800000040 : Winning 28 0x508009 0x1024800000040 :=
  nodePacked 44 1 false
    [(0xc000040000a00006, .force 7 11 (.force 40 60 (.force 52 37 (.fork 36 4 32)))),
    (0x3ffee9b7ff0f7fb0, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_508009_1124000000040 : Winning 28 0x508009 0x1124000000040 :=
  nodePacked 35 1 false
    [(0xc000040000000006, .force 7 11 (.force 51 19 (.force 39 27 (.force 43 47 (.fork 23 21 55))))),
    (0x3ffee9b7ff0f7fb0, .force 2 1 (.force 21 23 (.fork 42 62 63))),
    (0x200000, .force 7 11 (.force 51 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x800000, .force 2 1 (.force 7 11 (.force 5 10 (.force 37 52 (.force 21 53 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508009_1001004000200040 : Winning 28 0x508009 0x1001004000200040 :=
  nodePacked 4 1 false
    [(0xeeeeff8fff8f7726, .force 7 11 (.fork 52 36 37)),
    (0x880, .force 8 12 (.force 2 1 (.force 10 5 (.force 42 62 (.force 25 59 (.force 26 58 (.force 28 19 (.fork 24 16 27)))))))),
    (0x1000000000, .force 10 5 (.force 11 7 (.fork 8 9 12))),
    (0x2000000000, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x100000000000000, .force 52 36 (.fork 7 11 37))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_508019_1011004000200040,
     True.intro⟩

public theorem win_508009_1011004000000040 : Winning 28 0x508009 0x1011004000000040 :=
  nodePacked 56 1 false
    [(0x6, .force 21 23 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 11 7 41))))),
    (0x2eeefbbfff0f7fb0, .force 21 23 (.force 2 1 (.fork 42 62 63))),
    (0xa00000, .force 10 5 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 11 7 41))))),
    (0xc000040000000000, .force 1 2 (.force 11 7 (.force 41 26 (.fork 21 23 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508009_1011004000000080 : Winning 28 0x508009 0x1011004000000080 :=
  nodePacked 56 1 false
    [(0x6000000000000006, .force 21 23 (.force 63 42 (.force 31 47 (.force 16 26 (.force 28 24 (.force 25 19 (.fork 29 17 30))))))),
    (0xeeefbbfff0f7f70, .force 2 1 (.force 42 62 (.fork 21 23 63))),
    (0xa00000, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.force 11 8 (.force 42 62 (.fork 26 41 58))))))),
    (0x8000040000000000, .force 21 23 (.force 1 2 (.force 5 10 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508009_1101004000000040 : Winning 28 0x508009 0x1101004000000040 :=
  nodePacked 52 1 false
    [(0xeeeeff9fffaf7736, .fork 7 11 37),
    (0x2000000880, .force 21 23 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_508009_1101004000000080 : Winning 28 0x508009 0x1101004000000080 :=
  nodePacked 52 1 false
    [(0x6, .force 21 23 (.force 63 42 (.force 31 47 (.force 16 26 (.force 28 24 (.force 29 30 (.fork 25 17 19))))))),
    (0xeeefbbfff0f7f70, .force 2 1 (.force 42 62 (.fork 21 23 63))),
    (0xe000040000a00000, .force 5 10 (.force 1 2 (.force 9 13 (.force 4 36 (.fork 12 6 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_508041_1708 : Winning 28 0x508041 0x1708 :=
  nodePacked 11 1 false
    [(0xeeeedcddbaab60b6, .force 60 40 (.force 30 45 (.force 26 18 (.force 48 37 (.fork 56 41 52))))),
    (0x1101230245040000, .force 21 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x10002000000000, .force 60 40 (.force 21 23 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_1002004040008 : Winning 28 0x509001 0x1002004040008 :=
  nodePacked 33 1 false
    [(0xfb3efb9dfb0b6006, .force 4 8 (.force 5 10 (.force 6 7 (.force 38 54 (.fork 21 23 55))))),
    (0x4c0044000a00ff0, .force 14 13 (.force 60 40 (.force 28 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_1002004200020 : Winning 28 0x509001 0x1002004200020 :=
  nodePacked 53 1 false
    [(0xe504fa0f508c4e8e, .force 4 8 (.force 52 36 (.force 54 55 (.force 38 6 (.force 51 25 (.fork 60 40 57)))))),
    (0xd004d001000150, .force 14 13 (.force 60 40 (.force 30 45 (.force 41 3 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0xa0a00002a022000, .force 4 8 (.force 52 36 (.force 60 40 (.force 3 41 (.force 54 55 (.fork 6 9 38)))))),
    (0x10000000000, .force 4 8 (.force 52 36 (.force 54 55 (.force 38 6 (.force 51 25 (.force 60 57 (.force 41 3 (.fork 44 28 35))))))))]
    [16, 31, 60] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_104601010_1002000018021,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_104601010_1002000018401,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 54 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2000603b21_102002000200849a)))),
     True.intro⟩

public theorem win_509001_1002004210000 : Winning 28 0x509001 0x1002004210000 :=
  nodePacked 31 1 false
    [(0xefdeccdd0b8e6fde, .force 60 40 (.force 30 45 (.fork 28 29 44))),
    (0x1020330270000000, .force 5 10 (.force 13 14 (.force 4 8 (.force 6 7 (.fork 9 1 3)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2608280_8004000081048,
     True.intro⟩

public theorem win_509001_1002084200000 : Winning 28 0x509001 0x1002084200000 :=
  nodePacked 16 1 false
    [(0xefdeeedf6a8e6fde, .force 60 40 (.fork 28 24 44)),
    (0x1020110011000000, .force 5 10 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_519001_1002084200020,
     True.intro⟩

public theorem win_509001_1002204000008 : Winning 28 0x509001 0x1002204000008 :=
  nodePacked 18 1 false
    [(0xeffccccce0a04ff6, .force 60 40 (.force 28 44 (.force 19 25 (.fork 16 17 24)))),
    (0x100211111b0b2000, .force 4 8 (.force 5 10 (.force 6 7 (.force 38 54 (.fork 21 23 55)))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_549001_1022204000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_549001_1202204000008,
     True.intro⟩

public theorem win_509001_1010004200020 : Winning 28 0x509001 0x1010004200020 :=
  nodePacked 37 1 false
    [(0xffeefecf7b8e6e4e, .force 52 7 (.fork 4 8 36)),
    (0x10000000000190, .force 13 14 (.force 25 49 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 41 3 33)))))),
    (0x1000000000, .force 13 14 (.force 25 49 (.force 19 28 (.force 7 52 (.force 3 11 (.fork 51 35 38))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000509001_1010004210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000509001_1010084200020,
     True.intro⟩

public theorem win_509001_1010004210000 : Winning 28 0x509001 0x1010004210000 :=
  nodePacked 31 1 false
    [(0xfaeeeace7a8e600e, .force 5 10 (.force 4 8 (.force 52 36 (.fork 7 6 37)))),
    (0x510143101000ff0, .force 13 14 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_1010084200000 : Winning 28 0x509001 0x1010084200000 :=
  nodePacked 16 1 false
    [(0xfaeeeace7a8e600e, .force 4 8 (.force 5 10 (.force 52 36 (.fork 7 6 37)))),
    (0x2000000110, .force 5 10 (.force 13 14 (.force 9 1 (.force 6 3 (.force 38 54 (.force 25 51 (.fork 28 19 24))))))),
    (0xe60, .force 13 14 (.force 28 24 (.force 25 19 (.force 37 49 (.force 52 7 (.fork 4 8 36)))))),
    (0x510141101000080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_8021002004000000 : Winning 28 0x509001 0x8021002004000000 :=
  nodePacked 58 1 false
    [(0x7b0eff9ffb0f600e, .force 4 8 (.force 5 10 (.force 6 7 (.force 38 54 (.fork 21 23 55))))),
    (0xd0004000a00190, .force 5 10 (.force 60 40 (.force 3 41 (.force 1 2 (.fork 13 9 14))))),
    (0xe60, .force 21 23 (.force 8 4 (.force 13 14 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509001_8401002004000000 : Winning 28 0x509001 0x8401002004000000 :=
  nodePacked 53 1 false
    [(0x3b0afb0ffb0f6aee, .force 4 8 (.force 52 36 (.force 55 54 (.fork 21 23 38)))),
    (0x40d404d000a00110, .force 10 5 (.force 14 13 (.force 6 2 (.force 60 40 (.fork 3 9 41)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_104601010_1842080008000,
     True.intro⟩

public theorem win_509040_1000050000200001 : Winning 28 0x509040 0x1000050000200001 :=
  nodePacked 63 1 false
    [(0x6fcf70ceff8f6006, .force 3 9 (.force 7 11 (.force 52 37 (.fork 4 5 36)))),
    (0x30803100000fb8, .force 14 13 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 38 50 54)))))]
    [41, 43] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_549001_1022204000008,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_549001_1202204000008,
     True.intro⟩

public theorem win_509040_1000070000000001 : Winning 28 0x509040 0x1000070000000001 :=
  nodePacked 43 1 false
    [(0x6dfff0fffd0f6db6, .force 3 9 (.fork 23 21 63)),
    (0x8000000002000208, .force 21 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x200000000800000, .force 14 13 (.force 9 3 (.force 38 54 (.force 51 25 (.force 26 50 (.force 39 27 (.fork 37 36 48)))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_240401041_1000222004008000,
     True.intro⟩

public theorem win_509040_10000b0000000001 : Winning 28 0x509040 0x10000b0000000001 :=
  nodePacked 42 1 false
    [(0xaffff0ffffaf0bba, .force 14 13 (.fork 2 10 62)),
    (0x4000000000006404, .force 38 54 (.force 3 9 (.force 21 23 (.force 4 55 (.fork 7 5 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509040_10000d0000000001 : Winning 28 0x509040 0x10000d0000000001 :=
  nodePacked 41 1 false
    [(0x8248004002000006, .force 21 23 (.force 3 9 (.force 7 11 (.force 5 4 (.fork 37 52 53))))),
    (0x800208, .force 14 13 (.force 38 54 (.force 26 50 (.force 37 48 (.force 36 39 (.fork 52 4 7)))))),
    (0x6db7f0bffd0f6db0, .force 9 3 (.force 25 57 (.fork 38 51 54)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004041401_1220200400008,
     True.intro⟩

public theorem win_541008_1000010001000101 : Winning 28 0x541008 0x1000010001000101 :=
  nodePacked 56 1 false
    [(0xeefedcddbaab6676, .force 26 30 (.force 48 33 (.force 15 37 (.fork 11 7 41)))),
    (0x2000000880, .force 26 30 (.force 21 23 (.force 16 31 (.force 19 17 (.force 51 35 (.fork 25 28 38)))))),
    (0x1220244008000, .force 21 23 (.force 6 9 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_541008_1100010000000101 : Winning 28 0x541008 0x1100010000000101 :=
  nodePacked 24 1 false
    [(0xeefefeedfeabeef6, .fork 48 33 36),
    (0x1200000000, .force 16 28 (.force 21 23 (.fork 26 30 31)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1541008_1101010000000101,
     True.intro⟩

public theorem win_581008_120810010000 : Winning 28 0x581008 0x120810010000 :=
  nodePacked 38 0 false
    [(0xffbfedb7efa6edb7, .fork 6 9 54),
    (0x40000000000240, .force 21 23 (.force 4 55 (.force 0 8 (.force 2 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_581008_1000010002840000 : Winning 28 0x581008 0x1000010002840000 :=
  nodePacked 15 0 false
    [(0x6767, .force 51 35 (.force 39 27 (.force 7 11 (.force 37 52 (.force 36 38 (.fork 48 24 26)))))),
    (0xeffffefffd230010, .force 13 14 (.force 9 6 (.force 5 1 (.force 10 0 (.fork 11 7 8))))),
    (0x880, .force 51 35 (.force 39 27 (.force 6 9 (.force 38 54 (.force 37 36 (.force 26 48 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_581008_1000014000840000 : Winning 28 0x581008 0x1000014000840000 :=
  nodePacked 15 0 false
    [(0xefeffe0fff236007, .force 6 9 (.force 7 11 (.force 52 37 (.fork 4 5 36)))),
    (0xff0, .force 13 14 (.force 25 28 (.force 51 35 (.force 37 49 (.force 26 48 (.fork 27 24 39)))))),
    (0x1000b000000000, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_588008_71010000 : Winning 28 0x588008 0x71010000 :=
  nodePacked 31 0 false
    [(0xffffffff06067ff7, .fork 23 21 27),
    (0x8a00000, .force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_588008_91210000 : Winning 28 0x588008 0x91210000 :=
  nodePacked 26 0 false
    [(0xefffddff2a827ff7, .force 30 18 (.fork 60 41 45)),
    (0x1000220000040000, .force 7 11 (.fork 37 48 52))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_600129_1e44,
     True.intro⟩

public theorem win_588008_b1010000 : Winning 28 0x588008 0xb1010000 :=
  nodePacked 30 0 false
    [(0xefffddff0e067ff7, .force 21 23 (.fork 60 41 45)),
    (0x1000220000a00000, .force 26 18 (.force 7 11 (.fork 37 48 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_588008_d1010000 : Winning 28 0x588008 0xd1010000 :=
  nodePacked 29 0 false
    [(0xd100070000800107, .force 7 11 (.force 51 35 (.force 52 37 (.force 4 36 (.force 6 5 (.force 38 54 (.fork 12 9 25))))))),
    (0x2efff8ff0e067ef0, .force 21 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_602848_8722,
     True.intro⟩

public theorem win_60000b_6000000000101004 : Winning 28 0x60000b 0x6000000000101004 :=
  nodePacked 48 4 false
    [(0xffefffc3b8aeff0, .force 16 32 (.force 26 31 (.fork 18 30 33))),
    (0x80000003c0050000, .force 60 41 (.force 52 56 (.force 37 7 (.force 5 53 (.fork 15 10 26))))),
    (0x1000000004000000, .force 63 42 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60000b_6000000000801004 : Winning 28 0x60000b 0x6000000000801004 :=
  nodePacked 48 4 false
    [(0x8ff4edb0ff10eff0, .force 60 41 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100a124f000f0000, .force 63 42 (.force 53 58 (.force 37 5 (.force 7 52 (.fork 15 11 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60000b_6000000020002004 : Winning 28 0x60000b 0x6000000020002004 :=
  nodePacked 45 4 false
    [(0x1fffd3ffdf0fdff0, .force 63 42 (.fork 23 20 43)),
    (0x80000c0000900000, .force 60 41 (.force 15 30 (.force 7 11 (.force 37 52 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60000b_6000000020100004 : Winning 28 0x60000b 0x6000000020100004 :=
  nodePacked 37 4 false
    [(0x10041000008c90, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 60))))),
    (0x8020000000000020, .force 60 41 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 16 31 32))))),
    (0x1fcfdbcfdf8f5340, .force 63 42 (.force 7 52 (.force 15 11 (.fork 5 10 53))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_701009_91100800002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_701009_190100800002,
     True.intro⟩

public theorem win_60000b_6000000020800004 : Winning 28 0x60000b 0x6000000020800004 :=
  nodePacked 37 4 false
    [(0x1fcfdbdfdf1f5350, .force 63 42 (.force 7 52 (.force 15 11 (.fork 5 10 53)))),
    (0x8020000000000020, .force 60 41 (.force 7 52 (.force 15 11 (.force 26 48 (.fork 30 18 45))))),
    (0x10040000008c80, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 60)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_701009_91100800004,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_701009_190100800004,
     True.intro⟩

public theorem win_60000b_6000200020000004 : Winning 28 0x60000b 0x6000200020000004 :=
  nodePacked 13 4 false
    [(0x1fffd3ffdf0fdff0, .force 63 42 (.fork 23 20 43)),
    (0x80000c0000900000, .force 60 41 (.force 5 9 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_10b040 : Winning 28 0x600019 0x10b040 :=
  nodePacked 14 1 false
    [(0x3000020000000006, .force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 18 30 33))))),
    (0xcffffdffff8f0fa0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_10d040 : Winning 28 0x600019 0x10d040 :=
  nodePacked 13 1 false
    [(0x2, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))),
    (0x3ffffbffff8f0fa0, .force 2 1 (.fork 42 62 63)),
    (0xc000040000000000, .force 41 60 (.fork 1 2 61))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602019_10d044,
     True.intro⟩

public theorem win_600019_24800808000 : Winning 28 0x600019 0x24800808000 :=
  nodePacked 44 1 false
    [(0x4000000000000006, .force 12 8 (.force 28 60 (.force 25 19 (.force 29 17 (.fork 63 42 46))))),
    (0x3fffe9b7ff1f7fe0, .force 2 1 (.fork 42 62 63)),
    (0x8000040000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 60 28 (.force 52 37 (.fork 20 36 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_42100001002 : Winning 28 0x600019 0x42100001002 :=
  nodePacked 47 2 false
    [(0xefff78deff0fefe4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 55 (.force 6 54 (.force 7 5 (.force 15 11 (.force 31 63 (.force 26 16 (.force 18 30 (.force 50 14 (.force 34 2 (.force 51 17 (.fork 48 33 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_44400120000 : Winning 28 0x600019 0x44400120000 :=
  nodePacked 46 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 5 7 (.force 60 41 (.force 44 28 (.force 45 47 (.fork 15 10 30))))))),
    (0xcfffb9bbff8dffe0, .force 41 60 (.fork 1 2 61)),
    (0x3000020000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_44400820000 : Winning 28 0x600019 0x44400820000 :=
  nodePacked 46 1 false
    [(0x6, .force 60 41 (.force 12 8 (.force 63 29 (.force 62 61 (.force 44 28 (.force 45 47 (.fork 30 14 15))))))),
    (0xcfffb9bbff1dffe0, .force 41 60 (.fork 1 2 61)),
    (0x3000020000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_44420000004 : Winning 28 0x600019 0x44420000004 :=
  nodePacked 46 1 false
    [(0xeffbb8bbdf0bffe2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 60 41 (.force 12 8 (.force 44 28 (.force 45 47 (.force 6 9 (.force 5 7 (.fork 15 10 30))))))),
    (0x1000030000000000, .force 20 23 (.force 52 36 (.force 12 8 (.force 6 9 (.fork 7 5 37)))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_104408408_18000000d0001,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_104408408_1800000070001,
     True.intro⟩

public theorem win_600019_124000808000 : Winning 28 0x600019 0x124000808000 :=
  nodePacked 35 1 false
    [(0xc000040000000006, .force 19 51 (.force 25 28 (.force 17 29 (.force 18 16 (.force 48 33 (.force 12 8 (.force 6 9 (.force 24 36 (.fork 26 27 30))))))))),
    (0x3fffe9b7ff1f7fe0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_444000120000 : Winning 28 0x600019 0x444000120000 :=
  nodePacked 34 1 false
    [(0x6, .force 41 60 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 33 45 (.force 32 35 (.fork 48 16 18)))))))),
    (0xcfffb9bbff8dffe0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_444000820000 : Winning 28 0x600019 0x444000820000 :=
  nodePacked 34 1 false
    [(0x6, .force 12 8 (.force 60 41 (.force 40 20 (.force 44 28 (.force 32 36 (.force 33 35 (.fork 48 16 18))))))),
    (0xcfffb9bbff1dffe0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_444020000004 : Winning 28 0x600019 0x444020000004 :=
  nodePacked 34 1 false
    [(0x6fffb8bbdf0fefe2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 12 8 (.force 51 17 (.force 9 6 (.force 19 35 (.force 41 60 (.fork 25 28 57)))))),
    (0x9000030000000000, .force 12 8 (.force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_610409_421040004000004,
     True.intro⟩

public theorem win_600019_842000001002 : Winning 28 0x600019 0x842000001002 :=
  nodePacked 32 2 false
    [(0xefff78deff0fefe4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 16 48 (.force 38 55 (.force 6 54 (.force 26 31 (.force 14 50 (.force 10 2 (.fork 5 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600019_90002000800080 : Winning 28 0x600019 0x90002000800080 :=
  nodePacked 39 1 false
    [(0xc000040000000006, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x3f0ffb5fff1fff60, .force 2 1 (.fork 42 62 63))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602049_8e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602049_8722,
     True.intro⟩

public theorem win_600019_b0002000000080 : Winning 28 0x600019 0xb0002000000080 :=
  nodePacked 54 1 false
    [(0x7f0ff3dfff0fff66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000100000, .force 1 2 (.fork 41 60 61))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600149_8e22,
     True.intro⟩

public theorem win_600019_b0040000000002 : Winning 28 0x600019 0xb0040000000002 :=
  nodePacked 54 2 false
    [(0xef0ff0ffff0fffe4, .force 60 41 (.fork 20 23 40)),
    (0x10000b0000900000, .force 6 38 (.fork 12 8 9))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
