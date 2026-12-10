module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2454200040_40444000410004 : Winning 26 0x2454200040 0x40444000410004 :=
  nodePacked 62 0 false
    [(0x9001900100008001, .force 5 53 (.force 29 31 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))),
    (0xfbe0b9a0b9e7fba, .force 15 48 (.force 31 29 (.force 63 47 (.fork 60 45 61)))),
    (0x20002000a0000000, .force 5 53 (.force 4 7 (.force 15 48 (.force 0 10 (.force 12 8 (.force 13 14 (.fork 9 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2454200040_4040444000410000 : Winning 26 0x2454200040 0x4040444000410000 :=
  nodePacked 2 0 false
    [(0x420000100004421, .force 50 18 (.force 29 31 (.force 48 15 (.force 49 51 (.fork 25 13 17))))),
    (0xbb9abb9aab9e3b9a, .force 10 14 (.force 15 48 (.fork 5 0 53))),
    (0x1000000008000, .force 5 53 (.force 29 31 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2454200044_4044444000410000,
     True.intro⟩

public theorem win_2480049008_98000000b0001 : Winning 26 0x2480049008 0x98000000b0001 :=
  nodePacked 32 1 false
    [(0x6666, .force 7 11 (.force 22 52 (.force 30 26 (.fork 60 41 45)))),
    (0xfff07fda7ff00990, .force 6 9 (.force 14 13 (.fork 2 10 50))),
    (0x2000000000000, .force 50 2 (.force 7 11 (.force 14 13 (.force 26 38 (.fork 22 30 52)))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2580049008_d8000000b0001,
     True.intro⟩

public theorem win_24a0600400_8008000008028021 : Winning 26 0x24a0600400 0x8008000008028021 :=
  nodePacked 39 1 false
    [(0x7767ff5b570d7b5e, .force 7 52 (.fork 23 20 55)),
    (0x10000000900080, .force 30 28 (.fork 26 16 18))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5250600200_1011000001041048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5250600200_1101000001041048,
     True.intro⟩

public theorem win_24a0600400_8008008000028021 : Winning 26 0x24a0600400 0x8008008000028021 :=
  nodePacked 27 1 false
    [(0x7777ff5b57057bde, .fork 23 19 20),
    (0x980000, .force 30 28 (.fork 26 16 18))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24a8600400_8088008000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24a8600400_8808008000028021,
     True.intro⟩

public theorem win_24a0600400_8088000000028021 : Winning 26 0x24a0600400 0x8088000000028021 :=
  nodePacked 59 1 false
    [(0x7777ff5b03987bde, .force 30 28 (.fork 26 16 18)),
    (0x4050000, .force 23 20 (.force 28 30 (.fork 19 25 27))),
    (0x50000000, .force 26 16 (.force 42 58 (.force 38 46 (.force 14 50 (.fork 6 2 54)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_28403204100_800000802b401,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_28403204100_800000802b021,
     True.intro⟩

public theorem win_24a0600400_8808000000028021 : Winning 26 0x24a0600400 0x8808000000028021 :=
  nodePacked 55 1 false
    [(0x7767ff5b570d7b5e, .force 7 52 (.fork 23 20 39)),
    (0x10000000900080, .force 30 28 (.fork 26 16 18))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_28403202100_800000802d401,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_28403202100_800000802d021,
     True.intro⟩

public theorem win_24a2009000_2e44000000001 : Winning 26 0x24a2009000 0x2e44000000001 :=
  nodePacked 44 1 false
    [(0x6ffd0b9b0ddf6ffe, .fork 28 30 60),
    (0x9000000050000000, .force 21 17 (.fork 26 16 48))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_5118201001_80002007118000,
     True.intro⟩

public theorem win_2502308000_b000000810021 : Winning 26 0x2502308000 0xb000000810021 :=
  nodePacked 50 1 false
    [(0x77600b0afd4e7f4e, .force 42 47 (.force 38 46 (.force 4 55 (.fork 36 39 52)))),
    (0x8890200000000090, .force 35 33 (.force 42 47 (.force 38 46 (.force 44 41 (.fork 36 39 40))))),
    (0xc49000000000, .force 18 2 (.force 33 35 (.force 29 17 (.force 45 41 (.force 30 60 (.force 22 26 (.fork 28 19 31))))))),
    (0x104000000000, .force 2 18 (.force 33 35 (.force 42 47 (.force 22 62 (.force 7 52 (.force 3 11 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2606200400_1008000000128021 : Winning 26 0x2606200400 0x1008000000128021 :=
  nodePacked 40 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x800940000000, .force 45 41 (.force 42 58 (.force 8 59 (.fork 24 27 56)))),
    (0x400048000000000, .force 27 24 (.force 13 49 (.force 45 41 (.force 29 61 (.force 31 16 (.force 28 30 (.fork 19 22 23)))))))]
    [27, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6025400220_8001401000041048,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6025400220_8021401000001048,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6025400220_8001481000001048,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_6025400220_8001401000801048,
     True.intro⟩

public theorem win_2606200400_1008000008028021 : Winning 26 0x2606200400 0x1008000008028021 :=
  nodePacked 39 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x400840940000000, .force 45 41 (.force 38 36 (.force 55 4 (.force 7 23 (.force 14 50 (.force 6 2 (.fork 22 52 54)))))))]
    [20, 40, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206420200_8401000001041048,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206420200_8021000001041048,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206420200_8001000021041048,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206420200_8001080001041048,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206420200_8001000001841048,
     True.intro⟩

public theorem win_2606200400_1008010000028021 : Winning 26 0x2606200400 0x1008010000028021 :=
  nodePacked 20 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x40000000, .force 45 41 (.force 42 58 (.fork 32 35 47))),
    (0x400848900000000, .force 27 24 (.force 23 22 (.fork 31 16 19)))]
    [27, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1008010008028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1008210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1048010000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1208010000028021,
     True.intro⟩

public theorem win_2606200400_1008200000028021 : Winning 26 0x2606200400 0x1008200000028021 :=
  nodePacked 30 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x400848900000000, .force 27 24 (.force 22 18 (.force 19 28 (.fork 23 20 31))))]
    [20, 27, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008200000128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008200008028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1048200000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1208200000028021,
     True.intro⟩

public theorem win_2606200400_1048000000028021 : Winning 26 0x2606200400 0x1048000000028021 :=
  nodePacked 57 1 false
    [(0xedb7dc59b1cd79de, .fork 41 9 45),
    (0x28000000200, .force 27 24 (.force 42 58 (.fork 32 35 47))),
    (0x40000000, .force 45 41 (.force 42 58 (.fork 32 35 47)))]
    [20, 27, 40, 45] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206c20000_8401080001041008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206c20000_8001080001041048,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206c20000_8021080001041008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5206c20000_8001080021041008,
     True.intro⟩

public theorem win_2606200400_1208000000028021 : Winning 26 0x2606200400 0x1208000000028021 :=
  nodePacked 54 1 false
    [(0xe0b75850f18d7bd6, .force 45 41 (.force 42 58 (.fork 32 35 47))),
    (0x900820900400008, .force 58 42 (.force 50 62 (.force 2 18 (.fork 14 6 38)))),
    (0x400048000000000, .force 27 24 (.force 13 49 (.force 31 16 (.force 19 23 (.force 28 22 (.force 29 30 (.fork 45 41 61)))))))]
    [20, 27, 40, 45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6224400600_8001400000841048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6224400600_8001401000041048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6224400600_8001480000041048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6224400600_8401400000041048,
     True.intro⟩

public theorem win_2606600000_8070000020081 : Winning 26 0x2606600000 0x8070000020081 :=
  nodePacked 43 1 false
    [(0xeff6f0d9b9897f76, .force 18 30 (.fork 48 3 15)),
    (0x1001000040048008, .force 20 23 (.force 16 31 (.fork 24 27 28)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14606600000_10e0000840018,
     True.intro⟩

public theorem win_2606600000_80e0000020081 : Winning 26 0x2606600000 0x80e0000020081 :=
  nodePacked 40 1 false
    [(0xfff6f0d9b9997f76, .force 18 30 (.fork 48 3 15)),
    (0x1000040048008, .force 19 28 (.force 23 20 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2646200000_1008200000028021 : Winning 26 0x2646200000 0x1008200000028021 :=
  nodePacked 10 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x400848900000000, .force 27 24 (.force 22 18 (.force 19 28 (.fork 23 20 31))))]
    [20, 27, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008200000128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008200008028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1048200000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1208200000028021,
     True.intro⟩

public theorem win_2646200000_1008200000128001 : Winning 26 0x2646200000 0x1008200000128001 :=
  nodePacked 40 1 false
    [(0xcd96de5801805fde, .force 5 53 (.force 31 16 (.force 28 29 (.fork 22 18 19)))),
    (0x2021000030452000, .force 32 35 (.force 42 47 (.force 8 59 (.fork 24 27 56)))),
    (0x8180080000, .force 27 24 (.force 18 22 (.force 50 2 (.force 38 14 (.force 42 46 (.force 59 8 (.fork 43 11 41)))))))]
    [5, 27, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200000_1008200000128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200000_1008200008128001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200000_1048200000128001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200000_1208200000128001,
     True.intro⟩

public theorem win_2646200000_1008200008028001 : Winning 26 0x2646200000 0x1008200008028001 :=
  nodePacked 39 1 false
    [(0xec26de59b1007b5e, .force 22 18 (.force 7 52 (.fork 23 20 55))),
    (0x191000000cd0480, .force 5 53 (.force 38 36 (.force 46 42 (.fork 14 50 62))))]
    [5, 20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626400000_8001400001041048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626400000_8001400001841008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626400000_8001480001041008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626400000_8021400001041008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5626400000_8401400001041008,
     True.intro⟩

public theorem win_2646200000_1008210000028001 : Winning 26 0x2646200000 0x1008210000028001 :=
  nodePacked 20 1 false
    [(0xedb7de59b1097bde, .fork 22 18 23),
    (0xc40400, .force 5 53 (.force 16 31 (.fork 24 27 28))),
    (0x8000000000, .force 27 24 (.fork 22 18 23))]
    [5, 27, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300000_1008210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300000_1008210008028001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300000_1048210000028001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646300000_1208210000028001,
     True.intro⟩

public theorem win_2646200000_1048200000028001 : Winning 26 0x2646200000 0x1048200000028001 :=
  nodePacked 57 1 false
    [(0xcd95de5991cd0bde, .force 49 13 (.fork 53 5 61)),
    (0x2000000020005400, .force 5 53 (.force 9 41 (.fork 13 1 49))),
    (0x22008000002000, .force 27 24 (.force 31 16 (.force 19 23 (.fork 22 18 28))))]
    [5, 20, 27, 40] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600020_1048008000108401,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600020_1008008040108401,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600020_1008008000128401,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600020_1008208000108401,
     True.intro⟩

public theorem win_2646200000_1208200000028001 : Winning 26 0x2646200000 0x1208200000028001 :=
  nodePacked 54 1 false
    [(0xedb6ded800047bde, .force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 29)))),
    (0x10001b1890400, .force 5 53 (.force 18 22 (.force 50 2 (.force 14 38 (.fork 62 46 58))))),
    (0x400000, .force 32 35 (.force 42 47 (.force 46 38 (.force 62 14 (.fork 58 10 50)))))]
    [5, 20, 27, 40] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600400_1048008000108021,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600400_1008008040108021,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600400_1008008000128021,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_1500a600400_1008208000108021,
     True.intro⟩

public theorem win_2800619000_80000040800b8 : Winning 26 0x2800619000 0x80000040800b8 :=
  nodePacked 6 0 false
    [(0xed30ff05ea026f07, .force 38 54 (.force 36 39 (.force 24 48 (.fork 20 23 28)))),
    (0x12c700d211940000, .force 14 13 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2800619000_80000040800e8 : Winning 26 0x2800619000 0x80000040800e8 :=
  nodePacked 4 0 false
    [(0x7f67f70773066f07, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x9008d088900000, .force 0 8 (.force 32 48 (.fork 42 47 63))),
    (0x8000000000000000, .force 0 8 (.force 48 32 (.force 24 36 (.fork 20 23 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802408081_18004000081048 : Winning 26 0x2802408081 0x18004000081048 :=
  nodePacked 9 1 false
    [(0x2000000006426, .force 41 57 (.force 33 45 (.force 32 34 (.fork 48 16 26)))),
    (0xffe5ff97fdb70910, .force 5 10 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802408081_18004000081208 : Winning 26 0x2802408081 0x18004000081208 :=
  nodePacked 6 1 false
    [(0xffe7ff97fdb76906, .fork 5 4 10),
    (0x430, .force 13 49 (.force 48 26 (.force 32 16 (.force 33 34 (.force 42 47 (.force 21 63 (.force 45 41 (.fork 29 17 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802601010_1011124010000000 : Winning 26 0x2802601010 0x1011124010000000 :=
  nodePacked 56 0 false
    [(0x440020020101, .force 5 53 (.force 6 7 (.force 9 3 (.fork 13 1 49)))),
    (0x6eeea997cd9deeee, .force 0 8 (.force 29 17 (.fork 63 42 46))),
    (0x8000000000000000, .force 0 8 (.force 13 49 (.force 15 14 (.fork 5 10 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802608040_1048000004080088 : Winning 26 0x2802608040 0x1048000004080088 :=
  nodePacked 57 0 false
    [(0xcd95ffd7f9975f17, .force 53 5 (.fork 49 13 61)),
    (0x2022000000002020, .force 23 20 (.force 41 9 (.force 45 33 (.force 44 38 (.force 47 46 (.force 63 31 (.fork 42 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802614000_e004004080008 : Winning 26 0x2802614000 0xe004004080008 :=
  nodePacked 48 0 false
    [(0x420040100000021, .force 20 23 (.force 24 28 (.force 36 12 (.fork 52 4 7)))),
    (0x7bd0fb96f996bfd6, .force 0 32 (.force 53 5 (.fork 63 42 58))),
    (0x8000000000000000, .force 0 32 (.force 52 7 (.force 60 56 (.fork 20 23 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802618000_8040004080488 : Winning 26 0x2802618000 0x8040004080488 :=
  nodePacked 58 0 false
    [(0xc995f9d5d9945905, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41))))),
    (0x3242020200002252, .force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 63 47 (.fork 53 5 48)))))),
    (0x20000020020020, .force 20 23 (.force 28 24 (.force 13 49 (.force 12 14 (.force 60 44 (.force 45 30 (.force 33 41 (.force 32 34 (.fork 0 40 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802618000_408000004080488 : Winning 26 0x2802618000 0x408000004080488 :=
  nodePacked 42 0 false
    [(0x8001000000000001, .force 17 29 (.force 32 47 (.force 33 34 (.fork 49 1 13)))),
    (0x7bf67bd6f9967b76, .force 32 47 (.fork 0 48 63)),
    (0x800100000000, .force 8 59 (.force 13 49 (.force 12 14 (.fork 0 4 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802618000_408040004080088 : Winning 26 0x2802618000 0x408040004080088 :=
  nodePacked 10 0 false
    [(0x20000000000021, .force 13 49 (.force 12 14 (.force 20 23 (.force 28 24 (.force 60 44 (.force 30 45 (.fork 29 17 31))))))),
    (0xfbd7fbd7f9967b56, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_2802644000_e004004080008 : Winning 26 0x2802644000 0xe004004080008 :=
  nodePacked 48 0 false
    [(0x8000000000000001, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 42 62 (.force 47 32 (.force 39 43 (.fork 23 20 55)))))))),
    (0x4460400660021666, .force 20 23 (.force 52 7 (.force 4 36 (.force 60 56 (.force 0 40 (.force 32 16 (.fork 42 47 63))))))),
    (0x3b90bb919991a990, .force 29 17 (.force 53 5 (.force 63 58 (.force 46 12 (.force 62 30 (.fork 42 0 2)))))),
    (0x40000000000, .force 20 23 (.force 52 7 (.force 36 4 (.force 12 24 (.force 60 56 (.force 40 0 (.fork 44 28 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648000_800000408008b : Winning 26 0x2802648000 0x800000408008b :=
  nodePacked 2 4 false
    [(0xbff37bd0f9917f70, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 42 62 (.fork 32 33 47))),
    (0x100000000, .force 5 53 (.force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.force 42 62 (.fork 34 46 50))))))),
    (0x200000000, .force 42 62 (.force 32 47 (.force 34 50 (.force 38 46 (.force 36 39 (.fork 44 40 41)))))),
    (0x400000000, .force 17 29 (.force 42 62 (.force 47 32 (.force 43 39 (.force 41 40 (.force 44 38 (.fork 45 33 46))))))),
    (0x4000840000000000, .force 29 17 (.force 34 50 (.force 33 32 (.force 45 41 (.fork 13 49 61))))),
    (0x4000000000000, .force 42 62 (.force 32 47 (.force 34 33 (.force 38 46 (.force 36 39 (.fork 44 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648000_800000408008d : Winning 26 0x2802648000 0x800000408008d :=
  nodePacked 1 4 false
    [(0xffd5ffd3f9915d50, .force 5 53 (.fork 13 9 49)),
    (0x22000400002220, .force 17 29 (.force 41 61 (.force 45 33 (.force 44 38 (.force 47 46 (.force 42 32 (.fork 43 39 40)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648002_80000040a008d,
     True.intro⟩

public theorem win_2802648000_80000040800a9 : Winning 26 0x2802648000 0x80000040800a9 :=
  nodePacked 38 1 false
    [(0x2002220220002010, .force 6 54 (.force 39 36 (.force 47 43 (.force 63 31 (.force 42 32 (.force 2 62 (.fork 34 46 50))))))),
    (0x100000000040, .force 4 55 (.force 13 49 (.force 12 14 (.force 39 36 (.force 47 43 (.force 63 31 (.fork 29 17 46))))))),
    (0xdff5cd95d9915f00, .force 17 29 (.force 41 44 (.force 1 61 (.fork 33 45 49))))]
    [1, 2, 17] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104621000_100000201005d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104621000_100000201005b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6104621000_1000002050059,
     True.intro⟩

public theorem win_2802648000_8000004082089 : Winning 26 0x2802648000 0x8000004082089 :=
  nodePacked 34 1 false
    [(0x300000002, .force 2 50 (.force 5 53 (.force 42 62 (.force 38 46 (.force 39 36 (.force 43 47 (.fork 41 40 44))))))),
    (0xbff37bd0f9935f70, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x4000840000000000, .force 17 29 (.force 33 32 (.force 1 49 (.fork 41 45 61)))),
    (0x4000000000000, .force 32 33 (.force 42 47 (.force 38 46 (.force 36 39 (.fork 44 40 41)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02648000_800000408208d,
     True.intro⟩

public theorem win_2802648000_80000040a0089 : Winning 26 0x2802648000 0x80000040a0089 :=
  nodePacked 34 1 false
    [(0x300000002, .force 2 50 (.force 49 13 (.force 42 62 (.force 38 46 (.force 39 36 (.force 43 47 (.fork 41 40 44))))))),
    (0xbff17bd0f9917f70, .force 32 33 (.force 42 47 (.fork 2 50 62))),
    (0x4004840000000000, .force 5 53 (.force 33 32 (.force 41 45 (.force 1 61 (.fork 13 9 49)))))]
    [2, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c02648000_80000040a008d,
     moveForcesPacked 50 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_15104608100_1000102000115011),
     True.intro⟩

public theorem win_2802648000_8000024080089 : Winning 26 0x2802648000 0x8000024080089 :=
  nodePacked 2 1 false
    [(0xbff37bd0d9917f72, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x300000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 14 12 (.force 6 10 (.force 38 54 (.fork 41 44 61))))))),
    (0x4000840000000000, .force 34 50 (.force 33 32 (.force 49 13 (.force 1 17 (.fork 41 45 61))))),
    (0x4000000000000, .force 5 53 (.force 42 62 (.force 32 47 (.force 34 33 (.force 38 46 (.force 36 39 (.fork 44 40 41)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648004_8000424080089,
     True.intro⟩

public theorem win_2802648000_8020004080089 : Winning 26 0x2802648000 0x8020004080089 :=
  nodePacked 2 1 false
    [(0xbef379d0f9917772, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x700000000, .force 17 29 (.force 5 53 (.force 13 49 (.force 9 1 (.force 14 12 (.force 10 6 (.force 42 62 (.fork 8 11 59)))))))),
    (0x4000840000000000, .force 17 29 (.force 34 50 (.force 33 32 (.fork 49 1 13)))),
    (0x4000000000000, .force 17 29 (.force 42 62 (.force 32 47 (.force 33 34 (.fork 49 1 13)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648004_8020004080889,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648004_108020004080089,
     True.intro⟩

public theorem win_2802648000_28000004080089 : Winning 26 0x2802648000 0x28000004080089 :=
  nodePacked 2 1 false
    [(0xbfd37bd0f9917f72, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x300000000, .force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.force 42 62 (.fork 34 46 50)))))),
    (0x4000400000000, .force 17 29 (.force 42 62 (.force 47 32 (.force 43 39 (.force 49 13 (.force 1 33 (.fork 41 40 61))))))),
    (0x4000840000000000, .force 17 29 (.force 34 50 (.force 33 32 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802648000_208000004080089 : Winning 26 0x2802648000 0x208000004080089 :=
  nodePacked 2 1 false
    [(0xadb37bd0f9917f72, .force 42 62 (.force 32 47 (.fork 34 33 50))),
    (0x20000, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x300000000, .force 5 53 (.force 34 50 (.force 42 62 (.force 38 46 (.force 39 36 (.force 43 47 (.fork 41 40 44))))))),
    (0x4000400000000, .force 17 29 (.force 42 62 (.force 47 32 (.force 43 39 (.force 41 40 (.force 1 61 (.fork 33 45 49))))))),
    (0x4000840000000000, .force 17 29 (.force 49 13 (.force 33 1 (.fork 34 32 50))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648004_248000004080089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648004_1208000004080089,
     True.intro⟩

public theorem win_2802648000_2008000004080089 : Winning 26 0x2802648000 0x2008000004080089 :=
  nodePacked 2 1 false
    [(0x9ff07b90f9933f72, .force 34 50 (.force 32 33 (.fork 42 47 62))),
    (0x5004000004000, .force 17 29 (.force 42 62 (.force 32 47 (.force 33 34 (.fork 49 1 13))))),
    (0x300000000, .force 5 53 (.force 34 50 (.force 42 62 (.force 38 46 (.force 39 36 (.force 43 47 (.fork 41 40 44))))))),
    (0x2000400000000, .force 17 29 (.force 42 62 (.force 47 32 (.force 43 39 (.force 41 40 (.force 44 38 (.fork 45 33 46))))))),
    (0x4000840000000000, .force 17 29 (.force 34 50 (.force 33 32 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e01000_8088000020180008 : Winning 26 0x2802e01000 0x8088000020180008 :=
  nodePacked 59 0 false
    [(0x10700104000200f7, .force 13 49 (.force 15 14 (.force 42 8 (.force 47 32 (.force 39 43 (.force 36 38 (.fork 48 24 26))))))),
    (0x40000000100, .force 13 49 (.force 15 14 (.force 5 53 (.force 9 1 (.force 57 41 (.force 52 7 (.force 56 58 (.fork 48 26 60)))))))),
    (0x6707fad3dd05ee00, .force 8 42 (.force 7 52 (.force 4 0 (.fork 5 6 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2802e01000_8808000020180008 : Winning 26 0x2802e01000 0x8808000020180008 :=
  nodePacked 55 0 false
    [(0x7767ff57dd07ef77, .fork 7 39 52),
    (0x10008000000080, .force 5 53 (.force 4 38 (.force 0 8 (.force 13 49 (.fork 15 10 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2804601800_8044002080108 : Winning 26 0x2804601800 0x8044002080108 :=
  nodePacked 59 0 false
    [(0xf7673313f107e677, .force 23 20 (.force 43 27 (.force 39 47 (.fork 7 52 55)))),
    (0x90888008900080, .force 15 48 (.force 13 14 (.force 5 53 (.force 1 9 (.fork 41 56 61)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1044000602802_200200e008088,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1044000602802_2002007008088,
     True.intro⟩

public theorem win_2804601800_8044402080008 : Winning 26 0x2804601800 0x8044402080008 :=
  nodePacked 46 0 false
    [(0xe6e6b913f1956676, .force 52 7 (.force 48 15 (.fork 56 41 60))),
    (0x1111028008008080, .force 29 63 (.force 31 16 (.fork 30 18 28)))]
    [0, 8, 17, 59] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26080420801_8000840022209000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26080420801_8000840022208100,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26080420801_8000c40022208000,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_26080420801_8800840022208000,
     True.intro⟩

public theorem win_2804601800_8444002080008 : Winning 26 0x2804601800 0x8444002080008 :=
  nodePacked 34 0 false
    [(0xf6f79990f997e6f7, .force 33 32 (.fork 41 45 56)),
    (0x100220300000000, .force 16 31 (.force 48 15 (.force 24 36 (.fork 20 23 28))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c04601800_8444002080108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c04601800_808444002080008,
     True.intro⟩

public theorem win_2804601800_808044002080008 : Winning 26 0x2804601800 0x808044002080008 :=
  nodePacked 8 0 false
    [(0x700000000000f1, .force 48 15 (.force 24 36 (.fork 56 40 41))),
    (0x7707bb93f997e606, .force 5 53 (.force 7 52 (.fork 4 0 6)))]
    [34, 46, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804601900_808044402080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804601900_808444002080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804601900_888044002080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2804601900_8808044002080008,
     True.intro⟩

public theorem win_2806400042_2000124000200210 : Winning 26 0x2806400042 0x2000124000200210 :=
  nodePacked 55 0 false
    [(0xdf66ed07f00f7d2d, .force 7 52 (.force 39 23 (.force 27 24 (.fork 15 48 51)))),
    (0x19009009908080, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400042_2080124000200200 : Winning 26 0x2806400042 0x2080124000200200 :=
  nodePacked 4 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 15 48 (.force 19 28 (.force 51 3 (.fork 27 24 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400048_1125100000800 : Winning 26 0x2806400048 0x1125100000800 :=
  nodePacked 40 0 false
    [(0xf7f6e486e0b6f7b6, .force 24 27 (.fork 19 28 51)),
    (0x8000010080000, .force 7 52 (.force 4 5 (.force 24 27 (.force 12 9 (.fork 8 0 56))))),
    (0x800080009000000, .force 12 9 (.fork 19 28 51))]
    [0, 16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12806400048_1125100000801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12806400048_1125100010800,
     True.intro⟩

public theorem win_2806400048_1135000000800 : Winning 26 0x2806400048 0x1135000000800 :=
  nodePacked 32 0 false
    [(0xf7f6e086e0b7f7b7, .force 24 27 (.fork 19 28 51)),
    (0x8080010080000, .force 42 47 (.force 2 62 (.fork 10 14 58))),
    (0x800000009000000, .force 12 9 (.fork 19 28 51))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2906400048_1175000000800,
     True.intro⟩

public theorem win_2806400050_124000208202 : Winning 26 0x2806400050 0x124000208202 :=
  nodePacked 61 0 false
    [(0xdfefed97f99f5d0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 29 45 (.force 30 18 (.fork 28 19 31)))),
    (0x2000, .force 5 7 (.force 27 24 (.force 19 28 (.force 23 31 (.force 3 51 (.force 43 63 (.force 47 39 (.force 59 11 (.fork 42 8 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400050_80124000200202 : Winning 26 0x2806400050 0x80124000200202 :=
  nodePacked 61 0 false
    [(0xdf6fed97f99fdd0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 15 48 (.force 45 29 (.fork 30 18 60)))),
    (0x2000, .force 5 7 (.force 15 48 (.force 10 0 (.force 2 14 (.fork 42 58 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400050_2000124000208200 : Winning 26 0x2806400050 0x2000124000208200 :=
  nodePacked 1 0 false
    [(0xdfefed97f99f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400050_2080124000200200 : Winning 26 0x2806400050 0x2080124000200200 :=
  nodePacked 1 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 15 48 (.force 19 28 (.force 51 3 (.fork 27 24 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400202_124000208050 : Winning 26 0x2806400202 0x124000208050 :=
  nodePacked 55 0 false
    [(0xff7ded97f99f5d0d, .fork 13 5 49),
    (0x2000000002020, .force 7 52 (.force 19 28 (.force 27 24 (.fork 23 31 39)))),
    (0x80, .force 5 13 (.force 19 28 (.force 3 51 (.force 18 30 (.force 33 48 (.fork 17 16 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400202_80124000208040 : Winning 26 0x2806400202 0x80124000208040 :=
  nodePacked 4 0 false
    [(0xff7ded97f99f5d8d, .fork 13 5 49),
    (0x2000000002020, .force 28 19 (.force 52 7 (.force 20 36 (.fork 24 16 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400202_2000124000200050 : Winning 26 0x2806400202 0x2000124000200050 :=
  nodePacked 55 0 false
    [(0xdf7ded97f99fdd0d, .fork 13 5 49),
    (0x2000000002020, .force 7 52 (.force 19 28 (.force 27 24 (.fork 23 31 39)))),
    (0x80, .force 5 13 (.force 19 28 (.force 3 51 (.force 18 30 (.fork 48 15 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400202_2080124000200040 : Winning 26 0x2806400202 0x2080124000200040 :=
  nodePacked 4 0 false
    [(0xdf7ded97f99fdd8d, .fork 13 5 49),
    (0x2000000002020, .force 24 27 (.force 28 19 (.force 20 16 (.fork 52 7 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400210_80124000200042 : Winning 26 0x2806400210 0x80124000200042 :=
  nodePacked 61 0 false
    [(0xdf6eed07f00f6d2d, .force 52 7 (.force 36 20 (.force 24 27 (.fork 48 12 15)))),
    (0x11009009909080, .force 13 49 (.force 28 19 (.force 30 18 (.fork 29 31 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2806400210_2080124000200040 : Winning 26 0x2806400210 0x2080124000200040 :=
  nodePacked 1 0 false
    [(0xdf7ded97f99fdd8d, .fork 13 5 49),
    (0x2000000002020, .force 24 27 (.force 28 19 (.force 20 16 (.fork 52 7 36))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
