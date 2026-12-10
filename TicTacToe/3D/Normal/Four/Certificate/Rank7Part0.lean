module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_912d_40000400e12 : Winning 26 0x912d 0x40000400e12 :=
  nodePacked 26 6 false
    [(0xffe059d8fbb06040, .force 48 37 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0xa226000f0080, .force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.force 40 56 (.force 60 20 (.force 44 28 (.fork 36 32 48)))))))),
    (0x1e000100000000, .force 37 48 (.force 21 53 (.force 31 16 (.force 63 47 (.force 23 43 (.force 27 19 (.force 29 46 (.fork 25 17 24)))))))),
    (0x1000000000000, .force 14 13 (.force 38 50 (.force 51 25 (.force 27 39 (.force 19 35 (.force 31 23 (.force 17 34 (.fork 16 18 21))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_912d_42000000692 : Winning 26 0x912d 0x42000000692 :=
  nodePacked 60 6 false
    [(0xeaee6aceeaaf6840, .force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))),
    (0x101011001100000, .force 13 14 (.force 44 28 (.force 45 30 (.force 29 61 (.fork 46 47 63))))),
    (0x10000000, .force 40 20 (.force 45 30 (.force 13 14 (.force 24 56 (.force 36 48 (.force 29 61 (.force 46 63 (.fork 44 32 47)))))))),
    (0x100000000000, .force 40 20 (.force 14 13 (.force 56 24 (.force 41 22 (.force 52 48 (.force 30 45 (.force 26 11 (.force 50 38 (.force 34 18 (.force 51 17 (.force 39 27 (.force 54 57 (.fork 62 46 58))))))))))))),
    (0x10000000000000, .force 22 41 (.force 14 13 (.force 28 44 (.force 25 19 (.force 38 51 (.force 26 50 (.fork 30 18 45)))))))]
    [22, 26, 32, 47, 58] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2016e40000_10000c1181008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2016e40000_80000c1181008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2016e40000_c1181048,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2016e40000_c1181208,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2016e40000_8c1181008,
     True.intro⟩

public theorem win_2121d_400240162 : Winning 26 0x2121d 0x400240162 :=
  nodePacked 41 7 false
    [(0xedd7b993ed91ec80, .force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))),
    (0x208440802080000, .force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x400000, .force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 13 49 (.force 15 14 (.fork 45 30 33)))))))))),
    (0x10000000, .force 25 57 (.force 38 51 (.force 44 35 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 39 (.force 13 49 (.force 15 14 (.fork 45 30 33)))))))))),
    (0x4000000000, .force 57 25 (.force 60 22 (.force 54 51 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))),
    (0x1000000000000000, .force 25 57 (.force 51 38 (.force 19 35 (.force 22 28 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.force 59 55 (.force 11 27 (.force 7 15 (.force 37 52 (.force 32 47 (.force 49 13 (.fork 48 16 50)))))))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020882d_20402040682,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020882d_200020400040682,
     True.intro⟩

public theorem win_29829_4210780 : Winning 26 0x29829 0x4210780 :=
  nodePacked 31 1 false
    [(0xfb77fb7373546056, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x88008c08880000, .force 13 14 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_108920d_4012404442,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_108920d_40000012404442,
     True.intro⟩

public theorem win_29829_84200780 : Winning 26 0x29829 0x84200780 :=
  nodePacked 16 1 false
    [(0xfbfefbfc7bd06056, .force 48 32 (.fork 18 19 33)),
    (0xc0000, .force 34 51 (.force 32 48 (.force 33 35 (.fork 1 2 49)))),
    (0x1000300000000, .force 51 34 (.fork 19 18 35))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39829_40084200780,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39829_400000084200780,
     True.intro⟩

public theorem win_29829_402200780 : Winning 26 0x29829 0x402200780 :=
  nodePacked 43 1 false
    [(0x7577717071046056, .force 63 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))),
    (0x8000b0c090000, .force 14 13 (.force 63 23 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44)))))),
    (0x8080800000d00000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.fork 27 39 59)))))),
    (0x80000000, .force 1 2 (.force 14 13 (.force 63 23 (.force 46 29 (.force 30 62 (.force 45 60 (.force 47 44 (.force 39 35 (.fork 27 51 59))))))))),
    (0x48000000000, .force 59 27 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.fork 63 23 55)))))))]
    [41, 57, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200109219_220002401e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200109219_200220000401e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200109219_100220000401e0,
     True.intro⟩

public theorem win_29829_404200780 : Winning 26 0x29829 0x404200780 :=
  nodePacked 63 1 false
    [(0x73777373710c6056, .force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))),
    (0x88808880ad10000, .force 31 47 (.force 29 46 (.force 30 28 (.force 45 60 (.fork 13 14 61))))),
    (0x800000000000, .force 29 46 (.force 23 43 (.force 14 13 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 31 27 (.force 28 30 (.force 25 22 (.fork 51 35 38)))))))))))]
    [31, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086620800_1000000200d8021,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086620800_1010000200d8001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086620800_1000001200d8001,
     True.intro⟩

public theorem win_29829_20002200780 : Winning 26 0x29829 0x20002200780 :=
  nodePacked 57 1 false
    [(0x3002000046044, .force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))),
    (0xf5f4f9d0fdd80010, .force 1 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0xb00010000, .force 13 14 (.force 51 34 (.force 60 54 (.force 45 30 (.force 44 28 (.force 46 47 (.fork 29 61 63))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 60 54 (.force 30 45 (.force 23 31 (.force 26 22 (.fork 43 59 63)))))))))))]
    [1, 42, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_107680004_1000018150009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_107680004_1001000018110009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_107680004_1040018110009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_107680004_1010018110009,
     True.intro⟩

public theorem win_29829_40002200780 : Winning 26 0x29829 0x40002200780 :=
  nodePacked 59 1 false
    [(0xf1f7f07bf1dd6056, .force 27 43 (.fork 51 34 39)),
    (0x98008000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8000400000000, .force 14 13 (.force 43 27 (.force 63 23 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44)))))))]
    [26, 41, 57, 58] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_286620800_10000200d8009,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_286620800_90000200d8008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_286620800_10008200d8008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_286620800_10001200d8008,
     True.intro⟩

