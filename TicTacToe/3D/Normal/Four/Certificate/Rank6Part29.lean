module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2000c08401_8040004200028 : Winning 27 0x2000c08401 0x8040004200028 :=
  nodePacked 12 1 false
    [(0x80a0000000000202, .force 4 8 (.force 52 7 (.force 36 20 (.force 38 39 (.force 6 54 (.fork 14 2 13)))))),
    (0x810009000000004, .force 8 4 (.force 9 11 (.force 13 14 (.force 25 49 (.force 41 57 (.force 45 33 (.force 60 30 (.fork 28 19 44)))))))),
    (0x7707fb077b160910, .force 7 52 (.force 14 13 (.force 6 2 (.force 39 55 (.fork 38 36 54))))),
    (0x40004000000040, .force 4 8 (.force 14 13 (.force 52 7 (.force 20 36 (.force 60 40 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))))),
    (0x80, .force 4 8 (.force 14 13 (.force 6 2 (.force 38 54 (.force 36 39 (.force 20 52 (.force 60 40 (.force 28 44 (.fork 24 16 48))))))))),
    (0x6000, .force 4 8 (.force 52 7 (.force 36 20 (.force 38 39 (.force 48 24 (.force 16 32 (.force 54 6 (.force 53 55 (.force 63 58 (.force 29 46 (.force 31 47 (.force 30 28 (.fork 60 45 56)))))))))))))]
    [16, 19, 31, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c09401_8040004210028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c09401_8040004280028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c09401_8040084200028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000c09401_8040804200028,
     True.intro⟩

public theorem win_200140400c_100d002001000 : Winning 27 0x200140400c 0x100d002001000 :=
  nodePacked 51 0 false
    [(0x1000000000aee3, .force 35 19 (.force 42 62 (.force 32 47 (.force 33 34 (.fork 41 45 60))))),
    (0xffe6ff0ffcbf0110, .force 0 1 (.force 10 6 (.force 15 5 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200140400c_900d000001000 : Winning 27 0x200140400c 0x900d000001000 :=
  nodePacked 25 0 false
    [(0xbbf0fb0ff0bf2bb3, .force 10 6 (.force 42 62 (.fork 26 27 58))),
    (0x4404040004000440, .force 49 13 (.force 41 60 (.force 33 45 (.fork 1 0 17)))),
    (0x8000, .force 27 26 (.force 0 1 (.force 28 19 (.force 20 16 (.fork 60 40 41)))))]
    [27, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002441900_1001220240000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002441900_1011220200000008,
     True.intro⟩

public theorem win_2001408041_100d002001000 : Winning 27 0x2001408041 0x100d002001000 :=
  nodePacked 51 1 false
    [(0xffe6ff0ffcbf6b0e, .force 5 10 (.fork 7 4 52)),
    (0x10000000000090, .force 10 5 (.force 2 14 (.force 42 62 (.force 47 32 (.fork 63 21 31))))),
    (0x420, .force 17 34 (.force 7 52 (.force 3 11 (.force 1 2 (.force 33 49 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001408041_900d000001000 : Winning 27 0x2001408041 0x900d000001000 :=
  nodePacked 25 1 false
    [(0xffe4ff0ffcbf4b0e, .force 49 13 (.force 5 10 (.fork 7 4 52))),
    (0x100000000024b0, .force 28 19 (.force 20 16 (.force 60 40 (.force 45 30 (.fork 41 3 33)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002448201_1011220200000008,
     True.intro⟩

public theorem win_2001408408_e210020 : Winning 27 0x2001408408 0xe210020 :=
  nodePacked 31 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 48 18 (.force 12 36 (.force 6 9 (.fork 14 2 13))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081408408_e230020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2081408408_2e210020,
     True.intro⟩

public theorem win_2001408408_e220020 : Winning 27 0x2001408408 0xe220020 :=
  nodePacked 29 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 48 18 (.force 12 36 (.force 6 9 (.fork 14 2 13))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002849400_44710020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002849400_c4700020,
     True.intro⟩

public theorem win_2001408408_2e200020 : Winning 27 0x2001408408 0x2e200020 :=
  nodePacked 17 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 48 18 (.force 12 36 (.force 6 9 (.fork 14 2 13))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428408_2e210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001428408_ae200020,
     True.intro⟩

public theorem win_2001408408_8e200020 : Winning 27 0x2001408408 0x8e200020 :=
  nodePacked 16 0 false
    [(0xffefffdf50147357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.force 33 45 (.force 48 18 (.force 12 36 (.force 6 9 (.fork 14 2 13))))))]
    [17, 19, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418408_8e220020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418408_8e280020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418408_8ea00020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001418408_ae200020,
     True.intro⟩

public theorem win_2001618000_e100021 : Winning 27 0x2001618000 0xe100021 :=
  nodePacked 41 1 false
    [(0x200240000006, .force 7 52 (.fork 3 11 60)),
    (0x8, .force 45 33 (.force 52 7 (.force 60 30 (.force 48 56 (.force 12 36 (.force 13 14 (.fork 61 1 29))))))),
    (0xefffddddb08e7fd0, .force 60 3 (.fork 45 30 33))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6002258000_8000044420021,
     True.intro⟩

public theorem win_2002081808_3070000008000 : Winning 27 0x2002081808 0x3070000008000 :=
  nodePacked 43 0 false
    [(0xfff4f097fdf767f7, .fork 51 35 38),
    (0x4800000000, .force 27 59 (.fork 23 31 63))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_203a008001_1000140004201400,
     True.intro⟩

public theorem win_2002081808_30e0000008000 : Winning 27 0x2002081808 0x30e0000008000 :=
  nodePacked 40 0 false
    [(0xfff4f097fdf767f7, .fork 51 35 38),
    (0x4800000000, .force 9 6 (.force 8 10 (.force 0 4 (.force 60 20 (.fork 28 22 44)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2102808011_b000000701000,
     True.intro⟩

public theorem win_2002081808_b060000008000 : Winning 27 0x2002081808 0xb060000008000 :=
  nodePacked 50 0 false
    [(0x65b0701f002625b7, .force 6 9 (.force 22 28 (.force 38 54 (.force 26 14 (.force 27 24 (.force 23 31 (.fork 43 59 63))))))),
    (0x1200000004004000, .force 6 9 (.force 22 28 (.force 52 7 (.force 54 38 (.force 53 55 (.force 21 5 (.force 23 20 (.force 27 31 (.fork 43 59 63))))))))),
    (0x88008000e1910000, .force 6 9 (.force 22 28 (.force 7 52 (.force 4 5 (.force 0 8 (.force 38 54 (.force 14 26 (.fork 2 1 10)))))))),
    (0x4000000000, .force 6 9 (.force 22 28 (.force 7 52 (.force 5 4 (.force 21 53 (.force 17 29 (.force 16 18 (.force 31 26 (.fork 23 20 27))))))))),
    (0x40000000000000, .force 22 28 (.force 7 52 (.force 9 6 (.force 8 10 (.force 0 4 (.force 2 1 (.force 18 34 (.force 26 30 (.force 27 24 (.force 43 59 (.fork 23 31 63)))))))))))]
    [6, 9, 22, 27, 28, 39, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_806000004b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_806020000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_806000040b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_806800000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_1806000000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_806000800b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_807000000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002802004088_80e000000b000,
     True.intro⟩

public theorem win_2002281008_1048020000410000 : Winning 27 0x2002281008 0x1048020000410000 :=
  nodePacked 57 0 false
    [(0xcd95fd9ffd96cf97, .force 53 5 (.fork 49 13 61)),
    (0x20000000000020, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 8 4 (.fork 42 59 63)))))),
    (0x2002004000002000, .force 6 9 (.force 5 53 (.force 4 7 (.force 0 8 (.force 2 1 (.fork 10 14 15))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200a00c009_e084004001000,
     True.intro⟩

public theorem win_2002281008_1208020000410000 : Winning 27 0x2002281008 0x1208020000410000 :=
  nodePacked 54 0 false
    [(0xcd95fddffd96cd95, .force 5 53 (.force 9 6 (.fork 13 1 49))),
    (0x2022000000002262, .force 29 17 (.force 63 46 (.force 23 43 (.force 31 27 (.force 15 47 (.force 48 26 (.force 36 24 (.force 39 38 (.fork 7 11 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400019_400d004080 : Winning 27 0x2002400019 0x400d004080 :=
  nodePacked 50 1 false
    [(0x4800440040001106, .force 19 28 (.force 51 35 (.fork 49 13 48))),
    (0xb7fbbb9fb0bfae60, .force 2 1 (.force 42 62 (.fork 8 12 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400019_400400d000080 : Winning 27 0x2002400019 0x400400d000080 :=
  nodePacked 14 1 false
    [(0xfef9fe9ff0bf0e66, .force 12 8 (.fork 13 15 49)),
    (0x10201000000b100, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400019_8004004005080 : Winning 27 0x2002400019 0x8004004005080 :=
  nodePacked 50 1 false
    [(0x6, .force 60 41 (.force 20 40 (.force 52 36 (.force 28 19 (.force 16 24 (.fork 48 32 56)))))),
    (0x1202020000000660, .force 2 1 (.force 18 34 (.force 42 62 (.force 32 47 (.fork 48 16 33))))),
    (0xedf1fd9ff9bf8900, .force 13 49 (.force 1 2 (.force 9 5 (.fork 41 57 60))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2002411801_111020014008000,
     True.intro⟩

public theorem win_2002400019_c004004001080 : Winning 27 0x2002400019 0xc004004001080 :=
  nodePacked 14 1 false
    [(0x6, .force 28 19 (.force 60 41 (.force 20 40 (.force 16 24 (.force 48 32 (.fork 52 36 56)))))),
    (0xeff1dd99f9b98f60, .force 49 13 (.force 1 2 (.force 33 17 (.fork 41 45 60)))),
    (0x1000220600062000, .force 2 1 (.force 10 6 (.force 5 15 (.force 21 53 (.fork 42 62 63)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002401803_1110020004002008,
     True.intro⟩

public theorem win_200240001a_888004000202000 : Winning 27 0x200240001a 0x888004000202000 :=
  nodePacked 63 0 false
    [(0x7000460400020005, .force 7 52 (.force 15 11 (.force 31 47 (.force 19 28 (.fork 23 27 43))))),
    (0x777b99bfd9ddfe0, .force 2 0 (.force 62 42 (.fork 60 41 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240001a_8088004000202000 : Winning 27 0x200240001a 0x8088004000202000 :=
  nodePacked 59 0 false
    [(0x5, .force 42 8 (.force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60))))),
    (0x7777fb9ffd9fcee0, .force 0 2 (.fork 8 12 42)),
    (0x40000001100, .force 0 2 (.force 7 52 (.force 5 6 (.fork 15 10 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240004a_2000020020222000 : Winning 27 0x200240004a 0x2000020020222000 :=
  nodePacked 45 0 false
    [(0xdfb7dd9fdd9dcdb5, .force 12 9 (.fork 38 51 54)),
    (0x48004000001200, .force 7 52 (.force 15 11 (.force 26 48 (.fork 30 18 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20024000c1_8010024000000018 : Winning 27 0x20024000c1 0x8010024000000018 :=
  nodePacked 21 1 false
    [(0x7feea58609006f26, .force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.fork 26 15 31))))),
    (0x1400100009000, .force 28 19 (.force 29 17 (.force 31 30 (.force 16 26 (.fork 20 23 24))))),
    (0x700d0000, .force 5 53 (.force 10 15 (.force 2 14 (.force 13 49 (.force 9 1 (.force 8 11 (.fork 42 59 62))))))),
    (0x80020000, .force 13 49 (.force 28 19 (.force 5 53 (.force 15 10 (.force 48 26 (.force 16 32 (.fork 20 23 24))))))),
    (0x4000000, .force 5 53 (.force 10 15 (.force 17 29 (.force 19 28 (.force 18 16 (.force 34 51 (.fork 2 14 50)))))))]
    [20, 23, 35, 36, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_8010024000100018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_8010024000800018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_8010024800000018,
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002622201_8002024220001002),
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e000c1_80100a4000100018),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_8010124000000018,
     True.intro⟩

public theorem win_20024000c1_8010024000000028 : Winning 27 0x20024000c1 0x8010024000000028 :=
  nodePacked 42 1 false
    [(0x765e197fd3f0a02, .force 2 62 (.force 8 59 (.force 14 10 (.force 13 49 (.fork 12 4 15))))),
    (0x488a000000006514, .force 19 28 (.force 32 47 (.force 16 48 (.force 18 17 (.force 26 30 (.force 27 24 (.fork 31 21 23))))))),
    (0x9000, .force 2 62 (.force 10 14 (.force 26 58 (.force 24 27 (.force 28 19 (.force 16 20 (.fork 32 47 48))))))),
    (0x3000000000000000, .force 8 59 (.force 13 49 (.force 12 4 (.force 14 15 (.fork 2 10 62)))))]
    [23, 35, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004200038_1080042000100041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004200038_1080042100000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004200038_1080052000000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004200038_1080842000000041,
     True.intro⟩

public theorem win_20024000c1_8010024000800008 : Winning 27 0x20024000c1 0x8010024000800008 :=
  nodePacked 43 1 false
    [(0x7a0ae186c9003306, .force 5 4 (.force 15 10 (.force 19 28 (.force 21 53 (.force 48 26 (.force 16 32 (.fork 17 18 29))))))),
    (0x84000000204400, .force 4 5 (.force 8 12 (.force 19 28 (.force 59 42 (.force 27 11 (.force 26 24 (.force 18 30 (.force 16 17 (.fork 48 15 32))))))))),
    (0x100040004000800, .force 5 4 (.force 10 15 (.force 19 28 (.force 21 53 (.force 17 29 (.force 18 16 (.force 34 51 (.fork 2 14 50)))))))),
    (0x8000, .force 5 4 (.force 19 28 (.force 21 53 (.force 17 29 (.force 16 18 (.force 31 26 (.force 51 34 (.force 49 13 (.fork 48 32 50))))))))),
    (0x4610001300d0000, .force 5 4 (.force 10 15 (.force 2 14 (.force 13 49 (.force 9 1 (.force 8 11 (.fork 42 59 62))))))),
    (0x1000120000, .force 4 5 (.force 8 12 (.force 13 49 (.force 42 59 (.force 2 62 (.force 10 14 (.force 26 58 (.force 32 47 (.fork 48 15 16)))))))))]
    [4, 5, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004200038_1080042000100081,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004200038_1080042000100041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004200038_1080042100100001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004200038_1080842000100001,
     True.intro⟩

public theorem win_20024000c1_8010024800000008 : Winning 27 0x20024000c1 0x8010024800000008 :=
  nodePacked 44 1 false
    [(0x6fe7e597ed37ee06, .force 4 5 (.force 12 8 (.fork 28 19 60))),
    (0x1008000000001100, .force 19 28 (.force 5 4 (.force 15 10 (.force 21 53 (.force 48 26 (.force 16 32 (.fork 17 18 29))))))),
    (0x10000000, .force 13 49 (.force 5 4 (.force 9 1 (.force 10 15 (.force 8 11 (.force 42 59 (.fork 2 14 62)))))))]
    [4, 5, 19, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402201_8002124000001002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402201_8002124000001020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402201_8002124010001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402201_8002124020001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802402201_8002524000001000,
     True.intro⟩

public theorem win_20024000c1_80100a4000000008 : Winning 27 0x20024000c1 0x80100a4000000008 :=
  nodePacked 23 1 false
    [(0x7fcfe087fd0fff06, .force 5 4 (.fork 21 20 53)),
    (0x200030, .force 19 28 (.force 27 31 (.force 26 24 (.force 15 48 (.fork 39 51 55))))),
    (0x20001000100000, .force 4 5 (.force 13 49 (.force 12 8 (.force 15 14 (.force 19 28 (.force 27 31 (.fork 26 24 48)))))))]
    [35, 40, 42, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c000c1_80100a4800000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c000c1_80100b4000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c000c1_80100e4000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c000c1_80101a4000000008,
     True.intro⟩

public theorem win_20024000c1_8010124000000008 : Winning 27 0x20024000c1 0x8010124000000008 :=
  nodePacked 35 1 false
    [(0x204a600620023002, .force 28 19 (.force 5 4 (.force 15 10 (.force 48 26 (.force 16 32 (.force 20 24 (.fork 21 23 53))))))),
    (0x5b048580dd0dcf04, .force 49 13 (.force 5 4 (.force 21 53 (.force 17 29 (.force 33 1 (.fork 34 32 51)))))),
    (0x1000300000, .force 4 5 (.force 49 13 (.force 8 12 (.force 42 59 (.force 32 47 (.force 34 33 (.force 48 16 (.fork 51 17 50)))))))),
    (0x421000100000000, .force 5 4 (.force 10 15 (.force 2 14 (.force 42 62 (.force 8 59 (.force 9 11 (.fork 13 1 49))))))),
    (0x80000000000000, .force 4 5 (.force 12 8 (.force 13 49 (.force 15 14 (.force 28 19 (.force 26 48 (.force 24 27 (.force 16 20 (.force 31 21 (.fork 30 18 29))))))))))]
    [4, 5, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024c0801_8100020014010008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024c0801_8100020014020008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024c0801_8100020014800008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024c0801_81000a0014000008,
     True.intro⟩

public theorem win_20024000c8_1000400080b000 : Winning 27 0x20024000c8 0x1000400080b000 :=
  nodePacked 14 0 false
    [(0x20000000200031, .force 10 2 (.force 28 19 (.force 41 60 (.force 9 57 (.force 8 11 (.force 45 33 (.force 42 59 (.force 47 32 (.force 46 44 (.force 30 62 (.fork 26 18 58))))))))))),
    (0x406, .force 5 4 (.force 21 53 (.force 17 29 (.force 19 28 (.force 18 16 (.force 33 48 (.fork 41 45 60))))))),
    (0x3f4ffb8ffd0f0b00, .force 2 10 (.force 0 1 (.force 5 4 (.force 42 62 (.fork 21 53 63))))),
    (0x80001000100000, .force 2 10 (.force 0 1 (.force 42 62 (.force 21 63 (.fork 5 4 53))))),
    (0xc000040000000000, .force 5 4 (.force 2 10 (.force 21 53 (.force 41 60 (.fork 1 0 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400209_1001000044048000 : Winning 27 0x2002400209 0x1001000044048000 :=
  nodePacked 45 1 false
    [(0xeceeddddb9bb7df6, .fork 41 33 57),
    (0x300020200000000, .force 52 7 (.force 13 49 (.fork 1 2 5)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5004208028_d00000b001000,
     True.intro⟩

public theorem win_2002400409_70200000024 : Winning 27 0x2002400409 0x70200000024 :=
  nodePacked 43 1 false
    [(0x77eff0dd65377352, .force 7 52 (.force 11 15 (.force 19 28 (.force 27 59 (.fork 23 31 63))))),
    (0x810000088008880, .force 23 63 (.force 21 20 (.force 19 28 (.force 51 35 (.fork 17 29 34))))),
    (0x8000000010880000, .force 7 52 (.force 15 11 (.force 13 49 (.force 12 14 (.force 6 9 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400409_e0200000024 : Winning 27 0x2002400409 0xe0200000024 :=
  nodePacked 40 1 false
    [(0xefb7e09deda7e992, .force 28 19 (.force 60 20 (.force 12 44 (.force 38 51 (.fork 6 9 54))))),
    (0x48104010081240, .force 7 52 (.force 15 11 (.force 26 48 (.force 60 20 (.fork 30 18 45))))),
    (0x1000000000100000, .force 13 49 (.force 7 52 (.force 15 11 (.force 12 14 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240040a_2000020004200820 : Winning 27 0x200240040a 0x2000020004200820 :=
  nodePacked 56 0 false
    [(0x8048044000005245, .force 49 13 (.force 33 17 (.force 48 18 (.fork 52 7 60)))),
    (0x5eb7f99f799ea190, .force 2 0 (.force 6 14 (.force 38 54 (.fork 12 9 51))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_12802401010_80124000300002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_12802401010_2080124000300000,
     True.intro⟩

public theorem win_200240040a_2000020004210020 : Winning 27 0x200240040a 0x2000020004210020 :=
  nodePacked 31 0 false
    [(0x4810040000008385, .force 49 13 (.force 19 28 (.force 33 17 (.force 48 18 (.fork 51 35 50))))),
    (0x96eff9df799e7050, .force 7 52 (.force 11 15 (.force 8 9 (.force 42 59 (.fork 2 0 62)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208240040a_2000020004210820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208240040a_2100020004210020,
     True.intro⟩

public theorem win_200240040a_2000020084200020 : Winning 27 0x200240040a 0x2000020084200020 :=
  nodePacked 16 0 false
    [(0xdefdfddd0990d3d5, .force 19 28 (.force 17 18 (.fork 49 13 33))),
    (0x20002700e2000, .force 2 0 (.force 6 14 (.force 38 54 (.fork 12 9 51))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200241040a_2000020084200820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200241040a_2100020084200020,
     True.intro⟩

public theorem win_200240040a_2100020004200020 : Winning 27 0x200240040a 0x2100020004200020 :=
  nodePacked 11 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 2 0 (.fork 42 59 62)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400c0a_2100020004210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400c0a_2100020084200020,
     True.intro⟩

public theorem win_200240040c_1001040004000042 : Winning 27 0x200240040c 0x1001040004000042 :=
  nodePacked 15 0 false
    [(0xeeeefbdff9bf7331, .fork 7 11 52),
    (0x880, .force 19 28 (.force 51 35 (.force 39 27 (.fork 38 12 36)))),
    (0x100000000000000, .force 52 7 (.force 19 28 (.force 51 35 (.force 39 27 (.fork 38 12 36)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200240840c_1011040004000042,
     True.intro⟩

public theorem win_2002400803_1100020004002008 : Winning 27 0x2002400803 0x1100020004002008 :=
  nodePacked 12 2 false
    [(0xeee7fc0ff8afc664, .force 52 7 (.force 4 8 (.force 36 20 (.fork 38 39 51)))),
    (0x110, .force 19 28 (.force 51 38 (.force 17 34 (.force 16 18 (.force 48 32 (.fork 49 33 50)))))),
    (0x801d001100080, .force 8 4 (.force 10 9 (.force 5 15 (.force 21 53 (.fork 42 59 63)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002401803_1110020004002008,
     True.intro⟩

public theorem win_2002400803_1102020004000008 : Winning 27 0x2002400803 0x1102020004000008 :=
  nodePacked 51 2 false
    [(0xccc4dddbd99d50d4, .force 17 34 (.force 21 29 (.force 5 53 (.force 9 13 (.fork 10 8 15))))),
    (0x220120042002a520, .force 52 7 (.force 38 12 (.force 36 39 (.force 4 20 (.force 55 21 (.fork 54 6 53)))))),
    (0x20000000200200, .force 38 12 (.force 6 54 (.force 39 36 (.force 15 27 (.force 5 10 (.fork 7 4 52))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2802408003_1000124010002008,
     True.intro⟩

public theorem win_2002400803_1110020004000008 : Winning 27 0x2002400803 0x1110020004000008 :=
  nodePacked 48 2 false
    [(0xeee0fdd9f9bdd7f4, .force 49 13 (.force 17 33 (.fork 51 34 50))),
    (0xe000600022000, .force 19 28 (.force 32 16 (.force 42 47 (.force 21 63 (.force 59 8 (.force 27 43 (.fork 23 20 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400c08_100020004200022 : Winning 27 0x2002400c08 0x100020004200022 :=
  nodePacked 61 0 false
    [(0xdeedfddd799c5355, .force 13 49 (.fork 7 15 52)),
    (0x1200020002a080, .force 9 8 (.force 19 28 (.force 51 35 (.fork 12 6 38))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004281100_4800040012500000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14004281100_800040012500004,
     True.intro⟩

public theorem win_2002400c08_100020004210020 : Winning 27 0x2002400c08 0x100020004210020 :=
  nodePacked 31 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 19 28 (.force 27 23 (.fork 59 42 43))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082400c08_100020004210022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082400c08_2100020004210020,
     True.intro⟩

public theorem win_2002400c08_100020084200020 : Winning 27 0x2002400c08 0x100020084200020 :=
  nodePacked 16 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 9 8 (.force 19 28 (.force 51 35 (.fork 12 6 38))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410c08_100020084200022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410c08_2100020084200020,
     True.intro⟩

public theorem win_2002400c08_2100020004200020 : Winning 27 0x2002400c08 0x2100020004200020 :=
  nodePacked 1 0 false
    [(0xdeeffddf799e7355, .fork 7 15 52),
    (0x10000000008080, .force 8 9 (.force 2 0 (.fork 42 59 62)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400c0a_2100020004210020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002400c0a_2100020084200020,
     True.intro⟩

public theorem win_2002401048_40000010008221 : Winning 27 0x2002401048 0x40000010008221 :=
  nodePacked 10 1 false
    [(0xeea4fd0be0bd4116, .force 13 49 (.force 52 7 (.force 60 41 (.force 48 56 (.force 38 51 (.fork 36 24 39)))))),
    (0x11100d40d000880, .force 13 49 (.force 41 60 (.force 45 33 (.force 29 61 (.force 63 46 (.force 23 43 (.fork 21 17 20))))))),
    (0x1002020000020000, .force 51 38 (.force 2 14 (.force 35 19 (.force 42 62 (.force 32 47 (.force 33 34 (.force 18 48 (.fork 26 30 58)))))))),
    (0x8000000000000, .force 13 49 (.force 52 7 (.force 60 41 (.force 48 56 (.force 24 36 (.force 18 33 (.fork 26 27 30)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002401448_4000001000a221,
     True.intro⟩

public theorem win_2002401048_40000010008601 : Winning 27 0x2002401048 0x40000010008601 :=
  nodePacked 5 1 false
    [(0xffafffdfedbf6006, .fork 7 4 52),
    (0x10000000000090, .force 13 49 (.force 41 60 (.force 45 33 (.force 61 29 (.fork 21 1 53)))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002401068_40000010008701,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002401068_40000010008e01,
     True.intro⟩

public theorem win_2002408003_40024800002040 : Winning 27 0x2002408003 0x40024800002040 :=
  nodePacked 44 2 false
    [(0xcfbecd9589b34fb4, .force 26 48 (.force 30 18 (.force 60 45 (.fork 28 12 19)))),
    (0x30012002740c1008, .force 5 10 (.force 21 53 (.force 20 23 (.force 52 7 (.force 36 4 (.force 32 40 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408003_40124000002040 : Winning 27 0x2002408003 0x40124000002040 :=
  nodePacked 35 2 false
    [(0x100800001008100c, .force 10 5 (.force 26 48 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0xefb7ed97edb74fb0, .force 19 28 (.fork 3 2 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408003_1000024800002008 : Winning 27 0x2002408003 0x1000024800002008 :=
  nodePacked 44 2 false
    [(0xeeeeed8700104ff4, .force 19 28 (.force 26 48 (.force 18 30 (.force 27 24 (.force 16 17 (.fork 31 21 23)))))),
    (0x111000000001000, .force 5 10 (.force 21 53 (.force 20 23 (.force 29 17 (.force 63 42 (.force 31 47 (.fork 28 19 30))))))),
    (0x10fd070000, .force 5 10 (.force 7 52 (.force 21 53 (.force 42 63 (.force 8 59 (.fork 4 6 12)))))),
    (0xa00000, .force 19 28 (.force 26 48 (.force 18 30 (.force 27 24 (.force 51 39 (.fork 17 16 34))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802408011_8124010001080,
     True.intro⟩

public theorem win_2002408003_1000124000002008 : Winning 27 0x2002408003 0x1000124000002008 :=
  nodePacked 35 2 false
    [(0xcdd5cd90cd9d4bd4, .force 5 10 (.force 21 53 (.force 17 29 (.force 33 49 (.fork 34 32 51))))),
    (0x222a200500021420, .force 28 19 (.force 26 48 (.force 24 27 (.force 16 20 (.force 31 21 (.fork 30 18 29)))))),
    (0x220200000, .force 26 48 (.force 18 30 (.force 27 24 (.force 51 39 (.force 17 34 (.fork 19 16 28))))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408003_1000124010002008,
     True.intro⟩

public theorem win_2002408028_1048004000001040 : Winning 27 0x2002408028 0x1048004000001040 :=
  nodePacked 57 0 false
    [(0xeda7ef9fedbf6717, .fork 7 11 52),
    (0x10100000000880, .force 28 19 (.force 49 13 (.fork 53 21 61)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2003c08008_b00d000001000,
     True.intro⟩

public theorem win_2002408041_8008004020001020 : Winning 27 0x2002408041 0x8008004020001020 :=
  nodePacked 46 1 false
    [(0x4010040000006e86, .force 28 19 (.force 26 48 (.force 24 27 (.force 20 16 (.force 23 21 (.force 60 40 (.fork 30 18 45))))))),
    (0x40000008, .force 13 49 (.force 52 7 (.force 48 26 (.force 16 32 (.force 60 56 (.force 20 40 (.fork 28 19 24))))))),
    (0x3767bb9f9dbf0110, .force 7 52 (.force 3 11 (.force 2 1 (.force 62 42 (.fork 14 10 30)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004201408_d000040000100041,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004201408_b000040000100041,
     True.intro⟩

public theorem win_2002408041_8008404000001020 : Winning 27 0x2002408041 0x8008404000001020 :=
  nodePacked 29 1 false
    [(0x7776bb9301336f96, .force 28 19 (.force 30 31 (.fork 26 18 48))),
    (0x8c8800008, .force 48 26 (.force 16 32 (.force 17 21 (.fork 19 18 28)))),
    (0x10000140c0000, .force 7 52 (.force 3 11 (.force 1 2 (.force 17 21 (.fork 49 13 33)))))]
    [34, 42, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002c08201_90000b0000000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002c08201_90000e0000000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002c08201_b0000a0000000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002c08201_d0000a0000000028,
     True.intro⟩

public theorem win_2002408041_8088004000001020 : Winning 27 0x2002408041 0x8088004000001020 :=
  nodePacked 59 1 false
    [(0x77763b9ed99e6e8e, .force 42 8 (.force 32 47 (.fork 48 16 26))),
    (0x1840104010100, .force 19 28 (.force 49 13 (.force 7 52 (.force 3 11 (.force 1 2 (.force 33 17 (.fork 41 45 60)))))))]
    [4, 21, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1020804301000_1008000011480008,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1020804301000_1008000003480008,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1020804301000_1208000001480008,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1020804301000_1048000001480008,
     True.intro⟩

public theorem win_2002408041_8808004000001020 : Winning 27 0x2002408041 0x8808004000001020 :=
  nodePacked 55 1 false
    [(0x6767bc1fdd0f6716, .force 7 52 (.force 23 39 (.force 20 21 (.force 60 40 (.fork 3 11 41))))),
    (0x10038000100888, .force 19 28 (.force 26 48 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24)))))),
    (0x1000000000a00000, .force 7 52 (.force 3 11 (.force 1 2 (.force 49 13 (.force 33 17 (.fork 48 18 26))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000404281008_8444002010100,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000404281008_808444002010000,
     True.intro⟩

public theorem win_2002408042_2000024000200210 : Winning 27 0x2002408042 0x2000024000200210 :=
  nodePacked 55 0 false
    [(0xdf66ed07f00f7d2d, .force 7 52 (.force 39 23 (.force 27 51 (.fork 26 24 48)))),
    (0x18009009900080, .force 19 28 (.force 49 13 (.force 17 33 (.force 26 48 (.fork 18 16 30))))),
    (0x1000004000000, .force 7 52 (.force 39 23 (.force 19 28 (.force 51 27 (.fork 3 11 35)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5014200081_10002003482000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5014200081_12002003480000,
     True.intro⟩

public theorem win_2002408042_2000024800200200 : Winning 27 0x2002408042 0x2000024800200200 :=
  nodePacked 44 0 false
    [(0xcd59ed97e9970dad, .force 13 49 (.force 12 14 (.fork 28 19 60))),
    (0x1222000010087000, .force 7 52 (.force 3 11 (.force 0 2 (.fork 5 4 10)))),
    (0x4000004000000, .force 13 49 (.force 28 19 (.fork 12 14 60)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802408210_80124000200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802408210_2080124000200040,
     True.intro⟩

public theorem win_2002408042_2000124000200200 : Winning 27 0x2002408042 0x2000124000200200 :=
  nodePacked 35 0 false
    [(0xcf67ed97ed976525, .force 19 28 (.force 3 51 (.fork 7 11 52))),
    (0x10000000000888, .force 26 48 (.force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28))))),
    (0x1008000010081000, .force 7 52 (.force 3 11 (.force 0 2 (.fork 5 4 10))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408042_2000124000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408042_2080124000200200,
     True.intro⟩

public theorem win_2002408042_2080024000200200 : Winning 27 0x2002408042 0x2080024000200200 :=
  nodePacked 4 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 26 48 (.force 49 13 (.force 17 33 (.fork 18 16 30)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408052_2080024800200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408052_2080124000200200,
     True.intro⟩

public theorem win_2002408050_80024000200202 : Winning 27 0x2002408050 0x80024000200202 :=
  nodePacked 61 0 false
    [(0xdf6fed97fd9f5d0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 45 29 (.force 30 60 (.fork 26 18 48)))),
    (0x2000, .force 5 7 (.force 26 48 (.force 10 0 (.force 2 14 (.fork 42 58 62)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_208a400018_8400c004210000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_208a400018_8000c004214000,
     True.intro⟩

public theorem win_2002408050_80024800200200 : Winning 27 0x2002408050 0x80024800200200 :=
  nodePacked 44 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 28 19 (.fork 12 14 60)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_208a404008_8400c004210000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_208a404008_400c004210010,
     True.intro⟩

public theorem win_2002408050_80124000200200 : Winning 27 0x2002408050 0x80124000200200 :=
  nodePacked 35 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 26 48 (.force 19 28 (.force 51 3 (.fork 27 24 39))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408050_80124000200202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802408050_2080124000200200,
     True.intro⟩

public theorem win_2002408050_2080024000200200 : Winning 27 0x2002408050 0x2080024000200200 :=
  nodePacked 1 0 false
    [(0xdf6fed97fd9f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 26 48 (.force 49 13 (.force 17 33 (.fork 18 16 30)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408052_2080024800200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002408052_2080124000200200,
     True.intro⟩

public theorem win_2002410028_800084208040 : Winning 27 0x2002410028 0x800084208040 :=
  nodePacked 63 0 false
    [(0x6dfd7ddd799c5d95, .force 13 49 (.force 9 1 (.fork 41 57 60))),
    (0x1202020200022202, .force 19 28 (.force 51 35 (.force 55 59 (.force 7 52 (.fork 23 39 43)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
