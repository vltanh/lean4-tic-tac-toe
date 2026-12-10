module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_281c601000_1048004081080008 : Winning 25 0x281c601000 0x1048004081080008 :=
  nodePacked 57 0 false
    [(0xd94ff9760970fd7, .force 53 5 (.force 49 61 (.force 13 25 (.fork 15 14 48)))),
    (0x20, .force 52 7 (.force 15 48 (.force 13 14 (.force 49 25 (.force 61 53 (.force 45 29 (.fork 41 1 33))))))),
    (0x2020000002006000, .force 52 7 (.force 15 48 (.force 20 23 (.force 4 36 (.force 0 8 (.force 10 5 (.fork 42 58 63))))))),
    (0x2000000008000, .force 53 5 (.force 30 18 (.force 23 20 (.force 7 52 (.force 39 55 (.force 47 43 (.force 42 32 (.force 62 2 (.force 46 14 (.fork 63 0 29)))))))))),
    (0x1000000000000, .force 52 7 (.force 53 5 (.force 49 61 (.force 25 13 (.force 29 17 (.force 63 46 (.force 20 23 (.force 4 36 (.fork 0 8 42))))))))),
    (0xc000000000000000, .force 53 5 (.force 15 48 (.force 13 14 (.fork 49 25 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281c601000_1208004081080008 : Winning 25 0x281c601000 0x1208004081080008 :=
  nodePacked 54 0 false
    [(0xed07ff976297ef57, .force 53 5 (.fork 52 7 55)),
    (0x20000000000020, .force 23 20 (.force 7 52 (.force 39 55 (.force 47 43 (.force 42 32 (.force 62 2 (.fork 58 10 50))))))),
    (0x80, .force 20 23 (.force 15 48 (.force 14 13 (.force 5 53 (.force 10 0 (.force 2 6 (.fork 42 58 62))))))),
    (0x90000000000000, .force 53 5 (.force 30 18 (.force 48 15 (.force 63 58 (.force 46 29 (.force 62 14 (.fork 42 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2822402201_8002524010001000 : Winning 25 0x2822402201 0x8002524010001000 :=
  nodePacked 60 1 false
    [(0x6ffd0082cd0dcdfe, .force 20 40 (.fork 21 17 23)),
    (0x891100b20000, .force 45 61 (.force 1 5 (.force 7 52 (.force 3 2 (.fork 15 11 30)))))]
    [34, 42, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008004203308_88804000b008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008004203308_880804000b008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008004203308_80804000b008840,
     True.intro⟩

public theorem win_2822402201_8002524400001000 : Winning 25 0x2822402201 0x8002524400001000 :=
  nodePacked 42 1 false
    [(0x500000000000002e, .force 28 19 (.force 8 59 (.force 10 11 (.force 26 58 (.fork 30 18 31))))),
    (0x2ffd2882cdbfcdd0, .force 47 32 (.force 1 5 (.fork 2 3 62))),
    (0x811100000000, .force 45 61 (.force 1 5 (.fork 2 3 62)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2410c201c00_10884b080008000,
     True.intro⟩

public theorem win_2822402201_8002564000001000 : Winning 25 0x2822402201 0x8002564000001000 :=
  nodePacked 34 1 false
    [(0x6ff50093cd9dcdfe, .fork 17 21 51),
    (0x800000220000, .force 45 61 (.force 1 5 (.force 3 2 (.fork 19 28 51)))),
    (0x1008000000000000, .force 28 19 (.force 5 1 (.fork 21 17 53)))]
    [28, 40, 43, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_8002564010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_8002574000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_80025e4000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c22402201_8002764000001000,
     True.intro⟩

public theorem win_2822402201_8002724000001000 : Winning 25 0x2822402201 0x8002724000001000 :=
  nodePacked 47 1 false
    [(0x1000000000000022, .force 28 19 (.force 32 42 (.force 34 33 (.fork 17 21 51)))),
    (0x6fdd0991cd9dcddc, .force 5 1 (.fork 21 17 53)),
    (0x20000600220000, .force 42 32 (.force 1 5 (.fork 2 3 62)))]
    [28, 42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2090c201c00_1088ca080008000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2090c201c00_1088ce000008000,
     True.intro⟩

public theorem win_2822408012_2000124050201000 : Winning 25 0x2822408012 0x2000124050201000 :=
  nodePacked 60 0 false
    [(0xceeeed97899f6f6d, .force 52 7 (.fork 48 26 56)),
    (0x111000004000080, .force 13 49 (.force 5 9 (.force 0 10 (.force 3 2 (.force 51 19 (.force 39 27 (.force 47 43 (.force 34 17 (.fork 32 33 42)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2846401002_20001240002c0010 : Winning 25 0x2846401002 0x20001240002c0010 :=
  nodePacked 55 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1000000008000, .force 7 52 (.force 23 39 (.force 13 49 (.force 9 5 (.force 3 6 (.force 63 43 (.force 46 29 (.force 62 14 (.fork 2 0 42))))))))),
    (0x1009000000, .force 15 48 (.fork 13 14 49))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042800704800_184124004800080,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1042800704800_10412c004800080,
     True.intro⟩

public theorem win_2846401002_20001240002d0000 : Winning 25 0x2846401002 0x20001240002d0000 :=
  nodePacked 17 0 false
    [(0xdf7ded95b990cfed, .fork 49 13 33),
    (0x2000200002000, .force 48 15 (.fork 24 27 36))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421002_20001240002d0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421002_20801240002d0000,
     True.intro⟩

public theorem win_2846401002_20001240002e0000 : Winning 25 0x2846401002 0x20001240002e0000 :=
  nodePacked 16 0 false
    [(0xdf6eed872000ef6d, .force 52 7 (.force 24 27 (.force 20 28 (.fork 36 4 48)))),
    (0x11001099900080, .force 13 49 (.force 9 5 (.force 14 15 (.force 62 46 (.force 42 2 (.force 8 59 (.fork 10 11 58)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411002_20001240002e0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411002_20801240002e0000,
     True.intro⟩

public theorem win_2846401002_20801240002c0000 : Winning 25 0x2846401002 0x20801240002c0000 :=
  nodePacked 4 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 13 49 (.force 5 9 (.fork 7 6 52)))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401012_20801240002d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401012_20801240002e0000,
     True.intro⟩

public theorem win_2846401010_801240002c0002 : Winning 25 0x2846401010 0x801240002c0002 :=
  nodePacked 61 0 false
    [(0xdf7ccd9599900fed, .force 13 49 (.force 45 29 (.fork 15 14 48))),
    (0x220022000a000, .force 52 7 (.force 36 20 (.fork 24 27 48))),
    (0x4000, .force 13 49 (.force 45 29 (.fork 15 48 60))),
    (0x1000000000000, .force 13 49 (.force 45 29 (.fork 15 14 60)))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_2044014201480_4414002002482000,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_2044014201480_454002002482000,
     True.intro⟩

public theorem win_2846401010_801240002d0000 : Winning 25 0x2846401010 0x801240002d0000 :=
  nodePacked 17 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 0 8 (.force 34 51 (.force 49 13 (.fork 33 1 32))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421010_801240002d0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421010_20801240002d0000,
     True.intro⟩

public theorem win_2846401010_801240002e0000 : Winning 25 0x2846401010 0x801240002e0000 :=
  nodePacked 16 0 false
    [(0x1000100008101, .force 24 27 (.force 20 28 (.fork 52 7 36))),
    (0xdf7eed96b9906eec, .force 0 8 (.fork 48 15 32))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411010_801240002e0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411010_20801240002e0000,
     True.intro⟩

public theorem win_2846401010_20801240002c0000 : Winning 25 0x2846401010 0x20801240002c0000 :=
  nodePacked 1 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 13 49 (.force 5 9 (.fork 7 6 52)))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401012_20801240002d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846401012_20801240002e0000,
     True.intro⟩

public theorem win_2846411000_1240002e0002 : Winning 25 0x2846411000 0x1240002e0002 :=
  nodePacked 61 0 false
    [(0xdf7ced95b9900fe5, .force 15 48 (.fork 13 14 49)),
    (0xe008, .force 52 7 (.force 24 27 (.force 20 28 (.fork 36 4 48)))),
    (0x1000200000000, .force 49 13 (.force 52 7 (.force 53 57 (.force 24 27 (.force 20 28 (.force 54 55 (.force 4 36 (.force 8 0 (.force 42 59 (.force 58 10 (.fork 62 2 50)))))))))))]
    [4, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1072880400010_8488c004210000,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1072880400010_8088c004210080,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1072880400010_8088c004214000,
     True.intro⟩

public theorem win_2846411000_1240002e0010 : Winning 25 0x2846411000 0x1240002e0010 :=
  nodePacked 55 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1000000008000, .force 49 13 (.force 7 52 (.force 39 23 (.force 47 43 (.force 42 32 (.force 62 2 (.force 59 8 (.force 63 51 (.fork 46 14 29))))))))),
    (0x1009000000, .force 13 49 (.fork 15 14 48))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1072880404000_8488c004210000,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1072880404000_488c004210010,
     True.intro⟩

public theorem win_2846411000_801240002e0000 : Winning 25 0x2846411000 0x801240002e0000 :=
  nodePacked 4 0 false
    [(0x1000100008101, .force 24 27 (.force 20 28 (.fork 52 7 36))),
    (0xdf7eed96b9906eec, .force 0 8 (.fork 48 15 32))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411010_801240002e0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411010_20801240002e0000,
     True.intro⟩

public theorem win_2846411000_20001240002e0000 : Winning 25 0x2846411000 0x20001240002e0000 :=
  nodePacked 1 0 false
    [(0xdf6eed872000ef6d, .force 52 7 (.force 24 27 (.force 20 28 (.fork 36 4 48)))),
    (0x11001099900080, .force 13 49 (.force 9 5 (.force 14 15 (.force 62 46 (.force 42 2 (.force 8 59 (.fork 10 11 58)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411002_20001240002e0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846411002_20801240002e0000,
     True.intro⟩

public theorem win_2846421000_1240002d0002 : Winning 25 0x2846421000 0x1240002d0002 :=
  nodePacked 61 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x8000, .force 13 49 (.force 29 45 (.force 52 7 (.force 24 27 (.force 48 36 (.force 60 56 (.fork 63 46 62))))))),
    (0x1009000000, .force 13 49 (.force 45 29 (.fork 15 14 48))),
    (0x1000000000000, .force 13 49 (.force 45 29 (.fork 15 14 60)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1044444282000_4012402012404000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1044444282000_4002402012404080,
     True.intro⟩

public theorem win_2846421000_1240002d0010 : Winning 25 0x2846421000 0x1240002d0010 :=
  nodePacked 55 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1000000008000, .force 7 52 (.force 39 23 (.force 43 47 (.force 27 24 (.force 59 11 (.force 63 51 (.force 46 29 (.force 62 14 (.fork 42 2 8))))))))),
    (0x1009000000, .force 13 49 (.fork 15 14 48))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1044444202080_4012402012404000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1044444202080_4012402002484000,
     True.intro⟩

public theorem win_2846421000_801240002d0000 : Winning 25 0x2846421000 0x801240002d0000 :=
  nodePacked 4 0 false
    [(0xdf7eed87b0906fed, .force 48 15 (.fork 24 27 36)),
    (0x1001009008000, .force 0 8 (.force 34 51 (.force 49 13 (.fork 33 1 32))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421010_801240002d0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421010_20801240002d0000,
     True.intro⟩

public theorem win_2846421000_20001240002d0000 : Winning 25 0x2846421000 0x20001240002d0000 :=
  nodePacked 1 0 false
    [(0xdf7ded95b990cfed, .fork 49 13 33),
    (0x2000200002000, .force 48 15 (.fork 24 27 36))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421002_20001240002d0010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2846421002_20801240002d0000,
     True.intro⟩

public theorem win_2882601008_8000124024800800 : Winning 25 0x2882601008 0x8000124024800800 :=
  nodePacked 56 0 false
    [(0x7ef3ed974917a7f7, .fork 19 28 51),
    (0x8000010080000, .force 13 49 (.force 9 6 (.fork 5 1 53)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_101a042001009_1208240108008100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_101a042001009_1048240108008100,
     True.intro⟩

public theorem win_2882601008_8000124024804000 : Winning 25 0x2882601008 0x8000124024804000 :=
  nodePacked 50 0 false
    [(0x7ef3ed974917a7f7, .fork 19 28 51),
    (0x8000010080000, .force 7 52 (.force 6 9 (.fork 5 4 53)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1002448401009_1048248100008004,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1002448401009_1208248100008004,
     True.intro⟩

public theorem win_2882601008_8004124024800000 : Winning 25 0x2882601008 0x8004124024800000 :=
  nodePacked 14 0 false
    [(0x7ef3ed974917a7f7, .fork 19 28 51),
    (0x8000010080000, .fork 13 15 49)]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2882605008_8004124024800800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2882605008_8104124024800000,
     True.intro⟩

public theorem win_2882601008_8100124024800000 : Winning 25 0x2882601008 0x8100124024800000 :=
  nodePacked 11 0 false
    [(0x7ef3ed974917a7f7, .fork 19 28 51),
    (0x8000010080000, .fork 7 15 52)]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2882601808_8100124024804000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2882601808_8104124024800000,
     True.intro⟩

public theorem win_2884600009_1040700050004 : Winning 25 0x2884600009 0x1040700050004 :=
  nodePacked 50 1 false
    [(0xfff2bb907302fff2, .force 19 51 (.fork 23 20 27)),
    (0x8400008900000, .force 38 14 (.fork 41 44 60))]
    [19, 38] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000221608009_10000000d4170000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000221608009_10000000d4151000,
     True.intro⟩

public theorem win_2884600009_10407000d0000 : Winning 25 0x2884600009 0x10407000d0000 :=
  nodePacked 17 1 false
    [(0xeffab8907b00fff2, .force 20 23 (.fork 60 40 41)),
    (0x1004030000900000, .force 2 1 (.force 5 53 (.force 15 10 (.fork 7 11 52))))]
    [2, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884620009_10407000d0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884620009_10447000d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884620009_14407000d0000,
     True.intro⟩

public theorem win_2884600009_1044700050000 : Winning 25 0x2884600009 0x1044700050000 :=
  nodePacked 46 1 false
    [(0x3110020000020002, .force 19 51 (.fork 23 20 27)),
    (0xceeab9907b90fff0, .force 41 60 (.fork 1 2 61)),
    (0x4000000000000, .force 2 1 (.force 20 23 (.fork 60 40 41)))]
    [2, 19] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26880429000_1000300072202000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26880429000_1000b00072200000,
     True.intro⟩

public theorem win_2884600009_1440700050000 : Winning 25 0x2884600009 0x1440700050000 :=
  nodePacked 38 1 false
    [(0x1000120000020002, .force 19 51 (.fork 23 20 27)),
    (0x2000000000004, .force 50 14 (.fork 41 44 60)),
    (0xeffca9907b90fff0, .force 2 1 (.fork 41 44 60))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6112600009_8220e000b0000,
     True.intro⟩

public theorem win_28c2008012_2080b24000200000 : Winning 25 0x28c2008012 0x2080b24000200000 :=
  nodePacked 46 0 false
    [(0x9d5d0d973ddf0fed, .force 13 49 (.fork 14 12 62)),
    (0x4222000000005000, .force 26 48 (.force 22 18 (.fork 28 19 29))),
    (0x2000, .force 29 28 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 19 3 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2912620000_900002009000b : Winning 25 0x2912620000 0x900002009000b :=
  nodePacked 2 4 false
    [(0xbff07bd0cd94fff0, .force 33 34 (.fork 42 47 62)),
    (0x4004840400000000, .force 49 13 (.force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620004_900022009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620004_b00002009000b,
     True.intro⟩

public theorem win_2912620000_900002009000d : Winning 25 0x2912620000 0x900002009000d :=
  nodePacked 1 4 false
    [(0xfff0ffd0cd94fff0, .fork 33 34 49),
    (0x4000400000000, .fork 49 13 33)]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620002_900022009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912620002_b00002009000d,
     True.intro⟩

public theorem win_2912620000_9000220090009 : Winning 25 0x2912620000 0x9000220090009 :=
  nodePacked 18 1 false
    [(0xef607054cd00ff70, .force 23 20 (.force 47 42 (.force 39 43 (.fork 7 52 55)))),
    (0x10900b8000900080, .force 42 47 (.force 2 62 (.force 26 30 (.force 10 58 (.force 14 6 (.fork 50 34 38)))))),
    (0x4840000000000, .force 49 13 (.force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [1, 2, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912660000_900022009000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912660000_900022009000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2912660000_b000220090009,
     True.intro⟩

public theorem win_2912620000_b000020090009 : Winning 25 0x2912620000 0xb000020090009 :=
  nodePacked 50 1 false
    [(0xbff07bd0cd90fff0, .force 42 47 (.force 2 62 (.fork 34 18 33))),
    (0x40000, .force 33 34 (.force 41 45 (.force 42 47 (.force 44 38 (.fork 40 36 43))))),
    (0x4000840400000000, .force 53 5 (.force 52 7 (.force 55 54 (.force 20 23 (.fork 4 36 38)))))]
    [1, 2, 33] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20986220004_b00002009000b,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20986220004_d00002009000b,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20986220004_900022009000b,
     True.intro⟩

public theorem win_2912620000_2800002009000b : Winning 25 0x2912620000 0x2800002009000b :=
  nodePacked 2 4 false
    [(0xbfd77bd6cd94fff0, .fork 42 47 62),
    (0x4000840000000000, .force 20 23 (.force 52 7 (.force 36 4 (.force 44 40 (.fork 38 39 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2912620000_2800002009000d : Winning 25 0x2912620000 0x2800002009000d :=
  nodePacked 1 4 false
    [(0xffd5ffd4cd94dff0, .fork 49 13 33),
    (0x2000200002000, .force 7 52 (.force 47 42 (.force 39 43 (.fork 23 20 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2982420002_900020009000d : Winning 25 0x2982420002 0x900020009000d :=
  nodePacked 18 4 false
    [(0xfff0ffd40990fff0, .force 30 26 (.fork 29 21 28)),
    (0x74200000, .force 47 42 (.force 63 15 (.force 39 43 (.force 38 36 (.force 41 44 (.force 9 57 (.fork 13 5 49))))))),
    (0x4000000000000, .force 49 13 (.force 30 26 (.fork 29 21 28)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982460002_b00020009000d,
     True.intro⟩

public theorem win_2982420002_b00000009000d : Winning 25 0x2982420002 0xb00000009000d :=
  nodePacked 50 4 false
    [(0xdff0ddd05d94fff0, .force 33 34 (.force 21 29 (.fork 41 45 61))),
    (0x20200000, .force 33 34 (.force 42 47 (.force 41 45 (.force 44 38 (.fork 40 36 43))))),
    (0x2000220400000000, .force 21 29 (.force 23 20 (.force 7 52 (.force 47 42 (.fork 39 43 55)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1000468111008_17e60000,
     True.intro⟩

public theorem win_2982420004_900020009000b : Winning 25 0x2982420004 0x900020009000b :=
  nodePacked 18 4 false
    [(0xbff47bd47db0ddd0, .force 49 13 (.fork 42 47 62)),
    (0x4002840000002220, .force 50 34 (.force 30 26 (.fork 29 21 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2982420004_b00000009000b : Winning 25 0x2982420004 0xb00000009000b :=
  nodePacked 50 4 false
    [(0xbff07bd47db0fff0, .fork 42 47 62),
    (0x40000, .force 33 34 (.fork 42 47 62)),
    (0x4000840200000000, .force 18 34 (.force 30 26 (.fork 29 21 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2982460000_900020009000b : Winning 25 0x2982460000 0x900020009000b :=
  nodePacked 2 4 false
    [(0xbff47bd47db0ddd0, .force 49 13 (.fork 42 47 62)),
    (0x4002840000002220, .force 50 34 (.force 30 26 (.fork 29 21 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2982460000_900020009000d : Winning 25 0x2982460000 0x900020009000d :=
  nodePacked 1 4 false
    [(0xfff0ffd40990fff0, .force 30 26 (.fork 29 21 28)),
    (0x74200000, .force 47 42 (.force 63 15 (.force 39 43 (.force 38 36 (.force 41 44 (.force 9 57 (.fork 13 5 49))))))),
    (0x4000000000000, .force 49 13 (.force 30 26 (.fork 29 21 28)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2982460002_b00020009000d,
     True.intro⟩

public theorem win_2982460000_b000200090009 : Winning 25 0x2982460000 0xb000200090009 :=
  nodePacked 50 1 false
    [(0xbff07bd07db0fff2, .force 2 34 (.fork 42 47 62)),
    (0x4000840400000000, .force 30 26 (.fork 29 21 28))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_20914260004_d00020009000b,
     True.intro⟩

public theorem win_2a06c10000_b0000801c0008 : Winning 25 0x2a06c10000 0xb0000801c0008 :=
  nodePacked 50 0 false
    [(0xfff0cd957922bff7, .force 41 45 (.fork 38 14 44)),
    (0x324000004000, .force 32 34 (.force 42 47 (.force 58 10 (.fork 62 2 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a82610000_b0000240c0008 : Winning 25 0x2a82610000 0xb0000240c0008 :=
  nodePacked 50 0 false
    [(0x8c1500020001, .force 53 5 (.force 52 7 (.force 55 54 (.force 41 45 (.fork 38 4 44))))),
    (0x660073405900ff66, .force 23 20 (.force 32 34 (.force 7 52 (.force 39 55 (.fork 47 42 43))))),
    (0x99f0008000900090, .force 41 45 (.force 32 34 (.force 42 47 (.force 44 38 (.fork 40 36 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c22000019_8088444000201000 : Winning 25 0x2c22000019 0x8088444000201000 :=
  nodePacked 59 1 false
    [(0x2000000002002, .force 33 32 (.force 48 18 (.force 15 26 (.force 7 11 (.fork 5 6 10))))),
    (0x57759090dddfcfe4, .force 33 32 (.force 45 41 (.fork 13 49 61))),
    (0x20002b0300000000, .force 1 2 (.force 13 49 (.force 5 9 (.force 7 6 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3800449001_1724200000008 : Winning 25 0x3800449001 0x1724200000008 :=
  nodePacked 47 1 false
    [(0x7ffe09847f9b6ff6, .force 42 32 (.fork 63 21 31)),
    (0x8000000180200000, .force 4 8 (.fork 52 7 20))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_5094048009_100000be81000,
     True.intro⟩

public theorem win_3800449001_1b24200000008 : Winning 25 0x3800449001 0x1b24200000008 :=
  nodePacked 46 1 false
    [(0xffee0d85ffab6e66, .force 4 8 (.fork 52 7 20)),
    (0x10000000100190, .force 14 13 (.fork 30 26 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004282081_12002013410000 : Winning 25 0x5004282081 0x12002013410000 :=
  nodePacked 20 1 false
    [(0xff09ff8fe8860b0e, .force 4 55 (.force 5 6 (.force 15 10 (.fork 14 12 50)))),
    (0xe400000000d470, .force 40 60 (.force 44 32 (.force 42 63 (.fork 41 35 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5004382001_12002013410000 : Winning 25 0x5004382001 0x12002013410000 :=
  nodePacked 7 1 false
    [(0xff09ff8fe8860b0e, .force 4 55 (.force 5 6 (.force 15 10 (.fork 14 12 50)))),
    (0xe400000000d470, .force 40 60 (.force 44 32 (.force 42 63 (.fork 41 35 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006400182_1000000010105d : Winning 25 0x5006400182 0x1000000010105d :=
  nodePacked 9 5 false
    [(0xe3effaaff9afe020, .force 10 11 (.fork 42 58 59)),
    (0xc00040000000c00, .force 14 50 (.force 37 39 (.fork 13 5 49)))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400382_1001000010105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400382_101000000010105d,
     True.intro⟩

public theorem win_5006400182_1001000010101d : Winning 25 0x5006400182 0x1001000010101d :=
  nodePacked 60 5 false
    [(0xef0ade09b9ab6e20, .force 6 54 (.force 30 18 (.force 15 45 (.fork 37 39 48)))),
    (0xe520a640048000, .force 27 24 (.force 59 42 (.force 11 43 (.force 41 56 (.fork 9 10 57)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1040406204082_4000200048c0d,
     True.intro⟩

public theorem win_5006400182_101000000010101d : Winning 25 0x5006400182 0x101000000010101d :=
  nodePacked 40 5 false
    [(0xeee6fea7e0a7ec20, .force 28 19 (.fork 24 27 56)),
    (0x800080200, .force 6 54 (.fork 24 27 56)),
    (0x11000000, .force 44 32 (.force 41 35 (.fork 42 43 59))),
    (0x9000008000000, .force 56 24 (.force 41 11 (.fork 44 32 35)))]
    [6, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400182_101000000010105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400182_111000000010101d,
     True.intro⟩

public theorem win_5006440204_7000041001048 : Winning 25 0x5006440204 0x7000041001048 :=
  nodePacked 51 0 false
    [(0xb3b0bbafb8bba0b3, .force 42 62 (.force 8 59 (.fork 10 11 58))),
    (0x4c40440000004d00, .force 19 28 (.force 16 17 (.force 39 37 (.force 31 21 (.fork 27 15 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5006440204_d000041001048 : Winning 25 0x5006440204 0xd000041001048 :=
  nodePacked 49 0 false
    [(0xfff0ff07b8b3cdb3, .fork 37 13 39),
    (0xa800002000, .force 19 28 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_5806450200_d000041081048,
     True.intro⟩

public theorem win_5008218009_b000007101000 : Winning 25 0x5008218009 0xb000007101000 :=
  nodePacked 50 1 false
    [(0xffd0ff0ff0ce6bd6, .force 37 39 (.fork 5 10 53)),
    (0x20008000000420, .force 11 7 (.force 43 59 (.fork 63 23 42)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1000242403081_1000222024008808,
     True.intro⟩

public theorem win_5008218009_d000007101000 : Winning 25 0x5008218009 0xd000007101000 :=
  nodePacked 49 1 false
    [(0xffd0ff0ff0ce6bd6, .force 37 39 (.fork 5 10 53)),
    (0x2000a000000420, .force 11 7 (.force 43 59 (.fork 63 23 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_50082c1001_80000057410000 : Winning 25 0x50082c1001 0x80000057410000 :=
  nodePacked 20 1 false
    [(0xff6fff2f2002ee6e, .force 31 23 (.fork 4 8 52)),
    (0x10008000800190, .force 40 60 (.force 42 63 (.force 44 32 (.fork 41 35 43))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50083c1001_800000d7410000,
     True.intro⟩

public theorem win_50082c1001_800000d7400000 : Winning 25 0x50082c1001 0x800000d7400000 :=
  nodePacked 29 1 false
    [(0x7f7fbbaf0082effe, .fork 63 42 46),
    (0x100000, .force 16 17 (.fork 63 42 46)),
    (0x8000440000000000, .force 16 17 (.force 32 48 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50282c1001_800000d7410000,
     True.intro⟩

public theorem win_50083c1000_d7410000 : Winning 25 0x50083c1000 0xd7410000 :=
  nodePacked 29 0 false
    [(0xff6fffaf0082efef, .fork 4 52 55),
    (0x90000000000010, .force 37 39 (.force 46 63 (.force 42 34 (.force 47 32 (.force 45 44 (.force 61 13 (.fork 41 1 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_500840a00c_b002007001000 : Winning 25 0x500840a00c 0xb002007001000 :=
  nodePacked 50 0 false
    [(0xbff0bb8bf0bb4ff3, .force 34 18 (.fork 42 46 62)),
    (0x4000440400040000, .force 6 54 (.force 10 14 (.fork 0 1 5)))]
    [] (by decide +kernel)
    True.intro

public theorem win_500840a011_b002007001000 : Winning 25 0x500840a011 0xb002007001000 :=
  nodePacked 50 1 false
    [(0x7760ff8ff00f4fee, .force 21 55 (.fork 20 23 52)),
    (0x8890000000b00000, .force 6 54 (.fork 5 7 10))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