public theorem win_29829_40004200780 : Winning 26 0x29829 0x40004200780 :=
  nodePacked 58 1 false
    [(0x2001020000006002, .force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.force 16 18 (.fork 43 59 63)))))),
    (0x4000300040004, .force 14 13 (.force 51 34 (.force 27 39 (.force 59 43 (.force 57 56 (.force 60 54 (.force 44 28 (.force 35 19 (.fork 41 22 38))))))))),
    (0xd3f2f9f879d00050, .force 14 13 (.force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))),
    (0x8000000080000, .force 1 2 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.force 28 20 (.force 63 53 (.force 29 46 (.fork 31 30 47)))))))))]
    [16, 25, 31, 34, 59] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_186620800_10000200d8401,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_186620800_10000200d8009,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_186620800_10000200d8021,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_186620800_1010000200d8001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_186620800_10002200d8001,
     True.intro⟩

public theorem win_29829_8000004200780 : Winning 26 0x29829 0x8000004200780 :=
  nodePacked 63 1 false
    [(0x49b70bff0bdd0056, .force 31 47 (.force 29 46 (.force 30 28 (.force 45 60 (.fork 13 14 61))))),
    (0x3240700070006000, .force 23 43 (.force 31 47 (.force 19 27 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x800000000000, .force 29 46 (.force 1 2 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.force 28 20 (.force 30 31 (.fork 60 44 45)))))))))]
    [31, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086620800_200200d8021,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086620800_10200200d8001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2086620800_201200d8001,
     True.intro⟩

public theorem win_29829_200000002200780 : Winning 26 0x29829 0x200000002200780 :=
  nodePacked 41 1 false
    [(0xe577a9b3ed956046, .force 51 34 (.force 35 19 (.force 44 38 (.fork 60 22 28)))),
    (0x1088504c10480010, .force 1 2 (.force 33 49 (.force 37 45 (.fork 48 18 26))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209219_200220004001e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209219_300220000001e0,
     True.intro⟩

public theorem win_29829_400000004200780 : Winning 26 0x29829 0x400000004200780 :=
  nodePacked 42 1 false
    [(0x4000404040446016, .force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0xbb77bbbb3b980040, .force 14 13 (.force 34 51 (.force 46 38 (.force 62 30 (.fork 2 1 22))))),
    (0x80000400000000, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 27 59 (.force 63 23 (.force 39 51 (.fork 47 31 35)))))))),
    (0x8000000000000, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 47 31 39)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409219_400248000001e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409219_401240000001e0,
     True.intro⟩

public theorem win_29829_800000002200780 : Winning 26 0x29829 0x800000002200780 :=
  nodePacked 42 1 false
    [(0x3002200042006, .force 51 34 (.force 39 27 (.force 35 19 (.force 43 47 (.force 41 40 (.force 44 38 (.fork 60 22 28))))))),
    (0xf5f4f9d1fdd00010, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000c00094040, .force 2 1 (.force 22 62 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409219_100220002001e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409219_300220000001e0,
     True.intro⟩

public theorem win_29849_20002200780 : Winning 26 0x29849 0x20002200780 :=
  nodePacked 57 1 false
    [(0x3000b00050004, .force 13 14 (.force 51 34 (.force 60 54 (.force 45 30 (.force 44 28 (.force 46 47 (.fork 29 61 63))))))),
    (0xf5f4f9d0fdd84030, .force 1 2 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x2000002000, .force 51 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x400000000, .force 13 14 (.force 1 2 (.force 49 33 (.force 61 53 (.force 45 29 (.force 60 30 (.force 28 44 (.force 20 40 (.force 24 16 (.force 51 54 (.fork 48 36 50)))))))))))]
    [1, 42, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_186640100_10000410b1001,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_186640100_90000400b1001,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_187640004_1040058110009),
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_186640100_10004400b1001,
     True.intro⟩

public theorem win_29849_40002200780 : Winning 26 0x29849 0x40002200780 :=
  nodePacked 59 1 false
    [(0xf1f7f07bf1dd6036, .force 27 43 (.fork 51 34 39)),
    (0x98008000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8000400000000, .force 14 13 (.force 43 27 (.force 63 23 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44)))))))]
    [26, 41, 57, 58] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_216620800_10000200d8009,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_216620800_90000200d8008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_216620800_10008200d8008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_216620800_10001200d8008,
     True.intro⟩

