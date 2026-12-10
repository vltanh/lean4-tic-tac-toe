module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1024008722000_1042002007800001 : Winning 24 0x1024008722000 0x1042002007800001 :=
  nodePacked 51 1 false
    [(0x2080000000000012, .force 39 15 (.force 35 44 (.force 43 47 (.force 42 40 (.force 3 19 (.force 33 18 (.fork 34 32 46))))))),
    (0x10081000008c, .force 55 4 (.force 63 59 (.force 53 58 (.force 15 39 (.force 12 14 (.force 29 46 (.fork 61 1 45))))))),
    (0x47340d17000d5f60, .force 61 1 (.force 45 29 (.force 44 35 (.force 15 39 (.force 47 46 (.force 63 31 (.fork 55 4 59))))))),
    (0x8000008000, .force 61 1 (.force 55 4 (.force 59 63 (.force 45 29 (.force 44 35 (.force 43 11 (.force 42 40 (.fork 46 34 47)))))))),
    (0x8800e000e0000000, .force 55 4 (.force 35 44 (.force 15 39 (.force 12 14 (.force 3 19 (.force 9 6 (.fork 1 5 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024018622000_1002002007110001 : Winning 24 0x1024018622000 0x1002002007110001 :=
  nodePacked 40 1 false
    [(0x2000000000000002, .force 4 55 (.force 42 43 (.force 34 46 (.force 35 44 (.force 33 32 (.force 18 3 (.fork 2 50 62))))))),
    (0xd1cfc9fe08cdd0c, .force 4 55 (.force 1 61 (.force 5 9 (.fork 6 7 54)))),
    (0xc2e00000000002f0, .force 44 35 (.force 42 43 (.force 61 1 (.force 45 29 (.fork 46 34 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102418a200400_840084a804008000 : Winning 24 0x102418a200400 0x840084a804008000 :=
  nodePacked 43 0 false
    [(0x70fe711671df70ff, .force 9 57 (.fork 11 8 59)),
    (0xb00000000000b00, .force 0 16 (.force 17 29 (.fork 51 12 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024442300080_18002004470001 : Winning 24 0x1024442300080 0x18002004470001 :=
  nodePacked 19 1 false
    [(0xaa60000000002262, .force 35 44 (.force 42 46 (.force 55 4 (.force 39 23 (.fork 43 40 47))))),
    (0x5506fd9bb980dd0c, .force 1 61 (.force 4 55 (.force 5 6 (.fork 9 13 57)))),
    (0x80000000000010, .force 1 61 (.force 42 46 (.force 40 43 (.force 44 35 (.force 36 32 (.force 24 12 (.fork 8 56 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024442300080_180020044e0001 : Winning 24 0x1024442300080 0x180020044e0001 :=
  nodePacked 16 1 false
    [(0xf6e6b093a880fe76, .force 24 28 (.force 42 46 (.force 40 43 (.fork 8 56 59)))),
    (0x9004d0011000108, .force 35 44 (.force 1 61 (.force 9 57 (.force 5 13 (.fork 4 6 55)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024442310080_180028044e0001,
     True.intro⟩

public theorem win_1024880421008_10001020042d0020 : Winning 24 0x1024880421008 0x10001020042d0020 :=
  nodePacked 53 0 false
    [(0xef9eed977b90ed97, .fork 6 9 54),
    (0x40000000000240, .force 63 58 (.force 43 23 (.fork 47 15 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024880421008_10201020042d0000 : Winning 24 0x1024880421008 0x10201020042d0000 :=
  nodePacked 5 0 false
    [(0xef9eed977b90ed97, .fork 6 9 54),
    (0x40000000000240, .force 51 25 (.force 49 50 (.force 1 33 (.fork 0 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024c06204000_88e100000420001 : Winning 24 0x1024c06204000 0x88e100000420001 :=
  nodePacked 63 1 false
    [(0x7770cc80f99d3ffe, .force 33 32 (.fork 37 15 45)),
    (0x213100008000, .force 58 53 (.fork 42 10 46)),
    (0x200000000, .force 1 61 (.force 42 46 (.fork 58 10 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026006c04000_404200041209008 : Winning 24 0x1026006c04000 0x404200041209008 :=
  nodePacked 60 0 false
    [(0xa8aadd9fb81f2577, .force 9 57 (.fork 56 11 52)),
    (0x10000000000080, .force 11 56 (.force 44 35 (.force 36 39 (.force 40 32 (.force 43 42 (.force 19 28 (.fork 27 31 59))))))),
    (0x300000000000800, .force 7 52 (.fork 39 36 55)),
    (0x4000000000000000, .force 54 6 (.force 9 57 (.fork 56 11 52)))]
    [9, 54] (by decide +kernel)
    ⟨moveForcesPacked 6 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046026a02001_8002401200429420),
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046006a02001_8002001200429420,
     True.intro⟩

public theorem win_1026006c04000_444000041209008 : Winning 24 0x1026006c04000 0x444000041209008 :=
  nodePacked 62 0 false
    [(0xab0add0fb81f2d37, .force 7 52 (.fork 39 36 55)),
    (0x40, .force 9 57 (.force 39 36 (.fork 7 52 55))),
    (0x90009000000080, .force 11 56 (.force 2 42 (.force 10 6 (.fork 9 8 57)))),
    (0x1020000000000000, .force 45 33 (.force 39 36 (.fork 7 52 55)))]
    [9, 45] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046006a02002_8002401200429020,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046006a02002_8002001200429420,
     True.intro⟩

public theorem win_1026008201204_10000700801b : Winning 24 0x1026008201204 0x10000700801b :=
  nodePacked 10 5 false
    [(0xb6bee09ff09f20a0, .force 11 8 (.force 6 14 (.force 22 54 (.force 43 59 (.fork 42 40 62))))),
    (0x900090000000100, .force 6 14 (.force 22 54 (.force 7 52 (.force 42 62 (.force 46 34 (.force 53 5 (.fork 63 29 58))))))),
    (0x4040000000404000, .force 11 8 (.force 53 5 (.force 63 58 (.force 46 29 (.force 43 59 (.fork 42 34 40)))))),
    (0x40000000000, .force 6 14 (.force 11 8 (.force 59 43 (.force 53 5 (.force 54 22 (.force 55 52 (.fork 63 51 58)))))))]
    [6, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008201604_10000700805b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008201604_10000700881b,
     True.intro⟩

public theorem win_1026008308200_117410021 : Winning 24 0x1026008308200 0x117410021 :=
  nodePacked 19 1 false
    [(0xfff6fd0ea0827dde, .fork 39 36 51),
    (0x8009000000000, .force 31 23 (.force 44 35 (.force 47 63 (.fork 45 33 46))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008388200_117450021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008388200_157410021,
     True.intro⟩

public theorem win_1026018001101_150407000410 : Winning 24 0x1026018001101 0x150407000410 :=
  nodePacked 58 1 false
    [(0xebba0809a0bbe8a2, .force 36 39 (.force 33 45 (.force 3 18 (.force 6 9 (.fork 22 54 60))))),
    (0x104400020044024c, .force 32 16 (.force 63 53 (.force 29 46 (.force 39 36 (.force 15 51 (.fork 31 30 47)))))),
    (0xe09040000000, .force 32 16 (.force 53 63 (.force 21 5 (.force 1 61 (.force 3 2 (.force 6 9 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026018001101_4150007000410 : Winning 24 0x1026018001101 0x4150007000410 :=
  nodePacked 58 1 false
    [(0xebba0809a0bbe8a2, .force 36 39 (.force 33 45 (.force 3 18 (.force 6 9 (.fork 22 54 60))))),
    (0x104000060044024c, .force 32 16 (.force 63 53 (.force 29 46 (.force 39 36 (.force 15 51 (.fork 31 30 47)))))),
    (0xe09040000000, .force 32 16 (.force 53 63 (.force 21 5 (.force 1 61 (.force 3 2 (.force 6 9 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026018001101_400150407000010 : Winning 24 0x1026018001101 0x400150407000010 :=
  nodePacked 10 1 false
    [(0xfbf6e80ae0ff6a0e, .force 15 5 (.fork 39 36 51)),
    (0x80090000080a0, .force 32 16 (.force 9 11 (.force 33 45 (.fork 3 6 18)))),
    (0x100000040, .force 36 39 (.force 5 15 (.force 9 11 (.force 1 13 (.fork 21 53 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026018001101_404150007000010 : Winning 24 0x1026018001101 0x404150007000010 :=
  nodePacked 10 1 false
    [(0xbbb2e80ee0ff6a0e, .force 15 5 (.fork 39 36 51)),
    (0x80090000080a0, .force 32 16 (.force 9 11 (.force 33 45 (.fork 3 6 18)))),
    (0x100000040, .force 36 39 (.force 5 15 (.force 21 53 (.force 1 61 (.fork 9 11 13)))))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026018001501_444150007000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026018001501_4404150007000010,
     True.intro⟩

public theorem win_1026018208200_10107110021 : Winning 24 0x1026018208200 0x10107110021 :=
  nodePacked 60 1 false
    [(0xeefeec96e0ce6cde, .fork 44 12 35),
    (0x100, .force 56 52 (.fork 39 36 51)),
    (0x100800001000, .force 36 39 (.fork 45 30 33))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_1026028208101_1110210007110000,
     True.intro⟩

public theorem win_1026018208200_1000000107110021 : Winning 24 0x1026018208200 0x1000000107110021 :=
  nodePacked 40 1 false
    [(0xeff6fc0ee0ce7dde, .fork 39 36 51),
    (0x8009000000000, .force 43 42 (.force 33 45 (.force 3 18 (.fork 11 7 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102601e000008_800e000081408800 : Winning 24 0x102601e000008 0x800e000081408800 :=
  nodePacked 47 0 false
    [(0x77705d9d60bb77f7, .fork 33 18 45),
    (0x200200040000, .force 35 44 (.fork 39 36 43))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1046882221000_a00002408011d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1046882221000_a00002408011b,
     True.intro⟩

public theorem win_102601e000008_800e800001408800 : Winning 24 0x102601e000008 0x800e800001408800 :=
  nodePacked 31 0 false
    [(0x77705d9d60bb77f7, .fork 33 18 45),
    (0x200200040000, .force 21 16 (.fork 29 17 30))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102609e000008_808e800001408800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102609e000008_880e800001408800,
     True.intro⟩

public theorem win_102601e000008_808e000001408800 : Winning 24 0x102601e000008 0x808e000001408800 :=
  nodePacked 59 0 false
    [(0x77705d9d60bb77f7, .fork 33 18 45),
    (0x200200040000, .force 57 9 (.force 58 56 (.fork 42 8 10)))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1046082221002_a00002408011d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1046082221002_a00082400011d,
     True.intro⟩

public theorem win_102601e000008_880e000001408800 : Winning 24 0x102601e000008 0x880e000001408800 :=
  nodePacked 55 0 false
    [(0x77705d9d60bb77f7, .fork 33 18 45),
    (0x200200040000, .force 21 4 (.force 31 16 (.fork 29 17 30)))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1046082221004_a00002408011b,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1046082221004_a00082400011b,
     True.intro⟩

public theorem win_1026082400820_84208000008080c8 : Winning 24 0x1026082400820 0x84208000008080c8 :=
  nodePacked 43 0 false
    [(0x505c751f7d3f5515, .force 9 57 (.fork 13 1 49)),
    (0x2302000000002202, .force 12 51 (.fork 36 24 39)),
    (0x880000000000000, .force 39 36 (.force 13 49 (.fork 9 1 57)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1044046202280_40020004dc48,
     True.intro⟩

public theorem win_1026082400820_84208800000080c8 : Winning 24 0x1026082400820 0x84208800000080c8 :=
  nodePacked 23 0 false
    [(0x7bde750f65376517, .force 39 36 (.fork 19 27 28)),
    (0x200, .force 12 51 (.fork 19 27 28)),
    (0x1018081000, .force 9 57 (.fork 13 1 49)),
    (0x8000000000, .force 35 44 (.fork 19 27 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026082c00020_84208800000080c8 : Winning 24 0x1026082c00020 0x84208800000080c8 :=
  nodePacked 11 0 false
    [(0x7bde750f65376517, .force 39 36 (.fork 19 27 28)),
    (0x200, .force 12 51 (.fork 19 27 28)),
    (0x1018081000, .force 9 57 (.fork 13 1 49)),
    (0x8000000000, .force 35 44 (.fork 19 27 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026240300008_201004441013 : Winning 24 0x1026240300008 0x201004441013 :=
  nodePacked 8 2 false
    [(0x1004c00400020004, .force 53 5 (.force 63 58 (.force 43 23 (.force 42 40 (.force 59 25 (.force 51 55 (.fork 35 19 44))))))),
    (0x200000000004a0, .force 35 44 (.force 51 19 (.force 49 50 (.force 25 13 (.force 9 57 (.force 42 59 (.fork 32 34 47))))))),
    (0x2b520100ab09ea40, .force 35 44 (.force 32 34 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 53 5 58)))))),
    (0xc4800c8000800000, .force 35 44 (.force 51 19 (.force 49 50 (.force 53 5 (.force 57 61 (.fork 25 9 13)))))),
    (0x8000110000000, .force 44 35 (.force 53 5 (.force 63 58 (.force 43 23 (.force 42 40 (.force 25 59 (.force 17 29 (.force 46 34 (.force 62 14 (.force 61 60 (.fork 49 13 57))))))))))),
    (0x100800000000, .force 53 5 (.force 63 58 (.force 43 23 (.force 42 40 (.force 32 47 (.force 46 34 (.force 59 25 (.force 62 14 (.force 60 61 (.force 52 56 (.fork 55 51 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026480008401_1008241004210020 : Winning 24 0x1026480008401 0x1008241004210020 :=
  nodePacked 3 1 false
    [(0xedb608806bda6bd6, .force 35 44 (.fork 33 18 32)),
    (0xd10b10041000, .force 2 1 (.force 6 14 (.force 7 11 (.fork 22 52 54))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026480008409_1048241004210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026480008409_1208241004210020,
     True.intro⟩

public theorem win_1026480008401_1048240004210020 : Winning 24 0x1026480008401 0x1048240004210020 :=
  nodePacked 57 1 false
    [(0x53641037bde7bde, .force 39 36 (.force 47 63 (.fork 35 43 44))),
    (0xe880980800000000, .force 36 39 (.force 25 9 (.force 13 49 (.fork 12 14 24)))),
    (0x9000000000, .force 63 47 (.force 53 58 (.force 25 9 (.fork 49 13 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026480008401_1208240004210020 : Winning 24 0x1026480008401 0x1208240004210020 :=
  nodePacked 54 1 false
    [(0x6db640026bde6bde, .force 39 36 (.force 35 44 (.fork 47 43 63))),
    (0x8000999910001000, .force 6 22 (.force 2 14 (.force 18 50 (.fork 3 1 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026801202004_10020e02000b : Winning 24 0x1026801202004 0x10020e02000b :=
  nodePacked 49 4 false
    [(0xfff4ed01f0ddcff0, .fork 36 12 39),
    (0x9400001000, .force 51 50 (.force 53 5 (.force 63 58 (.fork 55 4 59))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_2002882610401_4090400040e2008,
     True.intro⟩

public theorem win_1026801202004_210020e00000b : Winning 24 0x1026801202004 0x210020e00000b :=
  nodePacked 17 4 false
    [(0xfffced05f0ddcff0, .fork 36 12 39),
    (0x1000, .force 4 55 (.force 5 53 (.force 36 39 (.force 52 20 (.fork 7 6 22))))),
    (0x1000000000, .force 53 5 (.force 55 4 (.force 52 54 (.force 60 56 (.force 63 58 (.force 62 61 (.fork 22 7 42))))))),
    (0x8000000000, .force 4 55 (.force 5 53 (.force 36 12 (.force 52 20 (.fork 7 6 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026808202004_10020702000b : Winning 24 0x1026808202004 0x10020702000b :=
  nodePacked 49 4 false
    [(0xfff0ed05f0dd5ff0, .force 51 50 (.fork 39 15 36)),
    (0x9000008000, .force 51 50 (.force 55 4 (.force 63 59 (.fork 53 5 58)))),
    (0x4000000000000, .force 55 4 (.force 39 36 (.force 43 47 (.force 59 11 (.fork 51 15 63)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1040886410024_40280020002e0009,
     True.intro⟩

public theorem win_1026808202004_210020700000b : Winning 24 0x1026808202004 0x210020700000b :=
  nodePacked 17 4 false
    [(0x7bd4640470dd5fd0, .force 39 36 (.force 15 51 (.force 47 43 (.force 63 31 (.fork 53 5 58))))),
    (0x20000000000020, .force 39 36 (.force 43 47 (.force 55 4 (.force 59 11 (.fork 51 15 63))))),
    (0x8408890180008000, .force 4 55 (.force 5 53 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x9000000000, .force 53 5 (.force 55 4 (.force 52 54 (.force 60 56 (.force 63 58 (.force 62 61 (.fork 22 7 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028000889005_80888d0800000008 : Winning 24 0x1028000889005 0x80888d0800000008 :=
  nodePacked 59 1 false
    [(0x73767007fa776bf2, .force 37 26 (.fork 36 24 38)),
    (0x400000000000400, .force 36 24 (.fork 37 26 38)),
    (0x7005000000, .force 32 16 (.force 10 5 (.fork 14 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028041280009_800000e459000 : Winning 24 0x1028041280009 0x800000e459000 :=
  nodePacked 38 1 false
    [(0x2000000000000006, .force 37 36 (.force 53 5 (.fork 63 42 58))),
    (0xdff6fd3fb0920ff0, .fork 1 2 61)]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c041280009_800000e45b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c041280009_800000e45d000,
     True.intro⟩

public theorem win_1028042280009_800000d558000 : Winning 24 0x1028042280009 0x800000d558000 :=
  nodePacked 28 1 false
    [(0x2000000000000006, .fork 29 17 31),
    (0xdff6fd7fa0827ff0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1028042280009_800001d458000 : Winning 24 0x1028042280009 0x800001d458000 :=
  nodePacked 20 1 false
    [(0x2000000000000006, .force 40 60 (.fork 42 43 63)),
    (0xdff6fd7fa0827ff0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1028046401400_1208040018048040 : Winning 24 0x1028046401400 0x1208040018048040 :=
  nodePacked 54 0 false
    [(0x500010080080b11, .force 36 24 (.force 37 38 (.force 45 33 (.force 13 49 (.force 61 29 (.force 7 52 (.force 23 55 (.fork 21 1 20)))))))),
    (0x6026f80b200160ae, .force 11 56 (.force 8 9 (.force 4 0 (.force 36 24 (.force 20 52 (.force 21 23 (.fork 38 37 55))))))),
    (0x890000400a20000, .force 36 24 (.force 38 37 (.force 44 35 (.force 50 14 (.force 58 62 (.force 11 56 (.force 8 9 (.force 32 40 (.fork 0 4 16))))))))),
    (0x8000000000100000, .force 11 56 (.force 8 9 (.force 0 4 (.force 36 24 (.force 16 32 (.force 37 38 (.force 45 33 (.force 13 49 (.force 61 29 (.fork 21 1 31)))))))))),
    (0x1001000000, .force 11 56 (.force 8 9 (.force 0 4 (.force 16 32 (.force 21 31 (.force 29 17 (.force 63 46 (.force 1 61 (.force 3 2 (.fork 23 20 43)))))))))),
    (0x2000000000, .force 11 56 (.force 8 9 (.force 36 24 (.force 4 0 (.force 20 52 (.force 21 23 (.force 61 1 (.force 38 55 (.force 14 50 (.force 46 62 (.fork 29 17 63))))))))))),
    (0x4000000000, .force 11 56 (.force 8 9 (.force 0 4 (.force 16 32 (.force 21 31 (.force 61 1 (.force 29 17 (.force 13 45 (.force 23 20 (.force 7 55 (.fork 37 49 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028242600001_120820200c028000 : Winning 24 0x1028242600001 0x120820200c028000 :=
  nodePacked 54 1 false
    [(0x20000000000d000e, .force 23 20 (.force 38 6 (.fork 55 4 7))),
    (0xcdb6dd5db1907ff0, .force 3 18 (.fork 1 2 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a0002021c0_2001000009e28 : Winning 24 0x102a0002021c0 0x2001000009e28 :=
  nodePacked 0 1 false
    [(0x7ffc794effde4016, .force 32 16 (.fork 42 47 63)),
    (0x8000840100010000, .force 23 55 (.fork 22 20 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a0002024c0_2001000009b18 : Winning 24 0x102a0002024c0 0x2001000009b18 :=
  nodePacked 0 1 false
    [(0x7bccf94fffcf4006, .force 53 5 (.fork 63 42 58)),
    (0x8420040000100020, .force 52 22 (.force 45 33 (.fork 61 1 29)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a0002024c1_12001000009b18,
     True.intro⟩

public theorem win_102a000604410_100180b023 : Winning 24 0x102a000604410 0x100180b023 :=
  nodePacked 9 2 false
    [(0xeffecc4dae0b09c4, .force 3 60 (.fork 33 18 45)),
    (0x1000310250140008, .force 2 6 (.force 25 57 (.force 42 62 (.fork 8 11 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a000604a00_100100b0e8 : Winning 24 0x102a000604a00 0x100100b0e8 :=
  nodePacked 4 0 false
    [(0xfe7afc0ffa9f0007, .force 10 8 (.force 38 55 (.fork 26 50 56))),
    (0x104010004000100, .force 33 45 (.force 38 55 (.force 35 44 (.force 32 34 (.fork 47 42 43))))),
    (0x80004000000000, .force 25 57 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 56)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a000604a10_100100b4e8,
     True.intro⟩

public theorem win_102c001642000_a00220e008002 : Winning 24 0x102c001642000 0xa00220e008002 :=
  nodePacked 17 0 false
    [(0xff74fd1df0095f6d, .force 23 20 (.fork 55 4 7)),
    (0x80000000900090, .force 6 54 (.force 12 36 (.fork 3 9 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c026400800_10800000824d008 : Winning 24 0x102c026400800 0x10800000824d008 :=
  nodePacked 13 0 false
    [(0xfef4fd07d19305b7, .fork 37 36 49),
    (0x2003000000040, .force 9 57 (.force 10 8 (.force 35 44 (.force 43 47 (.fork 42 40 58))))),
    (0x200, .force 6 54 (.fork 37 36 49)),
    (0x80000, .force 35 44 (.fork 37 36 49)),
    (0x800000000, .force 19 28 (.fork 37 36 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e000604200_100180b023 : Winning 24 0x102e000604200 0x100180b023 :=
  nodePacked 10 2 false
    [(0xc0000000000044, .force 3 60 (.fork 33 18 45)),
    (0x8, .force 2 6 (.force 26 50 (.fork 11 8 56))),
    (0x10, .force 8 11 (.fork 6 2 54)),
    (0xff3efd0ffe1f0980, .force 4 55 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e000604200_100180b422 : Winning 24 0x102e000604200 0x100180b422 :=
  nodePacked 0 2 false
    [(0xfffafd0e7a1e09dc, .force 26 50 (.fork 16 31 32)),
    (0x4000184010000, .force 52 7 (.fork 60 3 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e084000280_8000801202808808 : Winning 24 0x102e084000280 0x8000801202808808 :=
  nodePacked 43 0 false
    [(0x5fde750d795e5555, .force 21 16 (.force 5 53 (.fork 1 13 61))),
    (0x2020000000212022, .force 42 40 (.force 10 58 (.force 22 52 (.force 14 50 (.fork 2 6 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e400202800_8041204008488 : Winning 24 0x102e400202800 0x8041204008488 :=
  nodePacked 58 0 false
    [(0x8000000000000001, .force 5 53 (.fork 1 9 61)),
    (0x7bd6f901fbd75356, .fork 53 5 63),
    (0x20000000080000, .force 35 44 (.force 61 1 (.force 29 45 (.fork 25 17 49))))]
    [5, 35] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1041486400480_40000e008048809,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1041486400480_40000e00004880d,
     True.intro⟩

public theorem win_102e400202800_8041a04008088 : Winning 24 0x102e400202800 0x8041a04008088 :=
  nodePacked 19 0 false
    [(0xdbd6f901fbd75155, .force 1 61 (.fork 5 9 53)),
    (0x2000000000000002, .force 4 55 (.force 25 49 (.force 17 29 (.force 16 18 (.force 0 32 (.force 8 12 (.fork 9 10 57))))))),
    (0x20000000000220, .force 61 1 (.force 29 45 (.fork 25 17 49)))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102e400282800_8041a04008488,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102e400282800_408041a04008088,
     True.intro⟩

public theorem win_102e400202800_408041204008088 : Winning 24 0x102e400202800 0x408041204008088 :=
  nodePacked 10 0 false
    [(0xdbf6f901fbd75055, .force 1 61 (.fork 9 5 8)),
    (0x2000000000080022, .force 35 44 (.force 9 8 (.fork 25 49 57))),
    (0x300, .force 61 1 (.force 29 45 (.fork 25 17 49)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102e400202c00_408041a04008088,
     True.intro⟩

public theorem win_1038004602010_1010007000100007 : Winning 24 0x1038004602010 0x1010007000100007 :=
  nodePacked 3 5 false
    [(0xefeefc0dbb8bdfe0, .fork 18 30 33),
    (0x240040000, .force 31 16 (.force 43 42 (.force 47 35 (.fork 63 15 23))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1038004602010_101000700010000b : Winning 24 0x1038004602010 0x101000700010000b :=
  nodePacked 2 5 false
    [(0xafeef00ffb8fdfe0, .fork 42 43 62),
    (0x40000c0000000000, .force 30 18 (.force 31 16 (.force 28 29 (.force 56 11 (.force 24 8 (.fork 25 19 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1038420201001_1000447101000008 : Winning 24 0x1038420201001 0x1000447101000008 :=
  nodePacked 47 1 false
    [(0xeff6380adcddeff6, .fork 17 25 51),
    (0x8000002020000, .force 8 4 (.force 35 43 (.force 61 1 (.force 13 45 (.force 15 14 (.force 10 5 (.force 11 9 (.force 26 56 (.fork 31 16 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040002805013_4000400040740104 : Winning 24 0x1040002805013 0x4000400040740104 :=
  nodePacked 26 3 false
    [(0xbffabbebb00baee8, .fork 24 27 36),
    (0x1409000000, .force 50 38 (.fork 15 13 37))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040006805013_4004400040740104,
     True.intro⟩

public theorem win_1040002805013_4000400044700104 : Winning 24 0x1040002805013 0x4000400044700104 :=
  nodePacked 18 3 false
    [(0xbff6bbbab900aee8, .force 16 32 (.force 17 19 (.fork 51 34 38))),
    (0x80045000a0000, .force 3 33 (.force 13 15 (.fork 9 5 6)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040002845013_4000400044710104,
     True.intro⟩

public theorem win_104000c602120_100180d405 : Winning 24 0x104000c602120 0x100180d405 :=
  nodePacked 6 1 false
    [(0x822002002000008, .force 1 9 (.force 38 54 (.fork 4 7 55))),
    (0xf7dcfbcff01f0a90, .force 25 59 (.fork 37 49 53))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104000c602160_100180d407,
     True.intro⟩

public theorem win_104002840001b_800080002220b04 : Winning 24 0x104002840001b 0x800080002220b04 :=
  nodePacked 10 5 false
    [(0xe3fef1fd9199f0e0, .force 41 60 (.force 18 33 (.fork 26 30 58))),
    (0x1400000244040000, .force 5 15 (.force 7 6 (.force 37 52 (.fork 32 16 47))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104002840041b_8000a0002220b04,
     True.intro⟩

public theorem win_104002840001b_800080002220d04 : Winning 24 0x104002840001b 0x800080002220d04 :=
  nodePacked 9 5 false
    [(0x80040000030a0, .force 60 41 (.force 20 40 (.fork 52 36 56))),
    (0xf7f6f3bfd59dc000, .force 6 12 (.fork 5 7 13))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104002840021b_800080002220d44,
     True.intro⟩

public theorem win_104011c402100_100011100100d001 : Winning 24 0x104011c402100 0x100011100100d001 :=
  nodePacked 20 1 false
    [(0xe3fecaeea0a70afe, .force 10 58 (.fork 25 19 59)),
    (0xc00200002080000, .force 30 18 (.force 21 23 (.fork 31 16 29)))]
    [10, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502100_100011100100d401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502100_100011104100d001,
     True.intro⟩

public theorem win_104011c402100_100011104100d000 : Winning 24 0x104011c402100 0x100011104100d000 :=
  nodePacked 45 0 false
    [(0xa7fecaeea0a70aba, .force 62 2 (.fork 25 19 59)),
    (0x800000002180444, .force 0 16 (.force 37 47 (.force 41 33 (.force 61 29 (.fork 21 1 63)))))]
    [0, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1048146080084_8000e08048809,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1048146080084_808000e08048808,
     True.intro⟩

public theorem win_1040424c08001_840048200000104c : Winning 24 0x1040424c08001 0x840048200000104c :=
  nodePacked 9 1 false
    [(0x7356b3d3d1156002, .force 10 5 (.force 8 11 (.force 17 51 (.fork 25 21 59)))),
    (0x8a800080a0a09b0, .force 16 32 (.force 30 18 (.force 28 31 (.force 60 45 (.fork 20 21 24))))),
    (0x200000, .force 16 32 (.force 30 18 (.force 28 31 (.force 60 45 (.fork 20 24 40)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1040424c08201_840048200000144c,
     True.intro⟩

public theorem win_1040424c08001_840048200000120c : Winning 24 0x1040424c08001 0x840048200000120c :=
  nodePacked 6 1 false
    [(0x7bfeb3da5b0e6db2, .force 16 32 (.fork 21 20 31)),
    (0x180310000, .force 51 17 (.force 38 54 (.fork 50 14 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040802681800_1110124014004000 : Winning 24 0x1040802681800 0x1110124014004000 :=
  nodePacked 50 0 false
    [(0xeee0e9b7e997a7f7, .fork 51 3 49),
    (0xa000000000008, .force 29 17 (.fork 63 0 46))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
