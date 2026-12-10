module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002644000_120c004004000000 : Winning 27 0x2002644000 0x120c004004000000 :=
  nodePacked 54 0 false
    [(0xedb0ff9fc990bfff, .force 17 29 (.fork 19 16 28)),
    (0x10000300b0000, .force 49 13 (.force 52 7 (.fork 53 5 55)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym139 (by decide +kernel) (by decide +kernel) win_26010a20000_8000c02480001,
     True.intro⟩

public theorem win_2002644000_4000400840080008 : Winning 27 0x2002644000 0x4000400840080008 :=
  nodePacked 51 0 false
    [(0x7000420022007, .force 7 52 (.force 5 53 (.force 4 6 (.fork 38 12 55)))),
    (0xbff0bfd39d919ff0, .force 49 13 (.force 50 48 (.force 34 2 (.fork 17 0 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002644000_4008400040080008 : Winning 27 0x2002644000 0x4008400040080008 :=
  nodePacked 35 0 false
    [(0xbf47bf07b5033f07, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x9000d0089080d0, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x20000000000020, .force 7 52 (.force 13 49 (.force 15 12 (.force 26 48 (.force 50 38 (.force 29 17 (.force 34 2 (.force 33 32 (.fork 45 41 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_c000008b : Winning 27 0x2002648000 0xc000008b :=
  nodePacked 2 4 false
    [(0xfff0ffdb19995d50, .force 29 17 (.force 49 13 (.force 48 26 (.fork 50 34 51)))),
    (0x9000000000220, .force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.fork 50 26 34))))),
    (0x2000000002000, .force 26 48 (.force 27 24 (.force 50 34 (.force 38 14 (.fork 39 36 51))))),
    (0x20020000, .force 28 19 (.force 48 26 (.force 49 13 (.fork 50 34 51)))),
    (0x4000000, .force 49 13 (.force 50 34 (.force 51 48 (.force 38 12 (.fork 39 27 36))))),
    (0x4000400000000, .force 13 49 (.force 12 14 (.force 26 48 (.force 51 38 (.fork 27 24 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_c000008d : Winning 27 0x2002648000 0xc000008d :=
  nodePacked 1 4 false
    [(0xdff5dddb1d995f70, .force 29 17 (.force 61 41 (.fork 13 45 49))),
    (0x2000, .force 17 29 (.force 28 19 (.force 33 49 (.fork 41 45 61)))),
    (0x2000220420020000, .force 28 19 (.force 5 53 (.fork 13 9 49))),
    (0xa000000000000, .force 5 53 (.force 9 13 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_800000400008b : Winning 27 0x2002648000 0x800000400008b :=
  nodePacked 2 4 false
    [(0xfff7ffdbc9907f70, .force 19 28 (.fork 17 16 29)),
    (0x10010000, .force 5 53 (.force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.force 42 62 (.fork 34 46 50))))))),
    (0x20020000, .force 34 50 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63)))))),
    (0x400000000, .force 17 29 (.fork 19 16 28))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002648004_800000408008b,
     True.intro⟩

public theorem win_2002648000_800000400008d : Winning 27 0x2002648000 0x800000400008d :=
  nodePacked 1 4 false
    [(0xfff7ffdbc9907f70, .force 19 28 (.fork 17 16 29)),
    (0x410010000, .force 17 29 (.fork 49 13 33)),
    (0x20000000, .force 5 53 (.fork 13 9 49))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002648002_800000402008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002648002_800000408008d,
     True.intro⟩

public theorem win_2002648000_8000004020089 : Winning 27 0x2002648000 0x8000004020089 :=
  nodePacked 34 1 false
    [(0x1000000000002, .force 2 50 (.force 49 13 (.force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.fork 42 32 62))))))),
    (0x27727ada60007f70, .force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.force 42 32 (.fork 2 50 62)))))),
    (0x9880000099910000, .force 2 50 (.force 42 62 (.force 32 47 (.force 35 33 (.force 38 46 (.force 44 41 (.fork 36 39 40))))))),
    (0x850100000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 12 14 (.force 20 23 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 28 19 44))))))))),
    (0x4000000000000, .force 5 53 (.force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.force 32 42 (.force 33 35 (.force 41 45 (.force 1 61 (.fork 9 13 57)))))))))),
    (0x4000000000000000, .force 2 50 (.force 5 53 (.force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.force 32 42 (.force 33 35 (.force 41 45 (.force 9 57 (.fork 1 13 61)))))))))))]
    [2, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402648000_800000402008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402648000_80000040a0089,
     True.intro⟩

public theorem win_2002648000_8000004080089 : Winning 27 0x2002648000 0x8000004080089 :=
  nodePacked 35 1 false
    [(0xdcd5ddd5d9915750, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x100200000000800, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x200000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [1, 2, 5, 13, 17, 29, 41, 49, 53, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_800000408008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_800000408008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_80000040800a9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_8000004082089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_80000040a0089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_8000024080089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_8020004080089,
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802668000_a000024080089),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_28000004080089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_208000004080089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648000_2008000004080089,
     True.intro⟩

public theorem win_2002648000_1011200240000000 : Winning 27 0x2002648000 0x1011200240000000 :=
  nodePacked 56 0 false
    [(0xeeeecfdd0d906fff, .force 19 28 (.fork 17 16 29)),
    (0x1000b00b1000, .force 23 20 (.force 5 53 (.force 0 10 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 13 9 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_1048204040000000 : Winning 27 0x2002648000 0x1048204040000000 :=
  nodePacked 57 0 false
    [(0xcd95df9fbd9b5fdf, .force 53 5 (.fork 49 13 61)),
    (0x2022000000002020, .force 19 28 (.fork 17 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_1208204040000000 : Winning 27 0x2002648000 0x1208204040000000 :=
  nodePacked 54 0 false
    [(0xed07df9fbd9b7f5f, .force 53 5 (.fork 52 7 55)),
    (0xb00000000000a0, .force 19 28 (.fork 17 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880000c0000010 : Winning 27 0x2002648000 0x80880000c0000010 :=
  nodePacked 59 0 false
    [(0x7766ffd521137767, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x1000081c880888, .force 29 17 (.force 13 49 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x1000200000000, .force 7 52 (.force 11 3 (.force 8 42 (.force 10 9 (.fork 5 0 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880000c0000040 : Winning 27 0x2002648000 0x80880000c0000040 :=
  nodePacked 59 0 false
    [(0x7766ffd521137737, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x1100080c880808, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x210000080, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880000c0100000 : Winning 27 0x2002648000 0x80880000c0100000 :=
  nodePacked 59 0 false
    [(0x7766ffd521037777, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x1100080c880888, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x210000000, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880010c0000000 : Winning 27 0x2002648000 0x80880010c0000000 :=
  nodePacked 59 0 false
    [(0x7766ffc521137777, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x1100080c880888, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x210000000, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880040c0000000 : Winning 27 0x2002648000 0x80880040c0000000 :=
  nodePacked 59 0 false
    [(0x7762ff9521133777, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x1500000c884888, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0xa10000000, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880080c0000000 : Winning 27 0x2002648000 0x80880080c0000000 :=
  nodePacked 59 0 false
    [(0x7706ff5d099b7777, .force 7 52 (.force 3 11 (.fork 48 26 33))),
    (0x214000808, .force 29 17 (.force 5 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x11000000000080, .force 23 20 (.force 49 13 (.force 42 8 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))))),
    (0x60000020000000, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80880200c0000000 : Winning 27 0x2002648000 0x80880200c0000000 :=
  nodePacked 59 0 false
    [(0x7666fdd521137777, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x100000a08880888, .force 5 53 (.force 42 8 (.force 10 0 (.fork 26 48 58)))),
    (0x1000004000000, .force 7 52 (.force 11 3 (.force 8 42 (.force 10 9 (.fork 5 0 53))))),
    (0x10000000, .force 29 17 (.force 7 52 (.force 3 11 (.fork 48 26 33)))),
    (0x10000000000000, .force 49 13 (.force 48 26 (.force 33 3 (.fork 17 1 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_80882000c0000000 : Winning 27 0x2002648000 0x80882000c0000000 :=
  nodePacked 59 0 false
    [(0x7766dfd521137777, .force 28 19 (.force 48 26 (.force 3 33 (.fork 7 11 52)))),
    (0x1100080c880888, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x210000000, .force 29 17 (.force 7 52 (.force 26 48 (.force 27 24 (.fork 11 3 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080000c0000010 : Winning 27 0x2002648000 0x88080000c0000010 :=
  nodePacked 55 0 false
    [(0x7767ff472d037f67, .force 28 19 (.force 23 20 (.fork 7 39 52))),
    (0x10009810980088, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080000c0000040 : Winning 27 0x2002648000 0x88080000c0000040 :=
  nodePacked 55 0 false
    [(0x7767ff572d037f37, .force 28 19 (.force 23 20 (.fork 7 39 52))),
    (0x10008810980088, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080000c0100000 : Winning 27 0x2002648000 0x88080000c0100000 :=
  nodePacked 55 0 false
    [(0x420020001, .force 28 19 (.force 53 5 (.fork 52 7 54))),
    (0x7707ffdb1d897f5e, .force 29 17 (.force 53 5 (.fork 52 7 54))),
    (0x700000000000a0, .force 49 13 (.force 48 26 (.force 33 3 (.fork 17 1 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080010c0000000 : Winning 27 0x2002648000 0x88080010c0000000 :=
  nodePacked 55 0 false
    [(0x60000420020021, .force 28 19 (.force 23 20 (.fork 7 39 52))),
    (0x7707ffcb1d997f5e, .force 29 17 (.force 53 5 (.fork 52 7 54))),
    (0x10000000000080, .force 49 13 (.force 48 26 (.force 33 3 (.fork 17 1 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080040c0000000 : Winning 27 0x2002648000 0x88080040c0000000 :=
  nodePacked 55 0 false
    [(0x7767ff172d037f77, .force 28 19 (.force 23 20 (.fork 7 39 52))),
    (0x10008810980088, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080080c0000000 : Winning 27 0x2002648000 0x88080080c0000000 :=
  nodePacked 55 0 false
    [(0x7707ff5725137f57, .force 28 19 (.force 53 5 (.fork 52 7 54))),
    (0x700008188800a8, .force 29 17 (.force 13 49 (.force 38 4 (.force 14 12 (.fork 26 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88080200c0000000 : Winning 27 0x2002648000 0x88080200c0000000 :=
  nodePacked 55 0 false
    [(0x7767fd572d037f77, .force 28 19 (.force 23 20 (.fork 7 39 52))),
    (0x10008810980088, .force 29 17 (.force 13 49 (.force 38 4 (.force 14 12 (.fork 26 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648000_88082000c0000000 : Winning 27 0x2002648000 0x88082000c0000000 :=
  nodePacked 55 0 false
    [(0x7767df572d037f77, .force 28 19 (.force 23 20 (.fork 7 39 52))),
    (0x10008810980088, .force 29 17 (.force 13 49 (.force 38 4 (.force 14 12 (.fork 26 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002808003_4710020 : Winning 27 0x2002808003 0x4710020 :=
  nodePacked 31 2 false
    [(0x800088000000000c, .force 27 19 (.force 49 13 (.force 17 33 (.fork 51 34 39)))),
    (0x7fff77df280a7fd0, .force 63 47 (.fork 3 2 43))]
    [18, 24, 28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082808003_4750020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082808003_5710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082808003_14710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082808003_44710020,
     True.intro⟩

public theorem win_2002808003_4740020 : Winning 27 0x2002808003 0x4740020 :=
  nodePacked 30 2 false
    [(0xeffddddd39005fdc, .force 49 13 (.force 33 17 (.fork 45 41 60))),
    (0x1002220200022000, .force 3 2 (.force 11 7 (.force 43 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))),
    (0x80000, .force 45 60 (.force 49 13 (.fork 33 17 41)))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2028408011_7230020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2028408011_87220020,
     True.intro⟩

public theorem win_2002808003_44700020 : Winning 27 0x2002808003 0x44700020 :=
  nodePacked 18 2 false
    [(0xc, .force 49 13 (.force 17 33 (.force 51 34 (.force 27 39 (.fork 19 16 31))))),
    (0xfffcffdd39085fd0, .force 49 13 (.force 33 17 (.fork 3 2 48))),
    (0x3000200022000, .force 3 2 (.force 7 11 (.force 39 55 (.force 38 36 (.fork 51 12 27)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002848003_44710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002848003_c4700020,
     True.intro⟩

public theorem win_2002808003_84700020 : Winning 27 0x2002808003 0x84700020 :=
  nodePacked 16 2 false
    [(0xc, .force 48 32 (.force 49 13 (.force 17 33 (.fork 51 34 50)))),
    (0xfffcffdc39085fd0, .force 48 32 (.force 49 13 (.force 33 17 (.fork 3 2 18)))),
    (0x3000300022000, .force 3 2 (.force 7 11 (.force 39 55 (.force 38 36 (.fork 51 12 27)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002818003_84740020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002818003_c4700020,
     True.intro⟩

public theorem win_2002808021_20000700408 : Winning 27 0x2002808021 0x20000700408 :=
  nodePacked 60 1 false
    [(0x8002000000006004, .force 26 48 (.force 27 24 (.force 31 19 (.force 51 39 (.force 12 38 (.force 30 45 (.fork 28 29 44))))))),
    (0xffd0ddf080a0b90, .force 45 30 (.force 13 49 (.force 12 14 (.force 44 28 (.force 46 47 (.fork 29 61 63)))))),
    (0x1040, .force 13 49 (.force 45 30 (.force 61 29 (.force 63 62 (.force 31 47 (.force 27 19 (.fork 26 24 48))))))),
    (0x4000f000f5050000, .force 13 49 (.force 1 9 (.force 12 14 (.force 38 51 (.force 39 36 (.force 7 55 (.fork 4 6 8)))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802408081_18004000081048,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2802408081_18004000081208,
     True.intro⟩

public theorem win_2002808021_1000000000700408 : Winning 27 0x2002808021 0x1000000000700408 :=
  nodePacked 41 1 false
    [(0x202000000002202, .force 33 45 (.force 26 48 (.force 27 24 (.force 51 39 (.force 34 17 (.force 35 32 (.fork 38 12 44))))))),
    (0xedfdfddffd0f59d4, .force 13 49 (.fork 9 1 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00009_b000020000400100 : Winning 27 0x2002a00009 0xb000020000400100 :=
  nodePacked 62 1 false
    [(0x222000000000226, .force 17 29 (.force 51 34 (.force 19 35 (.force 31 27 (.fork 16 18 26))))),
    (0xdddfddffd1fdcd0, .force 1 2 (.force 13 49 (.fork 5 9 53))),
    (0x2000, .force 5 53 (.force 15 10 (.force 48 26 (.force 18 33 (.force 16 32 (.fork 17 19 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00009_b000020001400000 : Winning 27 0x2002a00009 0xb000020001400000 :=
  nodePacked 62 1 false
    [(0x222000000000226, .force 17 29 (.force 51 34 (.force 19 35 (.force 31 27 (.fork 16 18 26))))),
    (0xdddfddffc1fddd0, .force 1 2 (.force 13 49 (.fork 5 9 53))),
    (0x2000, .force 5 53 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00009_b000020008400000 : Winning 27 0x2002a00009 0xb000020008400000 :=
  nodePacked 62 1 false
    [(0x2006, .force 5 53 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38))))),
    (0xdddfddff51fddd0, .force 1 2 (.force 13 49 (.fork 5 9 53))),
    (0x222000000000220, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 15 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00009_d000020000400100 : Winning 27 0x2002a00009 0xd000020000400100 :=
  nodePacked 61 1 false
    [(0x222000000002222, .force 17 29 (.force 51 34 (.force 19 35 (.force 31 27 (.fork 16 18 26))))),
    (0xdddfddffd1fdcd0, .force 2 1 (.force 49 13 (.fork 53 5 57)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2080209408_8420040204000001,
     True.intro⟩

public theorem win_2002a00009_d000020001400000 : Winning 27 0x2002a00009 0xd000020001400000 :=
  nodePacked 61 1 false
    [(0x222000000002222, .force 17 29 (.force 51 34 (.force 19 35 (.force 31 27 (.fork 16 18 26))))),
    (0xdddfddffc1fddd0, .force 2 1 (.force 49 13 (.fork 53 5 57)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2080209408_8420040804000001,
     True.intro⟩

public theorem win_2002a00009_d000020008400000 : Winning 27 0x2002a00009 0xd000020008400000 :=
  nodePacked 61 1 false
    [(0x2200220022002, .force 5 53 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38))))),
    (0xffdddddd51ddff0, .force 2 1 (.force 13 49 (.fork 29 17 45)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2080209408_8420040004080001,
     True.intro⟩

public theorem win_2002a00041_248004000420000 : Winning 27 0x2002a00041 0x248004000420000 :=
  nodePacked 60 1 false
    [(0x4505fb9ffd1dee0e, .force 5 53 (.force 4 7 (.force 8 12 (.fork 42 59 63)))),
    (0x2092000000001190, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 20 40 (.force 42 63 (.force 32 47 (.force 48 16 (.force 52 56 (.force 4 36 (.fork 8 12 59))))))),
    (0x8800040000000000, .force 5 53 (.force 4 7 (.force 12 8 (.force 15 10 (.fork 13 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00041_1048004000420000 : Winning 27 0x2002a00041 0x1048004000420000 :=
  nodePacked 57 1 false
    [(0xcd95fd9ffd1ddf96, .force 49 13 (.fork 53 5 61)),
    (0x8, .force 41 9 (.force 49 13 (.fork 53 5 61))),
    (0x2022000000002020, .force 9 41 (.force 3 12 (.fork 63 42 43)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_5048600008_1002007001040,
     True.intro⟩

public theorem win_2002a08001_8000040008402004 : Winning 27 0x2002a08001 0x8000040008402004 :=
  nodePacked 62 1 false
    [(0x3fdffbdff51f5bda, .fork 5 10 53),
    (0x20000000000020, .force 48 26 (.force 16 32 (.force 17 29 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61))))))),
    (0x400, .force 29 17 (.force 26 48 (.force 31 16 (.force 30 28 (.force 14 46 (.force 38 50 (.force 55 4 (.fork 39 7 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a08001_b000010000100020 : Winning 27 0x2002a08001 0xb000010000100020 :=
  nodePacked 62 1 false
    [(0xacefedf60467fde, .force 26 48 (.force 31 16 (.fork 27 19 24))),
    (0x53100009d090000, .force 17 29 (.force 51 34 (.force 12 38 (.fork 13 14 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a08001_c000040008402000 : Winning 27 0x2002a08001 0xc000040008402000 :=
  nodePacked 2 1 false
    [(0xfdffbdff51f5bda, .fork 5 10 53),
    (0x20000000000420, .force 1 3 (.force 17 29 (.force 33 49 (.fork 41 45 61))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002a08005_d000040008402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002a08005_e000040008402000,
     True.intro⟩

public theorem win_2002a08001_d000010000100020 : Winning 27 0x2002a08001 0xd000010000100020 :=
  nodePacked 61 1 false
    [(0xffddedfdd4d5fde, .force 13 49 (.fork 29 17 45)),
    (0x2200020022000, .force 26 48 (.force 31 16 (.fork 27 19 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a41000_20004440a000 : Winning 27 0x2002a41000 0x20004440a000 :=
  nodePacked 60 0 false
    [(0xcf77df0f991b4f6f, .force 38 51 (.force 39 36 (.fork 55 4 7))),
    (0x208800d000000090, .force 29 17 (.force 63 46 (.force 3 43 (.force 48 33 (.fork 53 5 58)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_1000804401003_8000013090008,
     True.intro⟩

public theorem win_2002a41000_100000004440a000 : Winning 27 0x2002a41000 0x100000004440a000 :=
  nodePacked 45 0 false
    [(0xed37dd0fb91b4f67, .force 38 51 (.force 39 36 (.fork 55 4 7))),
    (0x8, .force 41 33 (.force 38 51 (.force 39 36 (.fork 55 4 7)))),
    (0x2c800d000000090, .force 29 17 (.force 63 46 (.force 3 43 (.fork 33 41 48))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5048600001_1002007001010,
     True.intro⟩

public theorem win_2002c00012_1000100010200c : Winning 27 0x2002c00012 0x1000100010200c :=
  nodePacked 21 0 false
    [(0xff4fff0ffd0fdf01, .force 5 53 (.force 55 38 (.fork 7 6 39))),
    (0xa000c0000000e0, .force 17 29 (.force 33 49 (.fork 41 45 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c00012_1200100010000c : Winning 27 0x2002c00012 0x1200100010000c :=
  nodePacked 21 0 false
    [(0xff4dff0ffd0fff01, .force 55 38 (.force 7 39 (.fork 5 6 53))),
    (0xa000c0000000e0, .force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c00022_200001011000c : Winning 27 0x2002c00022 0x200001011000c :=
  nodePacked 24 0 false
    [(0xddddfddfec0eddd1, .force 9 13 (.force 21 53 (.fork 41 57 61))),
    (0x20000002200, .force 7 52 (.force 21 53 (.force 55 39 (.fork 4 6 38)))),
    (0x2220000000200000, .force 26 27 (.force 48 15 (.force 7 52 (.force 36 12 (.fork 39 38 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c00022_200001110000c : Winning 27 0x2002c00022 0x200001110000c :=
  nodePacked 16 0 false
    [(0xddddfddfec0eddd1, .force 9 13 (.force 21 53 (.fork 41 57 61))),
    (0x202200, .force 7 52 (.force 39 55 (.force 38 36 (.force 4 6 (.force 12 51 (.force 0 8 (.force 48 32 (.fork 15 10 26)))))))),
    (0x2200020000000000, .force 7 52 (.force 4 6 (.force 9 13 (.force 55 39 (.fork 21 38 53))))),
    (0x20000000000000, .force 7 52 (.force 4 6 (.force 9 13 (.force 55 39 (.force 21 38 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c04008_800400800b000 : Winning 27 0x2002c04008 0x800400800b000 :=
  nodePacked 39 0 false
    [(0xff67ff1ff53f0f77, .fork 7 52 55),
    (0x90000000000080, .force 63 43 (.force 60 41 (.force 62 61 (.force 21 20 (.fork 42 0 2)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c04008_800c00000b000 : Winning 27 0x2002c04008 0x800c00000b000 :=
  nodePacked 27 0 false
    [(0xfff7ff1fe0060ff7, .force 24 26 (.force 28 19 (.fork 20 16 21))),
    (0x15390000, .force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c08004_800202b : Winning 27 0x2002c08004 0x800202b :=
  nodePacked 9 4 false
    [(0xb3fef3dcf13a50d0, .force 26 48 (.force 42 62 (.force 8 59 (.fork 10 11 58)))),
    (0x4c010c0304050d00, .force 7 52 (.force 19 28 (.force 39 55 (.force 38 36 (.force 54 6 (.force 57 41 (.fork 51 12 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00001_400410400a : Winning 27 0x2002e00001 0x400410400a :=
  nodePacked 50 2 false
    [(0xfff0bb9bd90d9ff4, .force 17 29 (.force 51 34 (.fork 49 13 48))),
    (0xb000420022000, .force 19 28 (.force 5 53 (.force 31 27 (.force 15 10 (.fork 63 42 47))))),
    (0x440000000000, .force 49 13 (.force 51 48 (.fork 17 29 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00001_1000000000128088 : Winning 27 0x2002e00001 0x1000000000128088 :=
  nodePacked 11 1 false
    [(0x6ee64b5c20006776, .force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.fork 42 47 63))))),
    (0x11110811d0d1000, .force 13 49 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 5 1 53))))),
    (0x80000000, .force 5 53 (.force 13 49 (.force 19 28 (.force 42 63 (.force 47 32 (.force 8 59 (.fork 9 1 10))))))),
    (0x8040200000000, .force 19 28 (.force 27 31 (.force 49 13 (.force 53 5 (.force 57 61 (.force 59 43 (.force 56 58 (.fork 26 24 41)))))))),
    (0x800000000000, .force 13 49 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 42 63 (.force 8 59 (.force 9 10 (.fork 5 1 53))))))))),
    (0x8000000000000000, .force 13 49 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 42 47 (.force 8 59 (.force 9 10 (.fork 5 1 53)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00801_1000000040128088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00801_1000200000128088,
     True.intro⟩

public theorem win_2002e00001_1000000000128880 : Winning 27 0x2002e00001 0x1000000000128880 :=
  nodePacked 3 1 false
    [(0x6fffd3dfbd0d7776, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 5 53 (.fork 13 9 49)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00009_1000000040128880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e00009_1000200000128880,
     True.intro⟩

public theorem win_2002e00001_1000000040128080 : Winning 27 0x2002e00001 0x1000000040128080 :=
  nodePacked 45 1 false
    [(0x2222020200002222, .force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.fork 42 47 63))))),
    (0xcdddddddbd0d5554, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 33 61))))]
    [3, 11] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5044600008_100000184d000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5044600008_1000001847000,
     True.intro⟩

public theorem win_2002e00001_1000200000128080 : Winning 27 0x2002e00001 0x1000200000128080 :=
  nodePacked 30 1 false
    [(0xefffdfdf20007776, .force 26 18 (.force 27 24 (.fork 19 28 31))),
    (0x9d0d0000, .force 5 53 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 13 9 49)))))]
    [3, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202a600001_800800012b000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202a600001_800800012e000,
     True.intro⟩

public theorem win_2002e00001_2000004004104008 : Winning 27 0x2002e00001 0x2000004004104008 :=
  nodePacked 50 1 false
    [(0xdff0df99d9090ff6, .force 49 13 (.force 51 48 (.fork 17 29 34))),
    (0x3000200009000, .force 17 29 (.force 34 51 (.force 18 2 (.fork 19 16 28)))),
    (0x8200420062000, .force 19 28 (.force 5 53 (.force 15 10 (.force 31 27 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00001_8000000004128020 : Winning 27 0x2002e00001 0x8000000004128020 :=
  nodePacked 42 1 false
    [(0x77677b0f710d6e4e, .force 7 52 (.force 8 59 (.force 55 39 (.fork 4 12 38)))),
    (0x10001000000090, .force 2 62 (.force 3 1 (.force 8 59 (.force 19 28 (.force 51 35 (.force 38 12 (.force 60 41 (.fork 54 6 57)))))))),
    (0x4088001100, .force 47 32 (.force 2 62 (.force 3 1 (.force 7 52 (.force 19 28 (.force 35 51 (.fork 39 43 55))))))),
    (0x88008000000000, .force 2 62 (.force 3 1 (.force 7 52 (.force 28 19 (.force 60 41 (.force 12 44 (.fork 8 4 59))))))),
    (0x800000000000000, .force 2 62 (.force 3 1 (.force 19 28 (.force 51 35 (.force 7 52 (.force 39 55 (.fork 38 12 36)))))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004700008_1000100002841040,
     True.intro⟩

public theorem win_2002e00001_8000000084108020 : Winning 27 0x2002e00001 0x8000000084108020 :=
  nodePacked 47 1 false
    [(0x7bde7bde09007bde, .force 32 42 (.force 19 28 (.force 16 48 (.fork 17 18 29)))),
    (0x4210000700f0400, .force 7 52 (.force 42 32 (.force 8 59 (.force 55 39 (.fork 4 12 38))))),
    (0x40100000000, .force 17 29 (.force 7 52 (.force 51 34 (.force 55 39 (.fork 38 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e00001_8000800004108020 : Winning 27 0x2002e00001 0x8000800004108020 :=
  nodePacked 31 1 false
    [(0x7fff7fdf61077fde, .fork 19 27 28),
    (0x18080000, .force 7 52 (.force 17 29 (.force 39 55 (.force 51 34 (.fork 38 12 36)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
