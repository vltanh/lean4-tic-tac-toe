module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004680100_800840082008000 : Winning 27 0x2004680100 0x800840082008000 :=
  nodePacked 63 0 false
    [(0x770f7b1f79077e0f, .force 5 53 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf00040000000f0, .force 18 30 (.force 23 20 (.force 3 43 (.force 33 48 (.fork 41 45 60))))),
    (0x8000900000, .force 18 30 (.force 53 5 (.force 48 58 (.force 3 33 (.force 52 7 (.fork 60 41 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004680800_d2000088 : Winning 27 0x2004680800 0xd2000088 :=
  nodePacked 29 0 false
    [(0x5, .force 41 56 (.force 45 33 (.fork 61 1 13))),
    (0x2100020000002002, .force 20 23 (.force 48 15 (.force 53 5 (.force 63 58 (.force 12 46 (.force 36 24 (.force 4 52 (.fork 38 39 55)))))))),
    (0xdeffdddd0997d770, .force 41 56 (.force 61 1 (.fork 45 13 33))),
    (0x200200000000, .force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 10 8 (.fork 15 0 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004680800_e2000088 : Winning 27 0x2004680800 0xe2000088 :=
  nodePacked 28 0 false
    [(0x5e7dd45d0800d675, .force 20 23 (.force 16 24 (.force 41 56 (.force 1 61 (.force 17 18 (.fork 33 45 49)))))),
    (0x2002200201072102, .force 20 23 (.force 53 5 (.force 56 41 (.force 48 15 (.force 60 52 (.force 0 40 (.fork 63 42 58))))))),
    (0x8080088000900000, .force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 45 33 (.force 10 8 (.fork 15 0 48))))))),
    (0x100030000000000, .force 20 23 (.force 16 24 (.force 18 17 (.force 53 5 (.force 48 15 (.force 63 58 (.fork 0 32 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004681000_800d002008000 : Winning 27 0x2004681000 0x800d002008000 :=
  nodePacked 27 0 false
    [(0xfff7ff0f71076fff, .fork 23 20 31),
    (0x900000, .force 16 31 (.fork 18 17 30)),
    (0x80000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 18 30 (.force 16 17 (.force 32 48 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004681000_1000100010110008 : Winning 27 0x2004681000 0x1000100010110008 :=
  nodePacked 24 0 false
    [(0xeffeeecfea866ff6, .fork 48 15 36),
    (0x8000, .force 25 27 (.force 36 48 (.fork 38 39 51))),
    (0x1001000000000, .force 25 27 (.force 13 49 (.force 14 15 (.fork 38 50 51))))]
    [0, 40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005681000_1000100010110009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005681000_1000110010110008,
     True.intro⟩

public theorem win_2004684000_400201b000 : Winning 27 0x2004684000 0x400201b000 :=
  nodePacked 51 0 false
    [(0x1001201340040001, .force 23 20 (.force 3 35 (.force 63 43 (.force 55 59 (.fork 7 39 52))))),
    (0xeff6cd84b8920ff6, .force 3 35 (.force 18 30 (.force 33 48 (.fork 41 45 60)))),
    (0x120801000008, .force 7 52 (.force 5 53 (.force 6 4 (.force 2 10 (.force 30 18 (.fork 62 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004684000_200400200b000 : Winning 27 0x2004684000 0x200400200b000 :=
  nodePacked 51 0 false
    [(0xfff5ff9f71060fff, .force 23 20 (.fork 31 16 27)),
    (0x88910000, .force 3 35 (.force 18 30 (.force 33 48 (.fork 41 45 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004684000_2004082003000 : Winning 27 0x2004684000 0x2004082003000 :=
  nodePacked 51 0 false
    [(0xfff4ed9509930ff7, .force 3 35 (.force 18 30 (.fork 48 15 33))),
    (0x1120a70048008, .force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 42 0 (.force 2 62 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700010_1010000000808021 : Winning 27 0x2004700010 0x1010000000808021 :=
  nodePacked 10 1 false
    [(0xee0adf1fbb0f3b0a, .force 38 55 (.force 14 50 (.fork 6 2 54))),
    (0xe400c0000040c4, .force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30)))),
    (0x200000000000, .force 30 18 (.force 38 55 (.force 14 50 (.fork 6 2 54))))]
    [30, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700410_1010000040808021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700410_1011000000808021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700410_1110000000808021,
     True.intro⟩

public theorem win_2004700010_1011000000800021 : Winning 27 0x2004700010 0x1011000000800021 :=
  nodePacked 56 1 false
    [(0xae00bb18bb0a3b02, .force 30 18 (.force 38 55 (.force 14 50 (.force 62 46 (.force 2 42 (.fork 6 10 54)))))),
    (0xec44c5400040c4, .force 16 31 (.force 28 24 (.force 19 25 (.force 17 18 (.force 41 11 (.force 1 61 (.fork 33 45 49))))))),
    (0x4002000200040008, .force 38 55 (.force 41 11 (.force 16 31 (.force 24 28 (.force 40 8 (.force 44 35 (.fork 36 32 39)))))))]
    [10, 15, 16] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_21062a0000_9008028010001,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_21062a0000_9000028018001,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_21062a0000_b000028010001,
     True.intro⟩

public theorem win_2004700020_20040000800444 : Winning 27 0x2004700020 0x20040000800444 :=
  nodePacked 14 0 false
    [(0xff4bfb0ffb0fbb0b, .force 52 7 (.force 4 36 (.fork 38 50 55))),
    (0x9400d000000090, .force 16 31 (.force 18 30 (.force 28 24 (.fork 19 17 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700020_20040000804044 : Winning 27 0x2004700020 0x20040000804044 :=
  nodePacked 10 0 false
    [(0x1000000008001, .force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30)))),
    (0xffdefbdffb0f3b9a, .fork 15 0 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_2004800409_700222 : Winning 27 0x2004800409 0x700222 :=
  nodePacked 13 2 false
    [(0x5bdef1dffb0f59d4, .force 48 15 (.force 63 43 (.fork 58 42 53))),
    (0x1000000008000, .force 25 49 (.force 27 24 (.force 43 63 (.force 59 11 (.fork 42 8 58))))),
    (0x84200c0000000000, .force 15 48 (.force 7 11 (.force 14 12 (.force 38 50 (.fork 39 36 55)))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004802409_20000700222,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004802409_2000000000700222,
     True.intro⟩

public theorem win_2004800409_702022 : Winning 27 0x2004800409 0x702022 :=
  nodePacked 9 2 false
    [(0xdffffddffb0fc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 58 (.force 32 47 (.fork 48 15 16)))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004800609_20000702022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004800609_2000000000702022,
     True.intro⟩

public theorem win_2004800409_20000700022 : Winning 27 0x2004800409 0x20000700022 :=
  nodePacked 61 2 false
    [(0xdbfe79defb0e59d4, .force 48 15 (.force 42 58 (.fork 32 16 47))),
    (0x8000, .force 43 63 (.force 42 58 (.force 47 32 (.force 35 39 (.force 19 51 (.force 27 31 (.force 59 11 (.fork 25 8 24)))))))),
    (0x800100010000, .force 48 15 (.force 63 43 (.fork 58 42 53))),
    (0x400040000000000, .force 15 48 (.force 7 11 (.force 39 55 (.force 27 51 (.force 25 24 (.force 31 19 (.fork 63 43 47))))))),
    (0x1000000000000, .force 63 43 (.force 60 62 (.force 42 58 (.force 47 32 (.force 15 31 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000482208100_80000000b1011,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000482208100_8000000071011,
     True.intro⟩

public theorem win_2004800409_2000000000700022 : Winning 27 0x2004800409 0x2000000000700022 :=
  nodePacked 41 2 false
    [(0x5bfff0dffb0fd9d4, .force 42 58 (.fork 43 40 63)),
    (0x84000d0000000000, .force 48 15 (.fork 33 18 45))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_2405201001_80445000100010,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_2405201001_90445000000010,
     True.intro⟩

public theorem win_2005600010_121d0000 : Winning 27 0x2005600010 0x121d0000 :=
  nodePacked 17 0 false
    [(0xffcfffdfe880ff0f, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 38 55 (.force 48 15 (.fork 36 12 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005680000_100010111008 : Winning 27 0x2005680000 0x100010111008 :=
  nodePacked 60 0 false
    [(0xeeeeefdfea866537, .force 52 7 (.fork 48 15 56)),
    (0x111000000008880, .force 25 27 (.force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_201c600008_1048000880880000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_201c600008_1208000880880000,
     True.intro⟩

public theorem win_2005680000_1000100010110008 : Winning 27 0x2005680000 0x1000100010110008 :=
  nodePacked 12 0 false
    [(0xeffeeecfea866ff6, .fork 48 15 36),
    (0x8000, .force 25 27 (.force 36 48 (.fork 38 39 51))),
    (0x1001000000000, .force 25 27 (.force 13 49 (.force 14 15 (.fork 38 50 51))))]
    [0, 40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005681000_1000100010110009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005681000_1000110010110008,
     True.intro⟩

public theorem win_2006280001_1040100410004 : Winning 27 0x2006280001 0x1040100410004 :=
  nodePacked 62 1 false
    [(0x2222020000002222, .force 27 24 (.force 17 29 (.force 51 34 (.force 39 15 (.fork 38 12 36))))),
    (0x9ddcf9dcd994ddd8, .force 53 5 (.force 17 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x220020000, .force 27 24 (.force 5 53 (.force 15 10 (.force 51 39 (.force 13 49 (.fork 12 14 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006280001_8040111010000 : Winning 27 0x2006280001 0x8040111010000 :=
  nodePacked 20 1 false
    [(0xee66fa5ee0067776, .force 22 23 (.force 52 7 (.force 48 15 (.fork 60 40 56)))),
    (0x1191018008c08888, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006280001_1080000b0020000 : Winning 27 0x2006280001 0x1080000b0020000 :=
  nodePacked 30 1 false
    [(0xfed6ffdf09d57bde, .force 5 53 (.fork 15 10 48)),
    (0x20000000008420, .force 13 49 (.force 22 18 (.force 20 23 (.force 52 7 (.force 4 36 (.force 8 12 (.fork 42 59 63))))))),
    (0x1000000000000, .force 5 53 (.force 10 15 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006280001_1080000d0020000 : Winning 27 0x2006280001 0x1080000d0020000 :=
  nodePacked 29 1 false
    [(0x6ad75b5f01d57bde, .force 5 53 (.force 10 15 (.fork 42 58 63))),
    (0x20200000000020, .force 24 27 (.force 63 42 (.force 12 46 (.fork 48 15 36)))),
    (0x9400848008008400, .force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006280001_4001040100410000 : Winning 27 0x2006280001 0x4001040100410000 :=
  nodePacked 2 1 false
    [(0x8000c2002000a, .force 5 53 (.force 10 15 (.force 14 6 (.force 27 24 (.force 23 31 (.force 38 50 (.force 49 13 (.force 55 4 (.fork 39 7 36))))))))),
    (0xbff6fbd2d994fff0, .force 3 1 (.force 17 29 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006280001_8808000000420020 : Winning 27 0x2006280001 0x8808000000420020 :=
  nodePacked 55 1 false
    [(0x7777ffdf7014ffde, .force 27 24 (.fork 31 16 23)),
    (0x89810000, .force 4 38 (.force 15 48 (.force 12 8 (.fork 13 14 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006280004_4001040100410000 : Winning 27 0x2006280004 0x4001040100410000 :=
  nodePacked 0 1 false
    [(0x8000c2002000a, .force 5 53 (.force 10 15 (.force 14 6 (.force 27 24 (.force 23 31 (.force 38 50 (.force 49 13 (.force 55 4 (.fork 39 7 36))))))))),
    (0xbff6fbd2d994fff0, .force 3 1 (.force 17 29 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006281000_281000b0000000 : Winning 27 0x2006281000 0x281000b0000000 :=
  nodePacked 30 0 false
    [(0xffd6ef4f00d76fff, .force 24 27 (.fork 48 15 36)),
    (0x1000000008000, .force 22 18 (.force 20 23 (.force 27 24 (.force 52 7 (.force 4 36 (.force 8 0 (.force 59 42 (.force 11 43 (.force 41 56 (.force 3 60 (.fork 9 6 10))))))))))),
    (0x9009000000, .force 15 48 (.fork 13 14 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006281000_10081000b0000000 : Winning 27 0x2006281000 0x10081000b0000000 :=
  nodePacked 30 0 false
    [(0xedb0efdf09d70fff, .force 13 49 (.fork 15 14 48)),
    (0x700000000e000, .force 22 18 (.force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201c600008_1208000880880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201c600008_1048000880880000,
     True.intro⟩

public theorem win_2006281000_1048100090000000 : Winning 27 0x2006281000 0x1048100090000000 :=
  nodePacked 57 0 false
    [(0xcd95efdf09d7cfdf, .force 49 13 (.fork 53 5 61)),
    (0x2022000040002020, .force 29 17 (.force 24 27 (.fork 48 15 36)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000400208109_800040222020002,
     True.intro⟩

public theorem win_2006281000_1208100090000000 : Winning 27 0x2006281000 0x1208100090000000 :=
  nodePacked 54 0 false
    [(0xedb6ef4f00d76fff, .force 24 27 (.fork 48 15 36)),
    (0x1009049008000, .force 29 17 (.force 5 53 (.force 63 46 (.force 0 42 (.force 4 8 (.force 6 7 (.fork 38 22 55)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000802009041_200124000000700,
     True.intro⟩

public theorem win_2006380000_8010011010100 : Winning 27 0x2006380000 0x8010011010100 :=
  nodePacked 56 0 false
    [(0xeee6fe5fe0067e7f, .force 48 15 (.force 22 23 (.fork 52 7 60))),
    (0x1011008008c08080, .force 53 5 (.force 49 13 (.force 41 11 (.fork 61 1 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_28000011410000 : Winning 27 0x2006380000 0x28000011410000 :=
  nodePacked 41 0 false
    [(0xdfd5ddddc884dffd, .force 1 61 (.force 49 13 (.fork 17 29 33))),
    (0x2002200220022002, .force 48 15 (.force 56 11 (.force 60 52 (.force 0 40 (.force 42 63 (.force 57 9 (.fork 58 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_28010010810000 : Winning 27 0x2006380000 0x28010010810000 :=
  nodePacked 41 0 false
    [(0xdfd5dcddc944dffd, .force 1 61 (.force 49 13 (.fork 17 29 33))),
    (0x2002000220022002, .force 48 15 (.force 56 11 (.force 52 60 (.force 36 4 (.fork 24 12 27))))),
    (0x200000000000, .force 9 57 (.force 11 56 (.force 8 10 (.force 27 24 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_108000011010100 : Winning 27 0x2006380000 0x108000011010100 :=
  nodePacked 40 0 false
    [(0x1001000000009001, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0xec86eedfe8c66ade, .force 0 60 (.force 5 53 (.fork 15 10 48))),
    (0x270100000000420, .force 22 23 (.force 30 18 (.force 60 0 (.fork 15 45 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_108010011010000 : Winning 27 0x2006380000 0x108010011010000 :=
  nodePacked 8 0 false
    [(0xdcd5dcdd08c4dedd, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x22222202e0022022, .force 22 23 (.force 42 59 (.force 58 10 (.force 2 62 (.force 52 7 (.force 4 36 (.fork 0 12 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_888000011010000 : Winning 27 0x2006380000 0x888000011010000 :=
  nodePacked 63 0 false
    [(0x7356ffdfe8c67fdf, .force 53 5 (.fork 48 15 58)),
    (0x421000000008020, .force 29 17 (.force 0 42 (.force 60 40 (.force 61 62 (.fork 13 45 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_8808000011010000 : Winning 27 0x2006380000 0x8808000011010000 :=
  nodePacked 55 0 false
    [(0x7777ff0fe806ff6f, .force 23 22 (.force 39 7 (.fork 38 4 36))),
    (0xd000c00090, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400088_10020000208802 : Winning 27 0x2006400088 0x10020000208802 :=
  nodePacked 61 0 false
    [(0xdfeddddd09915775, .force 13 49 (.force 29 45 (.force 30 18 (.fork 28 19 31)))),
    (0x2000000002000, .force 27 24 (.force 19 28 (.force 51 35 (.force 23 31 (.force 63 43 (.fork 55 39 59)))))),
    (0x2002e0060000, .force 19 28 (.force 51 35 (.force 49 13 (.force 50 48 (.fork 38 12 14))))),
    (0x10080000, .force 49 13 (.force 18 30 (.force 48 33 (.force 51 50 (.force 24 27 (.fork 12 36 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400088_10020000240802 : Winning 27 0x2006400088 0x10020000240802 :=
  nodePacked 61 0 false
    [(0xcee0ed97e9938555, .force 19 28 (.force 51 35 (.force 49 13 (.force 50 48 (.fork 38 12 14))))),
    (0x1107000000007220, .force 27 24 (.force 19 28 (.force 51 35 (.force 39 15 (.fork 23 31 55))))),
    (0x100810080000, .force 27 24 (.force 13 49 (.force 15 48 (.force 12 14 (.fork 51 38 39))))),
    (0x8004000000000, .force 27 24 (.force 19 28 (.force 23 31 (.force 63 43 (.force 48 15 (.force 53 58 (.fork 49 13 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400088_10020040200802 : Winning 27 0x2006400088 0x10020040200802 :=
  nodePacked 61 0 false
    [(0xdfe6ed1700867775, .force 27 24 (.force 19 28 (.force 51 35 (.fork 15 39 48)))),
    (0x8009118000, .force 19 28 (.force 51 35 (.force 49 13 (.force 50 48 (.fork 38 12 14))))),
    (0x1008b0080000, .force 27 24 (.force 15 48 (.force 51 39 (.force 13 49 (.fork 12 14 38))))),
    (0x8004000000000, .force 49 13 (.force 53 57 (.force 27 24 (.force 48 15 (.force 63 58 (.force 23 43 (.fork 19 28 31))))))),
    (0x1000000000000, .force 27 24 (.force 19 28 (.force 51 35 (.force 39 15 (.fork 23 31 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400088_11024000010800 : Winning 27 0x2006400088 0x11024000010800 :=
  nodePacked 0 1 false
    [(0xeee4ed91e8a4d770, .force 1 2 (.force 19 28 (.force 49 13 (.force 17 33 (.fork 51 34 35))))),
    (0xa0006111a2000, .force 2 1 (.force 42 62 (.force 10 58 (.force 5 15 (.fork 6 4 14)))))]
    [1, 2, 35, 44, 56, 60] (by decide +kernel)
    ⟨moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006483001_3024010014010),
     moveForcesPacked 19 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006480089_11024010010804),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400089_11024800010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400089_11124000010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400089_111024000010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400089_1011024000010800,
     True.intro⟩

public theorem win_2006400088_11024000080800 : Winning 27 0x2006400088 0x11024000080800 :=
  nodePacked 12 0 false
    [(0xaee0a993b9b00033, .force 6 9 (.force 13 49 (.force 14 15 (.force 30 18 (.force 62 46 (.fork 2 10 42)))))),
    (0x400e00004000e004, .force 6 9 (.force 5 4 (.force 21 53 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))),
    (0x40400000740, .force 13 49 (.force 14 15 (.force 30 18 (.force 46 62 (.force 29 63 (.force 31 28 (.fork 21 16 17))))))),
    (0x400000070000, .force 6 9 (.force 4 5 (.force 13 49 (.force 14 15 (.force 10 2 (.force 42 58 (.fork 8 0 59)))))))]
    [35, 44, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_11024800080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_11124000080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_111024000080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_1011024000080800,
     True.intro⟩

public theorem win_2006400088_11024010000800 : Winning 27 0x2006400088 0x11024010000800 :=
  nodePacked 12 0 false
    [(0x6a0ea183c90de007, .force 6 9 (.force 5 4 (.force 21 53 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))),
    (0xc0000000510, .force 13 49 (.force 9 6 (.force 5 1 (.force 14 15 (.force 21 53 (.force 30 18 (.force 46 62 (.fork 29 17 63)))))))),
    (0x400000000000260, .force 13 49 (.force 14 15 (.force 27 24 (.force 30 18 (.force 46 62 (.force 63 29 (.force 23 43 (.force 31 19 (.fork 21 16 20))))))))),
    (0x80e0401420b20000, .force 6 9 (.force 4 5 (.force 8 0 (.force 42 59 (.force 2 62 (.fork 10 14 58))))))]
    [35, 44, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_11024810000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_11124010000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_111024010000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_1011024010000800,
     True.intro⟩

public theorem win_2006400088_11024080000800 : Winning 27 0x2006400088 0x11024080000800 :=
  nodePacked 12 0 false
    [(0xeee0ed1760b70777, .force 13 49 (.force 15 14 (.force 27 24 (.force 51 39 (.fork 19 28 35))))),
    (0xe00801908e000, .force 6 9 (.force 5 4 (.force 21 53 (.force 29 17 (.force 63 46 (.fork 23 20 43))))))]
    [35, 44, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_11024880000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_11124080000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_111024080000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006401088_1011024080000800,
     True.intro⟩

public theorem win_2006400088_11024800000800 : Winning 27 0x2006400088 0x11024800000800 :=
  nodePacked 44 0 false
    [(0xe6eee5970080f777, .force 30 18 (.force 24 27 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x60000, .force 13 49 (.force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.force 29 30 (.force 60 12 (.force 61 45 (.force 63 62 (.force 47 15 (.force 42 32 (.force 10 58 (.force 23 43 (.force 59 8 (.fork 55 39 51))))))))))))))),
    (0x800080001100000, .force 13 49 (.force 28 19 (.force 30 18 (.force 29 31 (.force 45 61 (.fork 60 12 15)))))),
    (0x88200000, .force 13 49 (.force 28 19 (.force 30 18 (.force 60 12 (.force 45 15 (.force 47 46 (.force 42 32 (.force 62 2 (.fork 61 29 63))))))))),
    (0x60000000, .force 13 49 (.force 24 27 (.force 28 19 (.force 20 16 (.force 60 12 (.force 0 40 (.force 1 2 (.force 5 9 (.fork 21 23 53)))))))))]
    [16, 19, 28, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806403000_3124000014000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806403000_3124010004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806403000_3124000084000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806403000_7124000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806403000_b124000004000,
     True.intro⟩

public theorem win_2006400088_11124000000800 : Winning 27 0x2006400088 0x11124000000800 :=
  nodePacked 35 0 false
    [(0xeee6ed97e9b7f777, .fork 19 28 51),
    (0x10000000, .force 18 30 (.force 19 51 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x8000000000000, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23)))))]
    [19, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400088_11124000080800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400088_111124000000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400088_1011124000000800,
     True.intro⟩

public theorem win_2006400088_111024000000800 : Winning 27 0x2006400088 0x111024000000800 :=
  nodePacked 60 0 false
    [(0xeee0cd97a9b30777, .force 13 49 (.force 30 18 (.force 15 45 (.force 12 14 (.fork 28 19 44))))),
    (0x8000040009000, .force 28 19 (.force 24 27 (.force 20 16 (.force 0 40 (.force 2 1 (.force 42 62 (.fork 21 23 63))))))),
    (0x6200000046000, .force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.fork 51 15 35))))),
    (0x10080000, .force 13 49 (.force 30 18 (.force 15 45 (.force 14 12 (.force 62 46 (.force 63 61 (.force 47 31 (.fork 42 2 32))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1004003009008_120800b008000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1004003009008_104800b008000000,
     True.intro⟩

public theorem win_2006400088_1011024000000800 : Winning 27 0x2006400088 0x1011024000000800 :=
  nodePacked 56 0 false
    [(0xe6eee5970080f777, .force 30 18 (.force 24 27 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x800080000060000, .force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.fork 51 15 35))))),
    (0x1100000, .force 18 30 (.force 19 28 (.force 16 17 (.force 35 51 (.force 31 21 (.force 23 27 (.force 43 63 (.fork 39 47 55)))))))),
    (0x8200000, .force 49 13 (.force 18 30 (.force 19 28 (.force 17 16 (.force 1 33 (.force 0 2 (.fork 51 34 35))))))),
    (0x60000000, .force 49 13 (.force 19 28 (.force 27 24 (.force 31 23 (.force 16 21 (.force 17 18 (.force 1 33 (.force 0 2 (.fork 51 34 35)))))))))]
    [16, 19, 28, 31, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812401000_810400408000a,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812401000_8104004082008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812401000_a104004080008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812401000_2008104004080008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812401000_8104004084008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22812401000_c104004080008,
     True.intro⟩

public theorem win_2006400088_2010020000208800 : Winning 27 0x2006400088 0x2010020000208800 :=
  nodePacked 1 0 false
    [(0xceecddddb9995775, .force 18 30 (.force 33 48 (.fork 49 13 17))),
    (0x2000000002000, .force 0 2 (.force 18 30 (.force 19 28 (.force 16 17 (.fork 48 32 33))))),
    (0x1101200240060000, .force 13 49 (.force 9 5 (.force 12 6 (.force 19 28 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400088_2010020000240800 : Winning 27 0x2006400088 0x2010020000240800 :=
  nodePacked 1 0 false
    [(0xcee6ed17e0937775, .force 19 28 (.force 15 48 (.force 51 35 (.fork 27 24 39)))),
    (0x110910c819088000, .force 13 49 (.force 9 5 (.force 6 12 (.force 2 0 (.force 10 14 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400088_2010020040200800 : Winning 27 0x2006400088 0x2010020040200800 :=
  nodePacked 1 0 false
    [(0xcee6ed1700977775, .force 19 28 (.force 15 48 (.force 51 35 (.fork 27 24 39)))),
    (0x110910c8b9088000, .force 13 49 (.force 9 5 (.force 6 12 (.force 2 0 (.force 10 14 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400820_820080008401 : Winning 27 0x2006400820 0x820080008401 :=
  nodePacked 63 1 false
    [(0x77df75df700f73d6, .force 27 24 (.force 43 59 (.force 21 53 (.fork 23 3 20)))),
    (0x800080009000008, .force 7 52 (.force 4 6 (.force 21 53 (.force 55 38 (.fork 23 20 39))))),
    (0x900000, .force 27 24 (.force 59 43 (.force 55 51 (.force 52 7 (.fork 53 21 54))))),
    (0x20000000200000, .force 27 24 (.force 59 43 (.force 55 51 (.force 7 52 (.force 39 23 (.force 38 36 (.fork 6 4 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400820_8000020080008401 : Winning 27 0x2006400820 0x8000020080008401 :=
  nodePacked 47 1 false
    [(0x77fe71de70be72de, .force 42 32 (.force 27 24 (.fork 59 8 43))),
    (0x8000c0109000100, .force 21 53 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x1000000010000, .force 27 24 (.force 59 43 (.fork 42 8 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006408040_1024880000200 : Winning 27 0x2006408040 0x1024880000200 :=
  nodePacked 44 0 false
    [(0xeff0ed9769b70dbf, .force 13 49 (.force 12 14 (.fork 28 19 60))),
    (0x1000, .force 13 49 (.force 7 52 (.force 5 4 (.force 21 53 (.force 29 17 (.force 30 18 (.fork 45 60 61))))))),
    (0xe000000006000, .force 30 18 (.force 60 45 (.fork 28 12 19))),
    (0x1000000010080000, .force 13 49 (.force 14 12 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006408040_1124080000200 : Winning 27 0x2006408040 0x1124080000200 :=
  nodePacked 35 0 false
    [(0xfff6ed0760b76db7, .force 27 24 (.force 51 39 (.fork 19 3 28))),
    (0x8000010080008, .force 7 52 (.force 5 4 (.force 10 0 (.force 2 14 (.fork 42 58 62))))),
    (0x9009001000, .force 7 52 (.force 3 11 (.fork 19 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410001_8000840100208000 : Winning 27 0x2006410001 0x8000840100208000 :=
  nodePacked 31 1 false
    [(0xcef08ce09820cee, .force 30 18 (.fork 28 19 29)),
    (0x7310731060147310, .force 27 24 (.fork 19 28 23)),
    (0x80000, .force 13 49 (.force 24 27 (.force 20 28 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36))))))),
    (0x10000000, .force 7 52 (.force 18 30 (.force 17 19 (.force 34 51 (.force 2 50 (.force 49 13 (.fork 1 3 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410008_421000000240020 : Winning 27 0x2006410008 0x421000000240020 :=
  nodePacked 63 0 false
    [(0x7bdeffdfe082ffd7, .force 28 19 (.fork 24 20 27)),
    (0x19180000, .force 7 52 (.force 11 15 (.fork 41 56 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410008_8021000000240020 : Winning 27 0x2006410008 0x8021000000240020 :=
  nodePacked 58 0 false
    [(0x7bdefbdfe082ffd6, .force 24 27 (.fork 28 19 20)),
    (0x19180000, .force 41 60 (.force 56 11 (.fork 57 9 59)))]
    [0, 42] (by decide +kernel)
    ⟨moveForcesPacked 42 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_24004641080_1202240008048),
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_24000641080_1202204000048,
     True.intro⟩

public theorem win_2006480010_40d0200008 : Winning 27 0x2006480010 0x40d0200008 :=
  nodePacked 29 0 false
    [(0xffeeff8f00876767, .force 24 27 (.force 52 7 (.force 36 20 (.fork 48 12 15)))),
    (0x10000000000080, .force 13 49 (.force 15 48 (.force 12 14 (.force 0 8 (.force 5 10 (.force 9 1 (.force 41 57 (.fork 45 33 61)))))))),
    (0x1001009109800, .force 13 49 (.force 45 61 (.force 7 52 (.force 5 6 (.force 9 1 (.fork 41 33 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600002_222020001000001 : Winning 27 0x2006600002 0x222020001000001 :=
  nodePacked 61 2 false
    [(0xddddfddf0890fffc, .force 16 31 (.force 17 29 (.fork 18 19 30))),
    (0xc0050000, .force 28 19 (.force 52 7 (.force 48 15 (.force 60 56 (.force 12 44 (.force 63 62 (.fork 29 17 46))))))),
    (0x300a0000, .force 30 18 (.force 15 48 (.force 60 45 (.force 63 62 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600002_222020008000001 : Winning 27 0x2006600002 0x222020008000001 :=
  nodePacked 61 2 false
    [(0xddddfddf0190fffc, .force 19 28 (.force 17 29 (.fork 18 16 30))),
    (0x60070000, .force 20 23 (.force 52 7 (.force 36 4 (.force 48 15 (.force 12 24 (.fork 38 39 51)))))),
    (0x90080000, .force 15 48 (.force 29 17 (.force 45 13 (.fork 30 18 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600002_2022000001800001 : Winning 27 0x2006600002 0x2022000001800001 :=
  nodePacked 57 2 false
    [(0xddddffdf0810fffc, .force 19 28 (.force 16 31 (.fork 17 18 29))),
    (0xf00f0000, .force 48 15 (.force 41 9 (.force 56 11 (.fork 52 7 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600002_2022004001000001 : Winning 27 0x2006600002 0x2022004001000001 :=
  nodePacked 57 2 false
    [(0xddddff9f0890fffc, .force 19 28 (.force 16 31 (.fork 17 18 29))),
    (0xf00f0000, .force 48 15 (.force 41 9 (.force 56 11 (.fork 52 7 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600002_2022020001000001 : Winning 27 0x2006600002 0x2022020001000001 :=
  nodePacked 57 2 false
    [(0xddddfddf0890fffc, .force 19 28 (.force 16 31 (.fork 17 18 29))),
    (0xf00f0000, .force 48 15 (.force 52 7 (.force 60 56 (.force 51 54 (.force 38 12 (.force 20 23 (.fork 36 4 39)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
