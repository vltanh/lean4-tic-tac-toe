module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1024016800009_20170d200 : Winning 24 0x1024016800009 0x20170d200 :=
  nodePacked 13 1 false
    [(0xfff0ed95e8070df6, .force 35 44 (.force 51 19 (.fork 49 37 50))),
    (0x6102800080000, .force 11 56 (.force 43 63 (.force 59 27 (.fork 42 8 40)))),
    (0x8000000000000, .force 32 16 (.force 44 35 (.force 40 36 (.fork 43 42 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024016800009_8000164d200 : Winning 24 0x1024016800009 0x8000164d200 :=
  nodePacked 13 1 false
    [(0xfff6e5b0e8100df6, .force 32 16 (.force 35 44 (.force 34 33 (.fork 51 17 19)))),
    (0x100900090000, .force 1 2 (.force 49 37 (.force 17 33 (.fork 51 34 50)))),
    (0x8000600020000, .force 44 35 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 32 16 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024016804001_4040001709004 : Winning 24 0x1024016804001 0x4040001709004 :=
  nodePacked 62 1 false
    [(0xaf98be80b2542, .force 56 11 (.force 60 52 (.force 63 61 (.force 58 53 (.fork 57 9 59))))),
    (0xbef0000000000ab8, .force 44 35 (.force 32 16 (.force 36 40 (.force 37 39 (.force 46 30 (.fork 45 33 47)))))),
    (0x100003000000000, .force 30 46 (.force 35 44 (.force 32 16 (.force 34 33 (.force 51 17 (.force 19 3 (.fork 31 27 29)))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_9061010008061_1000102100201708,
     transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_9061010008061_1000102100201e08,
     True.intro⟩

public theorem win_1024016804001_4004040001709000 : Winning 24 0x1024016804001 0x4004040001709000 :=
  nodePacked 2 1 false
    [(0xb8baf9bfe80f20ba, .force 9 57 (.force 10 6 (.fork 11 8 56))),
    (0x300000000000f40, .force 3 1 (.force 32 16 (.force 35 44 (.fork 33 18 34))))]
    [54, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024016804005_4044040001709000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024016804005_4404040001709000,
     True.intro⟩

public theorem win_1024048001029_1048208000208012 : Winning 24 0x1024048001029 0x1048208000208012 :=
  nodePacked 57 2 false
    [(0xedb6dd3fb5df6d84, .fork 9 6 25),
    (0x2000240, .force 44 35 (.force 36 24 (.fork 32 16 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024084640002_200000084009008d : Winning 24 0x1024084640002 0x200000084009008d :=
  nodePacked 51 4 false
    [(0xdef0fdb73b92b770, .force 11 56 (.fork 50 14 49)),
    (0x106000000004800, .force 15 37 (.force 55 4 (.fork 63 47 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024480420009_1008000007250002 : Winning 24 0x1024480420009 0x1008000007250002 :=
  nodePacked 27 2 false
    [(0x6db6b0bb6000fff4, .force 23 19 (.force 42 46 (.fork 43 40 63))),
    (0x8000080000880000, .force 35 44 (.force 33 32 (.force 37 45 (.force 7 52 (.force 15 11 (.force 5 10 (.fork 6 4 54))))))),
    (0x450000000000, .force 23 19 (.force 54 6 (.force 63 43 (.force 15 47 (.force 7 11 (.force 37 52 (.fork 39 36 55))))))),
    (0x200000000000000, .force 54 6 (.force 23 19 (.force 42 46 (.fork 43 40 63))))]
    [20, 28, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024488420009_1008000007350002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024488420009_1008000017250002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024488420009_1048000007250002,
     True.intro⟩

public theorem win_1024480420009_100800000e250002 : Winning 24 0x1024480420009 0x100800000e250002 :=
  nodePacked 24 2 false
    [(0xedb6fd2b70986db4, .force 12 36 (.fork 6 9 54)),
    (0x240, .force 44 35 (.force 36 12 (.force 40 32 (.fork 42 43 46)))),
    (0x200001000001000, .force 54 6 (.force 42 46 (.force 43 40 (.force 62 2 (.force 58 50 (.fork 63 23 53))))))]
    [15, 39, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024481420009_100800000e258002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024481420009_100800800e250002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024481420009_104800000e250002,
     True.intro⟩

public theorem win_1024480420009_1048000006250002 : Winning 24 0x1024480420009 0x1048000006250002 :=
  nodePacked 57 2 false
    [(0x6db6003330187ff4, .force 42 46 (.force 43 40 (.force 63 23 (.force 47 15 (.fork 35 39 44))))),
    (0x8000200040808000, .force 35 44 (.force 32 33 (.force 42 46 (.force 47 37 (.fork 43 39 40))))),
    (0x8800000000, .force 42 46 (.force 43 40 (.force 63 23 (.force 58 53 (.force 59 56 (.force 15 47 (.fork 11 7 27))))))),
    (0x10000000000, .force 35 44 (.force 32 33 (.force 42 46 (.force 2 62 (.force 47 37 (.force 63 15 (.fork 43 23 39))))))),
    (0xc0000000000, .force 35 44 (.force 33 32 (.force 37 45 (.force 52 7 (.force 36 39 (.force 4 20 (.fork 12 8 24))))))),
    (0x100000000000, .force 42 46 (.force 2 62 (.force 43 40 (.force 63 23 (.force 47 15 (.force 32 37 (.fork 35 33 39))))))),
    (0x800000000000, .force 35 44 (.force 33 32 (.force 37 45 (.force 46 42 (.force 52 7 (.force 36 39 (.force 4 20 (.fork 12 8 24))))))))]
    [24, 27, 46] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060000509428_1000012022202281,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060000509428_1000012002222281,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_2060000509428_1400012002202281,
     True.intro⟩

public theorem win_1024580200028_8000842204008401 : Winning 24 0x1024580200028 0x8000842204008401 :=
  nodePacked 58 1 false
    [(0x633679187b1f7b06, .force 4 55 (.force 6 7 (.fork 22 54 60))),
    (0x8c80000008000d0, .force 44 35 (.force 36 40 (.force 12 24 (.fork 60 22 28)))),
    (0x1000008000400000, .force 35 44 (.force 51 19 (.force 50 49 (.force 18 2 (.force 62 54 (.force 1 61 (.force 9 13 (.fork 25 12 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008222008_a008002009013 : Winning 24 0x1026008222008 0xa008002009013 :=
  nodePacked 8 2 false
    [(0xddd4dd1df5d94ec4, .force 5 53 (.fork 33 18 45)),
    (0x2220200200040000, .force 60 22 (.force 56 52 (.force 40 24 (.force 43 42 (.fork 11 26 59)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222108_a008002009033,
     True.intro⟩

public theorem win_1026008222008_a008002009023 : Winning 24 0x1026008222008 0xa008002009023 :=
  nodePacked 10 2 false
    [(0xfff4dd1df5d94ac4, .fork 33 18 45),
    (0x200200040100, .force 4 55 (.force 35 44 (.force 60 22 (.force 56 52 (.force 26 11 (.force 31 16 (.force 42 58 (.force 43 40 (.fork 23 19 63)))))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222408_a008002009033,
     True.intro⟩

public theorem win_1026c10200200_1008141100001048 : Winning 24 0x1026c10200200 0x1008141100001048 :=
  nodePacked 40 0 false
    [(0xcd96e882efdfcd95, .force 5 53 (.fork 1 13 61)),
    (0x2020000000000022, .force 26 15 (.force 16 31 (.force 24 20 (.fork 25 27 57)))),
    (0x40000000002000, .force 57 25 (.force 53 5 (.fork 61 1 49)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1036c10200200_1208141100001048,
     True.intro⟩

public theorem win_1026c10200200_1208140100001048 : Winning 24 0x1026c10200200 0x1208140100001048 :=
  nodePacked 54 0 false
    [(0xcd94e882efdfcd95, .force 5 53 (.fork 1 13 61)),
    (0x2022010000002022, .force 36 39 (.force 4 55 (.force 20 52 (.force 16 24 (.fork 26 15 31)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_200320a604001_902800100b022,
     True.intro⟩

public theorem win_1026c10200200_1208140200001048 : Winning 24 0x1026c10200200 0x1208140200001048 :=
  nodePacked 54 0 false
    [(0xcd94e991efdfcd95, .force 5 53 (.fork 1 13 61)),
    (0x2022000000002022, .force 36 39 (.force 4 55 (.force 20 52 (.force 16 24 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028006304040_24800400840b000 : Winning 24 0x1028006304040 0x24800400840b000 :=
  nodePacked 60 0 false
    [(0xeca6fd3ff18f07bf, .fork 56 11 52),
    (0x110000000000800, .force 0 40 (.fork 16 31 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028400889001_80888d0800000008 : Winning 24 0x1028400889001 0x80888d0800000008 :=
  nodePacked 59 1 false
    [(0x73767003fa776bf6, .force 37 26 (.fork 36 24 38)),
    (0x400000000000400, .force 36 24 (.fork 37 26 38)),
    (0x5005000000, .force 10 5 (.force 14 13 (.force 2 6 (.force 18 50 (.fork 16 17 32))))),
    (0x2000000000, .force 32 16 (.force 10 5 (.force 27 31 (.force 8 4 (.force 11 9 (.force 26 56 (.fork 24 25 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c001224008_800220e00b000 : Winning 24 0x102c001224008 0x800220e00b000 :=
  nodePacked 49 0 false
    [(0x800000009001d1, .force 61 1 (.force 53 57 (.force 63 58 (.fork 60 22 62)))),
    (0xef74fd1df00d0e06, .force 55 4 (.force 23 7 (.fork 22 20 60))),
    (0x1000000000400020, .force 1 61 (.force 0 2 (.force 16 32 (.force 18 19 (.force 28 20 (.force 35 44 (.force 43 47 (.fork 42 40 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c060000049_8008402004441080 : Winning 24 0x102c060000049 0x8008402004441080 :=
  nodePacked 52 1 false
    [(0x20000000c426, .force 44 35 (.force 60 56 (.force 40 20 (.fork 32 16 36)))),
    (0x66669d1f9bbb2b10, .force 2 1 (.force 60 56 (.force 10 14 (.fork 15 5 45)))),
    (0x1100000000000000, .force 44 35 (.force 32 16 (.force 36 40 (.force 1 2 (.force 4 20 (.fork 21 55 61))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_104609000048a_8000820002488221,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_104609000048a_8200820002488021,
     True.intro⟩

public theorem win_102c060000049_8018402004441000 : Winning 24 0x102c060000049 0x8018402004441000 :=
  nodePacked 7 1 false
    [(0x7f66bd1f9b0bef06, .force 55 23 (.fork 4 5 21)),
    (0xb00010, .force 2 1 (.force 10 14 (.fork 15 5 11))),
    (0x20, .force 55 23 (.force 21 4 (.fork 1 2 61)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c0600000c9_8098402004441000,
     True.intro⟩

public theorem win_102c060000049_8088402004441000 : Winning 24 0x102c060000049 0x8088402004441000 :=
  nodePacked 59 1 false
    [(0x40004002a0106, .force 28 31 (.force 16 32 (.force 20 24 (.force 35 44 (.force 40 60 (.fork 43 42 47)))))),
    (0x76200138990ee30, .force 35 44 (.force 1 2 (.force 21 61 (.force 25 17 (.force 42 8 (.fork 43 40 47)))))),
    (0x10000, .force 2 1 (.force 10 14 (.force 15 5 (.force 60 45 (.force 40 20 (.force 43 42 (.fork 35 44 47))))))),
    (0x1000090812000000, .force 1 2 (.force 61 21 (.force 13 45 (.force 5 9 (.force 7 4 (.fork 15 10 11)))))),
    (0x6000840000000000, .force 2 1 (.force 10 14 (.force 15 5 (.force 44 35 (.force 60 45 (.force 40 20 (.fork 32 16 36))))))),
    (0x300000000000, .force 1 2 (.force 21 61 (.force 25 17 (.force 9 57 (.force 5 13 (.force 7 4 (.fork 15 10 11)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_9240020500841_1000004042228098,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_9240020500841_1080004042228088,
     True.intro⟩

public theorem win_102c060000049_8808402004441000 : Winning 24 0x102c060000049 0x8808402004441000 :=
  nodePacked 55 1 false
    [(0x7776bd1f9b0bef06, .force 7 23 (.fork 4 5 21)),
    (0x200010, .force 28 31 (.force 16 32 (.force 20 24 (.force 35 44 (.force 40 60 (.fork 43 42 47)))))),
    (0x900020, .force 21 4 (.fork 1 2 61))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_104609000028a_8200820002488021,
     True.intro⟩

public theorem win_102e180800800_8000881204008088 : Winning 24 0x102e180800800 0x8000881204008088 :=
  nodePacked 25 0 false
    [(0x7ff0750c797f0777, .force 49 13 (.fork 51 12 50)),
    (0xe000000007000, .force 16 0 (.force 19 27 (.force 17 18 (.force 22 28 (.fork 21 20 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1038406204000_844402800b000 : Winning 24 0x1038406204000 0x844402800b000 :=
  nodePacked 63 0 false
    [(0x59d4b83bd1df0ddd, .force 61 1 (.force 53 58 (.fork 57 9 49))),
    (0x622000000000222, .force 56 11 (.force 60 52 (.force 0 20 (.fork 16 31 32))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym12 (by decide +kernel) (by decide +kernel) win_2046021c08001_d001402221004,
     True.intro⟩

public theorem win_1040006802029_4000000001719004 : Winning 24 0x1040006802029 0x4000000001719004 :=
  nodePacked 28 1 false
    [(0x3bdef3ffe80e4bd2, .force 63 43 (.fork 58 10 53)),
    (0x8420080000000400, .force 1 9 (.force 49 37 (.fork 33 17 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040406204082_4000200048c0d : Winning 24 0x1040406204082 0x4000200048c0d :=
  nodePacked 5 4 false
    [(0xddfaf9f9f9db1150, .force 9 13 (.fork 41 57 61)),
    (0x2200020000002200, .force 8 59 (.force 38 46 (.fork 4 6 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040424001418_8488004002220001 : Winning 24 0x1040424001418 0x8488004002220001 :=
  nodePacked 59 1 false
    [(0x7176f99bd9dd09a2, .force 6 9 (.force 14 2 (.fork 15 13 37))),
    (0x20002200000e244, .force 33 18 (.force 36 24 (.force 52 20 (.force 32 35 (.force 44 40 (.fork 60 28 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042004821041_40004400718010 : Winning 24 0x1042004821041 0x40004400718010 :=
  nodePacked 55 1 false
    [(0x7b0ef38bea0c69a6, .force 58 10 (.force 63 53 (.fork 3 9 43))),
    (0x208, .force 32 47 (.force 58 10 (.force 63 53 (.force 51 59 (.force 49 50 (.force 25 13 (.fork 24 27 36))))))),
    (0x8420080000000400, .force 3 9 (.force 1 2 (.fork 33 18 49)))]
    [24, 28, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1044082841021_8001044710410,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1045082841021_18000045710410),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1044082841021_8000045710410,
     moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1044083841021_8001054710410),
     True.intro⟩

public theorem win_1042004821041_40004401718000 : Winning 24 0x1042004821041 0x40004401718000 :=
  nodePacked 28 1 false
    [(0x86000200040006, .force 4 8 (.force 3 9 (.force 63 43 (.fork 58 10 53)))),
    (0x208, .force 58 10 (.force 60 44 (.force 56 52 (.force 59 57 (.fork 8 4 25))))),
    (0xff38fb99ea086da0, .force 3 9 (.force 1 2 (.fork 33 18 49)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1042014821041_40004401718010,
     True.intro⟩

public theorem win_1042014821001_4401718010 : Winning 24 0x1042014821001 0x4401718010 :=
  nodePacked 55 1 false
    [(0x6a0ee883ea0c6aae, .force 58 10 (.force 60 44 (.force 52 56 (.fork 53 54 63)))),
    (0x1100130800000100, .force 58 10 (.force 63 53 (.force 3 43 (.force 33 18 (.fork 1 2 49))))),
    (0x8420000000000400, .force 44 60 (.force 47 32 (.force 45 46 (.force 33 41 (.force 3 18 (.fork 1 2 49))))))]
    [6, 36, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_30600a0400029_1000000207230402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_30600a0400029_1000000206270402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_30600a0400029_10000002062b0402,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_30600a0400029_100000020e230402,
     True.intro⟩

public theorem win_1042014821001_4401718040 : Winning 24 0x1042014821001 0x4401718040 :=
  nodePacked 54 1 false
    [(0x80a608020004400e, .force 4 8 (.force 60 44 (.force 56 52 (.force 57 51 (.fork 58 10 59))))),
    (0x7b18f399ea082ba0, .force 58 10 (.force 63 53 (.force 3 43 (.force 33 18 (.fork 1 2 49))))),
    (0x400000000000400, .force 60 44 (.force 51 57 (.force 49 50 (.force 25 13 (.fork 8 4 59)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3060028400029_1000000207230402,
     True.intro⟩

public theorem win_1042014821001_40004401718000 : Winning 24 0x1042014821001 0x40004401718000 :=
  nodePacked 6 1 false
    [(0x86000200040006, .force 4 8 (.force 3 9 (.force 63 43 (.fork 58 10 53)))),
    (0x208, .force 58 10 (.force 60 44 (.force 56 52 (.force 59 57 (.fork 8 4 25))))),
    (0xff38fb99ea086da0, .force 3 9 (.force 1 2 (.fork 33 18 49)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1042014821041_40004401718010,
     True.intro⟩

public theorem win_1042080421404_4008000704210001 : Winning 24 0x1042080421404 0x4008000704210001 :=
  nodePacked 35 1 false
    [(0xbfb6fb00608c2bba, .force 36 24 (.force 38 39 (.fork 6 14 54))),
    (0x4000900a00c040, .force 52 7 (.force 60 56 (.force 44 28 (.fork 41 3 38)))),
    (0x4011100000, .force 7 52 (.force 14 6 (.force 15 13 (.force 3 11 (.force 63 47 (.force 43 23 (.fork 41 40 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042080421404_4008000d04210001 : Winning 24 0x1042080421404 0x4008000d04210001 :=
  nodePacked 33 1 false
    [(0xaff6d9d07b98ebf2, .force 3 18 (.fork 41 45 60)),
    (0x1000220000040000, .force 14 6 (.force 13 15 (.fork 49 1 25)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1042280421404_4008000d04210009,
     True.intro⟩

public theorem win_1042082400508_1800000104310201 : Winning 24 0x1042082400508 0x1800000104310201 :=
  nodePacked 40 1 false
    [(0xe7fed0dc6180f0f6, .force 28 19 (.force 41 43 (.fork 33 18 45))),
    (0x2a0208060800, .force 49 13 (.force 51 50 (.fork 19 28 35))),
    (0x10080000, .force 24 56 (.force 41 43 (.fork 33 18 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042082400508_1800010104210201 : Winning 24 0x1042082400508 0x1800010104210201 :=
  nodePacked 20 1 false
    [(0xe766ea0e788ee806, .force 52 7 (.force 36 4 (.force 12 24 (.fork 38 39 51)))),
    (0x9800c0010010f0, .force 13 49 (.force 28 19 (.force 29 30 (.force 45 61 (.fork 33 18 41)))))]
    [36, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1042082421404_4008000704210041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1042082421404_4008000d04210041,
     True.intro⟩

public theorem win_1042482400018_10004304214001 : Winning 24 0x1042482400018 0x10004304214001 :=
  nodePacked 50 1 false
    [(0xbfeafb98799abfe2, .fork 2 18 62),
    (0x4000000000040004, .fork 49 13 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_1042482400018_14004304210001 : Winning 24 0x1042482400018 0x14004304210001 :=
  nodePacked 14 1 false
    [(0xbfeabb980996bfe2, .force 62 2 (.force 30 46 (.fork 28 19 29))),
    (0x4000400070080004, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 15 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042800704800_10412c004800080 : Winning 24 0x1042800704800 0x10412c004800080 :=
  nodePacked 55 0 false
    [(0x8000e00100010001, .force 2 62 (.force 10 6 (.force 8 9 (.force 25 59 (.force 19 28 (.force 3 51 (.force 17 29 (.force 33 18 (.fork 49 1 13))))))))),
    (0x7e7a0916fb0eb77e, .force 32 47 (.fork 0 16 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042800704800_184124004800080 : Winning 24 0x1042800704800 0x184124004800080 :=
  nodePacked 39 0 false
    [(0xfe7a6116fb0fb77f, .fork 47 32 43),
    (0x880100000000, .force 63 0 (.fork 53 5 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_1042802224800_104324024002000 : Winning 24 0x1042802224800 0x104324024002000 :=
  nodePacked 61 0 false
    [(0x8420400000000021, .force 47 32 (.force 43 39 (.fork 59 8 27))),
    (0x5ada0997d9dd97de, .force 63 0 (.fork 53 5 58))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1072880404010_8488c004210080,
     True.intro⟩

public theorem win_1042802224800_2104124024002000 : Winning 24 0x1042802224800 0x2104124024002000 :=
  nodePacked 45 0 false
    [(0x8420000000000021, .force 59 8 (.force 43 27 (.fork 47 32 39))),
    (0x5adac997d9dd97de, .force 63 0 (.fork 53 5 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044001682800_200a00e008088 : Winning 24 0x1044001682800 0x200a00e008088 :=
  nodePacked 51 0 false
    [(0x8000000000000001, .force 54 6 (.force 60 57 (.force 52 56 (.fork 55 4 53)))),
    (0x7774fb1ff0975706, .force 55 4 (.fork 63 0 59)),
    (0x880000000000070, .force 23 20 (.force 34 46 (.fork 0 17 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044001682800_a00200e008088 : Winning 24 0x1044001682800 0xa00200e008088 :=
  nodePacked 39 0 false
    [(0x8880001000001111, .force 2 62 (.force 34 46 (.force 18 50 (.force 16 17 (.fork 20 23 28))))),
    (0x7774fb0ff0974666, .force 4 55 (.force 12 36 (.fork 0 8 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044004882808_802000070d002 : Winning 24 0x1044004882808 0x802000070d002 :=
  nodePacked 61 0 false
    [(0x57f671bf730707f5, .force 27 31 (.fork 43 59 63)),
    (0x800800080000000, .force 63 43 (.fork 58 10 53)),
    (0x8000080000000000, .force 45 29 (.force 46 34 (.force 47 44 (.force 18 33 (.force 32 37 (.fork 16 0 17))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_104609000028a_8200820002488021,
     True.intro⟩

public theorem win_1044004882808_802000870d000 : Winning 24 0x1044004882808 0x802000870d000 :=
  nodePacked 39 0 false
    [(0x5bd6f13ff30703f5, .force 63 43 (.fork 58 10 53)),
    (0x8420080000000400, .force 37 36 (.force 18 33 (.force 16 17 (.fork 32 0 47))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_104608000068a_8200820002488021,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_104608000068a_8200820012408021,
     True.intro⟩

public theorem win_1044004882808_200802000070d000 : Winning 24 0x1044004882808 0x200802000070d000 :=
  nodePacked 1 0 false
    [(0x57f671bf730707f5, .force 27 31 (.fork 43 59 63)),
    (0x8800880080000000, .force 10 58 (.fork 9 5 8))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104400488280a_200802000870d000,
     True.intro⟩

public theorem win_1044018600a00_1310020007000100 : Winning 24 0x1044018600a00 0x1310020007000100 :=
  nodePacked 40 0 false
    [(0x8000080000001011, .force 46 34 (.force 62 2 (.force 30 14 (.force 31 29 (.fork 23 19 20))))),
    (0x6426f0bfe09fe4ee, .force 59 43 (.force 63 0 (.fork 55 4 51))),
    (0x88000000000000, .force 54 6 (.force 23 20 (.force 63 0 (.fork 43 3 59))))]
    [54, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054018600a00_1350020007000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1054018600a00_1b10020007000100,
     True.intro⟩

public theorem win_1044018600a00_1350020007000000 : Winning 24 0x1044018600a00 0x1350020007000000 :=
  nodePacked 51 0 false
    [(0x6406f0bfe09ff4ef, .force 59 43 (.fork 55 4 63)),
    (0x8000010000000010, .force 8 10 (.force 50 49 (.force 34 46 (.fork 2 18 62)))),
    (0x20080000000000, .force 55 4 (.fork 63 0 59))]
    [8, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20260a8401001_10011072b0000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20260a8401001_1101107230000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20260a8401001_1001117230000,
     True.intro⟩

public theorem win_1044018600a00_1b10020007000000 : Winning 24 0x1044018600a00 0x1b10020007000000 :=
  nodePacked 58 0 false
    [(0x8028000000000401, .force 54 6 (.fork 62 2 50)),
    (0x6086f9bfe09ff0fe, .force 8 10 (.fork 63 0 53))]
    [8, 54] (by decide +kernel)
    ⟨transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_10640a8440100_1172b0001,
     transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_10640a8440100_5072b0001,
     True.intro⟩

public theorem win_104402002c014_808c400400001101 : Winning 24 0x104402002c014 0x808c400400001101 :=
  nodePacked 59 1 false
    [(0x7372bb9bdbfd2aaa, .force 26 37 (.fork 10 6 58)),
    (0x440, .force 37 26 (.force 36 39 (.force 52 20 (.fork 22 7 62)))),
    (0x400002004000000, .force 6 10 (.fork 22 54 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_104402002c104_880c400400001011 : Winning 24 0x104402002c104 0x880c400400001011 :=
  nodePacked 55 1 false
    [(0x7372bb9bdbfd2aaa, .force 26 37 (.fork 10 6 58)),
    (0x440, .force 37 26 (.force 39 36 (.force 7 23 (.fork 22 52 62)))),
    (0x400002004000000, .force 6 10 (.fork 22 54 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_104402448c000_100c0021d0001000 : Winning 24 0x104402448c000 0x100c0021d0001000 :=
  nodePacked 44 0 false
    [(0xa9b2eb9e0bb72bbb, .force 10 58 (.fork 2 6 62)),
    (0x4200000000000004, .force 54 6 (.force 58 10 (.force 63 53 (.force 41 35 (.force 11 56 (.force 3 7 (.fork 43 23 40))))))),
    (0x400000000000440, .force 41 35 (.force 11 56 (.force 3 7 (.force 43 40 (.force 63 23 (.force 0 21 (.fork 2 1 62)))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1060816808800_1308002188080008,
     True.intro⟩

public theorem win_104402448c000_104c0021d0000000 : Winning 24 0x104402448c000 0x104c0021d0000000 :=
  nodePacked 57 0 false
    [(0x29b0bb9a09b70fff, .force 12 13 (.fork 46 34 63)),
    (0x4002000002002000, .force 58 10 (.force 63 53 (.fork 46 12 34))),
    (0x8000400400000000, .force 58 10 (.force 59 56 (.force 25 8 (.force 24 27 (.fork 12 13 36))))),
    (0x400000000000000, .force 62 2 (.force 12 13 (.fork 46 34 63)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_1080486608100_8818002008030801,
     True.intro⟩

public theorem win_1044042801021_8000004750410 : Winning 24 0x1044042801021 0x8000004750410 :=
  nodePacked 31 1 false
    [(0x7fe2bb2b00026bca, .force 19 27 (.force 46 34 (.fork 29 28 63))),
    (0x8014408408008004, .force 36 24 (.force 28 29 (.force 44 60 (.force 40 32 (.fork 41 35 43))))),
    (0x1000000, .force 28 29 (.force 46 34 (.force 14 62 (.force 60 44 (.fork 15 13 45))))),
    (0x20000000, .force 46 34 (.force 14 62 (.force 13 15 (.force 37 49 (.fork 36 24 39)))))]
    [19, 28, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2801021_80000047d0410,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c3801021_8001014750410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2801021_8001004750410,
     True.intro⟩

public theorem win_1044042801021_8001004740410 : Winning 24 0x1044042801021 0x8001004740410 :=
  nodePacked 52 1 false
    [(0x80040800a000624e, .force 16 32 (.force 60 56 (.force 44 28 (.force 45 15 (.fork 46 34 47))))),
    (0x7fe2b3ab190a8980, .force 46 34 (.force 63 29 (.force 3 43 (.force 9 6 (.fork 1 2 13))))),
    (0x400400000000, .force 60 56 (.force 15 45 (.force 13 14 (.force 37 49 (.fork 32 16 47)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_3060028400029_1000000207230402,
     True.intro⟩

public theorem win_1044082041021_8000044710410 : Winning 24 0x1044082041021 0x8000044710410 :=
  nodePacked 23 1 false
    [(0x7fe6b3a9080aebc6, .force 46 34 (.force 63 29 (.fork 3 33 43))),
    (0x200000008, .force 8 59 (.force 46 34 (.force 63 29 (.force 15 47 (.force 13 14 (.force 37 49 (.fork 36 24 39))))))),
    (0x8000480420000000, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [24, 28, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044082841021_8000045710410,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044083841021_8001054710410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044082841021_8001044710410,
     moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045082841021_18000045710410),
     True.intro⟩

public theorem win_1044082041021_8000044e10410 : Winning 24 0x1044082041021 0x8000044e10410 :=
  nodePacked 20 1 false
    [(0x20000624e, .force 8 59 (.force 24 36 (.fork 40 56 60))),
    (0xfff6fbbd390a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044082101021_8000004e50410 : Winning 24 0x1044082101021 0x8000004e50410 :=
  nodePacked 30 1 false
    [(0x7ff6bbbb0900ebce, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 24 36 (.force 40 60 (.fork 8 56 59)))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2101021_8000004e70410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2101021_8000004ed0410,
     True.intro⟩

public theorem win_1044082101021_8000044e10410 : Winning 24 0x1044082101021 0x8000044e10410 :=
  nodePacked 18 1 false
    [(0x20000624e, .force 8 59 (.force 24 36 (.fork 40 56 60))),
    (0xfff6fbbd390a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044082801021_8000004750410 : Winning 24 0x1044082801021 0x8000004750410 :=
  nodePacked 30 1 false
    [(0x7fe2bb2b00026bca, .force 19 27 (.force 46 34 (.fork 29 28 63))),
    (0x8014408408008004, .force 36 24 (.force 28 29 (.force 44 60 (.force 40 32 (.fork 41 35 43))))),
    (0x1000000, .force 28 29 (.force 46 34 (.force 14 62 (.force 60 44 (.fork 15 13 45))))),
    (0x20000000, .force 46 34 (.force 14 62 (.force 13 15 (.force 37 49 (.fork 36 24 39)))))]
    [19, 28, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2801021_80000047d0410,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c3801021_8001014750410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2801021_8001004750410,
     True.intro⟩

public theorem win_1044082801021_8000005710410 : Winning 24 0x1044082801021 0x8000005710410 :=
  nodePacked 28 1 false
    [(0x7fe6bbab080aebce, .force 46 34 (.fork 29 30 63)),
    (0x8000000000040000, .force 30 29 (.force 60 44 (.force 46 34 (.force 14 62 (.fork 15 13 45))))),
    (0x400420000000, .force 44 60 (.force 41 35 (.force 43 40 (.force 3 63 (.fork 9 6 57)))))]
    [30, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092801021_8000045710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092801021_8001005710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092801021_18000005710410,
     True.intro⟩

public theorem win_1044082801021_8000044710410 : Winning 24 0x1044082801021 0x8000044710410 :=
  nodePacked 18 1 false
    [(0x7fe6b3a9080aebc6, .force 46 34 (.force 63 29 (.fork 3 33 43))),
    (0x200000008, .force 8 59 (.force 46 34 (.force 63 29 (.force 15 47 (.force 13 14 (.force 37 49 (.fork 36 24 39))))))),
    (0x8000480420000000, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [24, 28, 36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044082841021_8000045710410,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044083841021_8001054710410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044082841021_8001044710410,
     moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045082841021_18000045710410),
     True.intro⟩

public theorem win_1044082801021_8001004710410 : Winning 24 0x1044082801021 0x8001004710410 :=
  nodePacked 52 1 false
    [(0x6ee6a8aa080ae3ce, .force 46 34 (.force 60 56 (.force 28 44 (.fork 29 30 63)))),
    (0x1100130100000800, .force 46 34 (.force 63 29 (.force 3 43 (.force 9 6 (.fork 1 2 13))))),
    (0x8000400420000000, .force 56 60 (.force 59 8 (.force 57 58 (.force 9 41 (.force 3 6 (.fork 1 2 13))))))]
    [18, 24, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0400029_1000000207230402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0400029_1000000206270402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0400029_10000002062b0402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0400029_100000020e230402,
     True.intro⟩

end TicTacToe.Qubic
