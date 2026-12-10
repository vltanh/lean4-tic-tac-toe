module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100080268400d_c064414040002 : Winning 23 0x100080268400d 0xc064414040002 :=
  nodePacked 46 4 false
    [(0x7af0b0b1c800a3f0, .force 23 20 (.force 29 17 (.fork 63 12 43))),
    (0x8002000220021000, .force 10 6 (.force 15 5 (.force 20 23 (.force 30 62 (.fork 60 40 45))))),
    (0x400000001910000, .force 10 6 (.force 29 17 (.force 12 63 (.fork 15 5 13))))]
    [10, 11, 40, 43, 56] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008200b_a102202620024,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008200b_a102202620084,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008200b_a102202720004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008200b_a102202e20004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_106482008200b_1a102202620004,
     True.intro⟩

public theorem win_100080268400d_10c024414040002 : Winning 23 0x100080268400d 0x10c024414040002 :=
  nodePacked 11 4 false
    [(0x3ef2f9b3e993b7f0, .fork 42 62 63),
    (0xc000000000000000, .force 10 6 (.fork 15 5 7))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080268480d_10c064414040002,
     True.intro⟩

public theorem win_1000802684809_10c024014040006 : Winning 23 0x1000802684809 0x10c024014040006 :=
  nodePacked 34 4 false
    [(0xfef2fdb0e992b7f0, .fork 32 16 33),
    (0x300010000, .force 63 42 (.fork 23 20 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000802684809_10c024414040002 : Winning 23 0x1000802684809 0x10c024414040002 :=
  nodePacked 2 4 false
    [(0x3ef2f9b3e993b7f0, .fork 42 62 63),
    (0xc000000000000000, .force 10 6 (.fork 15 5 7))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100080268480d_10c064414040002,
     True.intro⟩

public theorem win_1000808629201_80040070d4008 : Winning 23 0x1000808629201 0x80040070d4008 :=
  nodePacked 50 1 false
    [(0xfff2ffb7e08020c6, .force 8 4 (.fork 10 5 11)),
    (0x910, .force 5 10 (.force 53 37 (.fork 63 42 58))),
    (0x10000420, .force 20 23 (.force 4 8 (.force 52 36 (.fork 60 40 56))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_3068400089041_8017b02002008,
     True.intro⟩

public theorem win_1000808629201_80040071d0008 : Winning 23 0x1000808629201 0x80040071d0008 :=
  nodePacked 28 1 false
    [(0xfff4ff97e08000c6, .force 14 13 (.force 10 5 (.fork 8 4 11))),
    (0x2002000002d30, .force 60 44 (.force 30 45 (.force 29 31 (.fork 63 42 46))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000818629201_80040071d4008,
     True.intro⟩

public theorem win_100081a620012_801002109010d : Winning 23 0x100081a620012 0x801002109010d :=
  nodePacked 56 5 false
    [(0xeca6fee7c404fee0, .force 52 60 (.fork 20 23 36)),
    (0x240001000900000, .force 60 52 (.force 41 61 (.fork 44 12 38))),
    (0x1010000000000000, .force 20 23 (.force 41 61 (.fork 38 44 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100081a620012_10800002109010d : Winning 23 0x100081a620012 0x10800002109010d :=
  nodePacked 40 5 false
    [(0x5676ecb7c494fee0, .force 38 55 (.fork 41 44 61)),
    (0x2080124000000000, .force 20 23 (.force 49 33 (.force 52 36 (.fork 37 7 13)))),
    (0x8800000000000000, .force 41 61 (.fork 38 44 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_100081a620014_801002109010b : Winning 23 0x100081a620014 0x801002109010b :=
  nodePacked 56 5 false
    [(0xeca6fee7c404fee0, .force 52 60 (.fork 20 23 36)),
    (0x240001000900000, .force 60 52 (.force 44 12 (.fork 38 41 55))),
    (0x1010000000000000, .force 20 23 (.force 38 55 (.force 41 44 (.force 26 11 (.force 14 50 (.fork 6 10 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100081a620014_10800002109010b : Winning 23 0x100081a620014 0x10800002109010b :=
  nodePacked 40 5 false
    [(0x3e76e0b7c414fee0, .force 42 62 (.force 41 43 (.fork 38 44 55))),
    (0x80004000800000, .force 42 62 (.force 43 41 (.force 47 39 (.force 37 32 (.force 5 53 (.fork 7 6 52)))))),
    (0xc0001e0000000000, .force 23 20 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000850221103_80000074d0018 : Winning 23 0x1000850221103 0x80000074d0018 :=
  nodePacked 27 2 false
    [(0xcff6edb7a090eee4, .force 41 61 (.fork 44 38 60)),
    (0x2000024000000000, .force 60 44 (.force 29 31 (.fork 63 42 46))),
    (0x1000100000000000, .force 41 61 (.force 29 31 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000882428203_80200042d1808 : Winning 23 0x1000882428203 0x80200042d1808 :=
  nodePacked 56 2 false
    [(0xfef6fdf7799041d4, .fork 5 10 13),
    (0x2420, .force 49 33 (.force 60 52 (.force 63 47 (.force 61 62 (.fork 53 57 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000882428203_1080200042d1008 : Winning 23 0x1000882428203 0x1080200042d1008 :=
  nodePacked 11 2 false
    [(0xfed4fdd5799045d4, .force 13 5 (.fork 49 33 37)),
    (0x22002200002020, .force 47 63 (.force 43 39 (.force 59 27 (.fork 8 10 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000a06811009_80201884e8000 : Winning 23 0x1000a06811009 0x80201884e8000 :=
  nodePacked 39 1 false
    [(0x7ff6757471306ff6, .fork 43 47 63),
    (0x80000000000, .force 4 8 (.force 7 55 (.fork 6 5 9))),
    (0x800000000000, .force 63 43 (.force 8 4 (.fork 42 21 59))),
    (0x8000000000000000, .force 47 43 (.force 4 8 (.force 6 9 (.fork 7 5 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000a06811009_80000201884e8000 : Winning 23 0x1000a06811009 0x80000201884e8000 :=
  nodePacked 47 1 false
    [(0x7776750470306ff6, .force 36 24 (.force 38 51 (.fork 39 37 43))),
    (0x880083001000000, .force 2 1 (.force 6 9 (.force 14 10 (.fork 38 50 51)))),
    (0x8004000000000, .force 39 43 (.force 4 8 (.force 6 9 (.fork 7 5 55)))),
    (0x8000000000, .force 51 38 (.force 8 4 (.force 42 59 (.force 10 58 (.fork 9 6 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000a34110009_201036e8000 : Winning 23 0x1000a34110009 0x201036e8000 :=
  nodePacked 12 1 false
    [(0xcfbeecb4c8806db4, .force 9 6 (.fork 60 40 44)),
    (0x2040004000000040, .force 1 2 (.fork 60 40 44)),
    (0x1000110000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 63 46 (.fork 58 42 53)))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000a34111009_201036e8002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000a34111009_201036e8200,
     True.intro⟩

public theorem win_1000a34810009_201027e0002 : Winning 23 0x1000a34810009 0x201027e0002 :=
  nodePacked 61 2 false
    [(0x5dfe70d409007df4, .force 31 30 (.force 63 43 (.fork 15 37 47))),
    (0x20c0008000, .force 63 43 (.force 12 46 (.fork 60 44 62))),
    (0x80008d0000000000, .force 45 13 (.force 30 31 (.fork 15 37 60)))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1017010c00380_101010800010105d,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1017010c00380_101010800010105b,
     True.intro⟩

public theorem win_1000a34810009_201027e0200 : Winning 23 0x1000a34810009 0x201027e0200 :=
  nodePacked 57 1 false
    [(0x5dfe70d409007df4, .force 31 30 (.force 63 43 (.fork 15 37 47))),
    (0x8000c0008000, .force 63 43 (.force 53 58 (.force 12 46 (.force 61 49 (.fork 60 44 62))))),
    (0x2000000000, .force 63 43 (.force 53 58 (.force 12 46 (.force 60 44 (.fork 61 49 62))))),
    (0x50000000000, .force 31 30 (.force 15 37 (.force 47 63 (.force 7 11 (.fork 39 43 55))))),
    (0xa000080000000000, .force 1 2 (.force 30 31 (.force 15 37 (.force 60 45 (.force 51 54 (.force 39 27 (.fork 7 11 55)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1017010c00182_101010800010105d,
     True.intro⟩

public theorem win_1000a34810009_2000201027e0000 : Winning 23 0x1000a34810009 0x2000201027e0000 :=
  nodePacked 9 1 false
    [(0x5dbeb5b4c900edb4, .force 12 6 (.fork 63 43 46)),
    (0xa040484000001040, .force 1 2 (.force 5 13 (.fork 15 10 37)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000a34810209_2000201027e0002,
     True.intro⟩

public theorem win_1000b04409003_2008022400210128 : Winning 23 0x1000b04409003 0x2008022400210128 :=
  nodePacked 53 2 false
    [(0x8404000020000004, .force 24 36 (.force 25 27 (.force 28 19 (.force 60 44 (.fork 30 18 45))))),
    (0x5bd23dd00b906ed0, .force 30 18 (.force 63 58 (.force 31 47 (.fork 29 28 46)))),
    (0xc000d00e0000, .force 14 13 (.force 58 63 (.force 50 38 (.force 42 10 (.fork 62 2 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000c02684009_c024014040806 : Winning 23 0x1000c02684009 0xc024014040806 :=
  nodePacked 56 4 false
    [(0xfef2fdb0e992b7f0, .fork 32 16 33),
    (0x300010000, .force 20 23 (.fork 60 40 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000c02684009_10c024014040006 : Winning 23 0x1000c02684009 0x10c024014040006 :=
  nodePacked 11 4 false
    [(0xfef2fdb0e992b7f0, .fork 32 16 33),
    (0x300010000, .force 63 42 (.fork 23 20 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000c58221001_10080000074d0008 : Winning 23 0x1000c58221001 0x10080000074d0008 :=
  nodePacked 41 1 false
    [(0x6db6b9f30090eff6, .force 29 31 (.fork 63 42 46)),
    (0x80004400a0000000, .force 38 44 (.fork 4 8 55))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c58221001_10480000074d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c58221001_12080000074d0008,
     True.intro⟩

public theorem win_100180ae04008_c02e004108800 : Winning 23 0x100180ae04008 0xc02e004108800 :=
  nodePacked 56 0 false
    [(0xfef2dd05610737f7, .fork 19 28 31),
    (0x200090080000, .force 33 18 (.force 24 12 (.force 40 8 (.fork 32 34 44))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_20e101c001088_801e00248a040,
     True.intro⟩

public theorem win_100180ae04008_c02e204108000 : Winning 23 0x100180ae04008 0xc02e204108000 :=
  nodePacked 45 0 false
    [(0xfef2dd05610737f7, .fork 19 28 31),
    (0x90080000, .force 29 17 (.force 63 43 (.fork 12 24 46)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10ec041082008_a01200e448080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10ec041082008_1a01200e448000,
     True.intro⟩

public theorem win_100180ae04008_10c02e004108000 : Winning 23 0x100180ae04008 0x10c02e004108000 :=
  nodePacked 11 0 false
    [(0xfef2dd05610737f7, .fork 19 28 31),
    (0x200090080000, .force 33 18 (.fork 43 59 63))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100180ae04808_10c02e204108000,
     True.intro⟩

public theorem win_1002000603229_20024902108042 : Winning 23 0x1002000603229 0x20024902108042 :=
  nodePacked 44 2 false
    [(0xeeceed94ed8b4d14, .force 33 18 (.force 52 7 (.fork 60 28 56))),
    (0x110000000040080, .force 60 28 (.force 63 42 (.force 61 62 (.fork 29 45 46)))),
    (0x1000000010000000, .force 8 4 (.force 42 63 (.force 10 11 (.force 26 58 (.fork 18 30 33)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_10020022e1809_108020225410120,
     True.intro⟩

public theorem win_1002000603229_20124102108042 : Winning 23 0x1002000603229 0x20124102108042 :=
  nodePacked 35 2 false
    [(0xeececc86bc8f4c04, .force 8 4 (.force 52 7 (.force 56 60 (.fork 24 36 40)))),
    (0x110010040000110, .force 36 24 (.force 18 33 (.force 42 63 (.force 51 19 (.force 2 62 (.fork 34 17 50)))))),
    (0x1000200001000080, .force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.fork 18 30 33)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002800603229_20125102108042,
     True.intro⟩

public theorem win_1002000603229_8020024082108042 : Winning 23 0x1002000603229 0x8020024082108042 :=
  nodePacked 47 2 false
    [(0x7fde69967d8e4d94, .fork 32 16 42),
    (0x40100010000, .force 8 4 (.force 24 36 (.force 52 7 (.fork 56 40 60))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1044084001e09_8400820412408140,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1044084001e09_8400820402488140,
     True.intro⟩

public theorem win_1002000603229_8020024802108042 : Winning 23 0x1002000603229 0x8020024802108042 :=
  nodePacked 44 2 false
    [(0x6ece6d976d8f4d14, .force 52 7 (.fork 60 28 56)),
    (0x1110000000000080, .force 32 16 (.fork 36 24 40)),
    (0x10000000, .force 18 33 (.force 26 30 (.fork 16 31 32)))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_10020022e1809_8188020224410020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_10020022e1809_8908020224410020,
     True.intro⟩

public theorem win_1002000603229_8020124002108042 : Winning 23 0x1002000603229 0x8020124002108042 :=
  nodePacked 35 2 false
    [(0x7fde6d907d8a4d94, .force 33 18 (.fork 32 16 34)),
    (0x700050000, .force 8 4 (.force 52 7 (.force 56 60 (.fork 24 36 40))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002800603229_8020124082108042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002800603229_8020924002108042,
     True.intro⟩

public theorem win_1002000603229_8020824002108042 : Winning 23 0x1002000603229 0x8020824002108042 :=
  nodePacked 31 2 false
    [(0x7fde6d96798e4d94, .fork 16 26 32),
    (0x104010000, .force 24 36 (.force 8 4 (.force 52 7 (.fork 56 40 60))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_10020026d1401_1608040114020018,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_10020026d1401_1448040114020018,
     True.intro⟩

public theorem win_10020022e1808_108020224418020 : Winning 23 0x10020022e1808 0x108020224418020 :=
  nodePacked 0 1 false
    [(0xfef6fd5dd1906006, .force 8 4 (.fork 9 6 10)),
    (0x110, .force 2 1 (.force 34 50 (.force 42 63 (.force 38 46 (.fork 36 24 39))))),
    (0x6c0, .force 42 63 (.fork 8 4 59))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e1809_10802022c418020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e1809_108028224418020,
     True.intro⟩

public theorem win_10020022e1808_10802022c418000 : Winning 23 0x10020022e1808 0x10802022c418000 :=
  nodePacked 39 0 false
    [(0xfef6fd0dd09067f7, .fork 36 24 38),
    (0x5001000000, .force 5 53 (.force 13 49 (.fork 9 1 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e1808_108028224418000 : Winning 23 0x10020022e1808 0x108028224418000 :=
  nodePacked 27 0 false
    [(0x76f6755d011067f7, .force 23 31 (.fork 43 59 63)),
    (0x88008800d0800000, .force 5 53 (.force 9 6 (.fork 13 1 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e3008_a020224418020 : Winning 23 0x10020022e3008 0xa020224418020 :=
  nodePacked 0 1 false
    [(0x76f4f95dd1904606, .force 8 4 (.fork 42 59 63)),
    (0x110, .force 42 63 (.force 2 1 (.force 34 50 (.force 38 46 (.fork 36 24 39))))),
    (0x88000400000000c0, .force 4 8 (.force 36 24 (.fork 38 39 55)))]
    [11, 27, 39, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_a020224418820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_a02022c418020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_a028224418020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_10a020224418020,
     True.intro⟩

public theorem win_10020022e3008_a028224410020 : Winning 23 0x10020022e3008 0xa028224410020 :=
  nodePacked 0 1 false
    [(0x7674f95dd19046c6, .force 42 63 (.fork 8 4 59)),
    (0x8880040000000110, .force 2 1 (.force 6 9 (.fork 14 10 15))),
    (0x8000000, .force 15 14 (.force 42 63 (.fork 8 4 59)))]
    [11, 15, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_a028224410820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_a028224418020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020022e3009_10a028224410020,
     True.intro⟩

public theorem win_10020022e9008_8020224410821 : Winning 23 0x10020022e9008 0x8020224410821 :=
  nodePacked 56 1 false
    [(0xfef4fdddd99007d6, .fork 13 14 49),
    (0x2000000006000, .force 52 60 (.force 36 24 (.force 38 39 (.fork 4 20 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020022e9008_8020224412021 : Winning 23 0x10020022e9008 0x8020224412021 :=
  nodePacked 63 1 false
    [(0x2, .force 9 6 (.force 31 47 (.fork 23 27 43))),
    (0x5ef655dd511045d4, .force 31 47 (.fork 23 27 43)),
    (0x100080000800000, .force 11 7 (.force 47 31 (.force 42 32 (.force 8 59 (.fork 9 6 10))))),
    (0x800088000000, .force 23 43 (.force 36 24 (.force 39 38 (.fork 7 11 55))))]
    [9, 11, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1024b06201001_1108142401010108,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1024b06201001_1208142401010108,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1024b06201001_1008142411010108,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1024b06201001_1008142401110108,
     True.intro⟩

public theorem win_10020022e9008_8020224414021 : Winning 23 0x10020022e9008 0x8020224414021 :=
  nodePacked 38 1 false
    [(0xfef6fd0dd89027d6, .fork 36 24 39),
    (0x1000000, .force 39 36 (.force 55 4 (.fork 7 11 23))),
    (0x100000000000000, .force 11 7 (.fork 36 24 39))]
    [11, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10060022e9008_8020224414821,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10060022e9008_8021224414021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10060022e9008_8028224414021,
     True.intro⟩

public theorem win_10020022e9008_a020224410021 : Winning 23 0x10020022e9008 0xa020224410021 :=
  nodePacked 63 1 false
    [(0x7ef475dd511067d6, .force 31 47 (.fork 23 27 43)),
    (0x100080000800000, .force 11 7 (.force 47 31 (.force 42 32 (.force 8 59 (.fork 9 6 10))))),
    (0x800088000000, .force 23 43 (.force 36 24 (.force 39 38 (.fork 7 11 55))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1024b06201001_1208143400010108,
     True.intro⟩

public theorem win_1002002402a0b_10a02000c009024 : Winning 23 0x1002002402a0b 0x10a02000c009024 :=
  nodePacked 39 4 false
    [(0xfef4fd50e1b045d0, .force 16 32 (.force 18 33 (.fork 19 17 28))),
    (0xf100f0000, .force 7 52 (.force 23 55 (.force 63 43 (.fork 21 20 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002402a0b_10a028004009024 : Winning 23 0x1002002402a0b 0x10a028004009024 :=
  nodePacked 27 4 false
    [(0xf2f4f15ff1bf0090, .force 8 10 (.fork 59 42 43)),
    (0xc000c0000004540, .force 16 32 (.force 19 28 (.fork 18 17 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020024d5001_104c004114020008 : Winning 23 0x10020024d5001 0x104c004114020008 :=
  nodePacked 57 1 false
    [(0xa9b0ff9ee9b00ff6, .fork 13 15 49),
    (0x200000000a000, .force 4 8 (.force 36 24 (.fork 52 7 20)))]
    [58, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002840603228_1020b24002008042,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002840603228_1020724002008042,
     True.intro⟩

public theorem win_10020024d5001_120c004114020008 : Winning 23 0x10020024d5001 0x120c004114020008 :=
  nodePacked 54 1 false
    [(0xedb0ff9ee9b00ff6, .fork 13 15 49),
    (0x200000000a000, .force 4 8 (.force 36 24 (.fork 52 7 20)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002006c04a10_200000012094e8 : Winning 23 0x1002006c04a10 0x200000012094e8 :=
  nodePacked 0 1 false
    [(0xfcdefddff81f2106, .fork 41 56 57),
    (0x300020000000000, .force 49 13 (.fork 50 38 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020083c5001_1d7412000 : Winning 23 0x10020083c5001 0x1d7412000 :=
  nodePacked 29 1 false
    [(0x7ffebbde00828ffe, .fork 63 42 46),
    (0x8000440000000000, .force 3 33 (.force 2 1 (.fork 6 9 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200a2041c1_2000000100be28 : Winning 23 0x100200a2041c1 0x2000000100be28 :=
  nodePacked 1 2 false
    [(0x77defbdff4df0014, .fork 42 59 63),
    (0x8800040000000000, .force 22 52 (.force 23 20 (.fork 19 28 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200e204842_4000102b628 : Winning 23 0x100200e204842 0x4000102b628 :=
  nodePacked 0 2 false
    [(0xdefef9dff0dd0194, .fork 41 56 61),
    (0x2100020000000000, .fork 16 31 32)]
    [] (by decide +kernel)
    True.intro

public theorem win_10024026c4004_e00401402000b : Winning 23 0x10024026c4004 0xe00401402000b :=
  nodePacked 33 4 false
    [(0xbff06990e991bff0, .force 32 35 (.fork 42 47 62)),
    (0x4000960900000000, .force 5 53 (.force 7 52 (.fork 6 4 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100244e210008_800c0000810ca004 : Winning 23 0x100244e210008 0x800c0000810ca004 :=
  nodePacked 47 0 false
    [(0x1, .force 17 29 (.force 32 42 (.force 33 35 (.force 1 49 (.fork 41 45 61))))),
    (0x77727bda30d20ff2, .fork 32 0 42),
    (0x40000000000, .force 17 29 (.force 32 0 (.force 33 35 (.force 1 49 (.fork 41 45 61)))))]
    [12, 14, 32, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_8188000021090109,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_988000021090109,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_188100021090109,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_18800002109010d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_18800002109010b,
     True.intro⟩

public theorem win_100244e210008_800e0000810c8004 : Winning 23 0x100244e210008 0x800e0000810c8004 :=
  nodePacked 47 0 false
    [(0x1, .force 32 42 (.force 33 35 (.force 41 45 (.force 56 11 (.fork 60 22 52))))),
    (0x77707bda30d27ff2, .fork 32 0 42),
    (0x40000000000, .force 32 0 (.force 33 35 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))]
    [32, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_108100021090119,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_10800002109011d,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_101481a621000_10800002109011b,
     True.intro⟩

public theorem win_1002800603228_20124002148042 : Winning 23 0x1002800603228 0x20124002148042 :=
  nodePacked 0 2 false
    [(0x7fde69967d8a4d94, .force 42 63 (.fork 32 16 47)),
    (0x8000840180010000, .force 8 4 (.force 52 7 (.force 56 60 (.fork 24 36 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002800603228_1020124042008042 : Winning 23 0x1002800603228 0x1020124042008042 :=
  nodePacked 45 0 false
    [(0xef4ecd07bc0f4d05, .force 20 23 (.force 52 7 (.fork 36 4 24))),
    (0x90009001900090, .force 33 18 (.force 32 34 (.force 42 47 (.fork 0 16 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002800603228_1020324002008042 : Winning 23 0x1002800603228 0x1020324002008042 :=
  nodePacked 30 0 false
    [(0xefde0d95b99b4d95, .fork 18 26 33),
    (0x204040000, .force 20 23 (.force 52 7 (.fork 36 4 24)))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002840603228_1020724002008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002840603228_1020b24002008042,
     True.intro⟩

public theorem win_10028064140c0_180040080cb008 : Winning 23 0x10028064140c0 0x180040080cb008 :=
  nodePacked 39 0 false
    [(0x73e6731671320333, .force 47 43 (.force 42 32 (.fork 10 2 58))),
    (0x4008c0100000c04, .force 23 55 (.force 5 4 (.fork 21 20 31))),
    (0x8800000000800000, .force 31 21 (.force 2 10 (.force 42 62 (.fork 32 0 47)))),
    (0x80000000, .force 23 55 (.force 5 4 (.fork 21 20 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100281a620002_801002119000d : Winning 23 0x100281a620002 0x801002119000d :=
  nodePacked 60 4 false
    [(0xeee6fed7c484fe70, .fork 52 7 56),
    (0x10000000000080, .fork 49 13 33),
    (0x100, .force 56 52 (.fork 49 13 33))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_100624008140d_400848d04440002,
     True.intro⟩

public theorem win_100281a620002_100800002119000d : Winning 23 0x100281a620002 0x100800002119000d :=
  nodePacked 40 4 false
    [(0xedb4fed5c484dff0, .fork 49 13 33),
    (0x2000200002000, .force 15 26 (.force 53 5 (.force 63 58 (.force 47 31 (.force 39 43 (.force 36 38 (.fork 32 42 44)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101281a620002_104800002119000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101281a620002_120800002119000d,
     True.intro⟩

public theorem win_100281a620004_801002119000b : Winning 23 0x100281a620004 0x801002119000b :=
  nodePacked 60 4 false
    [(0xeee6fed7c484fe70, .fork 52 7 56),
    (0x10000000000080, .force 13 49 (.force 15 26 (.fork 12 14 44))),
    (0x100, .force 56 52 (.force 12 44 (.force 13 49 (.fork 15 14 26))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2040816c41001_d001041190018,
     True.intro⟩

public theorem win_100281a620004_100800002119000b : Winning 23 0x100281a620004 0x100800002119000b :=
  nodePacked 40 4 false
    [(0xdb67056c484fff0, .force 42 62 (.force 43 41 (.fork 47 32 39))),
    (0x40008e8100000000, .force 5 53 (.force 7 52 (.force 13 49 (.force 15 26 (.force 14 12 (.fork 6 4 10)))))),
    (0xa000000000000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 39 23 (.force 43 47 (.fork 42 41 62)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101281a620004_104800002119000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101281a620004_120800002119000b,
     True.intro⟩

public theorem win_1002988620800_80082008d8088 : Winning 23 0x1002988620800 0x80082008d8088 :=
  nodePacked 55 0 false
    [(0x8070004000000471, .force 43 59 (.force 25 29 (.force 26 24 (.force 41 56 (.fork 42 40 47))))),
    (0x7f06f71477107306, .force 53 5 (.force 54 52 (.fork 38 4 6)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym184 (by decide +kernel) (by decide +kernel) win_10a0058120109_1000100874d0800,
     True.intro⟩

public theorem win_1002c02e48000_800e000004184088 : Winning 23 0x1002c02e48000 0x800e000004184088 :=
  nodePacked 38 0 false
    [(0x7770cd90f9033f77, .force 33 32 (.fork 41 44 45)),
    (0x300000000, .force 39 36 (.force 47 43 (.force 46 42 (.fork 44 41 45)))),
    (0x800320000000000, .force 55 4 (.force 32 33 (.fork 42 46 47)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004006708320_1002002010817011,
     True.intro⟩

public theorem win_1002c02e48000_800e000104180088 : Winning 23 0x1002c02e48000 0x800e000104180088 :=
  nodePacked 38 0 false
    [(0x76600002f9037767, .force 39 36 (.force 47 43 (.force 44 41 (.fork 46 42 45)))),
    (0x9000000010, .force 6 54 (.force 5 53 (.force 10 0 (.force 2 14 (.fork 42 46 62))))),
    (0x110fb0000000800, .force 5 53 (.force 0 10 (.force 36 39 (.force 12 24 (.fork 4 8 55))))),
    (0x40000000000, .force 41 44 (.force 1 61 (.force 36 39 (.force 12 24 (.force 13 14 (.fork 5 9 53)))))),
    (0x800000000000000, .force 55 4 (.force 46 42 (.force 44 41 (.force 47 45 (.fork 39 36 43)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004006708320_1000002010817811,
     True.intro⟩

public theorem win_1002c02e48000_800e004004180088 : Winning 23 0x1002c02e48000 0x800e004004180088 :=
  nodePacked 14 0 false
    [(0x20000000010421, .force 13 12 (.force 29 17 (.force 33 32 (.fork 45 41 61)))),
    (0x5150fb90f9023b56, .force 5 53 (.force 0 10 (.fork 32 16 33))),
    (0x300000000, .force 5 53 (.force 10 0 (.force 13 12 (.force 1 9 (.force 6 2 (.force 29 17 (.fork 61 41 45))))))),
    (0x2600040000000000, .force 32 33 (.force 0 16 (.fork 5 10 53)))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e4c000_808e004004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c02e4c000_880e004004180088,
     True.intro⟩

end TicTacToe.Qubic
