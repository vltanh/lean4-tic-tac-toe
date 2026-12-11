module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1002008205001_107442000 : Winning 26 0x1002008205001 0x107442000 :=
  nodePacked 30 1 false
    [(0x3ffebbde80938ffa, .force 46 62 (.fork 63 29 42)),
    (0x4000400020000004, .force 53 5 (.fork 63 42 58)),
    (0x8000040000000000, .force 62 46 (.force 5 53 (.force 10 15 (.force 6 2 (.fork 4 7 8)))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100200a204801_2000000100b0c8,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100200a204801_2000000100b288,
     True.intro⟩

public theorem win_1002008205001_107482000 : Winning 26 0x1002008205001 0x107482000 :=
  nodePacked 28 1 false
    [(0x20000000000222, .force 60 44 (.force 63 42 (.force 62 61 (.fork 46 29 30)))),
    (0x7bdefbdea0938ddc, .force 53 5 (.fork 63 42 58)),
    (0x8400040000000000, .force 5 53 (.force 8 4 (.force 10 15 (.force 9 11 (.fork 6 2 3)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100200a204201_2000000100b0c8,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100200a204201_2000000100b848,
     True.intro⟩

public theorem win_1002008205001_117402000 : Winning 26 0x1002008205001 0x117402000 :=
  nodePacked 19 1 false
    [(0x8400040000000002, .force 5 53 (.force 8 4 (.force 10 15 (.force 9 11 (.fork 6 2 3))))),
    (0x7bdefbdea0828ddc, .force 53 5 (.fork 63 42 58)),
    (0x20000000000220, .force 4 8 (.force 23 31 (.force 55 38 (.force 39 7 (.force 51 15 (.fork 63 42 59))))))]
    [16, 18, 20, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008285001_117412000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008285001_117442000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008285001_117502000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008285001_157402000,
     True.intro⟩

public theorem win_1002008205001_147402000 : Winning 26 0x1002008205001 0x147402000 :=
  nodePacked 18 1 false
    [(0x222, .force 3 33 (.force 4 8 (.force 38 55 (.force 39 36 (.force 42 63 (.force 34 46 (.fork 51 15 17))))))),
    (0x7bdefbdea0938ddc, .force 53 5 (.fork 63 42 58)),
    (0x8420040000000000, .force 3 33 (.force 6 9 (.fork 2 1 10)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008245001_147482000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002008245001_157402000,
     True.intro⟩

public theorem win_1002080001409_8000805000408040 : Winning 26 0x1002080001409 0x8000805000408040 :=
  nodePacked 54 1 false
    [(0x100010006, .force 8 4 (.force 9 11 (.force 33 18 (.force 41 45 (.force 25 57 (.force 49 13 (.force 50 51 (.force 58 62 (.fork 42 26 59))))))))),
    (0x7fb26e806db06bb0, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0xc110e120e0000, .force 8 4 (.force 9 11 (.force 1 2 (.force 5 13 (.force 21 53 (.fork 16 26 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002202408008_8008200024042000 : Winning 26 0x1002202408008 0x8008200024042000 :=
  nodePacked 61 0 false
    [(0x57669fddd9bb4777, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 57 9 (.force 53 49 (.fork 21 1 5))))]
    [12, 46, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005289000_8000003088800009,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005289000_83088800009,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005289000_308880000d,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005289000_308880000b,
     True.intro⟩

public theorem win_1002202408008_8088200004042000 : Winning 26 0x1002202408008 0x8088200004042000 :=
  nodePacked 59 0 false
    [(0x5766dfddd9bb5777, .fork 7 11 52),
    (0x10000000000880, .force 42 8 (.force 2 62 (.force 32 47 (.fork 0 1 16))))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005209002_308880000d,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005209002_308808000d,
     True.intro⟩

public theorem win_1002202408008_8808200004042000 : Winning 26 0x1002202408008 0x8808200004042000 :=
  nodePacked 55 0 false
    [(0x5766dfddd9bb5777, .fork 7 11 52),
    (0x10000000000080, .force 60 41 (.force 28 19 (.force 12 44 (.force 36 24 (.force 38 39 (.fork 6 9 54)))))),
    (0x800, .force 52 7 (.fork 60 41 56))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005209004_308880000b,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_1004005209004_308808000b,
     True.intro⟩

public theorem win_1002202408008_a008200004042000 : Winning 26 0x1002202408008 0xa008200004042000 :=
  nodePacked 29 0 false
    [(0x766dfddd9bb5777, .fork 7 11 52),
    (0x4010000000000080, .force 60 41 (.force 21 17 (.force 20 23 (.force 0 40 (.fork 5 10 53))))),
    (0x800, .force 52 7 (.fork 60 41 56))]
    [55, 59, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002222408008_a088200004042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002222408008_a808200004042000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002222408008_b008200004042000,
     True.intro⟩

public theorem win_1002282404000_4004004230010 : Winning 26 0x1002282404000 0x4004004230010 :=
  nodePacked 55 0 false
    [(0xff6aff1d6004bf6f, .force 19 28 (.force 23 27 (.fork 7 39 52))),
    (0x10008019980080, .force 18 3 (.force 13 49 (.force 15 12 (.force 63 47 (.force 45 41 (.force 61 29 (.fork 60 30 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002282404000_84004004230000 : Winning 26 0x1002282404000 0x84004004230000 :=
  nodePacked 4 0 false
    [(0xef7add9d7990bfe7, .force 41 45 (.fork 3 18 60)),
    (0x40008, .force 19 28 (.force 7 52 (.force 5 6 (.force 13 49 (.force 9 1 (.fork 41 45 57)))))),
    (0x1000220000080000, .force 18 3 (.force 13 49 (.force 12 15 (.force 36 24 (.fork 52 7 20)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004000489200_1048120800000008 : Winning 26 0x1004000489200 0x1048120800000008 :=
  nodePacked 57 0 false
    [(0xedb2ed97fbb70df7, .force 14 13 (.fork 26 37 50)),
    (0x4002004006000, .force 28 25 (.force 24 36 (.force 20 16 (.force 23 21 (.force 31 27 (.force 29 30 (.fork 63 46 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004001648000_800a00e002000 : Winning 26 0x1004001648000 0x800a00e002000 :=
  nodePacked 49 0 false
    [(0xffb4dd0df09b4db7, .force 12 36 (.force 3 33 (.fork 6 9 54))),
    (0x40220200000248, .force 20 23 (.force 36 12 (.fork 4 52 55))),
    (0x1000001000, .force 20 23 (.force 16 28 (.force 33 3 (.fork 17 1 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004001648000_a00a00e000000 : Winning 26 0x1004001648000 0xa00a00e000000 :=
  nodePacked 13 0 false
    [(0xfff4ff0ff09b0fff, .fork 12 14 36),
    (0x1000005000, .force 6 54 (.force 4 55 (.force 7 5 (.fork 3 11 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400200b001_808e000004004000 : Winning 26 0x100400200b001 0x808e000004004000 :=
  nodePacked 59 1 false
    [(0x7770fbbff9ff0eee, .fork 8 4 42),
    (0x10, .force 24 36 (.force 16 32 (.force 20 28 (.force 40 60 (.fork 8 42 56))))),
    (0x100, .force 36 24 (.force 5 10 (.force 9 1 (.force 41 57 (.force 44 35 (.fork 32 16 40)))))),
    (0x40000000000, .force 24 36 (.force 16 32 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400200b001_880e000004004000 : Winning 26 0x100400200b001 0x880e000004004000 :=
  nodePacked 55 1 false
    [(0x7770ffbff9df0eee, .fork 4 8 21),
    (0x200110, .force 24 36 (.force 5 10 (.force 9 1 (.force 41 57 (.force 44 35 (.force 60 28 (.fork 3 6 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004002405008_e002000042004 : Winning 26 0x1004002405008 0xe002000042004 :=
  nodePacked 34 0 false
    [(0xffb0ff9bfdbb8db3, .fork 6 9 54),
    (0x40000000000240, .force 28 19 (.fork 60 41 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301800_101808b : Winning 26 0x1004004301800 0x101808b :=
  nodePacked 2 4 false
    [(0xfff0ffbff8ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 4 55 (.force 52 36 (.fork 56 41 60)))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301804_10180ab,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301804_101848b,
     True.intro⟩

public theorem win_1004004301800_101808d : Winning 26 0x1004004301800 0x101808d :=
  nodePacked 1 4 false
    [(0xdefefdbfface6350, .fork 41 56 61),
    (0x2100020000000000, .force 51 25 (.fork 50 14 49))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301802_10180ad,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301802_101848d,
     True.intro⟩

public theorem win_1004004301800_10180a9 : Winning 26 0x1004004301800 0x10180a9 :=
  nodePacked 10 1 false
    [(0xe000002004040, .force 4 55 (.force 52 36 (.fork 56 41 60))),
    (0xfff0ffbff8ce2300, .force 50 14 (.fork 51 25 49))]
    [1, 2, 4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c00_10180ab,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c00_10180ad,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c00_10180b9,
     True.intro⟩

public theorem win_1004004301800_1018489 : Winning 26 0x1004004301800 0x1018489 :=
  nodePacked 5 1 false
    [(0xfff0ffbff8ce2350, .force 51 25 (.fork 50 14 49)),
    (0xe000002004000, .force 4 55 (.force 36 52 (.fork 37 39 53)))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301820_101848b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301820_101848d,
     True.intro⟩

public theorem win_1004004301800_100001808b : Winning 26 0x1004004301800 0x100001808b :=
  nodePacked 2 4 false
    [(0xfff0ffaff9ce2350, .force 50 14 (.fork 51 25 49)),
    (0xe000002004000, .force 22 23 (.force 54 6 (.force 56 41 (.force 52 60 (.fork 55 4 53)))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301804_10000180ab,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301804_100001848b,
     True.intro⟩

public theorem win_1004004301800_100001808d : Winning 26 0x1004004301800 0x100001808d :=
  nodePacked 1 4 false
    [(0xdefefdaffbce6350, .fork 41 56 61),
    (0x2100020000000000, .force 51 25 (.fork 50 14 49))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301802_10000180ad,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301802_100001848d,
     True.intro⟩

public theorem win_1004004301800_10000180a9 : Winning 26 0x1004004301800 0x10000180a9 :=
  nodePacked 10 1 false
    [(0x4000000004040, .force 4 55 (.force 8 9 (.force 42 58 (.fork 25 51 59)))),
    (0xfff0ffaff9ce2300, .force 50 14 (.fork 51 25 49)),
    (0xa000002000000, .force 14 50 (.force 22 23 (.fork 6 2 54)))]
    [1, 2, 4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c00_10000180ab,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c00_10000180ad,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301c00_10000180b9,
     True.intro⟩

public theorem win_1004004301800_1000018489 : Winning 26 0x1004004301800 0x1000018489 :=
  nodePacked 5 1 false
    [(0xfff0ffaff9ce2350, .force 51 25 (.fork 50 14 49)),
    (0xe000002004000, .force 53 37 (.force 55 4 (.force 54 52 (.fork 22 6 23))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301820_100001848b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004004301820_100001848d,
     True.intro⟩

public theorem win_1004008407000_2002007008004 : Winning 26 0x1004008407000 0x2002007008004 :=
  nodePacked 60 0 false
    [(0xeffced97e0ae0ff3, .force 44 28 (.fork 41 3 35)),
    (0x120810110008, .force 54 6 (.force 56 52 (.force 57 51 (.force 58 59 (.force 63 53 (.fork 62 50 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008407000_2002007008040 : Winning 26 0x1004008407000 0x2002007008040 :=
  nodePacked 46 0 false
    [(0xbffcbb9bb0bf0fbb, .force 42 34 (.fork 62 2 30)),
    (0x40400000004, .force 63 29 (.force 62 30 (.force 60 61 (.force 41 3 (.fork 44 28 35))))),
    (0x4000000040000000, .force 63 29 (.force 42 34 (.force 21 0 (.force 55 4 (.force 23 20 (.force 43 3 (.fork 59 11 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008407000_2002007008200 : Winning 26 0x1004008407000 0x2002007008200 :=
  nodePacked 41 0 false
    [(0xeffced97e0bf0df7, .force 44 35 (.fork 60 3 28)),
    (0x1000000000000008, .force 6 54 (.force 2 10 (.force 42 62 (.force 46 34 (.force 44 35 (.force 45 47 (.fork 29 61 63))))))),
    (0x100810000000, .force 6 54 (.force 2 10 (.force 42 62 (.force 34 46 (.force 3 60 (.fork 18 33 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004008407000_42002007008000 : Winning 26 0x1004008407000 0x42002007008000 :=
  nodePacked 3 0 false
    [(0x121, .force 6 9 (.force 33 18 (.force 41 60 (.force 35 44 (.force 34 32 (.force 42 46 (.fork 2 10 62))))))),
    (0xb9b8b999f0bb0092, .force 6 9 (.force 2 10 (.force 42 62 (.force 34 46 (.fork 18 33 50))))),
    (0x40000000004, .force 41 60 (.force 35 44 (.force 9 6 (.force 1 5 (.force 21 61 (.force 23 20 (.fork 19 31 51))))))),
    (0x240, .force 33 18 (.force 41 60 (.force 35 44 (.force 32 34 (.force 0 16 (.force 4 8 (.force 21 55 (.fork 1 2 61)))))))),
    (0x4604420600040c00, .force 9 6 (.force 1 5 (.force 0 2 (.force 4 8 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004020008109_8000d40400001000 : Winning 26 0x1004020008109 0x8000d40400001000 :=
  nodePacked 45 1 false
    [(0x6bfe0999cbfb6af6, .force 37 26 (.fork 33 18 41)),
    (0x400020214040400, .force 60 30 (.force 40 20 (.fork 56 24 52))),
    (0x2000000000, .force 32 16 (.force 10 5 (.fork 11 7 9)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028000809005_80088d0800000008,
     True.intro⟩

public theorem win_1004020008109_8000e40400001000 : Winning 26 0x1004020008109 0x8000e40400001000 :=
  nodePacked 44 1 false
    [(0x7ffe0b9bdbff6056, .force 37 26 (.force 10 5 (.fork 11 7 9))),
    (0x2004000ea0, .force 32 16 (.force 40 36 (.force 41 35 (.fork 60 20 22))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100600800d000_6001007002000 : Winning 26 0x100600800d000 0x6001007002000 :=
  nodePacked 0 1 false
    [(0x8c48720230002, .force 8 4 (.force 10 5 (.force 9 11 (.fork 6 2 3)))),
    (0xfff03b08d0dc0ffc, .force 51 39 (.force 34 17 (.force 42 46 (.fork 32 16 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100600800d000_6008007002000 : Winning 26 0x100600800d000 0x6008007002000 :=
  nodePacked 0 1 false
    [(0xd958fb1ff0df0ace, .force 5 10 (.force 21 53 (.fork 4 8 55))),
    (0x26a0000000000530, .force 32 16 (.force 42 47 (.force 46 34 (.fork 63 21 29)))),
    (0x40000200000, .force 8 4 (.force 10 5 (.force 9 11 (.fork 6 2 3))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100600800d000_e000007002000 : Winning 26 0x100600800d000 0xe000007002000 :=
  nodePacked 3 0 false
    [(0xcdb0dd9990bb0db3, .force 33 18 (.force 41 45 (.force 22 60 (.fork 6 9 54)))),
    (0x3240220660440244, .force 11 7 (.force 39 36 (.force 43 59 (.force 63 23 (.fork 47 31 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102400a202000_800b004008002 : Winning 26 0x102400a202000 0x800b004008002 :=
  nodePacked 22 0 false
    [(0xfff6fd0f61075ffd, .force 19 28 (.fork 23 20 31)),
    (0x90980000, .force 54 6 (.force 55 4 (.force 52 53 (.fork 60 3 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026000208040_104450021 : Winning 26 0x1026000208040 0x104450021 :=
  nodePacked 30 1 false
    [(0xeffedd9cbb907f9e, .fork 45 33 60),
    (0x1000200200000000, .force 36 39 (.force 12 24 (.force 25 51 (.fork 13 14 49))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1026000348000_401044407000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1026000348000_4000001044407000,
     True.intro⟩

public theorem win_1026000208040_144410021 : Winning 26 0x1026000208040 0x144410021 :=
  nodePacked 18 1 false
    [(0xfffedd9cbb9a7f96, .fork 33 3 45),
    (0x200200000008, .force 39 36 (.force 51 27 (.force 49 50 (.fork 25 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008202000_10700000b : Winning 26 0x1026008202000 0x10700000b :=
  nodePacked 2 4 false
    [(0xd00000005012d0, .force 33 45 (.force 39 36 (.force 15 51 (.force 53 5 (.force 63 58 (.force 47 31 (.fork 35 43 44))))))),
    (0x20000000000020, .force 4 55 (.force 39 36 (.force 15 51 (.force 12 14 (.force 45 33 (.force 60 30 (.fork 44 28 35))))))),
    (0xff0efd0ef08fcd00, .force 4 55 (.force 5 53 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x9000000000, .force 4 55 (.force 45 33 (.force 29 61 (.force 53 5 (.force 63 58 (.force 46 12 (.fork 44 35 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10260800000a0_8420800000808008 : Winning 26 0x10260800000a0 0x8420800000808008 :=
  nodePacked 43 0 false
    [(0x7b8e759f7f3f7f07, .force 6 4 (.fork 22 52 54)),
    (0x50000000400050, .force 36 39 (.force 44 35 (.fork 40 32 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10260800000a0_8420880000008008 : Winning 26 0x10260800000a0 0x8420880000008008 :=
  nodePacked 23 0 false
    [(0x7b5e750f7f7f7f57, .fork 39 36 55),
    (0x80009000000000, .force 35 44 (.force 6 4 (.fork 22 52 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026080400020_8420800000808008 : Winning 26 0x1026080400020 0x8420800000808008 :=
  nodePacked 43 0 false
    [(0x7b0e759f7f3f7f07, .force 7 52 (.fork 6 4 54)),
    (0xd0000000000050, .force 40 42 (.force 44 35 (.fork 36 32 39)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_102a000604200_100100b0c8,
     True.intro⟩

public theorem win_1028002206000_4007004008002 : Winning 26 0x1028002206000 0x4007004008002 :=
  nodePacked 63 0 false
    [(0xf20040000000301, .force 29 17 (.force 61 45 (.force 46 12 (.fork 62 30 60)))),
    (0x70daf90ff9df1cfc, .force 57 9 (.force 58 53 (.force 59 56 (.fork 42 0 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a000204001_100100b022 : Winning 26 0x102a000204001 0x100100b022 :=
  nodePacked 9 2 false
    [(0x7ffe794eeece0ddc, .force 32 16 (.fork 42 47 63)),
    (0x100010000, .force 63 42 (.force 33 45 (.force 3 18 (.force 23 43 (.fork 22 20 60))))),
    (0x8000840010100000, .force 25 57 (.force 33 45 (.force 18 3 (.force 16 32 (.fork 17 19 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a000204001_1100100b100 : Winning 26 0x102a000204001 0x1100100b100 :=
  nodePacked 56 1 false
    [(0x7efe784eeece0efe, .force 32 16 (.fork 42 47 63)),
    (0x8000840010110000, .force 33 45 (.force 3 18 (.fork 1 2 61)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym17 (by decide +kernel) (by decide +kernel) win_1082020201005_2000270000002022,
     True.intro⟩

public theorem win_102a000204001_10000100100b100 : Winning 26 0x102a000204001 0x10000100100b100 :=
  nodePacked 40 1 false
    [(0x7efef04ffedf0efe, .fork 42 43 63),
    (0x80000c0000000000, .force 1 61 (.force 3 2 (.fork 33 18 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a000204010_100111b000 : Winning 26 0x102a000204010 0x100111b000 :=
  nodePacked 28 0 false
    [(0xff5efd0fee4e0d07, .force 5 53 (.force 7 6 (.fork 55 23 38))),
    (0x200000008002e8, .force 33 45 (.force 38 55 (.force 35 44 (.force 32 34 (.fork 47 42 43))))),
    (0x80004000000000, .force 33 45 (.force 3 18 (.force 5 53 (.force 7 6 (.fork 22 52 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a000204010_101110b000 : Winning 26 0x102a000204010 0x101110b000 :=
  nodePacked 16 0 false
    [(0xef7aed0f6ace0fef, .force 38 55 (.fork 26 31 50)),
    (0x84004084000000, .force 0 32 (.force 63 42 (.fork 53 5 58)))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a000214010_10101110b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a000214010_100000101110b000,
     True.intro⟩

end TicTacToe.Qubic