public theorem win_29849_200000002200780 : Winning 26 0x29849 0x200000002200780 :=
  nodePacked 41 1 false
    [(0xe5b7e9b3fd956036, .force 22 60 (.force 38 54 (.force 51 34 (.fork 35 19 44)))),
    (0x1048104c00480000, .force 1 2 (.force 33 49 (.force 37 45 (.fork 26 48 56))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209419_200220004001e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209419_300220000001e0,
     True.intro⟩

public theorem win_29849_800000002200780 : Winning 26 0x29849 0x800000002200780 :=
  nodePacked 42 1 false
    [(0x3002200052006, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 41 40 (.force 22 60 (.fork 38 44 54))))))),
    (0xf5f4f9d1fdd04030, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000c00080000, .force 2 1 (.force 13 14 (.force 22 62 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409419_100220002001e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409419_300220000001e0,
     True.intro⟩

public theorem win_2d019_4004202184 : Winning 26 0x2d019 0x4004202184 :=
  nodePacked 16 1 false
    [(0xfffeffbcfbd00e62, .force 18 19 (.fork 48 32 33)),
    (0x40000, .force 48 32 (.force 51 34 (.force 50 49 (.force 24 36 (.force 28 20 (.force 39 27 (.force 35 19 (.force 47 43 (.force 31 63 (.force 30 29 (.fork 60 44 45))))))))))),
    (0x80000, .force 48 32 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x1000300000000, .force 19 18 (.fork 51 34 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d029_9000000202444 : Winning 26 0x2d029 0x9000000202444 :=
  nodePacked 60 1 false
    [(0x2ff00fff0bdc0b92, .force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))),
    (0xc000e000f4010000, .force 20 40 (.force 22 41 (.force 4 8 (.force 52 36 (.fork 7 11 37))))),
    (0x100000000000, .force 8 4 (.force 11 7 (.force 40 20 (.force 56 24 (.fork 41 22 26)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2016e00100_70088181000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2016e00100_e0088181000,
     True.intro⟩

public theorem win_39019_4084204104 : Winning 26 0x39019 0x4084204104 :=
  nodePacked 50 1 false
    [(0xfffbffbf7bdc2002, .force 6 9 (.fork 7 5 11)),
    (0x420, .force 6 9 (.force 11 7 (.force 48 32 (.fork 18 19 33)))),
    (0xac0, .force 10 5 (.force 48 32 (.fork 18 19 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20062b_20000000000b054 : Winning 26 0x20062b 0x20000000000b054 :=
  nodePacked 14 7 false
    [(0xdeff0efff0f0980, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x30100b1000900000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x4000040000400000, .force 11 8 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 33 18 (.fork 37 45 53))))))),
    (0x8000000000000000, .force 11 8 (.force 41 61 (.force 26 56 (.force 31 16 (.force 60 22 (.force 40 20 (.fork 42 43 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20062b_20000000000e054 : Winning 26 0x20062b 0x20000000000e054 :=
  nodePacked 12 7 false
    [(0xdeff0efff0f0980, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x7010031000900000, .force 8 11 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xc0000400000, .force 11 8 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 33 18 (.fork 37 45 53))))))),
    (0x8000000000000000, .force 8 11 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008e9_40000408612 : Winning 26 0x2008e9 0x40000408612 :=
  nodePacked 26 2 false
    [(0xaeded9dc3b9a7100, .force 37 53 (.force 41 56 (.force 33 45 (.force 48 18 (.fork 16 31 32))))),
    (0x40000, .force 37 53 (.force 16 31 (.force 32 48 (.force 41 56 (.force 33 45 (.force 35 34 (.force 38 44 (.force 39 36 (.force 23 55 (.fork 43 47 63)))))))))),
    (0x1000000040000000, .force 16 31 (.force 37 53 (.force 41 56 (.force 48 32 (.fork 33 18 45))))),
    (0x80000000, .force 37 53 (.force 41 56 (.force 33 45 (.force 48 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))))),
    (0x100220000000000, .force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 27 24 (.force 43 59 (.force 63 23 (.fork 53 37 58)))))))))]
    [2, 16, 32, 33, 37, 48, 53, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_20000201686,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_20000281684,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_20800201684,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_20400201684,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_24000201684,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_8020000201684,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_40020000201684,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2400179_2000020000201684,
     True.intro⟩

public theorem win_2008e9_40040000008612 : Winning 26 0x2008e9 0x40040000008612 :=
  nodePacked 26 2 false
    [(0xee0ff9dffb9f7104, .force 37 53 (.force 41 56 (.fork 22 52 60))),
    (0x1090000000400000, .force 16 31 (.force 48 32 (.force 33 18 (.force 41 56 (.fork 37 45 53))))),
    (0x20002000000000, .force 31 16 (.force 41 56 (.force 22 60 (.force 23 20 (.force 43 63 (.fork 27 19 59)))))),
    (0x100020000000000, .force 16 31 (.force 37 53 (.force 48 32 (.force 18 33 (.fork 22 30 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2021ca_802042102000010 : Winning 26 0x2021ca 0x802042102000010 :=
  nodePacked 47 0 false
    [(0xf7fd7bdefddfcc05, .fork 9 5 12),
    (0x1220, .force 15 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 31 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2021ca_802842002000010 : Winning 26 0x2021ca 0x802842002000010 :=
  nodePacked 32 0 false
    [(0xf7fd7bdefddfcc05, .fork 9 5 12),
    (0x1220, .force 0 2 (.force 11 15 (.force 41 61 (.force 16 48 (.fork 26 31 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a49_200020011a2 : Winning 26 0x208a49 0x200020011a2 :=
  nodePacked 51 2 false
    [(0x7777f07ff55f6414, .force 27 39 (.force 63 42 (.fork 59 43 55))),
    (0x8080098008800000, .force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0x800000000000000, .force 42 63 (.force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2082e11000_800800003c108000,
     True.intro⟩

public theorem win_208a49_600020010a2 : Winning 26 0x208a49 0x600020010a2 :=
  nodePacked 51 2 false
    [(0x77f7603775576414, .force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))),
    (0x80000, .force 27 39 (.force 8 10 (.force 43 59 (.force 23 63 (.force 22 20 (.force 54 38 (.force 60 57 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))))))),
    (0x800010c088800000, .force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 8 14)))))),
    (0x800000000, .force 27 39 (.force 8 10 (.force 43 59 (.force 23 63 (.force 22 20 (.force 31 19 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))))),
    (0x800800000000000, .force 8 10 (.force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))]
    [8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2082e11000_800800003c108000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2082e11000_8808000034108000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2082e11000_8088000034108000,
     True.intro⟩

public theorem win_20902d_1002000404482 : Winning 26 0x20902d 0x1002000404482 :=
  nodePacked 52 4 false
    [(0x8a0000000000110, .force 63 42 (.force 47 31 (.force 29 46 (.force 43 23 (.force 39 35 (.force 25 17 (.fork 51 27 38))))))),
    (0x7346fb9bdd9d2a40, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x8400040420020000, .force 9 6 (.force 4 8 (.force 20 36 (.force 60 40 (.force 30 45 (.force 38 55 (.force 44 28 (.force 41 35 (.fork 25 51 57))))))))),
    (0x2000000, .force 4 8 (.force 20 36 (.force 9 6 (.force 60 40 (.force 38 55 (.force 45 30 (.force 42 63 (.force 46 34 (.fork 44 28 47))))))))),
    (0x8004000000000, .force 4 8 (.force 63 42 (.force 47 31 (.force 46 29 (.force 44 45 (.force 43 23 (.force 20 36 (.force 39 35 (.fork 60 28 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20904b_7000000624 : Winning 26 0x20904b 0x7000000624 :=
  nodePacked 39 4 false
    [(0x77e7f30ff71f6110, .force 11 7 (.force 27 51 (.force 43 59 (.fork 63 23 42)))),
    (0x880, .force 8 4 (.force 63 42 (.force 47 31 (.fork 43 23 35)))),
    (0x8010000000c00000, .force 51 27 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x8080c0008000000, .force 41 61 (.force 22 60 (.force 23 20 (.fork 7 11 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20904b_e000000624 : Winning 26 0x20904b 0xe000000624 :=
  nodePacked 36 4 false
    [(0xf0000e0000d00010, .force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0xffff10fff0f6880, .force 8 4 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x100, .force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2090e8_2000c00a14 : Winning 26 0x2090e8 0x2000c00a14 :=
  nodePacked 42 0 false
    [(0x7ffffbdfff1f6002, .fork 0 10 63),
    (0x8000000000000100, .force 10 0 (.force 14 13 (.force 26 58 (.force 38 50 (.force 34 46 (.force 25 51 (.force 24 27 (.force 17 29 (.force 48 36 (.force 18 33 (.fork 16 19 31)))))))))))]
    [0, 10] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004001079_500020c380,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004001079_5000204780,
     True.intro⟩

public theorem win_209289_8000004000000872 : Winning 26 0x209289 0x8000004000000872 :=
  nodePacked 22 2 false
    [(0x6ffffcbfff0f6504, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))),
    (0x1000020000000000, .force 13 14 (.force 37 52 (.force 25 49 (.force 17 29 (.force 19 28 (.fork 51 34 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940b_2006002224 : Winning 26 0x20940b 0x2006002224 :=
  nodePacked 49 4 false
    [(0x5fd70def00f48d0, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x800040000000100, .force 17 33 (.force 7 11 (.force 51 34 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 39 27 55))))))),
    (0x7000890100d00000, .force 17 33 (.force 4 8 (.force 38 55 (.force 34 51 (.fork 42 46 63))))),
    (0x8200000000000000, .force 41 61 (.force 4 8 (.force 60 22 (.force 38 55 (.fork 44 28 35)))))]
    [24, 27, 41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_286620001_10000200d8088,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_286620001_10000200d8808,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_286620001_90000200d8008,
     True.intro⟩

public theorem win_20940b_2002004002224 : Winning 26 0x20940b 0x2002004002224 :=
  nodePacked 25 4 false
    [(0x8800040000000110, .force 17 29 (.fork 51 34 38)),
    (0x77fdfbdff9df48c0, .force 42 63 (.fork 8 4 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940b_40002002002224 : Winning 26 0x20940b 0x40002002002224 :=
  nodePacked 49 4 false
    [(0x5102000240008d0, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x5aadd9dfd99f4100, .force 41 61 (.force 11 7 (.force 26 56 (.fork 42 58 63)))),
    (0xa000040000400000, .force 17 33 (.force 7 11 (.force 51 34 (.force 50 48 (.force 39 27 (.force 55 23 (.fork 4 8 38)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_286620001_91000200d0008,
     True.intro⟩

public theorem win_20940b_42002000002224 : Winning 26 0x20940b 0x42002000002224 :=
  nodePacked 25 4 false
    [(0x8800040000000110, .force 17 29 (.fork 51 34 38)),
    (0x77bdfbdffddf48c0, .force 42 63 (.fork 8 4 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940b_8000002002002224 : Winning 26 0x20940b 0x8000002002002224 :=
  nodePacked 49 4 false
    [(0xaccd0dfc9874150, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56)))))),
    (0x280004080880, .force 33 17 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))))),
    (0x7531050030500000, .force 17 33 (.force 7 11 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 4 8 38))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_286620001_90400200d0008,
     True.intro⟩

public theorem win_20940b_8002002000002224 : Winning 26 0x20940b 0x8002002000002224 :=
  nodePacked 25 4 false
    [(0x88004000000110, .force 29 17 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 30 31 45))))),
    (0x7f75ff9ffddf48c0, .force 4 8 (.fork 38 51 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_20941a_80000020004002a4 : Winning 26 0x20941a 0x80000020004002a4 :=
  nodePacked 52 0 false
    [(0x767e917fd176941, .force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))),
    (0x88810c802880000, .force 0 8 (.force 36 20 (.force 48 24 (.force 16 32 (.force 26 31 (.force 56 60 (.fork 41 11 61))))))),
    (0x3000020000000000, .force 0 8 (.force 14 13 (.force 36 20 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 38 50 55)))))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_286520001_8001040010850008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_286520001_10c0010850008,
     True.intro⟩

public theorem win_20941a_8002002000002160 : Winning 26 0x20941a 0x8002002000002160 :=
  nodePacked 25 0 false
    [(0x7f75ff9ffddf4a85, .fork 38 51 55),
    (0x88004000000000, .force 2 0 (.force 11 7 (.force 41 61 (.force 26 56 (.force 42 58 (.fork 22 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209489_42100000a60 : Winning 26 0x209489 0x42100000a60 :=
  nodePacked 47 1 false
    [(0xa0000c00002, .force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 31 46)))))),
    (0xf000000080100004, .force 4 8 (.force 55 38 (.force 39 23 (.force 35 43 (.fork 51 19 27))))),
    (0xfff71de7f0f6110, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 31 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209489_202200000870 : Winning 26 0x209489 0x202200000870 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 22 60 (.force 63 42 (.fork 23 20 43))),
    (0xdfffddddffdf6300, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_209489_222000000870 : Winning 26 0x209489 0x222000000870 :=
  nodePacked 33 1 false
    [(0x7afed9dc7bda6306, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32)))),
    (0x8401040180050000, .force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209489_222004000870,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209489_100222000000870,
     True.intro⟩

public theorem win_209489_842000000a60 : Winning 26 0x209489 0x842000000a60 :=
  nodePacked 32 1 false
    [(0x1000000010002, .force 13 14 (.force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.fork 35 19 33))))))),
    (0xf77a7b9e79de0004, .force 4 8 (.force 16 48 (.force 26 31 (.force 38 55 (.fork 14 13 50))))),
    (0x884004086006110, .force 1 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209489_1000004000400870 : Winning 26 0x209489 0x1000004000400870 :=
  nodePacked 54 1 false
    [(0xb9efb9e7b9e6306, .force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))),
    (0x6421002104010000, .force 2 1 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x8000000080000000, .force 13 14 (.force 1 2 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_106781000_9040011810001,
     True.intro⟩

public theorem win_209489_1040004000000870 : Winning 26 0x209489 0x1040004000000870 :=
  nodePacked 22 1 false
    [(0xe000040000000006, .force 20 23 (.force 37 52 (.force 48 26 (.force 16 32 (.fork 24 28 36))))),
    (0xdb7fbbfff9f6300, .force 42 63 (.fork 2 1 62))]
    [51, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609219_80210020000001e0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609219_84200020000001e0,
     True.intro⟩

public theorem win_20948a_8000002000400a24 : Winning 26 0x20948a 0x8000002000400a24 :=
  nodePacked 60 0 false
    [(0xfff99df9b9b0151, .force 13 14 (.force 45 30 (.fork 61 29 41))),
    (0x600064046000, .force 44 28 (.force 41 61 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))),
    (0x20000000000, .force 13 14 (.force 45 30 (.force 29 61 (.force 25 17 (.force 44 28 (.force 51 38 (.force 39 27 (.force 35 19 (.fork 47 43 46))))))))),
    (0x2000000000000000, .force 28 44 (.force 30 45 (.force 29 31 (.force 25 17 (.force 14 13 (.force 38 51 (.force 26 50 (.force 46 62 (.fork 42 34 58)))))))))]
    [42, 62] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_201e240008_1008020041098000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_201e240008_8220041098000,
     True.intro⟩

public theorem win_2094d0_10007000500020 : Winning 26 0x2094d0 0x10007000500020 :=
  nodePacked 39 0 false
    [(0xffefff0fff8f0b0b, .fork 14 2 13),
    (0x6004, .fork 3 9 11)]
    [] (by decide +kernel)
    True.intro

public theorem win_209688_2200000962 : Winning 26 0x209688 0x2200000962 :=
  nodePacked 41 0 false
    [(0x8dbd9d9d99990015, .force 13 14 (.force 25 57 (.force 60 22 (.force 45 30 (.fork 29 17 61))))),
    (0x240604066046000, .force 22 60 (.force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))))),
    (0x6000000000400000, .force 25 57 (.force 38 51 (.force 55 4 (.force 23 39 (.force 63 43 (.fork 29 17 46)))))),
    (0x1000000000000000, .force 13 14 (.force 25 57 (.force 51 38 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040144b_8000a042a4,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040144b_80000000a042a4,
     True.intro⟩

public theorem win_209688_2002200000960 : Winning 26 0x209688 0x2002200000960 :=
  nodePacked 41 0 false
    [(0x8fbd9d9d9b990015, .force 13 14 (.force 60 22 (.force 45 30 (.fork 61 1 29)))),
    (0x402000, .force 25 57 (.force 38 51 (.force 55 4 (.force 23 39 (.force 63 43 (.fork 29 17 46)))))),
    (0x6000600064044000, .force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))),
    (0x40004000020000, .force 1 61 (.force 0 2 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000000000000000, .force 1 61 (.force 0 2 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040144b_80000000a042a4,
     True.intro⟩

public theorem win_20a28a_8000002002001c20 : Winning 26 0x20a28a 0x8000002002001c20 :=
  nodePacked 51 0 false
    [(0x4777b55fd00f4155, .force 39 27 (.force 23 55 (.force 22 20 (.fork 41 60 61)))),
    (0x38800a800dd00000, .force 19 35 (.force 0 2 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20d800b_1000405221004,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20d800b_1001404221004,
     True.intro⟩

public theorem win_20a849_300020002a2 : Winning 26 0x20a849 0x300020002a2 :=
  nodePacked 57 2 false
    [(0x4094021a4010404, .force 12 14 (.force 4 8 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0x79d6b89e59de0110, .force 42 63 (.force 14 12 (.force 10 2 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x4000005000, .force 63 42 (.force 43 23 (.force 31 47 (.force 26 16 (.force 59 27 (.force 58 56 (.fork 48 37 53))))))),
    (0x8020000000000000, .force 12 14 (.force 4 8 (.force 38 55 (.force 54 22 (.force 51 60 (.force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_186541000_b000051010001,
     True.intro⟩

public theorem win_20a849_700000002a2 : Winning 26 0x20a849 0x700000002a2 :=
  nodePacked 43 2 false
    [(0x75f7f07775575414, .force 27 59 (.force 23 63 (.force 51 39 (.fork 19 31 35)))),
    (0x808008008000100, .force 14 12 (.force 10 2 (.force 23 63 (.force 22 20 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37)))))))),
    (0x8000000880080000, .force 27 59 (.force 51 39 (.force 17 34 (.force 25 29 (.fork 12 14 38))))),
    (0x800000, .force 12 14 (.force 27 59 (.force 39 51 (.force 47 35 (.force 63 31 (.force 29 46 (.force 25 17 (.force 26 24 (.fork 37 48 49)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400814b_222002000e04,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400814b_200222000000e04,
     True.intro⟩

public theorem win_20a849_2000300000002a2 : Winning 26 0x20a849 0x2000300000002a2 :=
  nodePacked 25 2 false
    [(0xfc77f0bffcdf0404, .force 12 14 (.force 4 8 (.fork 38 51 55))),
    (0x188084001005110, .force 42 63 (.force 37 49 (.force 32 47 (.fork 48 16 26))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b418_200222000040e0,
     True.intro⟩

public theorem win_222509_802042102000002 : Winning 26 0x222509 0x802042102000002 :=
  nodePacked 47 2 false
    [(0xf7fd7bdefdddc0a4, .force 12 4 (.fork 9 6 11)),
    (0x1a50, .force 15 5 (.force 51 34 (.force 35 19 (.fork 39 27 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222509_802842002000002 : Winning 26 0x222509 0x802842002000002 :=
  nodePacked 32 2 false
    [(0xf7fd7bdefdddc0a4, .force 12 4 (.fork 9 6 11)),
    (0x1a50, .force 48 16 (.force 33 18 (.fork 34 35 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22a608_2022202000022 : Winning 26 0x22a608 0x2022202000022 :=
  nodePacked 45 0 false
    [(0xfffdddddfddd0995, .fork 12 6 14),
    (0x5040, .fork 11 7 8)]
    [] (by decide +kernel)
    True.intro

public theorem win_22a608_2202202000022 : Winning 26 0x22a608 0x2202202000022 :=
  nodePacked 41 0 false
    [(0xfffdddddfddd0995, .fork 12 6 14),
    (0x5040, .fork 11 7 8)]
    [] (by decide +kernel)
    True.intro

public theorem win_254049_444004104400000 : Winning 26 0x254049 0x444004104400000 :=
  nodePacked 62 1 false
    [(0x40000000002, .force 10 2 (.force 15 5 (.fork 12 9 13))),
    (0x404, .force 42 63 (.force 17 19 (.force 25 29 (.force 8 59 (.fork 12 4 9))))),
    (0xbbbbfbbefb9abbb0, .fork 2 1 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_254049_4044004104400000 : Winning 26 0x254049 0x4044004104400000 :=
  nodePacked 58 1 false
    [(0x406, .force 42 63 (.force 17 19 (.force 25 29 (.force 12 9 (.fork 8 4 59))))),
    (0xbbbbffbefb9abbb0, .fork 2 1 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_264049_444004204400000 : Winning 26 0x264049 0x444004204400000 :=
  nodePacked 62 1 false
    [(0xbbbbffbdfb990992, .force 10 2 (.force 15 5 (.fork 12 9 13))),
    (0xb624, .force 42 63 (.force 19 16 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_264049_4044004204400000 : Winning 26 0x264049 0x4044004204400000 :=
  nodePacked 58 1 false
    [(0x406, .force 42 63 (.force 19 16 (.fork 51 34 35))),
    (0xbbbbffbdfb99bbb0, .fork 2 1 10)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
