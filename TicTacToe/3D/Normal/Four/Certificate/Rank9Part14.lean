module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2850e408000_8e46001000800 : Winning 24 0x2850e408000 0x8e46001000800 :=
  nodePacked 44 0 false
    [(0xeff70912e0b767f7, .force 28 19 (.fork 60 3 12)),
    (0x1000000800000008, .force 18 30 (.force 19 28 (.force 16 17 (.fork 31 21 23)))),
    (0x10081000, .force 18 30 (.force 33 35 (.fork 3 48 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2e058010008_810264e0000 : Winning 24 0x2e058010008 0x810264e0000 :=
  nodePacked 21 0 false
    [(0xff67f50f81007767, .force 55 4 (.force 7 23 (.fork 15 11 51))),
    (0x98000000908890, .force 1 61 (.force 0 2 (.force 32 48 (.fork 42 47 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2e058020008_810864d0000 : Winning 24 0x2e058020008 0x810864d0000 :=
  nodePacked 21 0 false
    [(0xdffdd50d2190fff5, .force 1 61 (.fork 33 45 49)),
    (0x2002200200000002, .force 15 51 (.force 7 11 (.fork 55 4 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_50486410008_10480000003e0001 : Winning 24 0x50486410008 0x10480000003e0001 :=
  nodePacked 57 1 false
    [(0xedb7f0fb7980fdf6, .fork 41 9 43),
    (0xa0000000200, .force 59 8 (.fork 58 10 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_50486410008_12080000003e0001 : Winning 24 0x50486410008 0x12080000003e0001 :=
  nodePacked 54 1 false
    [(0xedb7babb7980ffb6, .fork 38 6 46),
    (0x404000000040, .force 62 2 (.fork 58 10 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000202209601_8222002000022022 : Winning 24 0x1000202209601 0x8222002000022022 :=
  nodePacked 61 2 false
    [(0x5ddcffddfdd94994, .fork 3 6 18),
    (0x40048, .fork 8 4 11)]
    [] (by decide +kernel)
    True.intro

public theorem win_1000206111009_170e60000 : Winning 24 0x1000206111009 0x170e60000 :=
  nodePacked 31 1 false
    [(0xfffeffec0008eff6, .fork 24 27 36),
    (0x1009000000, .force 9 6 (.force 41 57 (.fork 37 15 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000206811009_170760000 : Winning 24 0x1000206811009 0x170760000 :=
  nodePacked 31 1 false
    [(0xfffeffec0008eff6, .fork 24 27 36),
    (0x1009000000, .force 63 43 (.fork 15 37 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000206811009_1e0760000 : Winning 24 0x1000206811009 0x1e0760000 :=
  nodePacked 28 1 false
    [(0xfffeffec0008eff6, .fork 24 27 36),
    (0x1009000000, .force 9 6 (.force 41 57 (.fork 37 15 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000221608009_10000000d4151000 : Winning 24 0x1000221608009 0x10000000d4151000 :=
  nodePacked 44 1 false
    [(0xa004002000006, .force 5 10 (.force 53 37 (.fork 63 42 58))),
    (0xeff4efbd08886ff0, .force 17 25 (.fork 1 2 49))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1001802a49001_800008d1b0008,
     True.intro⟩

public theorem win_1000221608009_10000000d4170000 : Winning 24 0x1000221608009 0x10000000d4170000 :=
  nodePacked 19 1 false
    [(0x6feebbed0a806fe6, .force 12 36 (.fork 63 42 46)),
    (0x10401000000010, .force 2 1 (.fork 42 62 63)),
    (0x8000040000000000, .force 7 11 (.force 37 52 (.fork 5 10 53)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000221688009_10000000d4171000,
     True.intro⟩

public theorem win_1000224111009_152e60000 : Winning 24 0x1000224111009 0x152e60000 :=
  nodePacked 19 1 false
    [(0xffeeffec8800eee6, .force 36 24 (.fork 4 8 52)),
    (0x10001001000110, .force 2 1 (.force 6 9 (.force 10 14 (.fork 15 5 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000224811009_1427e0000 : Winning 24 0x1000224811009 0x1427e0000 :=
  nodePacked 28 1 false
    [(0x7ffeb7fc8900eff6, .fork 63 43 46),
    (0x8000480000000000, .force 2 1 (.force 6 9 (.force 14 10 (.fork 15 13 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000224811009_152760000 : Winning 24 0x1000224811009 0x152760000 :=
  nodePacked 19 1 false
    [(0x7ffeb7fc8900eff6, .fork 63 43 46),
    (0x8000480000000000, .force 27 31 (.force 51 35 (.fork 15 37 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000242401481_1000222004008a08 : Winning 24 0x1000242401481 0x1000222004008a08 :=
  nodePacked 56 1 false
    [(0xeefedccdb8bf6066, .force 8 4 (.fork 24 36 40)),
    (0x11001000110, .force 32 16 (.force 34 35 (.fork 51 17 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000242403081_1000222024008808 : Winning 24 0x1000242403081 0x1000222024008808 :=
  nodePacked 56 1 false
    [(0xeefedccd98bf4666, .force 8 4 (.fork 24 36 40)),
    (0x11001000110, .force 32 16 (.force 34 35 (.fork 51 17 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400425809_10c024804040004 : Winning 24 0x1000400425809 0x10c024804040004 :=
  nodePacked 44 1 false
    [(0xfef2edb3fbb90772, .fork 15 7 13),
    (0xa080, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400425809_10c124004040004 : Winning 24 0x1000400425809 0x10c124004040004 :=
  nodePacked 35 1 false
    [(0xfef2edb0fbb8a7f2, .fork 32 16 33),
    (0x300010000, .fork 15 7 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_1000405788000_1048002088820001 : Winning 24 0x1000405788000 0x1048002088820001 :=
  nodePacked 57 1 false
    [(0xedb6ffdb60047ffe, .fork 28 16 25),
    (0x2010000, .force 18 30 (.force 50 2 (.force 14 38 (.fork 12 13 36)))),
    (0x10000000, .force 30 18 (.force 12 36 (.force 14 13 (.force 38 50 (.fork 46 42 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000405788000_1208002088820001 : Winning 24 0x1000405788000 0x1208002088820001 :=
  nodePacked 54 1 false
    [(0xedb6ffdb60047ffe, .fork 28 16 25),
    (0x12010000, .force 12 36 (.force 38 6 (.fork 14 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000406381008_1048020010430001 : Winning 24 0x1000406381008 0x1048020010430001 :=
  nodePacked 57 1 false
    [(0xedb6fdabe084efb6, .fork 24 27 36),
    (0x5009000000, .force 6 9 (.force 18 33 (.force 2 50 (.force 14 10 (.fork 15 13 37)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102a000223408_a00400b008023,
     True.intro⟩

public theorem win_1000406381008_1208020010430001 : Winning 24 0x1000406381008 0x1208020010430001 :=
  nodePacked 54 1 false
    [(0xedb6fdebe084eff6, .fork 24 27 36),
    (0x1009000000, .force 18 33 (.force 50 2 (.force 14 38 (.fork 15 13 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000408601418_1800d000048021 : Winning 24 0x1000408601418 0x1800d000048021 :=
  nodePacked 37 1 false
    [(0x6fe66c0b65036bc6, .force 23 20 (.force 19 31 (.force 28 25 (.fork 60 41 44)))),
    (0x92880000, .force 6 9 (.force 2 14 (.force 41 60 (.force 42 62 (.force 26 58 (.force 11 56 (.fork 43 40 59))))))),
    (0x9000930000100000, .force 6 9 (.force 2 14 (.force 42 62 (.force 26 58 (.force 31 16 (.force 19 23 (.fork 25 24 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040c415020_800d000068401 : Winning 24 0x100040c415020 0x800d000068401 :=
  nodePacked 37 1 false
    [(0xffd6ff0b73982bde, .fork 21 31 53),
    (0x20000080200000, .force 25 24 (.force 28 19 (.force 60 44 (.fork 52 7 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000414021089_180020024d2000 : Winning 24 0x1000414021089 0x180020024d2000 :=
  nodePacked 49 1 false
    [(0x200000006, .force 4 8 (.fork 6 5 9)),
    (0xffe4ffd9e9b0cf70, .fork 1 2 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_1000414021089_1a0020024d0000 : Winning 24 0x1000414021089 0x1a0020024d0000 :=
  nodePacked 13 1 false
    [(0xffe4ffdbe9b00776, .fork 15 11 14),
    (0xc800, .force 6 9 (.fork 4 5 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_100041420010d_800040082ca0002 : Winning 24 0x100041420010d 0x800040082ca0002 :=
  nodePacked 27 4 false
    [(0xf7f8fbf96111fef0, .fork 18 33 50),
    (0x4000000040000, .force 16 32 (.force 12 4 (.fork 24 20 36))),
    (0x2000000000000, .force 33 18 (.force 16 32 (.force 12 4 (.fork 24 20 36))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c20010d_800040282ca0002,
     True.intro⟩

public theorem win_100041420010d_800040202ca0002 : Winning 24 0x100041420010d 0x800040202ca0002 :=
  nodePacked 49 4 false
    [(0xf7fcfbf86114fef0, .fork 16 31 32),
    (0x10000, .force 18 50 (.force 15 37 (.force 10 5 (.fork 11 7 9)))),
    (0x108000000, .force 31 16 (.force 18 50 (.force 29 30 (.force 12 4 (.force 63 46 (.fork 15 37 47))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048e500408_a000211038021,
     True.intro⟩

public theorem win_1000416288008_8002808470001 : Winning 24 0x1000416288008 0x8002808470001 :=
  nodePacked 12 1 false
    [(0xeca6fd93e1906536, .force 9 6 (.force 41 57 (.fork 11 7 56))),
    (0x1340020000000a40, .force 14 13 (.force 38 50 (.force 46 42 (.force 29 63 (.fork 30 31 62))))),
    (0x4000000000, .force 6 9 (.force 7 11 (.force 4 5 (.force 36 24 (.force 52 20 (.fork 60 44 56)))))),
    (0x10000000000000, .force 7 11 (.force 6 9 (.force 4 5 (.force 38 55 (.fork 14 13 50)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000416289008_8002808470081,
     True.intro⟩

public theorem win_100041870000c_10080002808a0003 : Winning 24 0x100041870000c 0x10080002808a0003 :=
  nodePacked 49 4 false
    [(0xedb0dfd920015ff0, .force 18 50 (.force 26 30 (.force 25 24 (.fork 37 13 15)))),
    (0x20204200a000, .force 16 24 (.force 50 18 (.force 42 62 (.force 38 46 (.force 14 26 (.fork 6 10 54)))))),
    (0x40000, .force 16 24 (.force 42 62 (.force 38 46 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))),
    (0x4000005000000, .force 42 62 (.force 38 46 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200041c30000d_40282ca0102,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200041c30000d_800040282ca0002,
     True.intro⟩

public theorem win_100041870000c_100a0002808a0001 : Winning 24 0x100041870000c 0x100a0002808a0001 :=
  nodePacked 1 4 false
    [(0xedb0fff92000fff0, .force 18 50 (.force 24 16 (.fork 26 25 30))),
    (0x3010000, .force 18 50 (.force 26 30 (.force 41 61 (.force 11 56 (.fork 15 7 37))))),
    (0x4000004040000, .force 16 24 (.force 42 62 (.force 38 46 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))),
    (0x40000000, .force 16 24 (.force 42 62 (.force 50 18 (.force 38 46 (.force 14 26 (.fork 6 10 54))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041870000e_104a0002808a0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041870000e_120a0002808a0001,
     True.intro⟩

public theorem win_100041870000c_10480002808a0001 : Winning 24 0x100041870000c 0x10480002808a0001 :=
  nodePacked 57 1 false
    [(0xa9b0fff92000fff0, .force 18 50 (.force 24 16 (.fork 26 25 30))),
    (0x3010000, .force 18 50 (.force 26 30 (.force 62 42 (.force 15 37 (.force 11 7 (.force 59 43 (.fork 56 41 58))))))),
    (0x4040000, .force 16 24 (.force 42 62 (.force 38 46 (.force 4 55 (.force 52 36 (.force 7 37 (.force 6 5 (.force 14 10 (.force 15 11 (.fork 12 9 13)))))))))),
    (0x400000040000000, .force 18 50 (.force 62 42 (.force 24 16 (.force 12 36 (.force 9 6 (.fork 25 26 41))))))]
    [1, 49, 50, 62] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_20202102081c8_2000202002482e00,
     transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_20202102081c8_2000002022482e00,
     moveForcesPacked 62 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_20202102481c8_20010020024a2e00),
     moveForcesPacked 50 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_20202102281e8_20000020024c2e12)),
     True.intro⟩

public theorem win_100041870000c_12080002808a0001 : Winning 24 0x100041870000c 0x12080002808a0001 :=
  nodePacked 54 1 false
    [(0xedb0fff92000fff0, .force 18 50 (.force 24 16 (.fork 26 25 30))),
    (0x47010000, .force 18 50 (.force 38 6 (.fork 42 46 62))),
    (0x4000000040000, .force 16 24 (.force 38 6 (.fork 42 46 62)))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_10141102000a5_40b0042001510000,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_10141102000a5_40d0042001510000,
     True.intro⟩

public theorem win_1000418708008_10480000848a0001 : Winning 24 0x1000418708008 0x10480000848a0001 :=
  nodePacked 57 1 false
    [(0x2000200040002, .force 16 24 (.force 7 11 (.force 52 37 (.force 4 36 (.force 38 55 (.force 42 46 (.force 6 5 (.force 2 62 (.force 14 10 (.fork 12 9 13)))))))))),
    (0xcc84ddd962007754, .force 16 24 (.force 7 11 (.force 33 18 (.force 37 52 (.force 53 5 (.force 61 49 (.fork 41 1 45))))))),
    (0x21302220000008a0, .force 18 33 (.force 24 16 (.force 2 50 (.force 62 42 (.force 12 36 (.force 14 13 (.fork 6 9 10))))))),
    (0x1010000, .force 18 33 (.force 7 11 (.force 52 37 (.force 4 36 (.force 38 55 (.force 42 46 (.fork 2 50 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418708008_10480000c08a0001 : Winning 24 0x1000418708008 0x10480000c08a0001 :=
  nodePacked 57 1 false
    [(0xeda6ffdb22047776, .force 16 24 (.force 7 11 (.fork 37 26 52))),
    (0x10002004000880, .force 18 33 (.force 24 16 (.force 2 50 (.force 62 42 (.force 12 36 (.force 14 13 (.fork 6 9 10))))))),
    (0x1010000, .force 18 33 (.force 7 11 (.fork 37 26 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418708008_12080000848a0001 : Winning 24 0x1000418708008 0x12080000848a0001 :=
  nodePacked 54 1 false
    [(0x4006444200000046, .force 7 11 (.force 52 37 (.force 36 4 (.fork 24 12 16)))),
    (0xadb0bbb963017fb0, .force 18 33 (.force 38 6 (.force 2 50 (.fork 42 46 62)))),
    (0x40000, .force 16 24 (.force 38 6 (.force 7 11 (.force 52 37 (.fork 55 4 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418708008_12080000c08a0001 : Winning 24 0x1000418708008 0x12080000c08a0001 :=
  nodePacked 54 1 false
    [(0xeda6ffdb22047776, .force 16 24 (.force 7 11 (.fork 37 26 52))),
    (0x10002005010880, .force 18 33 (.force 38 6 (.force 2 50 (.fork 42 46 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000418710008_10080000818e0001 : Winning 24 0x1000418710008 0x10080000818e0001 :=
  nodePacked 37 1 false
    [(0xeda6ffdb62007776, .force 7 52 (.fork 15 11 26)),
    (0x4008800, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0x10000000000000, .force 15 26 (.force 11 7 (.force 53 5 (.force 58 63 (.force 59 43 (.force 57 56 (.force 61 49 (.force 41 1 (.force 33 45 (.force 9 25 (.force 6 12 (.force 38 54 (.fork 35 32 44)))))))))))))]
    [7, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002418710008_10080000818e0081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002418710008_10480000818e0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002418710008_12080000818e0001,
     True.intro⟩

public theorem win_100041c20000d_40082ca0102 : Winning 24 0x100041c20000d 0x40082ca0102 :=
  nodePacked 59 4 false
    [(0xf7f8fbf96111fef0, .fork 18 33 50),
    (0x4000000040000, .force 16 32 (.force 11 43 (.fork 15 7 37))),
    (0x2000000000000, .force 33 18 (.force 16 32 (.force 11 43 (.fork 15 7 37))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048e40002a_a000211038401,
     True.intro⟩

public theorem win_100041c20000d_40282ca0002 : Winning 24 0x100041c20000d 0x40282ca0002 :=
  nodePacked 49 4 false
    [(0xf7f0fbf96110fef0, .fork 50 18 51),
    (0x10000, .force 18 50 (.force 15 37 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))),
    (0xc000000040000, .force 16 32 (.force 24 20 (.force 12 36 (.force 44 60 (.force 6 9 (.force 10 14 (.fork 15 5 37)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048e50000a_a000211038401,
     transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048e50000a_a000211038021,
     True.intro⟩

public theorem win_100041c20000d_800040082ca0002 : Winning 24 0x100041c20000d 0x800040082ca0002 :=
  nodePacked 8 4 false
    [(0xf7f8fbf96111fef0, .fork 18 33 50),
    (0x4000000040000, .force 16 32 (.force 12 4 (.fork 24 20 36))),
    (0x2000000000000, .force 33 18 (.force 16 32 (.force 12 4 (.fork 24 20 36))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041c20010d_800040282ca0002,
     True.intro⟩

public theorem win_100041c700008_10080002808a0003 : Winning 24 0x100041c700008 0x10080002808a0003 :=
  nodePacked 49 2 false
    [(0xedb4fff96000fff4, .fork 24 16 25),
    (0x3010000, .force 18 30 (.force 50 2 (.force 38 14 (.force 46 42 (.force 4 55 (.force 52 36 (.fork 37 7 15))))))),
    (0x40000, .force 16 24 (.force 37 15 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e50000a_a000211038401,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e50000a_a000211038021,
     True.intro⟩

public theorem win_100041c700008_10480000808a0003 : Winning 24 0x100041c700008 0x10480000808a0003 :=
  nodePacked 57 2 false
    [(0xedb4fff92301fff4, .fork 18 30 33),
    (0x40040000, .force 16 24 (.force 15 37 (.force 11 7 (.force 59 43 (.fork 56 41 58))))),
    (0x2000000000000, .force 33 18 (.force 16 24 (.force 15 37 (.force 11 7 (.force 59 43 (.fork 56 41 58))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e500028_a000211038401,
     True.intro⟩

public theorem win_100041c700008_12080000808a0003 : Winning 24 0x100041c700008 0x12080000808a0003 :=
  nodePacked 54 2 false
    [(0xedb4fff92301fff4, .fork 18 30 33),
    (0x40000, .force 16 24 (.force 37 15 (.force 52 7 (.fork 53 5 55)))),
    (0x2000040000000, .force 33 18 (.force 16 24 (.force 35 32 (.force 38 6 (.force 41 44 (.fork 37 15 45))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100048e500408_a000211038021,
     True.intro⟩

public theorem win_100041e280008_8000801478001 : Winning 24 0x100041e280008 0x8000801478001 :=
  nodePacked 42 1 false
    [(0x7bd6737360107bd6, .force 23 31 (.force 63 43 (.fork 58 10 53))),
    (0x8000880080800020, .force 10 58 (.force 38 46 (.force 8 59 (.force 55 4 (.force 9 11 (.force 14 50 (.fork 6 2 12))))))),
    (0x420008000000000, .force 59 8 (.force 23 31 (.fork 43 11 63)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_100048242800b_80200242d0804,
     True.intro⟩

public theorem win_100042220a012_808a400000021101 : Winning 24 0x100042220a012 0x808a400000021101 :=
  nodePacked 59 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2000220000000000, .force 37 26 (.fork 5 9 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_100042220a102_880a400000021011 : Winning 24 0x100042220a102 0x880a400000021011 :=
  nodePacked 55 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2000220000000000, .force 37 26 (.fork 5 9 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_100042408002b_20002002272004 : Winning 24 0x100042408002b 0x20002002272004 :=
  nodePacked 49 4 false
    [(0xffd0ffd3d9d0dfd0, .fork 51 35 50),
    (0xc000800000000, .force 10 15 (.force 42 58 (.force 46 38 (.force 12 63 (.force 4 8 (.fork 6 7 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000434841001_400027b0004 : Winning 24 0x1000434841001 0x400027b0004 :=
  nodePacked 62 1 false
    [(0xa7fecbdb09006efa, .force 30 31 (.force 60 44 (.fork 15 37 45))),
    (0x18003020c0008000, .force 8 4 (.force 63 46 (.fork 3 33 43)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1006910520100_1048111400001011,
     True.intro⟩

public theorem win_1000434841001_400027b0100 : Winning 24 0x1000434841001 0x400027b0100 :=
  nodePacked 59 1 false
    [(0x400020000000a, .force 30 31 (.force 60 44 (.fork 15 37 45))),
    (0xf7fafbf9c900eef0, .force 2 50 (.fork 3 1 33))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym85 (by decide +kernel) (by decide +kernel) win_2006001204843_100120000b2a8,
     True.intro⟩

public theorem win_1000468111008_17e60000 : Winning 24 0x1000468111008 0x17e60000 :=
  nodePacked 19 0 false
    [(0x1910151100000111, .force 51 35 (.force 15 39 (.force 14 13 (.fork 46 62 63)))),
    (0xe6eeeaea8000eee6, .force 0 32 (.force 4 8 (.force 52 36 (.fork 60 40 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000483648000_800b018030001 : Winning 24 0x1000483648000 0x800b018030001 :=
  nodePacked 38 1 false
    [(0xbff2bb0b64987ffa, .force 2 50 (.fork 42 46 62)),
    (0x4004440000000004, .force 30 26 (.force 60 45 (.fork 3 33 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000486608100_818002008030801 : Winning 24 0x1000486608100 0x818002008030801 :=
  nodePacked 43 1 false
    [(0x77e673da710076f6, .force 63 47 (.fork 23 3 20)),
    (0x900008, .force 18 30 (.force 2 50 (.force 42 62 (.force 58 10 (.fork 63 47 53))))),
    (0x40000, .force 19 28 (.force 63 47 (.fork 23 3 20))),
    (0x840100080000, .force 18 30 (.force 3 33 (.fork 23 20 63)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080486608100_8818002008030801,
     True.intro⟩

public theorem win_1000486608100_818082008030001 : Winning 24 0x1000486608100 0x818082008030001 :=
  nodePacked 11 1 false
    [(0x7766f7d931987676, .force 18 30 (.fork 3 7 33)),
    (0x240040088, .force 19 28 (.force 9 10 (.fork 41 56 57))),
    (0x80000000000000, .force 63 47 (.force 3 7 (.fork 18 30 33)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000486608900_8818082008030001,
     True.intro⟩

public theorem win_1000486608100_8818002008030001 : Winning 24 0x1000486608100 0x8818002008030001 :=
  nodePacked 55 1 false
    [(0x4004000a, .force 19 28 (.force 38 4 (.force 6 54 (.force 14 50 (.force 2 10 (.fork 42 46 62)))))),
    (0x4004000004014, .force 18 30 (.force 3 33 (.force 11 7 (.fork 41 56 60)))),
    (0x7762f79b319836e0, .force 18 30 (.force 50 2 (.fork 38 4 14)))]
    [11, 43] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2021008409049_100001e002802280,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2021008409049_108001e002002280,
     True.intro⟩

public theorem win_1000486640100_80001400b1009 : Winning 24 0x1000486640100 0x80001400b1009 :=
  nodePacked 35 1 false
    [(0xb7f2fbf23990ecb2, .force 2 50 (.fork 42 59 62)),
    (0x4804040000000000, .force 20 23 (.force 24 27 (.force 56 40 (.force 52 60 (.fork 37 7 15)))))]
    [2, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86640100_80001400b100d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86640100_80001400b1049,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86640100_80001400b1209,
     True.intro⟩

public theorem win_100048e100028_8000011038403 : Winning 24 0x100048e100028 0x8000011038403 :=
  nodePacked 49 2 false
    [(0xfff4fff920007bd4, .force 18 33 (.force 23 19 (.fork 22 21 30))),
    (0x40000, .force 19 23 (.force 37 13 (.force 53 21 (.force 57 61 (.force 41 9 (.force 60 22 (.fork 56 11 52))))))),
    (0xa80000, .force 18 33 (.force 22 30 (.force 37 13 (.force 52 7 (.fork 60 41 56))))),
    (0x240400000, .force 37 13 (.force 53 21 (.force 63 58 (.fork 23 19 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100048e100028_8000211038401 : Winning 24 0x100048e100028 0x8000211038401 :=
  nodePacked 50 1 false
    [(0xfff0fff920003b90, .force 18 2 (.force 23 19 (.fork 22 21 30))),
    (0x40000040, .force 18 2 (.force 14 38 (.force 23 19 (.force 63 43 (.force 53 58 (.fork 21 22 37)))))),
    (0x440000, .force 19 23 (.force 38 14 (.force 42 46 (.force 59 8 (.force 11 43 (.force 56 41 (.force 58 57 (.force 62 54 (.force 60 52 (.fork 63 53 61)))))))))),
    (0xa80000, .force 18 2 (.force 22 30 (.force 14 38 (.force 60 41 (.force 52 56 (.force 4 36 (.fork 7 6 37)))))))]
    [1, 2, 14, 49] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20202102081c8_2000002022482e00,
     moveForcesPacked 14 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20202102481c8_20010020024a2e00),
     moveForcesPacked 2 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 19 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20202102281e8_20000020024c2e12)),
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20202102081c8_2000202002482e00,
     True.intro⟩

public theorem win_100048e100028_a000011038401 : Winning 24 0x100048e100028 0xa000011038401 :=
  nodePacked 22 1 false
    [(0x2, .force 33 18 (.force 19 23 (.force 60 41 (.force 52 56 (.force 4 36 (.fork 7 6 37)))))),
    (0xfff4fff920a87bd4, .fork 18 30 33),
    (0x40040000, .force 19 23 (.force 60 41 (.force 52 56 (.force 4 36 (.fork 7 6 37)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e500028_a000211038401,
     True.intro⟩

public theorem win_100048e400028_a000011038401 : Winning 24 0x100048e400028 0xa000011038401 :=
  nodePacked 20 1 false
    [(0x2, .force 33 18 (.force 19 23 (.force 60 41 (.force 52 56 (.force 4 36 (.fork 7 6 37)))))),
    (0xfff4fff920a87bd4, .fork 18 30 33),
    (0x40040000, .force 19 23 (.force 60 41 (.force 52 56 (.force 4 36 (.fork 7 6 37)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e500028_a000211038401,
     True.intro⟩

public theorem win_100048e400028_a000201038401 : Winning 24 0x100048e400028 0xa000201038401 :=
  nodePacked 1 2 false
    [(0xfff4fff960247bd4, .fork 19 23 28),
    (0x880000, .force 18 30 (.force 9 13 (.fork 41 57 60))),
    (0x100000, .force 28 19 (.force 18 30 (.force 9 13 (.fork 41 57 60))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100048e40002a_a000211038401,
     True.intro⟩

public theorem win_100049e000028_8010001138401 : Winning 24 0x100049e000028 0x8010001138401 :=
  nodePacked 60 1 false
    [(0xeef6fefb60247ad6, .fork 19 22 23),
    (0x100, .force 56 52 (.force 12 44 (.force 9 6 (.fork 41 11 22)))),
    (0x80000, .force 18 33 (.fork 22 30 41)),
    (0x400000, .force 56 52 (.force 12 44 (.force 9 6 (.fork 41 11 57)))),
    (0x800000, .force 18 33 (.fork 22 19 30))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_20600102084c8_800082002482b00,
     True.intro⟩

public theorem win_100049e000028_1008000001138401 : Winning 24 0x100049e000028 0x1008000001138401 :=
  nodePacked 40 1 false
    [(0xedb6defb20247bd6, .fork 19 22 23),
    (0x80000, .force 18 33 (.fork 30 22 29)),
    (0x400000, .force 18 33 (.force 23 19 (.force 43 63 (.force 42 41 (.fork 59 8 11))))),
    (0x200000800000, .force 30 29 (.fork 22 18 19))]
    [30, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101049e000028_1008000041138401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101049e000028_1048000001138401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101049e000028_1208000001138401,
     True.intro⟩

public theorem win_10004a2288010_8088400000031101 : Winning 24 0x10004a2288010 0x8088400000031101 :=
  nodePacked 59 1 false
    [(0x7776bffb0d946eee, .fork 28 22 30),
    (0x50400000, .force 26 37 (.fork 27 23 24))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
