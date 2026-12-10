module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20814248000_80004000b0808 : Winning 26 0x20814248000 0x80004000b0808 :=
  nodePacked 0 1 false
    [(0x7bf7f9f3ebd073d6, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 30 22 (.force 60 45 (.fork 44 12 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814248000_80080000b0009 : Winning 26 0x20814248000 0x80080000b0009 :=
  nodePacked 34 1 false
    [(0x2, .force 2 50 (.force 22 30 (.force 38 44 (.fork 42 46 62)))),
    (0x4104000004004, .force 1 61 (.force 30 22 (.force 45 60 (.fork 33 32 37)))),
    (0xfff2ed13ebd03ff0, .force 48 37 (.force 38 44 (.fork 50 2 14))),
    (0x1002000000000, .force 32 33 (.force 38 44 (.fork 50 2 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814248000_80084000b0008 : Winning 26 0x20814248000 0x80084000b0008 :=
  nodePacked 0 1 false
    [(0x7bf7f973ebd07bd6, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 30 22 (.force 60 45 (.fork 44 12 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802401001_44100008288 : Winning 26 0x22802401001 0x44100008288 :=
  nodePacked 11 1 false
    [(0xeef7a80260266576, .force 26 56 (.force 24 27 (.force 28 19 (.force 60 44 (.fork 20 16 40))))),
    (0x10801908d910000, .force 4 8 (.force 13 49 (.force 28 19 (.force 44 60 (.force 45 33 (.force 29 61 (.fork 46 47 63))))))),
    (0x10080000, .force 26 56 (.force 24 27 (.force 33 45 (.force 48 36 (.force 49 13 (.force 51 50 (.fork 17 1 34))))))),
    (0x1000100000000000, .force 4 8 (.force 13 49 (.force 26 56 (.force 24 27 (.force 28 19 (.force 20 16 (.fork 36 48 52)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22802401801_44500008288,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22802401801_444100008288,
     True.intro⟩

public theorem win_22802401001_44500008208 : Winning 26 0x22802401001 0x44500008208 :=
  nodePacked 46 1 false
    [(0xefff0990edb76576, .force 28 19 (.force 44 60 (.fork 45 33 47))),
    (0x200200000800, .force 7 52 (.force 29 63 (.force 21 17 (.force 5 53 (.fork 4 6 8))))),
    (0x1000900010080000, .force 13 49 (.force 45 33 (.fork 29 61 63)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24001689000_8e00004b,
     True.intro⟩

public theorem win_22802401001_444100008208 : Winning 26 0x22802401001 0x444100008208 :=
  nodePacked 34 1 false
    [(0x2200200002802, .force 7 52 (.force 17 51 (.force 21 29 (.force 5 53 (.fork 4 6 8))))),
    (0xfff59910f5bd4554, .force 17 51 (.force 49 13 (.fork 33 1 45))),
    (0x8008008020020, .force 8 4 (.force 28 19 (.force 60 44 (.force 40 20 (.force 56 24 (.fork 52 7 48))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c02401001_444100008288,
     True.intro⟩

public theorem win_22802601000_44420002208 : Winning 26 0x22802601000 0x44420002208 :=
  nodePacked 46 0 false
    [(0xcfdf0991cd97cdd7, .force 5 53 (.force 28 19 (.force 44 60 (.fork 45 33 47)))),
    (0x20000000000020, .force 1 61 (.force 45 33 (.force 44 47 (.fork 28 19 60)))),
    (0x3000000010080000, .force 45 33 (.force 7 52 (.force 47 44 (.force 39 43 (.fork 23 20 55))))),
    (0xb00200000000, .force 61 1 (.force 5 53 (.force 28 19 (.force 52 7 (.force 20 23 (.force 36 4 (.fork 24 16 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802601000_444020002208 : Winning 26 0x22802601000 0x444020002208 :=
  nodePacked 34 0 false
    [(0xdfdf9990dd9fcdd7, .force 5 53 (.fork 33 32 45)),
    (0x20000100000020, .force 1 61 (.force 45 33 (.force 52 7 (.force 28 19 (.force 60 44 (.force 48 56 (.fork 15 26 30))))))),
    (0x200200000000, .force 61 1 (.force 5 53 (.force 20 23 (.force 28 19 (.force 24 16 (.force 48 36 (.fork 26 15 27))))))),
    (0x2000000000000000, .force 45 33 (.force 5 53 (.force 20 23 (.force 28 19 (.force 24 16 (.force 48 36 (.fork 26 15 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802601000_8000004100802208 : Winning 26 0x22802601000 0x8000004100802208 :=
  nodePacked 43 0 false
    [(0xf7f05146517cd55, .force 47 39 (.force 28 19 (.force 44 60 (.fork 45 33 46)))),
    (0x80000000000082, .force 5 53 (.force 45 33 (.force 28 19 (.force 44 60 (.fork 47 39 46))))),
    (0x20, .force 1 61 (.force 45 33 (.force 28 19 (.force 47 39 (.fork 44 46 60))))),
    (0x7000f08298080000, .force 7 52 (.force 5 53 (.force 4 6 (.force 8 0 (.fork 42 40 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22806400001_2044400088008 : Winning 26 0x22806400001 0x2044400088008 :=
  nodePacked 46 1 false
    [(0x1a80200060002, .force 9 57 (.force 11 56 (.force 8 10 (.force 4 12 (.force 24 27 (.force 52 7 (.force 20 36 (.force 16 28 (.fork 21 23 31))))))))),
    (0xf6fc0111f0b177f4, .force 11 56 (.force 45 33 (.force 47 44 (.force 43 39 (.fork 27 24 59))))),
    (0x900000000000800, .force 7 52 (.force 45 33 (.force 47 44 (.force 39 43 (.force 23 55 (.force 21 20 (.force 16 31 (.force 48 32 (.force 53 5 (.force 63 58 (.fork 29 12 17))))))))))),
    (0x108009000000, .force 9 57 (.force 11 56 (.force 8 10 (.force 12 4 (.force 7 52 (.force 45 33 (.force 29 63 (.force 61 13 (.fork 21 1 17)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22806400001_2444000088008 : Winning 26 0x22806400001 0x2444000088008 :=
  nodePacked 34 1 false
    [(0xffed9990f9b77f76, .force 7 52 (.fork 33 32 45)),
    (0x10000000000080, .force 11 56 (.fork 33 32 45)),
    (0x200300000000, .force 7 52 (.force 9 57 (.force 11 56 (.force 8 10 (.force 4 12 (.force 5 6 (.force 17 51 (.fork 21 29 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22812401000_810400408000a : Winning 26 0x22812401000 0x810400408000a :=
  nodePacked 0 2 false
    [(0x77736006e997aee4, .force 8 4 (.force 42 59 (.force 43 40 (.fork 47 32 39)))),
    (0x110, .force 33 45 (.force 32 34 (.force 16 48 (.force 20 24 (.force 21 23 (.fork 42 47 63)))))),
    (0x88808d9100200000, .force 4 8 (.force 7 52 (.force 5 6 (.force 13 49 (.fork 15 10 14)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22812401001_810400408400a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22812401001_c10400408000a,
     True.intro⟩

public theorem win_22812401000_8104004082008 : Winning 26 0x22812401000 0x8104004082008 :=
  nodePacked 48 0 false
    [(0x201701130001, .force 57 9 (.force 52 7 (.force 56 60 (.force 58 59 (.force 53 63 (.force 55 54 (.force 61 49 (.fork 21 1 5)))))))),
    (0xdff20980c8a48ff6, .force 33 45 (.force 32 34 (.force 24 36 (.fork 16 0 20)))),
    (0x2000c40020000000, .force 24 36 (.force 16 20 (.force 32 0 (.fork 33 34 45))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008003409008_1208007008000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008003409008_1048007008000200,
     True.intro⟩

public theorem win_22812401000_8104004084008 : Winning 26 0x22812401000 0x8104004084008 :=
  nodePacked 50 0 false
    [(0xcd90cd95c9938dd5, .force 9 57 (.force 45 33 (.force 13 49 (.force 1 5 (.fork 61 21 29))))),
    (0x2262000020202222, .force 33 45 (.force 34 32 (.force 2 18 (.force 52 7 (.force 42 62 (.force 40 43 (.force 8 59 (.force 4 0 (.force 36 20 (.fork 24 48 56)))))))))),
    (0x1001000200040000, .force 52 7 (.force 57 9 (.force 49 13 (.force 53 61 (.force 54 55 (.force 62 58 (.force 42 2 (.force 47 32 (.fork 43 39 40)))))))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_1042180600800_8100820004118000,
     True.intro⟩

public theorem win_22812401000_a104004080008 : Winning 26 0x22812401000 0xa104004080008 :=
  nodePacked 48 0 false
    [(0xe00600010011, .force 57 9 (.force 52 7 (.force 56 60 (.force 59 58 (.force 24 36 (.fork 8 40 42)))))),
    (0xffe00c80e8a6afe6, .force 33 45 (.force 24 36 (.force 16 20 (.fork 32 0 34)))),
    (0x10011001100000, .force 33 45 (.force 32 34 (.force 0 16 (.force 8 4 (.fork 42 47 59))))),
    (0x100000000, .force 57 9 (.force 52 7 (.force 56 60 (.force 59 58 (.force 36 24 (.force 4 20 (.fork 8 0 42)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008003409008_1208007008000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008003409008_1048007008000040,
     True.intro⟩

public theorem win_22812401000_c104004080008 : Winning 26 0x22812401000 0xc104004080008 :=
  nodePacked 14 0 false
    [(0xfff0ed97e9b70ff7, .fork 13 15 49),
    (0x1000000008000, .force 49 13 (.force 33 45 (.force 57 9 (.force 61 53 (.fork 1 17 21)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22812405000_c104004082008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22812405000_e104004080008,
     True.intro⟩

public theorem win_22812401000_2008104004080008 : Winning 26 0x22812401000 0x2008104004080008 :=
  nodePacked 48 0 false
    [(0xc41521130001, .force 45 33 (.force 52 7 (.force 60 56 (.force 15 30 (.fork 13 14 49))))),
    (0xdff20980c8a48ff6, .force 33 45 (.force 32 34 (.force 24 36 (.fork 16 0 20)))),
    (0x200200002000, .force 57 9 (.force 52 7 (.force 36 24 (.force 4 20 (.force 56 60 (.force 59 58 (.fork 8 0 42)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008003409008_1208007008000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_1008003409008_1048007008000400,
     True.intro⟩

public theorem win_24000641080_1202204000048 : Winning 26 0x24000641080 0x1202204000048 :=
  nodePacked 15 0 false
    [(0xff7edd1dfb0b6f27, .force 23 20 (.fork 55 4 39)),
    (0x80008000900010, .force 25 51 (.force 19 28 (.fork 17 16 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24001688000_200e00000b : Winning 26 0x24001688000 0x200e00000b :=
  nodePacked 2 4 false
    [(0x3ff9b199e0005ff0, .force 20 23 (.force 16 28 (.force 18 17 (.force 34 50 (.fork 42 46 62))))),
    (0x4400610070000, .force 42 62 (.force 4 55 (.force 20 23 (.force 44 35 (.force 36 52 (.fork 40 32 43)))))),
    (0x900000, .force 4 55 (.force 6 54 (.force 14 10 (.force 42 62 (.force 44 35 (.force 46 34 (.force 45 47 (.force 60 30 (.fork 12 13 28))))))))),
    (0x4000040000000000, .force 4 55 (.force 6 54 (.force 20 23 (.force 28 16 (.force 44 35 (.force 12 60 (.fork 14 10 13))))))),
    (0x8000080000000000, .force 42 62 (.force 34 46 (.force 18 50 (.force 16 17 (.fork 20 23 28)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24001688004_200e00200b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24001688004_200200e00000b,
     True.intro⟩

public theorem win_24001688000_200e002009 : Winning 26 0x24001688000 0x200e002009 :=
  nodePacked 49 1 false
    [(0x5ffdd59dc0005ff4, .force 1 61 (.force 20 23 (.force 16 28 (.fork 17 18 33)))),
    (0x8000280230870000, .force 55 4 (.force 54 6 (.force 53 52 (.fork 61 1 57)))),
    (0x100000, .force 55 4 (.force 54 6 (.force 52 53 (.force 35 44 (.force 1 61 (.force 33 17 (.force 34 32 (.force 42 46 (.force 62 2 (.force 50 58 (.force 48 51 (.force 56 60 (.fork 40 8 43))))))))))))),
    (0x2000000000000000, .force 44 35 (.force 4 55 (.force 20 23 (.force 28 16 (.force 12 60 (.fork 36 48 52))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_1024018602000_b002002007000000,
     True.intro⟩

public theorem win_24001688000_200200e000009 : Winning 26 0x24001688000 0x200200e000009 :=
  nodePacked 13 1 false
    [(0xdd1dfd9ff0975d04, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54)))),
    (0x22e00000000002f0, .force 44 35 (.force 12 14 (.force 28 60 (.fork 20 16 23))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400168a000_200200e00000b,
     True.intro⟩

public theorem win_24004200038_1080042000100041 : Winning 26 0x24004200038 0x1080042000100041 :=
  nodePacked 40 1 false
    [(0x2100000000002a02, .force 35 44 (.force 31 16 (.force 19 51 (.force 27 23 (.force 25 24 (.force 28 22 (.fork 29 17 30))))))),
    (0xce6a681eeb0f0504, .force 11 56 (.force 14 50 (.force 15 7 (.force 13 12 (.fork 1 9 61))))),
    (0x15108010c0d080, .force 1 61 (.force 9 13 (.force 25 57 (.force 24 27 (.fork 56 8 11)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_24004248202_2001000202480028,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_24004248202_2001000212400028,
     True.intro⟩

public theorem win_24004200038_1080042100000041 : Winning 26 0x24004200038 0x1080042100000041 :=
  nodePacked 47 1 false
    [(0x6e6e781e7b0e7706, .force 11 56 (.force 15 7 (.fork 31 16 63))),
    (0x110008080c08880, .force 35 44 (.force 1 61 (.force 51 19 (.force 9 13 (.fork 25 12 57))))),
    (0x8001000000000000, .force 16 31 (.force 14 50 (.force 35 44 (.force 39 43 (.force 51 19 (.force 12 25 (.fork 15 13 27)))))))]
    [16, 20, 40] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24004284041_8004100012401400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24004284041_8004400012401400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24004284041_8004000032401400,
     True.intro⟩

public theorem win_24004200038_1080052000000041 : Winning 26 0x24004200038 0x1080052000000041 :=
  nodePacked 20 1 false
    [(0x653668826304ef86, .force 31 16 (.force 35 44 (.force 19 51 (.fork 23 22 27)))),
    (0x8001000000001000, .force 16 31 (.force 22 23 (.force 18 30 (.force 19 17 (.fork 28 24 25))))),
    (0xa48101c98cb0000, .force 14 50 (.force 1 61 (.force 13 9 (.force 11 56 (.fork 15 7 12)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24004221022_2008042500000201,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24004221022_2008842400000201,
     True.intro⟩

public theorem win_24004200038_1080842000000041 : Winning 26 0x24004200038 0x1080842000000041 :=
  nodePacked 32 1 false
    [(0xe11000000000aa82, .force 50 14 (.force 35 44 (.force 33 34 (.force 51 19 (.fork 48 18 49))))),
    (0xe6a789efbcf0504, .force 1 61 (.force 11 56 (.force 13 9 (.force 14 50 (.fork 15 7 12))))),
    (0x5000000005000, .force 1 61 (.force 9 13 (.force 25 57 (.force 24 27 (.force 56 11 (.force 40 8 (.fork 44 35 36)))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24004230108_1800040082140001,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24004230108_1800050082040001,
     True.intro⟩

public theorem win_24004220108_100042002042001 : Winning 26 0x24004220108 0x100042002042001 :=
  nodePacked 49 1 false
    [(0x2000000200000002, .force 50 14 (.force 35 44 (.fork 51 19 48))),
    (0xdefd799cf9d9def4, .fork 1 33 61)]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_24004282201_2002082400488,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_24004282201_12002082400408,
     True.intro⟩

public theorem win_24004220108_100042102040001 : Winning 26 0x24004220108 0x100042102040001 :=
  nodePacked 47 1 false
    [(0x6efc6006f908def6, .force 35 44 (.force 43 39 (.force 23 63 (.fork 22 20 60)))),
    (0x9000088000d00000, .force 1 61 (.force 50 14 (.force 49 33 (.force 35 44 (.fork 51 19 48))))),
    (0x1111800000000, .force 16 31 (.force 14 50 (.force 4 55 (.force 61 1 (.force 60 22 (.force 62 63 (.force 30 46 (.force 15 45 (.force 7 11 (.force 6 5 (.fork 12 9 13)))))))))))]
    [13, 16, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2410c202008_2000842002808100,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2410c202008_2000842082808000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2410c202008_2800842002808000,
     True.intro⟩

public theorem win_24004220108_100842002040001 : Winning 26 0x24004220108 0x100842002040001 :=
  nodePacked 32 1 false
    [(0x2000600e00000002, .force 22 60 (.force 6 54 (.force 9 12 (.force 10 11 (.fork 14 2 50))))),
    (0xdefd0990f9d9def4, .force 1 61 (.force 35 44 (.fork 33 34 49))),
    (0x100000000000, .force 1 61 (.force 16 31 (.force 4 55 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 9 12 13)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_24004280281_12002082400408,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_24004280281_10002082402408,
     True.intro⟩

public theorem win_24004220108_102042002040001 : Winning 26 0x24004220108 0x102042002040001 :=
  nodePacked 13 1 false
    [(0x2200000000001262, .force 31 16 (.force 35 44 (.force 19 51 (.force 23 27 (.fork 22 20 60))))),
    (0xdcd9799ef9d90804, .force 1 61 (.force 9 5 (.force 12 6 (.fork 14 15 50)))),
    (0x2400000000c490, .force 22 60 (.force 6 54 (.force 9 12 (.fork 1 5 61))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24004222108_102042102040001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24004222108_102842002040001,
     True.intro⟩

public theorem win_24004640080_1202240008008 : Winning 26 0x24004640080 0x1202240008008 :=
  nodePacked 60 0 false
    [(0x150111133037f67, .force 23 20 (.fork 55 4 39)),
    (0xee2ecc8c88980000, .force 6 54 (.fork 4 55 5)),
    (0x10, .force 44 35 (.force 12 28 (.force 54 6 (.fork 51 25 57)))),
    (0x80000000000000, .force 61 1 (.force 63 62 (.force 20 23 (.fork 0 42 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24184200800_8108800800018000 : Winning 26 0x24184200800 0x8108800800018000 :=
  nodePacked 39 0 false
    [(0x7e0775067b167747, .force 55 4 (.force 7 23 (.force 37 36 (.force 52 22 (.fork 53 5 54))))),
    (0x50080000c00090, .force 1 61 (.force 37 36 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0x20, .force 36 37 (.force 40 44 (.force 43 42 (.force 27 59 (.force 55 4 (.fork 23 7 19)))))),
    (0x20002000000000, .force 55 4 (.force 23 7 (.force 19 27 (.force 22 20 (.force 30 18 (.fork 28 25 29))))))]
    [3, 19, 36, 55] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24814240002_2009100000090009,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24814240002_2009100100090008,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24814240002_2009100040090008,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24814240002_200d100000090008,
     True.intro⟩

public theorem win_24814220000_810000009000e : Winning 26 0x24814220000 0x810000009000e :=
  nodePacked 0 4 false
    [(0x77772000e3d47ff0, .force 42 63 (.force 43 40 (.force 47 39 (.force 32 37 (.fork 34 33 46))))),
    (0x8000cdb708008000, .force 11 56 (.force 25 29 (.force 9 57 (.force 8 10 (.fork 4 12 55))))),
    (0x880000000000000, .force 14 50 (.force 29 25 (.force 30 31 (.force 46 62 (.fork 42 34 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24814220000_8100000090888 : Winning 26 0x24814220000 0x8100000090888 :=
  nodePacked 15 0 false
    [(0xddd0cd95ebd47775, .force 1 61 (.force 33 49 (.fork 37 45 48))),
    (0x2227202200000002, .force 29 25 (.force 31 30 (.force 63 47 (.force 46 12 (.fork 42 0 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24814220000_8100420090008 : Winning 26 0x24814220000 0x8100420090008 :=
  nodePacked 37 0 false
    [(0xdff5cd91cbd4dff5, .force 1 61 (.fork 33 45 49)),
    (0x2002200200002002, .force 4 55 (.force 5 53 (.force 7 6 (.force 36 39 (.fork 52 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000210601800_1100222004008000 : Winning 26 0x1000210601800 0x1100222004008000 :=
  nodePacked 30 0 false
    [(0xeefedddd099567ff, .force 25 19 (.fork 29 17 31)),
    (0xa20a0000, .force 20 23 (.fork 24 16 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000282600800_100222044008000 : Winning 26 0x1000282600800 0x100222044008000 :=
  nodePacked 60 0 false
    [(0xeefedddd210777ff, .force 23 20 (.fork 19 27 28)),
    (0x18980000, .force 17 29 (.force 49 1 (.force 51 50 (.force 54 57 (.fork 38 6 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000282600800_1100222004008000 : Winning 26 0x1000282600800 0x1100222004008000 :=
  nodePacked 30 0 false
    [(0xeefedddd099d77ff, .fork 29 17 28),
    (0x30020000, .force 3 18 (.force 23 20 (.force 43 63 (.fork 27 19 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208109_800040222020002 : Winning 26 0x1000400208109 0x800040222020002 :=
  nodePacked 49 2 false
    [(0xf7fcfbf9dddd7054, .force 11 7 (.fork 10 5 9)),
    (0xea0, .force 16 32 (.fork 26 31 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040220a002_800a000000021011 : Winning 26 0x100040220a002 0x800a000000021011 :=
  nodePacked 8 2 false
    [(0x7754bfdbd9dd4ccc, .force 37 26 (.fork 5 9 53)),
    (0x220, .force 26 37 (.force 24 27 (.force 56 40 (.fork 41 11 61)))),
    (0xa0002004000000, .force 59 42 (.force 9 5 (.fork 41 57 61)))]
    [29, 46, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040220a102_800a000020021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040220a102_800a400000021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040220a102_880a000000021011,
     True.intro⟩

public theorem win_100040220a002_800a000000021101 : Winning 26 0x100040220a002 0x800a000000021101 :=
  nodePacked 4 2 false
    [(0x5574bdfbdddd4ccc, .force 9 5 (.fork 41 57 61)),
    (0x220, .force 37 26 (.force 41 61 (.force 33 45 (.force 35 32 (.fork 38 44 55))))),
    (0x2a00020000000000, .force 55 38 (.force 37 26 (.fork 5 9 53)))]
    [29, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040220a012_800a000020021101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040220a012_800a400000021101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040220a012_808a000000021101,
     True.intro⟩

public theorem win_100040220a002_800a000020021001 : Winning 26 0x100040220a002 0x800a000020021001 :=
  nodePacked 46 2 false
    [(0x5574bdfbdddd4ccc, .force 9 5 (.fork 41 57 61)),
    (0x220, .force 42 38 (.force 37 26 (.force 47 32 (.force 45 44 (.fork 41 33 61))))),
    (0x2200020000000000, .force 37 26 (.fork 5 9 53))]
    [4, 8, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104402002c004_800c400400001101,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104402002c004_800c400400001011,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104402002c004_880c400400001001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104402002c004_808c400400001001,
     True.intro⟩

public theorem win_100040220a002_800a400000021001 : Winning 26 0x100040220a002 0x800a400000021001 :=
  nodePacked 29 2 false
    [(0x57749dfbdddd4eec, .fork 61 41 45),
    (0x2000220000000000, .force 37 26 (.fork 5 9 53))]
    [4, 8, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a002_800a400000021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a002_800a400000021101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a002_808a400000021001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100042220a002_880a400000021001,
     True.intro⟩

public theorem win_100040220a002_808a000000021001 : Winning 26 0x100040220a002 0x808a000000021001 :=
  nodePacked 59 2 false
    [(0x7754bfdbd9dd4ccc, .force 37 26 (.fork 5 9 53)),
    (0x20002004000010, .force 8 42 (.force 9 5 (.fork 41 57 61))),
    (0x220, .force 26 37 (.force 27 24 (.force 11 43 (.fork 41 56 61))))]
    [8, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000482288010_8088000000031101,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000482288010_8008000020031101,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000482288010_8008400000031101,
     True.intro⟩

public theorem win_100040220a002_808a000004020001 : Winning 26 0x100040220a002 0x808a000004020001 :=
  nodePacked 59 2 false
    [(0x5574fdfbf9dd5ddc, .force 9 5 (.fork 41 57 61)),
    (0x220, .force 61 41 (.force 45 29 (.force 30 60 (.force 14 12 (.force 46 62 (.fork 42 8 38)))))),
    (0x2200020000000000, .force 9 5 (.force 8 42 (.force 12 14 (.force 3 6 (.fork 11 7 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040220a002_808a000200020001 : Winning 26 0x100040220a002 0x808a000200020001 :=
  nodePacked 59 2 false
    [(0x5574fdf9fddd5ddc, .force 9 5 (.fork 41 57 61)),
    (0x2200020000000220, .force 12 14 (.force 24 36 (.fork 26 27 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040220a002_880a000000021001 : Winning 26 0x100040220a002 0x880a000000021001 :=
  nodePacked 55 2 false
    [(0x7754bfdbd9dd4ccc, .force 37 26 (.fork 5 9 53)),
    (0x220, .force 41 61 (.force 37 26 (.force 33 45 (.force 35 32 (.fork 38 4 44))))),
    (0x20002004000100, .force 4 38 (.force 9 5 (.fork 41 57 61)))]
    [4, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000482288100_8808000000031011,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000482288100_8008000020031011,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1000482288100_8008400000031011,
     True.intro⟩

public theorem win_100040220a002_880a000004020001 : Winning 26 0x100040220a002 0x880a000004020001 :=
  nodePacked 55 2 false
    [(0x5574fdfbf9dd5ddc, .force 9 5 (.fork 41 57 61)),
    (0x220, .force 61 41 (.force 45 29 (.force 30 60 (.force 14 12 (.force 46 62 (.fork 38 4 42)))))),
    (0x2200020000000000, .force 5 9 (.force 38 4 (.force 12 14 (.force 36 24 (.fork 37 39 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100040220a002_880a000200020001 : Winning 26 0x100040220a002 0x880a000200020001 :=
  nodePacked 55 2 false
    [(0x5574fdf9fddd5ddc, .force 9 5 (.fork 41 57 61)),
    (0x2200020000000220, .force 12 14 (.force 24 36 (.fork 26 27 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000404281008_8444002010100 : Winning 26 0x1000404281008 0x8444002010100 :=
  nodePacked 59 0 false
    [(0x37f6b3b92002a6f7, .force 18 33 (.force 22 30 (.force 23 20 (.force 43 63 (.fork 27 11 31))))),
    (0x200044800, .force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56))))))),
    (0xc0000800d9d00000, .force 18 33 (.force 6 9 (.force 2 50 (.force 15 37 (.fork 14 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000404281008_808444002010000 : Winning 26 0x1000404281008 0x808444002010000 :=
  nodePacked 8 0 false
    [(0x4000200040017, .force 15 37 (.force 11 7 (.fork 9 6 10))),
    (0x7772bbb9f9d2eee0, .force 0 4 (.force 2 1 (.fork 18 33 50)))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000404281108_888444002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000404281108_8808444002010000,
     True.intro⟩

public theorem win_1000404708000_1048002000820001 : Winning 26 0x1000404708000 0x1048002000820001 :=
  nodePacked 57 1 false
    [(0x200d0bb093002, .force 18 30 (.force 2 50 (.force 42 62 (.force 58 10 (.force 56 59 (.force 11 41 (.fork 3 7 33))))))),
    (0x400004000400c, .force 31 16 (.force 63 47 (.force 58 53 (.force 59 56 (.force 42 10 (.force 25 8 (.force 24 27 (.force 46 38 (.fork 12 29 36))))))))),
    (0xedb0ff0b00000ff0, .force 18 30 (.force 50 2 (.force 16 31 (.force 14 38 (.force 12 13 (.fork 24 28 36)))))),
    (0x40000, .force 16 31 (.force 24 28 (.force 12 36 (.force 14 13 (.force 38 50 (.force 42 46 (.force 58 10 (.force 59 56 (.fork 25 8 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000404708000_1208002000820001 : Winning 26 0x1000404708000 0x1208002000820001 :=
  nodePacked 54 1 false
    [(0xedb2ff9bbb093fba, .force 38 6 (.force 18 30 (.fork 50 2 14))),
    (0x4000040044004, .force 38 6 (.force 55 4 (.force 53 52 (.force 42 46 (.fork 58 10 63))))),
    (0x4000000040, .force 18 30 (.force 31 16 (.force 63 47 (.force 50 2 (.fork 58 53 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000416200008_8000800470001 : Winning 26 0x1000416200008 0x8000800470001 :=
  nodePacked 19 1 false
    [(0x7bd6775360107fd6, .force 27 24 (.force 23 31 (.force 63 43 (.force 53 58 (.fork 37 5 15))))),
    (0x420808000000020, .force 15 37 (.force 27 24 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x8000082080800000, .force 24 27 (.force 12 36 (.force 9 6 (.force 41 57 (.force 60 44 (.fork 56 11 52))))))]
    [15, 24, 27] (by decide +kernel)
    ⟨moveForcesPacked 27 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100041e280008_8000801478001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000416280008_8000801470001,
     moveForcesPacked 15 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000416288008_8002808470001),
     True.intro⟩

public theorem win_1000482001028_8000000078401 : Winning 26 0x1000482001028 0x8000000078401 :=
  nodePacked 19 1 false
    [(0xfff6ffeb70706bd6, .force 27 23 (.fork 24 26 36)),
    (0x1005800000, .force 9 6 (.force 41 57 (.fork 22 28 60)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000482081028_8000008078401,
     True.intro⟩

public theorem win_1000482001028_8000008038401 : Winning 26 0x1000482001028 0x8000008038401 :=
  nodePacked 39 1 false
    [(0x42000000006246, .force 36 24 (.force 37 38 (.force 53 21 (.force 63 58 (.force 43 23 (.force 35 47 (.fork 33 18 32))))))),
    (0xffb4ff0964a80990, .force 18 33 (.force 36 24 (.force 37 38 (.force 9 6 (.fork 13 1 49))))),
    (0x5011500000, .force 9 6 (.force 13 1 (.force 41 57 (.force 37 49 (.fork 33 18 45))))),
    (0x2200000000, .force 6 9 (.force 7 4 (.force 23 55 (.force 63 43 (.force 29 46 (.force 28 30 (.force 60 44 (.fork 22 19 41))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1002482404010_840040042b0000,
     True.intro⟩

public theorem win_1000482001028_8008000038401 : Winning 26 0x1000482001028 0x8008000038401 :=
  nodePacked 27 1 false
    [(0x2001205040002, .force 19 23 (.force 9 6 (.force 41 57 (.fork 22 28 60)))),
    (0xfff4ff6970f86bd4, .force 18 33 (.fork 24 26 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000482208010_8000000071101 : Winning 26 0x1000482208010 0x8000000071101 :=
  nodePacked 19 1 false
    [(0xfff6fffb65006eee, .force 23 27 (.fork 22 20 28)),
    (0x18d00000, .force 63 47 (.force 53 58 (.fork 37 5 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000482208010_80000000b1101 : Winning 26 0x1000482208010 0x80000000b1101 :=
  nodePacked 18 1 false
    [(0x7bd67fd379d06ec6, .force 37 26 (.force 53 5 (.fork 63 47 58))),
    (0x8420800000000020, .force 26 37 (.force 50 2 (.fork 38 14 55))),
    (0x2804000000, .force 3 33 (.force 7 11 (.force 55 38 (.force 63 47 (.fork 23 39 43)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000482248010_80000000b1109,
     True.intro⟩

public theorem win_1000482208100_8000000071011 : Winning 26 0x1000482208100 0x8000000071011 :=
  nodePacked 19 1 false
    [(0xfff6fffb65006eee, .force 23 27 (.fork 22 20 28)),
    (0x18d00000, .force 63 47 (.force 53 58 (.fork 37 5 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000482208100_80000000b1011 : Winning 26 0x1000482208100 0x80000000b1011 :=
  nodePacked 18 1 false
    [(0x7bd67fd379d06ec6, .force 37 26 (.force 63 47 (.fork 53 5 58))),
    (0x8420800000000020, .force 2 50 (.force 26 37 (.force 22 30 (.fork 42 59 62)))),
    (0x2804000000, .force 3 33 (.force 11 7 (.force 59 42 (.force 43 27 (.fork 63 23 47)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000482248100_80000000b1019,
     True.intro⟩

public theorem win_1000482248000_80000000b1009 : Winning 26 0x1000482248000 0x80000000b1009 :=
  nodePacked 35 1 false
    [(0x8400800000000022, .force 2 50 (.force 33 32 (.force 37 26 (.force 45 41 (.force 13 49 (.force 29 61 (.fork 30 28 60))))))),
    (0x7bd67fd379d06c80, .force 63 47 (.force 53 58 (.fork 37 5 26))),
    (0x20000004000000, .force 47 63 (.force 43 39 (.force 2 50 (.force 32 33 (.force 42 37 (.force 41 40 (.fork 38 44 46)))))))]
    [2, 4, 6, 8, 9, 37] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_100060220a004_800a00080002000b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_100060220a004_880a00000002000b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_100060220a004_800a08000002000b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_100060220a004_808a00000002000b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_100060220a004_800a00000082000b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_100060220a004_800a00000402000b,
     True.intro⟩

public theorem win_1000482248000_80000000b1011 : Winning 26 0x1000482248000 0x80000000b1011 :=
  nodePacked 8 1 false
    [(0x7bd67fd379d06ec6, .force 37 26 (.force 63 47 (.fork 53 5 58))),
    (0x8420800000000020, .force 2 50 (.force 26 37 (.force 22 30 (.fork 42 59 62)))),
    (0x2804000000, .force 3 33 (.force 11 7 (.force 59 42 (.force 43 27 (.fork 63 23 47)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000482248100_80000000b1019,
     True.intro⟩

public theorem win_1000482248000_80000000b1101 : Winning 26 0x1000482248000 0x80000000b1101 :=
  nodePacked 4 1 false
    [(0x7bd67fd379d06ec6, .force 37 26 (.force 53 5 (.fork 63 47 58))),
    (0x8420800000000020, .force 26 37 (.force 50 2 (.fork 38 14 55))),
    (0x2804000000, .force 3 33 (.force 7 11 (.force 55 38 (.force 63 47 (.fork 23 39 43)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000482248010_80000000b1109,
     True.intro⟩

public theorem win_1000802009041_200124000000700 : Winning 26 0x1000802009041 0x200124000000700 :=
  nodePacked 11 1 false
    [(0xfdf8ed97f9ff00be, .force 13 14 (.fork 37 26 49)),
    (0x6002004006000, .force 3 7 (.force 32 16 (.fork 33 18 34)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
