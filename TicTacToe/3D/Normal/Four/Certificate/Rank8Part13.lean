module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2084700011_1b8d0000 : Winning 25 0x2084700011 0x1b8d0000 :=
  nodePacked 17 1 false
    [(0xffefffcf6000ff6e, .fork 52 7 36),
    (0x10001000000080, .force 5 53 (.fork 15 10 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084829008_1800022680080 : Winning 25 0x2084829008 0x1800022680080 :=
  nodePacked 28 0 false
    [(0xadf00d9509150d15, .force 13 14 (.force 60 44 (.force 45 30 (.force 33 41 (.force 1 49 (.fork 9 5 6)))))),
    (0x200400240000262, .force 14 13 (.force 38 50 (.force 36 39 (.force 43 63 (.force 44 60 (.force 40 32 (.fork 41 35 42))))))),
    (0x4000006000, .force 43 63 (.force 6 9 (.force 60 44 (.force 45 30 (.force 41 33 (.force 40 42 (.force 0 20 (.force 56 11 (.fork 8 4 24))))))))),
    (0x5000120800000000, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.force 0 34 (.force 10 5 (.fork 2 1 6))))))),
    (0xe200000000000, .force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.force 11 8 (.force 41 56 (.force 42 58 (.fork 43 40 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2086620800_200200d8021 : Winning 25 0x2086620800 0x200200d8021 :=
  nodePacked 10 1 false
    [(0xf3fef9de599070de, .force 42 58 (.fork 8 9 59)),
    (0x800000000000300, .force 42 58 (.force 7 52 (.force 2 62 (.force 6 14 (.force 13 49 (.force 23 20 (.force 39 55 (.fork 38 36 54)))))))),
    (0x400000000000000, .force 8 9 (.force 59 42 (.fork 27 24 43)))]
    [32, 42, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2086620c00_201200d8021,
     moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2486744484_14044051818061)))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2086620c00_10200200d8021,
     True.intro⟩

public theorem win_2086620800_201200d8001 : Winning 25 0x2086620800 0x201200d8001 :=
  nodePacked 48 1 false
    [(0xff66fd4e5000634e, .force 20 23 (.force 24 27 (.force 52 7 (.fork 36 4 12)))),
    (0x90008000900090, .force 49 13 (.force 24 27 (.force 51 50 (.fork 12 36 38)))),
    (0x8001009001400, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100200800940b_28000004212224,
     True.intro⟩

public theorem win_2086620800_10200200d8001 : Winning 25 0x2086620800 0x10200200d8001 :=
  nodePacked 32 1 false
    [(0xf3fe79dc599070d6, .force 42 47 (.force 8 59 (.fork 10 9 58))),
    (0x800840000000500, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0x400000000000200, .force 42 47 (.force 59 8 (.fork 27 24 43)))]
    [3, 5, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_10200200d8009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_10200200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_10202200d8001,
     True.intro⟩

public theorem win_2086620800_1000000200d8021 : Winning 25 0x2086620800 0x1000000200d8021 :=
  nodePacked 10 1 false
    [(0xf0fefbde599070de, .force 42 58 (.fork 8 9 59)),
    (0x300, .force 7 52 (.force 13 49 (.force 23 20 (.force 39 55 (.force 42 58 (.force 2 62 (.force 6 14 (.fork 38 36 54)))))))),
    (0xc00040000000000, .force 9 8 (.force 49 13 (.force 1 33 (.fork 41 57 61)))),
    (0x200000000000000, .force 8 9 (.fork 42 58 59))]
    [32, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2086620c00_1000001200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2086620c00_1010000200d8021,
     True.intro⟩

public theorem win_2086620800_1000001200d8001 : Winning 25 0x2086620800 0x1000001200d8001 :=
  nodePacked 48 1 false
    [(0xfe66ff4e5000634e, .force 20 23 (.force 24 27 (.force 52 7 (.fork 36 4 12)))),
    (0x98009009900090, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x1400, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100200800940b_20008004212224,
     True.intro⟩

public theorem win_2086620800_1010000200d8001 : Winning 25 0x2086620800 0x1010000200d8001 :=
  nodePacked 32 1 false
    [(0xe0ee7bdc599070d6, .force 42 47 (.force 8 59 (.fork 10 9 58))),
    (0x1c00840000000100, .force 52 7 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x200000000000600, .force 5 53 (.force 42 47 (.force 59 8 (.fork 27 24 43))))]
    [3, 5, 33, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1010000200d8009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1010000200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1010002200d8001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1110000200d8001,
     True.intro⟩

public theorem win_2086808009_1800001681800 : Winning 25 0x2086808009 0x1800001681800 :=
  nodePacked 36 1 false
    [(0x2000000002726, .force 39 38 (.force 55 7 (.force 63 43 (.fork 51 27 59)))),
    (0xfff07fcf781740d0, .force 5 10 (.force 13 49 (.fork 1 2 9))),
    (0xc000000000000, .force 1 2 (.force 5 10 (.fork 13 9 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2086809008_b800000680800 : Winning 25 0x2086809008 0xb800000680800 :=
  nodePacked 50 0 false
    [(0xfff07f9f791707f7, .fork 14 13 38),
    (0x4000006000, .force 63 43 (.force 29 46 (.force 30 28 (.force 45 60 (.force 41 33 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088428408_27310020 : Winning 25 0x2088428408 0x27310020 :=
  nodePacked 28 0 false
    [(0xffefffdf408c7357, .fork 7 11 52),
    (0x10000000000880, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088428408_37210020 : Winning 25 0x2088428408 0x37210020 :=
  nodePacked 20 0 false
    [(0xffefffdf408c7357, .fork 7 11 52),
    (0x10000000000880, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088508408_17230020 : Winning 25 0x2088508408 0x17230020 :=
  nodePacked 29 0 false
    [(0xffefffdf40807357, .fork 7 11 52),
    (0x10000000040880, .force 19 23 (.fork 51 35 39))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8508408_172b0020,
     True.intro⟩

public theorem win_2088508408_37210020 : Winning 25 0x2088508408 0x37210020 :=
  nodePacked 17 0 false
    [(0xffefffdf408c7357, .fork 7 11 52),
    (0x10000000000880, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2090840409_d710020 : Winning 25 0x2090840409 0xd710020 :=
  nodePacked 25 1 false
    [(0x4003040200022006, .force 63 43 (.force 15 47 (.force 11 7 (.force 9 8 (.force 29 30 (.fork 12 6 46)))))),
    (0xbffcfbdd6008dbd0, .force 1 2 (.force 49 13 (.fork 33 17 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2092808408_45710020 : Winning 25 0x2092808408 0x45710020 :=
  nodePacked 18 0 false
    [(0x7fff77df280a7bd7, .fork 63 43 47),
    (0x8000880000000000, .force 27 19 (.force 39 51 (.fork 7 11 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2092809400_45710020 : Winning 25 0x2092809400 0x45710020 :=
  nodePacked 18 0 false
    [(0xfffdffdf280a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 27 19 (.fork 51 38 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_2094809008_1800022680080 : Winning 25 0x2094809008 0x1800022680080 :=
  nodePacked 17 0 false
    [(0xadf00d9509150d15, .force 13 14 (.force 60 44 (.force 45 30 (.force 33 41 (.force 1 49 (.fork 9 5 6)))))),
    (0x200400240000262, .force 14 13 (.force 38 50 (.force 36 39 (.force 43 63 (.force 44 60 (.force 40 32 (.fork 41 35 42))))))),
    (0x4000006000, .force 43 63 (.force 6 9 (.force 60 44 (.force 45 30 (.force 41 33 (.force 40 42 (.force 0 20 (.force 56 11 (.fork 8 4 24))))))))),
    (0x5000120800000000, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.force 0 34 (.force 10 5 (.fork 2 1 6))))))),
    (0xe200000000000, .force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.force 11 8 (.force 41 56 (.force 42 58 (.fork 43 40 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2094828008_1800022680080 : Winning 25 0x2094828008 0x1800022680080 :=
  nodePacked 12 0 false
    [(0xadf00d9509150d15, .force 13 14 (.force 60 44 (.force 45 30 (.force 33 41 (.force 1 49 (.fork 9 5 6)))))),
    (0x200400240000262, .force 14 13 (.force 38 50 (.force 36 39 (.force 43 63 (.force 44 60 (.force 40 32 (.fork 41 35 42))))))),
    (0x4000006000, .force 43 63 (.force 6 9 (.force 60 44 (.force 45 30 (.force 41 33 (.force 40 42 (.force 0 20 (.force 56 11 (.fork 8 4 24))))))))),
    (0x5000120800000000, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.force 0 34 (.force 10 5 (.fork 2 1 6))))))),
    (0xe200000000000, .force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.force 11 8 (.force 41 56 (.force 42 58 (.fork 43 40 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2094828008_1800022680800 : Winning 25 0x2094828008 0x1800022680800 :=
  nodePacked 51 0 false
    [(0x7776775f41157777, .force 39 27 (.force 55 7 (.fork 63 43 59))),
    (0x8880088008000080, .force 0 34 (.force 1 2 (.force 5 10 (.force 9 13 (.force 33 49 (.force 45 41 (.force 60 30 (.fork 12 6 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098408408_27310020 : Winning 25 0x2098408408 0x27310020 :=
  nodePacked 17 0 false
    [(0xffefffdf408c7357, .fork 7 11 52),
    (0x10000000000880, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098409400_27310020 : Winning 25 0x2098409400 0x27310020 :=
  nodePacked 17 0 false
    [(0xefffcddd008c6bd7, .force 60 44 (.force 41 3 (.fork 45 30 33))),
    (0x1000320240000008, .force 7 52 (.force 23 19 (.fork 39 51 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4809008_8001800002602080 : Winning 25 0x20a4809008 0x8001800002602080 :=
  nodePacked 0 1 false
    [(0x80104000000470, .force 1 2 (.force 19 27 (.force 30 28 (.force 45 60 (.force 33 41 (.force 17 49 (.fork 51 34 35))))))),
    (0x2000020800000202, .force 4 8 (.force 28 30 (.force 27 19 (.force 39 51 (.force 36 38 (.force 20 52 (.fork 60 40 44))))))),
    (0x84e0c87080f4004, .force 28 30 (.force 8 4 (.force 60 44 (.force 40 20 (.force 56 24 (.force 11 41 (.fork 9 6 10))))))),
    (0x5310611051100900, .force 19 27 (.force 2 1 (.force 51 35 (.force 34 17 (.force 50 18 (.force 14 38 (.fork 6 9 10)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a4809009_8021800002602080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a4809009_8401800002602080,
     True.intro⟩

public theorem win_20a8408408_72b0020 : Winning 25 0x20a8408408 0x72b0020 :=
  nodePacked 18 0 false
    [(0xffefffdf40807357, .fork 7 11 52),
    (0x10000000100880, .force 28 30 (.force 41 60 (.fork 33 45 48)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8448408_172b0020,
     True.intro⟩

public theorem win_20a8408408_17230020 : Winning 25 0x20a8408408 0x17230020 :=
  nodePacked 20 0 false
    [(0xffefffdf40807357, .fork 7 11 52),
    (0x10000000040880, .force 19 23 (.fork 51 35 39))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8508408_172b0020,
     True.intro⟩

public theorem win_20a8c40008_172b0000 : Winning 25 0x20a8c40008 0x172b0000 :=
  nodePacked 20 0 false
    [(0xeffecddd4000eff7, .force 41 60 (.fork 33 45 48)),
    (0x1001320200001000, .force 7 52 (.force 63 43 (.fork 15 11 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_21002ca001_b000e00000408 : Winning 25 0x21002ca001 0xb000e00000408 :=
  nodePacked 50 1 false
    [(0x2, .force 17 16 (.fork 42 47 63)),
    (0x7ff07bd0ffd15bf4, .fork 42 47 63),
    (0x8000840000000000, .force 17 16 (.force 29 25 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_50282c1001_800000d7410000,
     True.intro⟩

public theorem win_2102622004_300002005000b : Winning 25 0x2102622004 0x300002005000b :=
  nodePacked 33 4 false
    [(0xbff07bdcdd98dff0, .fork 42 47 62),
    (0x4000840000000000, .force 20 23 (.force 52 7 (.force 53 5 (.force 55 54 (.fork 4 36 38)))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2103780100_1101010811011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2103780100_1001001010811011,
     True.intro⟩

public theorem win_2102622004_300022001000b : Winning 25 0x2102622004 0x300022001000b :=
  nodePacked 18 4 false
    [(0xbff87bd8dd98dff0, .force 50 34 (.fork 42 47 62)),
    (0x4000840400000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2102662004_700022001000b,
     True.intro⟩

public theorem win_2102622004_700002001000b : Winning 25 0x2102622004 0x700002001000b :=
  nodePacked 51 4 false
    [(0xbff07bdcdd98dff0, .fork 42 47 62),
    (0x4000840000000000, .force 53 5 (.force 52 7 (.force 54 55 (.fork 38 6 12))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000224811009_152760000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000224811009_1427e0000,
     True.intro⟩

public theorem win_2102622004_7000020810003 : Winning 25 0x2102622004 0x7000020810003 :=
  nodePacked 51 3 false
    [(0xbff07bdedd1cdff8, .fork 42 47 62),
    (0x4000840000000000, .force 5 53 (.force 7 52 (.force 4 6 (.fork 38 12 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102622004_b00002001000b : Winning 25 0x2102622004 0xb00002001000b :=
  nodePacked 50 4 false
    [(0xbff07bd2dd90dff0, .force 18 34 (.fork 42 47 62)),
    (0x4000840c00000000, .force 19 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2912620004_900022009000b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2912620004_b00002009000b,
     True.intro⟩

public theorem win_2102622004_b000020810003 : Winning 25 0x2102622004 0xb000020810003 :=
  nodePacked 50 3 false
    [(0xbff07bdedd1cdff8, .fork 42 47 62),
    (0x4000840000000000, .force 5 53 (.force 7 52 (.force 6 4 (.force 14 10 (.fork 38 26 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102622008_7000020010007 : Winning 25 0x2102622008 0x7000020010007 :=
  nodePacked 51 4 false
    [(0xfff0ffd2cd90dff0, .fork 19 28 35),
    (0x810080000, .force 60 41 (.force 54 57 (.fork 38 6 12)))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000206811009_170760000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000206811009_1e0760000,
     True.intro⟩

public theorem win_2102622008_7000020010083 : Winning 25 0x2102622008 0x7000020010083 :=
  nodePacked 51 2 false
    [(0xfff0ffd6cd94df74, .fork 19 28 35),
    (0x810080000, .force 60 41 (.force 54 57 (.fork 38 6 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102622008_b000020010007 : Winning 25 0x2102622008 0xb000020010007 :=
  nodePacked 50 4 false
    [(0xefe0ed96cd940770, .force 28 19 (.force 60 41 (.force 12 44 (.force 7 52 (.fork 15 11 14))))),
    (0x10004000001080, .force 47 42 (.force 23 20 (.force 63 43 (.force 31 15 (.fork 19 27 28))))),
    (0x100012081008c800, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102622008_b000020010083 : Winning 25 0x2102622008 0xb000020010083 :=
  nodePacked 50 2 false
    [(0xe2008c0000900004, .force 28 19 (.force 53 5 (.force 60 41 (.force 12 44 (.force 6 9 (.force 38 54 (.fork 14 15 26))))))),
    (0xdd071dedd0cdf70, .force 60 41 (.force 42 47 (.force 62 2 (.force 63 61 (.fork 23 20 43))))),
    (0x1020020000000000, .force 20 23 (.force 42 47 (.force 2 62 (.force 18 34 (.force 26 30 (.force 14 38 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102781000_1011100010810001 : Winning 25 0x2102781000 0x1011100010810001 :=
  nodePacked 56 1 false
    [(0xc0cc0bdeed06cede, .force 42 47 (.force 49 13 (.force 59 8 (.force 57 58 (.fork 53 5 61))))),
    (0x2622000000002020, .force 29 17 (.force 51 38 (.force 42 47 (.force 59 8 (.fork 63 46 55))))),
    (0x800e40000000100, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2103780000_1001010811011 : Winning 25 0x2103780000 0x1001010811011 :=
  nodePacked 8 1 false
    [(0xe7fe6bceec06eeee, .fork 42 47 59),
    (0x800840000000000, .force 5 53 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 9 41)))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2103780100_1101010811011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2103780100_1001001010811011,
     True.intro⟩

public theorem win_2103780000_1001010811101 : Winning 25 0x2103780000 0x1001010811101 :=
  nodePacked 4 1 false
    [(0xeeceefceec06ee0e, .force 7 52 (.fork 5 6 53)),
    (0x1100000000000e0, .force 13 49 (.force 29 17 (.force 42 47 (.force 45 61 (.force 33 41 (.force 34 35 (.fork 38 46 55))))))),
    (0x20000000000000, .force 7 52 (.force 6 5 (.fork 38 54 55)))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2103780010_1101010811101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2103780010_1001001010811101,
     True.intro⟩

public theorem win_2103780000_1101010811001 : Winning 25 0x2103780000 0x1101010811001 :=
  nodePacked 60 1 false
    [(0xe0fe00ceec06eee6, .force 42 47 (.force 8 59 (.force 40 56 (.fork 41 3 43)))),
    (0xd00cf0000000008, .force 49 13 (.force 53 5 (.force 52 7 (.force 57 61 (.fork 54 51 55))))),
    (0x200200000000000, .force 26 27 (.force 41 3 (.force 56 11 (.force 8 40 (.fork 42 47 59)))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2080ea18000_8808880081080008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2080ea18000_8088880081080008,
     True.intro⟩

public theorem win_2103780000_1001001010811001 : Winning 25 0x2103780000 0x1001001010811001 :=
  nodePacked 44 1 false
    [(0xcee40b8acc04ceee, .force 29 17 (.force 47 42 (.force 45 46 (.fork 13 49 61)))),
    (0x200a604420022000, .force 42 47 (.force 8 59 (.force 26 27 (.force 10 58 (.force 11 9 (.fork 56 40 41)))))),
    (0x100840000000000, .force 52 7 (.force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))]
    [4, 8, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2912660000_900022009000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2912660000_900022009000d,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2912660000_b000220090009,
     True.intro⟩

public theorem win_2104628002_b020000810021 : Winning 25 0x2104628002 0xb020000810021 :=
  nodePacked 50 2 false
    [(0x840000000004, .force 14 38 (.force 12 13 (.force 30 18 (.force 29 25 (.fork 46 62 63))))),
    (0xbbb079defb1c7bd8, .force 42 47 (.force 58 10 (.fork 62 2 54))),
    (0x4440000000000400, .force 18 30 (.force 34 2 (.force 42 47 (.fork 38 14 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2104628002_b020400010021 : Winning 25 0x2104628002 0xb020400010021 :=
  nodePacked 50 2 false
    [(0x4440840000000404, .force 20 23 (.force 38 14 (.force 36 39 (.fork 4 52 55)))),
    (0xbbb079dafb9c7bd8, .force 42 47 (.force 58 10 (.fork 62 2 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_21062a8000_b008028010001 : Winning 25 0x21062a8000 0xb008028010001 :=
  nodePacked 50 1 false
    [(0xbff0735200807ffa, .force 42 47 (.force 22 28 (.force 2 62 (.fork 18 30 34)))),
    (0x40008c0cc1140004, .force 53 5 (.force 38 14 (.force 55 4 (.force 52 54 (.fork 22 7 28))))),
    (0x10400000, .force 42 47 (.force 58 10 (.force 54 62 (.force 8 59 (.force 53 5 (.force 55 52 (.fork 38 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106388000_9008018030001 : Winning 25 0x2106388000 0x9008018030001 :=
  nodePacked 34 1 false
    [(0xbf707352a1007f7a, .force 42 47 (.force 22 23 (.force 2 62 (.fork 18 30 50)))),
    (0x4084040040c40084, .force 49 13 (.force 53 5 (.force 57 61 (.force 33 35 (.fork 41 9 45))))),
    (0x880800000000, .force 22 23 (.force 7 52 (.force 30 18 (.force 60 45 (.fork 3 11 41)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506388000_b008018030001,
     True.intro⟩

public theorem win_2106388000_b008018010001 : Winning 25 0x2106388000 0xb008018010001 :=
  nodePacked 50 1 false
    [(0xbf707352a1007f7a, .force 22 23 (.force 42 47 (.force 2 62 (.fork 18 30 34)))),
    (0x4080080840c40084, .force 14 38 (.force 12 13 (.force 47 42 (.force 63 31 (.fork 29 17 46))))),
    (0x840400000000, .force 17 29 (.force 38 14 (.force 4 55 (.force 52 36 (.fork 22 7 23)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006004c02810_8000100100d0c8,
     True.intro⟩

public theorem win_2106608002_9060000030021 : Winning 25 0x2106608002 0x9060000030021 :=
  nodePacked 34 2 false
    [(0x4004040005004, .force 49 13 (.force 7 52 (.force 3 11 (.force 23 20 (.force 35 33 (.force 39 55 (.fork 43 47 63))))))),
    (0xfff0f09ab9980fd8, .force 18 30 (.force 13 49 (.force 50 2 (.fork 14 12 38)))),
    (0x42000, .force 19 28 (.force 24 27 (.force 23 20 (.force 7 52 (.force 3 11 (.force 43 63 (.force 35 33 (.fork 39 47 55))))))))]
    [40, 43, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506608002_9070000030021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506608002_90e0000030021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506608002_b060000030021,
     True.intro⟩

public theorem win_2106608002_9070000010021 : Winning 25 0x2106608002 0x9070000010021 :=
  nodePacked 43 2 false
    [(0xeff4f0d8d98c5fdc, .force 49 13 (.fork 17 29 33)),
    (0x1000000220002000, .force 20 23 (.force 27 24 (.force 11 59 (.fork 7 3 52)))),
    (0x400000000, .force 17 29 (.fork 49 13 33))]
    [17, 20, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14806601004_90e00000c0048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14806601004_90e0000880048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14806601004_d0e0000080048,
     True.intro⟩

public theorem win_2106608002_90e0000010021 : Winning 25 0x2106608002 0x90e0000010021 :=
  nodePacked 40 2 false
    [(0xfff0f0dcd99c5fdc, .force 17 29 (.fork 49 13 33)),
    (0x220002000, .force 36 44 (.force 52 7 (.fork 20 4 23))),
    (0x4000000000000, .force 49 13 (.fork 17 29 33))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2506608010_1001444000110021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2506608010_1011444000010021,
     True.intro⟩

public theorem win_2106608002_b060000010021 : Winning 25 0x2106608002 0xb060000010021 :=
  nodePacked 50 2 false
    [(0xff60f00af90c3f4c, .force 20 23 (.force 38 14 (.force 36 39 (.fork 4 52 55)))),
    (0x90009000900090, .force 14 38 (.force 12 13 (.force 30 18 (.force 46 62 (.fork 29 17 63))))),
    (0x4000004000, .force 30 18 (.force 28 19 (.force 17 29 (.force 20 23 (.force 60 45 (.force 44 12 (.force 52 7 (.fork 36 4 40)))))))),
    (0x400000000, .force 17 29 (.force 38 14 (.force 4 55 (.force 20 23 (.fork 36 39 52)))))]
    [17, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006004602804_6000004d0c8,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006004602804_e000004d088,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006004602804_7000004d088,
     True.intro⟩

public theorem win_2182421008_b400020090001 : Winning 25 0x2182421008 0xb400020090001 :=
  nodePacked 50 1 false
    [(0xedf0bdde5db4edb6, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 42 47 (.force 2 62 (.force 18 34 (.force 26 30 (.force 14 38 (.force 15 13 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182720000_b000030810001 : Winning 25 0x2182720000 0xb000030810001 :=
  nodePacked 50 1 false
    [(0xff00ff0e4c0cef4e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xd00090010010b0, .force 42 47 (.force 2 62 (.force 18 34 (.force 26 30 (.force 10 58 (.fork 14 6 38)))))),
    (0x20004000000000, .force 52 7 (.force 42 47 (.force 59 8 (.force 62 2 (.force 58 54 (.force 57 56 (.force 41 9 (.force 40 43 (.fork 36 4 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2186640000_8021000050090001 : Winning 25 0x2186640000 0x8021000050090001 :=
  nodePacked 58 1 false
    [(0x7bde7bde2092fbfe, .force 24 27 (.fork 42 10 47)),
    (0x840009000400, .force 20 23 (.force 49 13 (.force 52 7 (.force 17 29 (.force 33 1 (.force 35 34 (.force 36 4 (.force 44 40 (.fork 41 38 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2202401a01_1200044048088 : Winning 25 0x2202401a01 0x1200044048088 :=
  nodePacked 60 1 false
    [(0xeffedfddb9bb6066, .fork 8 4 10),
    (0x510, .fork 28 19 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_2202610801_1200044048088 : Winning 25 0x2202610801 0x1200044048088 :=
  nodePacked 60 1 false
    [(0xeffededdb90a7776, .fork 20 23 40),
    (0x10000900000, .force 49 13 (.fork 17 1 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2203401801_1200044048088 : Winning 25 0x2203401801 0x1200044048088 :=
  nodePacked 60 1 false
    [(0xeffecfdda8b36776, .fork 28 19 44),
    (0x100010080000, .force 40 20 (.fork 8 4 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_2204401025_1044400040448 : Winning 25 0x2204401025 0x1044400040448 :=
  nodePacked 46 1 false
    [(0x7b4eb309fb0b6202, .force 52 7 (.force 21 53 (.force 20 23 (.fork 4 8 36)))),
    (0x90089000908990, .force 41 45 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x8420000000200000, .force 4 8 (.force 52 7 (.force 20 36 (.force 45 41 (.force 44 47 (.fork 60 28 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2204401025_1444000040448 : Winning 25 0x2204401025 0x1444000040448 :=
  nodePacked 34 1 false
    [(0xa0008220a2002, .force 52 7 (.force 21 53 (.force 20 23 (.fork 4 8 36)))),
    (0xffd4bb91d991cb90, .force 17 51 (.force 49 1 (.force 25 13 (.fork 21 29 53)))),
    (0x20000000200000, .force 17 51 (.force 41 45 (.force 49 1 (.force 25 13 (.force 24 27 (.force 56 11 (.fork 8 4 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2204e88000_8021800080140008 : Winning 25 0x2204e88000 0x8021800080140008 :=
  nodePacked 58 0 false
    [(0x7bdc7fdd08005ff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000073032002, .force 7 52 (.force 55 39 (.force 10 42 (.force 4 38 (.fork 5 0 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2205820009_2000012750000 : Winning 25 0x2205820009 0x2000012750000 :=
  nodePacked 19 1 false
    [(0xfff5ffd1e800fff6, .fork 51 34 35),
    (0x8000c00000000, .force 41 45 (.force 11 56 (.fork 15 7 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22058a0001_b2710000 : Winning 25 0x22058a0001 0xb2710000 :=
  nodePacked 30 1 false
    [(0xeffedddd08047ffe, .force 15 48 (.fork 45 41 60)),
    (0x1001220000008000, .force 51 34 (.force 1 49 (.fork 3 2 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22058a0001_d2710000 : Winning 25 0x22058a0001 0xd2710000 :=
  nodePacked 29 1 false
    [(0xa000c0000000e, .force 41 45 (.force 56 11 (.force 8 40 (.force 12 4 (.fork 48 15 36))))),
    (0xfff5ffd10804fff0, .force 1 49 (.force 51 34 (.fork 3 2 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2206180009_8000008e68000 : Winning 25 0x2206180009 0x8000008e68000 :=
  nodePacked 39 1 false
    [(0x2267000000002226, .force 38 36 (.force 41 45 (.force 35 44 (.force 47 43 (.fork 32 34 42))))),
    (0xcd90dd5db1015dd0, .force 13 49 (.force 41 45 (.force 9 57 (.fork 1 2 5)))),
    (0x1000220040000000, .force 1 2 (.force 13 49 (.force 9 5 (.force 36 38 (.force 4 52 (.fork 12 6 8))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
