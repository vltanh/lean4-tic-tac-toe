module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_206280088_1011222000400000 : Winning 26 0x206280088 0x1011222000400000 :=
  nodePacked 56 0 false
    [(0xeeeedddd19907f77, .force 16 31 (.fork 17 18 29)),
    (0xe0070000, .force 15 11 (.force 27 24 (.fork 51 35 39)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_281220004a_1048124000401000,
     True.intro⟩

public theorem win_206288008_1000222040400080 : Winning 26 0x206288008 0x1000222040400080 :=
  nodePacked 52 0 false
    [(0xefe7dd55b0977f77, .force 27 24 (.fork 51 35 39)),
    (0x8008809000000, .force 18 48 (.fork 17 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_206400209_1222040048000 : Winning 26 0x206400209 0x1222040048000 :=
  nodePacked 60 1 false
    [(0xeffecddda9b36db6, .force 12 6 (.fork 28 19 44)),
    (0x100010081040, .force 2 1 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206400209_1001222000048000 : Winning 26 0x206400209 0x1001222000048000 :=
  nodePacked 30 1 false
    [(0xeee6dd95a9b36db6, .force 12 6 (.force 19 28 (.fork 51 35 38))),
    (0x8004810081040, .force 2 1 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246400209_1011222000048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246400209_1101222000048000,
     True.intro⟩

public theorem win_206401201_1222040018000 : Winning 26 0x206401201 0x1222040018000 :=
  nodePacked 60 1 false
    [(0xeffecddda9b66dfe, .fork 28 19 44),
    (0x100010080000, .force 6 3 (.fork 38 51 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_206401201_1222041008000 : Winning 26 0x206401201 0x1222041008000 :=
  nodePacked 60 1 false
    [(0xeffecddda8b76dfe, .fork 28 19 44),
    (0x100010080000, .force 6 3 (.fork 38 51 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_206409800_1020008144008 : Winning 26 0x206409800 0x1020008144008 :=
  nodePacked 42 0 false
    [(0xf3fef9fdf1ab20f7, .force 8 59 (.fork 10 9 58)),
    (0xc00000000000700, .force 38 51 (.force 46 34 (.force 63 29 (.force 31 47 (.fork 21 0 16)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20640c200_2002000222022 : Winning 26 0x20640c200 0x2002000222022 :=
  nodePacked 53 0 false
    [(0xeddcfdddb9991dd5, .force 41 57 (.force 18 30 (.fork 3 48 60))),
    (0x1201000040040008, .force 27 24 (.force 51 39 (.fork 38 12 50)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2284a100008_b4e80000,
     True.intro⟩

public theorem win_20640c200_22002000022022 : Winning 26 0x20640c200 0x22002000022022 :=
  nodePacked 21 0 false
    [(0x9900ff9df99d0d95, .force 38 50 (.force 6 54 (.fork 12 3 51))),
    (0x64dd004000001048, .force 57 41 (.force 16 31 (.force 20 23 (.fork 24 27 28))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20660c200_222002000022022,
     True.intro⟩

public theorem win_206600201_1222040088000 : Winning 26 0x206600201 0x1222040088000 :=
  nodePacked 60 1 false
    [(0xeffedcddb9077dfe, .fork 20 23 40),
    (0x10000900000, .force 42 63 (.force 8 59 (.fork 10 11 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206601020_10002220c0000008 : Winning 26 0x206601020 0x10002220c0000008 :=
  nodePacked 15 0 false
    [(0x8000440020020401, .force 28 19 (.force 27 24 (.fork 51 38 39))),
    (0x6fff99dd199d6bd6, .force 29 17 (.force 0 10 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206611000_1004081060008 : Winning 26 0x206611000 0x1004081060008 :=
  nodePacked 0 1 false
    [(0x77fefbbd7898eee6, .force 8 4 (.fork 42 59 63)),
    (0x8800040000000110, .force 28 19 (.force 60 44 (.fork 20 23 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206611000_10040a1040008 : Winning 26 0x206611000 0x10040a1040008 :=
  nodePacked 42 0 false
    [(0x800000000000101, .force 2 62 (.force 10 58 (.force 14 6 (.force 13 15 (.force 28 19 (.force 37 49 (.force 47 32 (.force 45 41 (.fork 44 46 60))))))))),
    (0x77fefbbd089aeee6, .force 8 59 (.fork 0 4 63)),
    (0x10, .force 8 59 (.force 0 63 (.force 28 19 (.force 60 44 (.fork 20 23 40))))),
    (0x40000000, .force 28 19 (.force 8 59 (.fork 0 4 63))),
    (0x8000000000000000, .force 8 59 (.force 0 4 (.force 28 19 (.force 60 44 (.fork 20 23 40)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14016608000_10000020c8180001,
     True.intro⟩

public theorem win_206611000_1010081040108 : Winning 26 0x206611000 0x1010081040108 :=
  nodePacked 56 0 false
    [(0xdef0fcfd0898e6f5, .force 17 29 (.force 1 49 (.fork 41 11 61))),
    (0x2002000020020002, .force 28 19 (.force 44 60 (.force 41 11 (.fork 38 35 51)))),
    (0x20000000800, .force 17 29 (.force 49 1 (.force 13 37 (.force 38 51 (.fork 14 15 50))))),
    (0xc000050000000, .force 41 11 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206611000_101000081040108 : Winning 26 0x206611000 0x101000081040108 :=
  nodePacked 40 0 false
    [(0x900001, .force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 51 38 (.force 60 54 (.fork 28 19 44))))))),
    (0xeee6eef56002eef6, .force 28 19 (.force 60 44 (.fork 20 0 23))),
    (0x8100818080000, .force 29 17 (.force 63 46 (.force 0 42 (.fork 20 23 60))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406610008_7000081041004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406610008_d000081041004,
     True.intro⟩

public theorem win_206611000_111000081040008 : Winning 26 0x206611000 0x111000081040008 :=
  nodePacked 60 0 false
    [(0xeeeeeefd6892eef7, .fork 28 19 44),
    (0x100010080000, .force 29 17 (.force 63 46 (.force 62 61 (.fork 42 0 2))))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6001608018_81001000007044,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6001608018_81001000007440,
     True.intro⟩

public theorem win_206611000_1011000081040008 : Winning 26 0x206611000 0x1011000081040008 :=
  nodePacked 56 0 false
    [(0xceeedddd58984775, .force 29 17 (.force 41 11 (.force 45 37 (.fork 61 1 13)))),
    (0x200022202002a882, .force 38 51 (.force 4 55 (.force 0 8 (.force 50 14 (.force 54 6 (.force 62 58 (.fork 42 2 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206611000_1101000081040008 : Winning 26 0x206611000 0x1101000081040008 :=
  nodePacked 52 0 false
    [(0xeeecfedd58984675, .force 37 7 (.force 49 13 (.fork 17 1 29))),
    (0x200202002a882, .force 20 23 (.force 4 36 (.fork 38 51 55)))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6001602018_8100100000d044,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6001602018_8100100000d440,
     True.intro⟩

public theorem win_206680001_a000018028002 : Winning 26 0x206680001 0xa000018028002 :=
  nodePacked 39 2 false
    [(0x7ff07f7c01907ff4, .force 16 31 (.force 48 32 (.fork 18 3 30))),
    (0x40040008, .force 23 20 (.force 7 55 (.force 37 52 (.force 53 5 (.force 63 42 (.force 48 58 (.fork 16 31 32))))))),
    (0x80008001a0010000, .force 20 23 (.force 60 40 (.force 3 41 (.fork 18 30 48))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1406610008_d000081041004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1406610008_7000081041004,
     True.intro⟩

public theorem win_206680001_a008018020002 : Winning 26 0x206680001 0xa008018020002 :=
  nodePacked 15 2 false
    [(0xfff4ff0c61947ffc, .force 48 37 (.fork 16 31 32)),
    (0x7180010000, .force 42 63 (.fork 10 5 58))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206688001_b008018020002,
     True.intro⟩

public theorem win_206680001_b000018020002 : Winning 26 0x206680001 0xb000018020002 :=
  nodePacked 50 2 false
    [(0x4cc0040000000404, .force 20 23 (.force 60 40 (.force 41 3 (.force 30 18 (.fork 45 15 37))))),
    (0x3330fb7de1957bf8, .force 42 63 (.force 58 10 (.fork 62 2 54))),
    (0x8000000000000000, .force 18 30 (.force 14 38 (.force 2 34 (.force 10 6 (.fork 42 58 62)))))]
    [15, 39] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_6000601482_801000000080404d,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_6000601482_1008000080404d,
     True.intro⟩

public theorem win_206680001_e000018020002 : Winning 26 0x206680001 0xe000018020002 :=
  nodePacked 48 2 false
    [(0xfff0ff7c61947ffc, .fork 16 31 32),
    (0x8180010000, .force 15 37 (.fork 18 3 30))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6000601281_1800800000e022,
     True.intro⟩

public theorem win_206809008_2220a0002800 : Winning 26 0x206809008 0x2220a0002800 :=
  nodePacked 61 0 false
    [(0xdffeddcd007b47f7, .force 48 18 (.fork 24 27 36)),
    (0x1001009040000, .force 6 9 (.force 38 51 (.force 22 54 (.force 21 20 (.force 4 55 (.force 5 7 (.fork 0 8 10)))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006800204201_120002b022,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006800204201_200120000b022,
     True.intro⟩

public theorem win_206809008_2000222080002800 : Winning 26 0x206809008 0x2000222080002800 :=
  nodePacked 29 0 false
    [(0x5fff95dd595f47f5, .fork 63 43 46),
    (0x8000480000000002, .force 21 17 (.force 18 48 (.fork 22 20 30)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226809008_2000222080202800,
     True.intro⟩

public theorem win_206818800_8021080008040008 : Winning 26 0x206818800 0x8021080008040008 :=
  nodePacked 58 0 false
    [(0x70def1fdf17a72f7, .force 42 10 (.force 59 8 (.fork 56 41 57))),
    (0xa00040000000500, .force 21 31 (.force 17 29 (.force 41 56 (.fork 1 49 61)))),
    (0x100020000000000, .force 21 31 (.force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.force 51 38 (.force 0 34 (.fork 10 5 42))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206818800_8401080008040008 : Winning 26 0x206818800 0x8401080008040008 :=
  nodePacked 53 0 false
    [(0x7aded5dd715a77d7, .force 21 31 (.force 37 5 (.fork 41 45 56))),
    (0x80200020, .force 41 56 (.force 37 45 (.force 49 13 (.fork 57 9 61)))),
    (0x2000000000, .force 41 56 (.force 57 9 (.force 21 31 (.fork 61 1 49)))),
    (0x100220000000000, .force 21 31 (.force 37 5 (.force 49 13 (.fork 17 1 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206c11000_8021080001040008 : Winning 26 0x206c11000 0x8021080001040008 :=
  nodePacked 58 0 false
    [(0x7bdef7fd780aeff7, .fork 21 20 31),
    (0x80300000, .force 38 51 (.force 50 14 (.fork 54 6 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206c11000_8401080001040008 : Winning 26 0x206c11000 0x8401080001040008 :=
  nodePacked 53 0 false
    [(0x7bdef7fd780aeff7, .fork 21 20 31),
    (0x80300000, .force 51 38 (.force 28 19 (.force 60 44 (.force 57 54 (.force 49 61 (.force 37 13 (.fork 41 9 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206c18000_8021080080040008 : Winning 26 0x206c18000 0x8021080080040008 :=
  nodePacked 58 0 false
    [(0x73def7fd602277f7, .force 24 27 (.fork 28 19 20)),
    (0x800000019180800, .force 42 10 (.force 62 2 (.force 50 54 (.force 14 38 (.force 30 46 (.force 45 60 (.force 37 41 (.fork 13 12 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206c18000_8401080080040008 : Winning 26 0x206c18000 0x8401080080040008 :=
  nodePacked 53 0 false
    [(0x7bd6f7f568027ff7, .force 28 19 (.fork 20 21 24)),
    (0x8000811080000, .force 21 20 (.force 37 5 (.force 49 13 (.fork 17 1 29)))),
    (0x300000, .force 28 19 (.force 27 24 (.force 51 39 (.force 12 38 (.force 13 14 (.force 37 49 (.force 60 44 (.fork 45 30 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_207420001_1060008240008 : Winning 26 0x207420001 0x1060008240008 :=
  nodePacked 40 1 false
    [(0xceeef8fde080fff4, .force 20 60 (.fork 28 16 19)),
    (0x2000000010190000, .force 1 49 (.force 8 56 (.force 12 4 (.fork 51 34 38)))),
    (0x110000000000000, .force 28 19 (.fork 20 16 60))]
    [1, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406540001_1044041201010,
     moveForcesPacked 8 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406540005_d044041201000),
     True.intro⟩

public theorem win_207602000_1000008061048 : Winning 26 0x207602000 0x1000008061048 :=
  nodePacked 9 0 false
    [(0xfffefffd6000cdb7, .force 16 31 (.fork 20 23 28)),
    (0x80910000, .force 19 28 (.force 41 57 (.fork 1 5 61))),
    (0x10080000, .force 16 31 (.force 23 20 (.force 41 57 (.fork 1 5 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_207602000_1000008061208 : Winning 26 0x207602000 0x1000008061208 :=
  nodePacked 6 0 false
    [(0xfffefffd6000cdb7, .force 16 31 (.fork 20 23 28)),
    (0x80910000, .force 19 28 (.force 37 49 (.force 7 52 (.fork 5 4 53)))),
    (0x10080000, .force 16 31 (.force 23 20 (.force 37 49 (.force 7 52 (.fork 5 4 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409808_82220040000c0 : Winning 26 0x208409808 0x82220040000c0 :=
  nodePacked 0 1 false
    [(0x200006, .force 48 18 (.force 24 36 (.force 16 32 (.force 28 20 (.force 19 25 (.force 23 31 (.fork 43 59 63))))))),
    (0x110, .force 5 10 (.force 2 1 (.force 42 62 (.force 43 59 (.fork 63 21 23))))),
    (0x17f7d1ddf31f6620, .force 4 8 (.force 2 1 (.force 42 62 (.force 43 59 (.fork 63 21 23))))),
    (0xe8000c0000800000, .force 1 2 (.force 4 8 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409808_8222004000280 : Winning 26 0x208409808 0x8222004000280 :=
  nodePacked 25 0 false
    [(0x7777d5dd61376577, .force 19 28 (.force 43 59 (.fork 23 31 63))),
    (0x90880000, .force 14 13 (.force 59 43 (.force 42 8 (.force 2 62 (.force 10 6 (.fork 0 1 5)))))),
    (0x8880080000000000, .force 18 48 (.force 19 28 (.force 23 31 (.force 21 20 (.fork 17 16 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a40a800_8222000201002 : Winning 26 0x20a40a800 0x8222000201002 :=
  nodePacked 61 0 false
    [(0xdfd6ddcdb09b4755, .force 3 7 (.force 26 24 (.fork 18 30 48))),
    (0x1001045040088, .force 19 28 (.force 59 43 (.force 42 8 (.force 31 23 (.force 63 47 (.fork 62 2 60))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2018415040_10000000a7200008,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2018415040_1000000087220008,
     True.intro⟩

public theorem win_20a40a800_8222000201020 : Winning 26 0x20a40a800 0x8222000201020 :=
  nodePacked 53 0 false
    [(0xdfd6ddcdb09b4755, .force 26 24 (.force 18 30 (.fork 3 7 48))),
    (0x88, .force 26 24 (.force 59 43 (.force 42 8 (.force 58 10 (.force 19 28 (.force 31 23 (.fork 63 47 48))))))),
    (0x1001045040000, .force 19 28 (.force 43 59 (.force 3 7 (.fork 23 31 63))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2018425040_10000000a7200008,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2018425040_1000000027210008,
     True.intro⟩

public theorem win_20a40a800_28222000201000 : Winning 26 0x20a40a800 0x28222000201000 :=
  nodePacked 5 0 false
    [(0x8000040400020711, .force 26 24 (.force 3 7 (.fork 18 30 48))),
    (0x5fd7d9d9f59d40cc, .force 10 0 (.fork 9 1 8)),
    (0x2000000000000000, .force 1 9 (.force 3 7 (.fork 0 2 10)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a40a820_28222000201002,
     True.intro⟩

public theorem win_20a40a800_2008222000201000 : Winning 26 0x20a40a800 0x2008222000201000 :=
  nodePacked 1 0 false
    [(0x68d, .force 17 49 (.force 19 28 (.force 18 16 (.fork 26 24 30)))),
    (0xdff7ddddf59f4150, .force 5 9 (.force 3 7 (.fork 0 2 10)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a40a802_2008222000201020,
     True.intro⟩

public theorem win_20a808300_8021080000040408 : Winning 26 0x20a808300 0x8021080000040408 :=
  nodePacked 58 0 false
    [(0x60def0fdf53b78f7, .force 57 41 (.fork 59 42 56)),
    (0x1b00070000400000, .force 51 39 (.force 12 38 (.force 13 14 (.force 1 5 (.fork 49 17 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a808300_8401080000040408 : Winning 26 0x20a808300 0x8401080000040408 :=
  nodePacked 53 0 false
    [(0x70ded1dd610378d7, .force 19 31 (.force 41 57 (.force 37 45 (.force 21 5 (.fork 22 20 28))))),
    (0x2004000020, .force 42 59 (.force 57 41 (.force 49 61 (.force 17 1 (.force 21 29 (.force 19 31 (.fork 22 20 28))))))),
    (0xb00260090780000, .force 26 24 (.force 51 39 (.force 12 38 (.force 13 14 (.force 1 5 (.fork 49 17 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c038008_b000d00000001 : Winning 26 0x20c038008 0xb000d00000001 :=
  nodePacked 50 1 false
    [(0xfff0fff073507ff6, .force 19 18 (.fork 31 21 23)),
    (0x80ac0000, .force 11 7 (.force 41 56 (.force 45 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210609800_1101222004000000 : Winning 26 0x210609800 0x1101222004000000 :=
  nodePacked 52 0 false
    [(0x6eee1ddd099067ff, .force 25 19 (.force 29 17 (.force 31 30 (.fork 63 46 47)))),
    (0x8000c000e20f0000, .force 23 20 (.force 7 3 (.force 55 39 (.force 38 4 (.fork 54 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_212210009_b000800420002 : Winning 26 0x212210009 0xb000800420002 :=
  nodePacked 50 2 false
    [(0xfff0fff5608cfff4, .force 24 20 (.fork 26 27 31)),
    (0x1100000, .force 31 26 (.force 30 29 (.force 63 42 (.force 15 47 (.force 45 60 (.force 37 41 (.fork 5 10 53))))))),
    (0x8c000000, .force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_212210009_b0800000a0002 : Winning 26 0x212210009 0xb0800000a0002 :=
  nodePacked 50 2 false
    [(0xfff0f7fd60c4fff4, .force 24 20 (.fork 26 27 31)),
    (0x1100000, .force 31 26 (.force 29 30 (.force 63 42 (.force 12 46 (.force 60 44 (.force 9 6 (.fork 41 22 57))))))),
    (0x8c000000, .force 20 24 (.force 60 40 (.fork 22 23 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_214201009_1000222000410080 : Winning 26 0x214201009 0x1000222000410080 :=
  nodePacked 52 1 false
    [(0xefeeddcdaa8a6e66, .force 4 8 (.force 36 20 (.fork 48 18 24))),
    (0x1001001140110, .force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1004001202089_a00200e008010,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1004001202089_200a00e008010,
     True.intro⟩

public theorem win_214201009_1000222000418000 : Winning 26 0x214201009 0x1000222000418000 :=
  nodePacked 30 1 false
    [(0x6fef99dd0b9e6f76, .force 29 31 (.fork 63 42 46)),
    (0x80004400a0000000, .force 2 1 (.force 6 9 (.force 18 48 (.force 50 34 (.fork 14 10 38)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_254201009_1000222000418080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_254201009_1010222000418000,
     True.intro⟩

public theorem win_214201009_1000222040410000 : Winning 26 0x214201009 0x1000222040410000 :=
  nodePacked 15 1 false
    [(0x6befd9ddab9e6b56, .force 10 5 (.fork 42 58 63)),
    (0x8410040000000420, .force 7 11 (.force 14 13 (.force 38 50 (.fork 4 8 55))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214209009_1000222040410080,
     True.intro⟩

public theorem win_214201009_1010222000410000 : Winning 26 0x214201009 0x1010222000410000 :=
  nodePacked 7 1 false
    [(0xeeeeddddab9e6c06, .force 4 8 (.fork 6 5 9)),
    (0x40000350, .force 15 11 (.force 10 5 (.fork 42 58 63))),
    (0x100000000000020, .force 48 18 (.force 8 4 (.force 9 6 (.fork 11 10 15))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201089_1010222000418000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201089_1011222000410000,
     True.intro⟩

public theorem win_214201081_1010222000410000 : Winning 26 0x214201081 0x1010222000410000 :=
  nodePacked 3 1 false
    [(0xeeeeddddab9e6c06, .force 4 8 (.fork 6 5 9)),
    (0x40000350, .force 15 11 (.force 10 5 (.fork 42 58 63))),
    (0x100000000000020, .force 48 18 (.force 8 4 (.force 9 6 (.fork 11 10 15))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201089_1010222000418000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201089_1011222000410000,
     True.intro⟩

public theorem win_214201088_1010222000408000 : Winning 26 0x214201088 0x1010222000408000 :=
  nodePacked 30 0 false
    [(0xefeedddd0b9a6f77, .force 48 18 (.fork 31 16 29)),
    (0xa0050000, .force 6 9 (.force 4 5 (.force 0 8 (.force 38 55 (.force 14 50 (.fork 2 1 10))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_254201088_1011222000408000,
     True.intro⟩

public theorem win_214201088_1011222000400000 : Winning 26 0x214201088 0x1011222000400000 :=
  nodePacked 56 0 false
    [(0x8000c001e0010001, .force 15 11 (.force 6 9 (.force 4 5 (.force 38 55 (.fork 14 13 50))))),
    (0x6eee1ddc0b9e6776, .force 31 16 (.force 29 30 (.force 15 11 (.fork 63 46 47)))),
    (0x800, .force 16 31 (.force 6 9 (.force 24 20 (.force 4 5 (.fork 8 0 40)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_100c001224008_800200e00b000,
     True.intro⟩

public theorem win_214209008_1000222040400080 : Winning 26 0x214209008 0x1000222040400080 :=
  nodePacked 52 0 false
    [(0xefeeddcd2a8a6f77, .force 16 31 (.force 48 18 (.fork 24 20 36))),
    (0x1001081150000, .force 14 13 (.force 6 9 (.force 10 2 (.force 42 58 (.fork 0 5 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214311000_1000083040009 : Winning 26 0x214311000 0x1000083040009 :=
  nodePacked 38 1 false
    [(0x90009000000010, .force 14 50 (.force 15 13 (.force 22 23 (.force 6 54 (.force 2 10 (.force 62 42 (.force 30 46 (.fork 60 44 45)))))))),
    (0x8040080008c000e0, .force 4 55 (.force 44 60 (.force 41 35 (.force 37 45 (.fork 36 39 52))))),
    (0x7f2ef70d6002ef00, .force 4 55 (.force 22 23 (.force 6 54 (.force 52 36 (.fork 7 5 37))))),
    (0x80000, .force 4 55 (.force 36 52 (.force 37 39 (.force 41 45 (.fork 44 35 60))))),
    (0x2000000000, .force 4 55 (.force 22 23 (.force 6 54 (.force 44 60 (.force 35 41 (.force 32 34 (.fork 36 40 52)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2482c88000_800001c02000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2482c88000_800001c02000b,
     True.intro⟩

public theorem win_214409001_1011020080040008 : Winning 26 0x214409001 0x1011020080040008 :=
  nodePacked 56 1 false
    [(0xeeeef0ed60a36ee6, .force 8 4 (.force 24 40 (.fork 25 19 27))),
    (0xd100b180110, .force 14 13 (.force 10 5 (.force 6 2 (.fork 38 50 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214409001_1101020080040008 : Winning 26 0x214409001 0x1101020080040008 :=
  nodePacked 52 1 false
    [(0xeeeefddd6bbb6a06, .force 5 10 (.force 7 37 (.fork 4 6 8))),
    (0x20000005f0, .force 14 13 (.force 38 50 (.fork 25 19 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_216003002_2000222020200020 : Winning 26 0x216003002 0x2000222020200020 :=
  nodePacked 53 0 false
    [(0xdfd3dd9dc9df0fdd, .force 38 51 (.fork 14 15 50)),
    (0xc00400000c000, .force 24 27 (.force 16 20 (.force 17 49 (.fork 19 18 22))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200081_10222000410008 : Winning 26 0x216200081 0x10222000410008 :=
  nodePacked 60 1 false
    [(0xcfe7cd99c99ccf76, .force 17 29 (.force 51 34 (.fork 12 38 44))),
    (0x2008104420023000, .force 24 27 (.force 40 20 (.force 8 56 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200081_1010222000410000 : Winning 26 0x216200081 0x1010222000410000 :=
  nodePacked 3 1 false
    [(0x6aeed9dde99e7356, .force 15 11 (.force 10 5 (.fork 42 58 63))),
    (0x8500040000000c20, .force 48 18 (.force 17 29 (.fork 1 2 49)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200089_1010222000418000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200089_1011222000410000,
     True.intro⟩

public theorem win_216200088_1010222000408000 : Winning 26 0x216200088 0x1010222000408000 :=
  nodePacked 30 0 false
    [(0xeeeedddd099d7f77, .fork 29 17 31),
    (0x100000020020000, .force 48 18 (.force 16 31 (.fork 24 20 27))),
    (0x80000000, .force 17 29 (.force 24 27 (.force 16 20 (.fork 18 19 48))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_256200088_1011222000408000,
     True.intro⟩

public theorem win_216200088_1011222000400000 : Winning 26 0x216200088 0x1011222000400000 :=
  nodePacked 56 0 false
    [(0xeeeedddd608e7777, .force 15 11 (.force 16 31 (.fork 24 20 27))),
    (0x89110800, .force 17 29 (.force 1 49 (.force 0 2 (.force 51 34 (.force 12 38 (.force 4 8 (.fork 6 5 9)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_100140a002009_800e00400d000,
     True.intro⟩

public theorem win_216208008_8222000410080 : Winning 26 0x216208008 0x8222000410080 :=
  nodePacked 52 0 false
    [(0xeee6cdcde0906f77, .force 24 27 (.force 48 18 (.force 60 56 (.fork 12 36 44)))),
    (0x11001010090c1000, .force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63))))),
    (0x1000000000000, .force 29 17 (.force 27 24 (.force 31 30 (.force 63 47 (.fork 23 19 43)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006008024009_804800004b004,
     True.intro⟩

public theorem win_216208008_1000222000410080 : Winning 26 0x216208008 0x1000222000410080 :=
  nodePacked 52 0 false
    [(0xef60dd0de01a2f77, .force 27 24 (.force 51 39 (.force 38 12 (.force 50 14 (.fork 48 18 49))))),
    (0x2000000001000, .force 29 17 (.force 27 24 (.force 31 30 (.force 63 47 (.fork 23 19 43))))),
    (0x8d00d009844000, .force 17 29 (.force 1 49 (.force 0 2 (.force 42 63 (.fork 10 5 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216208008_1000222040400080 : Winning 26 0x216208008 0x1000222040400080 :=
  nodePacked 52 0 false
    [(0xefefdddd208e7f77, .force 24 27 (.fork 16 20 31)),
    (0x89110000, .force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
