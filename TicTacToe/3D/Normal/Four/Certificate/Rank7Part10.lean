module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204a0008a_8200222002000001 : Winning 26 0x204a0008a 0x8200222002000001 :=
  nodePacked 9 2 false
    [(0x7dffddddf95f0514, .force 13 5 (.force 15 11 (.fork 12 6 14))),
    (0xf860, .force 49 17 (.force 22 20 (.fork 18 30 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_205009009_1000222040400080 : Winning 26 0x205009009 0x1000222040400080 :=
  nodePacked 52 1 false
    [(0xefeeddcdbabb6f76, .fork 48 18 36),
    (0x1001000040000, .force 25 27 (.force 38 51 (.fork 14 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_205220009_12550002 : Winning 26 0x205220009 0x12550002 :=
  nodePacked 19 2 false
    [(0xfff7fff1e880fff4, .fork 51 34 35),
    (0x8000c00000000, .force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 41 56 (.fork 37 45 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205220009_12d50000 : Winning 26 0x205220009 0x12d50000 :=
  nodePacked 19 1 false
    [(0xfff7fff1e800fff6, .fork 51 34 35),
    (0x8000c00000000, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_205820009_12750000 : Winning 26 0x205820009 0x12750000 :=
  nodePacked 19 1 false
    [(0xfff7fff1e800fff6, .fork 51 34 35),
    (0x8000c00000000, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_206000129_200062100000600 : Winning 26 0x206000129 0x200062100000600 :=
  nodePacked 47 1 false
    [(0xfdfe70ccf0fbe8c6, .force 12 4 (.force 24 27 (.fork 48 18 36))),
    (0x1010, .force 18 48 (.force 22 30 (.force 1 2 (.force 19 28 (.fork 17 16 49))))),
    (0x1001009040000, .force 1 2 (.force 12 4 (.force 17 49 (.fork 51 34 38))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6010020289_20000002e80060,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6010020289_20000002780060,
     True.intro⟩

public theorem win_206000129_200072000000600 : Winning 26 0x206000129 0x200072000000600 :=
  nodePacked 43 1 false
    [(0xf0ff70dcf0ff6006, .force 27 24 (.force 11 59 (.force 7 15 (.fork 4 6 12)))),
    (0xd000000090098d0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_206180029_2020e60080,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_206180029_10002020e60000,
     True.intro⟩

public theorem win_206000129_2000e2000000600 : Winning 26 0x206000129 0x2000e2000000600 :=
  nodePacked 40 1 false
    [(0xfcff70dcf0fff8d6, .fork 24 27 56),
    (0x100000009000000, .force 1 2 (.force 17 49 (.force 12 4 (.fork 51 34 38))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_206880029_2020760080,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_206880029_10002020760000,
     True.intro⟩

public theorem win_206000129_200862000000600 : Winning 26 0x206000129 0x200862000000600 :=
  nodePacked 32 1 false
    [(0xfdfe70dcf9faf8d6, .fork 48 16 18),
    (0x1000000050000, .force 35 34 (.force 51 19 (.fork 12 4 38)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2060800a9_10002020e60000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2060800a9_10002020760000,
     True.intro⟩

public theorem win_206001029_62000040700 : Winning 26 0x206001029 0x62000040700 :=
  nodePacked 11 1 false
    [(0xffe3709cf9bb0056, .force 15 7 (.force 14 13 (.fork 38 50 51))),
    (0x1400000040e080, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x8004000000000, .force 27 24 (.force 1 2 (.force 17 49 (.force 29 21 (.force 43 59 (.fork 63 23 46))))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001829_62100040700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001829_72000040700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001829_e2000040700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001829_862000040700,
     True.intro⟩

public theorem win_206001029_62100040600 : Winning 26 0x206001029 0x62100040600 :=
  nodePacked 47 1 false
    [(0x4006000000424046, .force 27 24 (.force 51 38 (.force 39 15 (.fork 35 19 43)))),
    (0xbff17098f9b9a090, .force 1 2 (.force 17 49 (.fork 51 34 38))),
    (0x8004400000800, .force 8 4 (.force 24 27 (.force 40 56 (.force 20 60 (.force 16 28 (.force 21 31 (.force 29 17 (.force 23 22 (.fork 63 43 46)))))))))]
    [8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6010028209_4026800e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6010028209_402e80060,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6010028209_402780060,
     True.intro⟩

public theorem win_206001029_72000040600 : Winning 26 0x206001029 0x72000040600 :=
  nodePacked 43 1 false
    [(0xfff76000f9f0e0d6, .force 51 38 (.force 34 17 (.fork 35 19 32))),
    (0x800, .force 8 4 (.force 1 2 (.force 17 49 (.fork 51 34 38)))),
    (0x810dc000b0000, .force 27 24 (.force 11 59 (.force 7 15 (.fork 4 6 8))))]
    [8, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6000128209_402e000e0,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6000128209_402e80060,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6000128209_412e00060,
     True.intro⟩

public theorem win_206001029_e2000040600 : Winning 26 0x206001029 0xe2000040600 :=
  nodePacked 40 1 false
    [(0xfeff70dcf0fbe8c6, .force 8 4 (.fork 24 27 56)),
    (0x100000009000010, .force 51 38 (.force 35 19 (.fork 34 17 32)))]
    [8, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404401029_446001000444,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404401029_446101000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404401029_c46001000440,
     True.intro⟩

public theorem win_206001029_862000040600 : Winning 26 0x206001029 0x862000040600 :=
  nodePacked 32 1 false
    [(0xfffe70ccf0fae0d6, .force 24 27 (.fork 48 16 36)),
    (0x1001009010800, .force 8 4 (.force 34 35 (.fork 51 17 38)))]
    [8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306001029_862000040700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306001029_872000040600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306001029_8e2000040600,
     True.intro⟩

public theorem win_206001122_2020222000202000 : Winning 26 0x206001122 0x2020222000202000 :=
  nodePacked 29 0 false
    [(0xdfd0dd0dd0ddcedd, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xd00d009020000, .force 63 46 (.force 42 59 (.force 10 58 (.fork 0 4 15))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001122_2022222000202000,
     True.intro⟩

public theorem win_206001122_2022222000200000 : Winning 26 0x206001122 0x2022222000200000 :=
  nodePacked 57 0 false
    [(0xc611, .force 24 27 (.force 56 40 (.fork 59 42 58))),
    (0xddddddddf9df08cc, .force 13 9 (.force 15 14 (.fork 0 4 10)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_20282c0003_d7410000,
     True.intro⟩

public theorem win_206001188_1010222000408000 : Winning 26 0x206001188 0x1010222000408000 :=
  nodePacked 30 0 false
    [(0xefeeddcdb0bb6e77, .force 48 18 (.fork 24 27 36)),
    (0x1009040000, .force 6 9 (.fork 4 0 5))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001188_1011222000408000,
     True.intro⟩

public theorem win_206001188_1011222000400000 : Winning 26 0x206001188 0x1011222000400000 :=
  nodePacked 56 0 false
    [(0xeeeedcddb0bf6e77, .fork 24 27 40),
    (0x10049000000, .force 15 11 (.force 6 9 (.fork 4 0 5)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1000816010048_1048124000401000,
     True.intro⟩

public theorem win_206001422_2020222000202000 : Winning 26 0x206001422 0x2020222000202000 :=
  nodePacked 29 0 false
    [(0xdfd0dd0dd0ddcbdd, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xd00d009020000, .force 0 15 (.force 2 3 (.force 4 8 (.fork 6 7 14))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001422_2022222000202000,
     True.intro⟩

public theorem win_206001422_2022222000200000 : Winning 26 0x206001422 0x2022222000200000 :=
  nodePacked 57 0 false
    [(0xc001, .force 42 58 (.force 8 59 (.fork 9 11 13))),
    (0xddddddddf9df09dc, .force 13 9 (.fork 15 0 14)),
    (0x200, .force 15 0 (.force 27 24 (.fork 51 38 39)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_22282c0001_d7410000,
     True.intro⟩

public theorem win_206001809_1222040008400 : Winning 26 0x206001809 0x1222040008400 :=
  nodePacked 60 1 false
    [(0xe7fed1ddb0ff62e6, .force 8 4 (.force 27 24 (.fork 59 42 43))),
    (0x8000c0009000110, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001809_1001222000008400 : Winning 26 0x206001809 0x1001222000008400 :=
  nodePacked 30 1 false
    [(0xe6eed1ddb0ff62e6, .force 8 4 (.force 27 24 (.fork 59 42 43))),
    (0x8000c0009000110, .force 22 18 (.force 19 28 (.fork 51 35 38)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001809_1011222000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001809_1101222000008400,
     True.intro⟩

public theorem win_206003402_2000222020200020 : Winning 26 0x206003402 0x2000222020200020 :=
  nodePacked 53 0 false
    [(0xdfd3dd9dd9df0bdd, .force 38 51 (.fork 14 15 50)),
    (0xc00400000c000, .force 24 27 (.force 58 42 (.fork 48 36 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600800b_1020000221804 : Winning 26 0x20600800b 0x1020000221804 :=
  nodePacked 63 4 false
    [(0x7ffe7065705567f0, .force 31 47 (.force 23 43 (.fork 27 19 24))),
    (0x880880880000, .force 10 5 (.force 42 58 (.force 59 8 (.force 51 55 (.fork 27 24 39))))),
    (0x8008000000, .force 10 5 (.force 42 58 (.force 59 8 (.force 51 55 (.force 35 19 (.force 32 34 (.fork 47 31 37))))))),
    (0x1000000000, .force 24 27 (.force 10 5 (.force 42 58 (.force 59 8 (.force 51 55 (.force 35 19 (.force 32 34 (.fork 47 31 37)))))))),
    (0x50000000000, .force 43 23 (.force 47 31 (.force 39 35 (.fork 27 24 51))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_6002238008_8020024080821,
     True.intro⟩

public theorem win_20600800b_1020008220804 : Winning 26 0x20600800b 0x1020008220804 :=
  nodePacked 12 4 false
    [(0xf7f2f5bdf1dd07f0, .force 14 13 (.fork 38 50 51)),
    (0xc004000006000, .force 10 5 (.force 42 58 (.fork 8 4 59)))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600900b_10a0008220804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600900b_801020008220804,
     True.intro⟩

public theorem win_20600804a_222000000b20 : Winning 26 0x20600804a 0x222000000b20 :=
  nodePacked 10 0 false
    [(0x4005, .force 17 49 (.force 18 48 (.force 16 19 (.fork 21 29 31)))),
    (0xffdfddddf9df3090, .fork 2 0 14)]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600844a_222000200b20,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600844a_20222000000b20,
     True.intro⟩

public theorem win_20600804a_222000000e20 : Winning 26 0x20600804a 0x222000000e20 :=
  nodePacked 8 0 false
    [(0x800c009001015, .force 18 48 (.force 22 30 (.force 19 28 (.fork 17 16 49)))),
    (0xffd7dd1df0df6080, .force 0 2 (.force 12 4 (.force 27 24 (.fork 51 38 39))))]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600814a_222000200e20,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600814a_20222000000e20,
     True.intro⟩

public theorem win_20600804a_222000200a20 : Winning 26 0x20600804a 0x222000200a20 :=
  nodePacked 53 0 false
    [(0x8401040000044005, .force 27 24 (.force 51 39 (.force 19 35 (.force 22 28 (.fork 38 12 54))))),
    (0x7bded9ddf9db3090, .force 2 0 (.force 10 14 (.force 48 18 (.fork 58 42 63))))]
    [8, 10] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_14008431001_10000027300010,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_14008431001_1027300010,
     True.intro⟩

public theorem win_20600804a_20222000000a20 : Winning 26 0x20600804a 0x20222000000a20 :=
  nodePacked 21 0 false
    [(0xffddddddd9dd7095, .fork 17 29 49),
    (0x2000020020000, .force 0 2 (.force 16 31 (.fork 48 18 32)))]
    [8, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620804a_20222000000b20,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620804a_20222000000e20,
     True.intro⟩

public theorem win_206009101_8001000000842018 : Winning 26 0x206009101 0x8001000000842018 :=
  nodePacked 43 1 false
    [(0x7bd6f73df07b4ee6, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 10 5 (.fork 42 58 59))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802201821_124124004020000,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802201821_120124004024000,
     True.intro⟩

public theorem win_206009101_8001080000042018 : Winning 26 0x206009101 0x8001080000042018 :=
  nodePacked 23 1 false
    [(0x7bd6f73df07b4ee6, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 10 5 (.fork 42 58 59))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206809101_8021080000042018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206809101_8401080000042018,
     True.intro⟩

public theorem win_206009101_8021000000042018 : Winning 26 0x206009101 0x8021000000042018 :=
  nodePacked 58 1 false
    [(0x73def3fdf97b4ae6, .fork 42 10 59),
    (0x800040000000400, .force 27 24 (.fork 51 38 39))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802205021_124124004020000,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802205021_24124004020800,
     True.intro⟩

public theorem win_206009101_8401000000042018 : Winning 26 0x206009101 0x8401000000042018 :=
  nodePacked 53 1 false
    [(0x7bd6f73df07b4ee6, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 10 5 (.force 9 11 (.force 41 57 (.force 45 37 (.force 60 30 (.force 40 20 (.fork 42 43 59)))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002000704801_104024804800020,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002000704801_104124004800020,
     True.intro⟩

public theorem win_206009108_1000222040400080 : Winning 26 0x206009108 0x1000222040400080 :=
  nodePacked 52 0 false
    [(0xefeeddcdb0bb6e77, .force 24 27 (.fork 48 18 36)),
    (0x1001009040000, .force 38 51 (.fork 14 13 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600a402_2000222020200020 : Winning 26 0x20600a402 0x2000222020200020 :=
  nodePacked 53 0 false
    [(0xdfd7dd1dd0df0bdd, .force 27 24 (.force 12 14 (.fork 51 38 39))),
    (0x800c009005000, .force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.force 2 0 (.force 18 48 (.fork 22 30 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206018009_1000222040400080 : Winning 26 0x206018009 0x1000222040400080 :=
  nodePacked 52 1 false
    [(0xefeedddcb9ba7f76, .fork 48 18 32),
    (0x1000100040000, .force 1 2 (.force 17 49 (.fork 21 29 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206028009_9070000002800 : Winning 26 0x206028009 0x9070000002800 :=
  nodePacked 43 1 false
    [(0x6, .force 63 23 (.force 31 47 (.fork 21 16 29))),
    (0xfff0f0fdf9fd57f0, .fork 1 2 49),
    (0x4000000000000, .force 49 1 (.force 63 23 (.force 21 29 (.fork 31 16 47))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2002298018_204441121,
     True.intro⟩

public theorem win_206028009_90e0000002800 : Winning 26 0x206028009 0x90e0000002800 :=
  nodePacked 40 1 false
    [(0x800000000000006, .force 27 24 (.force 20 60 (.force 21 29 (.force 31 16 (.fork 23 19 22))))),
    (0xf7f0f0fdf1fd57f0, .fork 1 2 49),
    (0x4000000000000, .force 49 1 (.force 20 60 (.force 21 29 (.force 16 31 (.fork 24 27 28)))))]
    [27, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404509001_1001444040004080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404509001_1011444000004080,
     True.intro⟩

public theorem win_206028009_b060000002800 : Winning 26 0x206028009 0xb060000002800 :=
  nodePacked 50 1 false
    [(0x504c00004666, .force 24 27 (.force 21 29 (.force 16 31 (.force 28 20 (.fork 19 18 22))))),
    (0xfff0a0b1f9fd1190, .force 10 5 (.force 14 38 (.fork 2 1 6)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2018619000_100700002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2018619000_100700002b,
     True.intro⟩

public theorem win_206081009_20768000 : Winning 26 0x206081009 0x20768000 :=
  nodePacked 23 1 false
    [(0xfff7ffb5d9016ff6, .fork 51 35 38),
    (0x8004800000000, .fork 27 24 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_206081009_20e68000 : Winning 26 0x206081009 0x20e68000 :=
  nodePacked 20 1 false
    [(0xfff7ffb5d9016ff6, .fork 51 35 38),
    (0x8004800000000, .force 4 8 (.force 36 52 (.fork 24 27 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206088009_820760000 : Winning 26 0x206088009 0x820760000 :=
  nodePacked 23 1 false
    [(0xfffffff550017ff6, .fork 27 24 31),
    (0x89000000, .force 11 7 (.force 37 48 (.fork 41 45 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206088009_820e60000 : Winning 26 0x206088009 0x820e60000 :=
  nodePacked 20 1 false
    [(0xeffedcd599017ff6, .force 37 48 (.force 60 40 (.fork 45 30 41))),
    (0x1001232040000000, .force 1 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200409_7002000028002 : Winning 26 0x206200409 0x7002000028002 :=
  nodePacked 51 2 false
    [(0x7bf0fbddf9dd7bf4, .fork 42 58 63),
    (0x8400040000000000, .force 19 35 (.force 31 16 (.fork 27 23 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206200409_b002000028002 : Winning 26 0x206200409 0xb002000028002 :=
  nodePacked 50 2 false
    [(0x7bf0fb5df1dd7bf4, .fork 42 58 63),
    (0x8000000000, .force 27 24 (.fork 42 58 63)),
    (0x8400040000000000, .force 14 38 (.force 6 2 (.force 9 12 (.force 11 8 (.fork 41 56 57)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200a208148_80040000210b1,
     True.intro⟩

public theorem win_206200409_8002002080028002 : Winning 26 0x206200409 0x8002002080028002 :=
  nodePacked 47 2 false
    [(0x70547bdd79dd60a4, .force 42 58 (.force 8 59 (.force 12 4 (.fork 9 6 11)))),
    (0xfa0040000001b50, .force 24 27 (.force 48 18 (.force 16 32 (.force 20 28 (.force 60 40 (.fork 22 23 41)))))),
    (0x8000000000000, .force 27 24 (.force 42 58 (.force 59 8 (.force 43 11 (.force 35 39 (.force 32 34 (.fork 48 16 18)))))))]
    [48] (by decide +kernel)
    ⟨moveForcesPacked 58 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_1008004487001_8007002078000),
     True.intro⟩

public theorem win_206200821_1002000448088 : Winning 26 0x206200821 0x1002000448088 :=
  nodePacked 52 1 false
    [(0x2102000020020002, .force 27 24 (.force 59 43 (.fork 42 8 63))),
    (0xdeecfdddd9997754, .force 41 56 (.force 1 61 (.fork 17 29 49)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6180440408_1040004218021,
     True.intro⟩

public theorem win_206200821_11002000048088 : Winning 26 0x206200821 0x11002000048088 :=
  nodePacked 22 1 false
    [(0x200e020020020002, .force 19 28 (.force 31 16 (.fork 23 20 27))),
    (0xcee0fdddd9997754, .force 17 29 (.force 1 49 (.fork 41 56 61))),
    (0x1000000000000000, .force 56 41 (.force 42 63 (.force 58 10 (.fork 59 8 57))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206600821_111002000048088,
     True.intro⟩

public theorem win_206203800_1002000448088 : Winning 26 0x206203800 0x1002000448088 :=
  nodePacked 52 0 false
    [(0xdceefdddf99b4555, .force 41 56 (.force 1 61 (.fork 9 5 57))),
    (0x2300000000000222, .force 24 27 (.force 16 31 (.force 20 28 (.force 4 36 (.fork 38 51 55)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_1000240201821_1100222004008008,
     True.intro⟩

public theorem win_206203800_11002000048088 : Winning 26 0x206203800 0x11002000048088 :=
  nodePacked 22 0 false
    [(0xeeeeffdd60024777, .force 19 28 (.force 27 24 (.fork 23 20 31))),
    (0x1000000099990000, .force 56 41 (.force 17 29 (.force 1 49 (.force 9 5 (.force 51 38 (.force 0 34 (.fork 8 4 10)))))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206603800_111002000048088,
     True.intro⟩

public theorem win_206208009_9060000010802 : Winning 26 0x206208009 0x9060000010802 :=
  nodePacked 50 2 false
    [(0x664, .force 29 17 (.force 14 38 (.force 13 12 (.force 45 61 (.force 30 60 (.force 28 31 (.fork 22 18 19))))))),
    (0xbff2a0b1f99e0190, .force 10 5 (.force 14 38 (.force 6 2 (.fork 12 9 13)))),
    (0x4000500c00003000, .force 5 10 (.force 37 53 (.force 38 14 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))))),
    (0x4000400000, .force 24 27 (.force 5 10 (.force 37 53 (.force 13 49 (.force 29 17 (.force 61 45 (.force 12 14 (.force 8 4 (.force 40 56 (.force 60 20 (.fork 63 46 62)))))))))))]
    [14, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004401821_10000000221c018,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004401821_2221c018,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004401821_223c018,
     True.intro⟩

public theorem win_206208009_9060000080802 : Winning 26 0x206208009 0x9060000080802 :=
  nodePacked 40 2 false
    [(0xeca0f8fd604677f4, .force 16 31 (.force 20 60 (.fork 24 27 28))),
    (0x110000, .force 24 27 (.force 5 10 (.force 8 56 (.force 12 4 (.force 13 14 (.fork 37 49 53)))))),
    (0x350000099800000, .force 5 10 (.force 29 17 (.force 37 53 (.force 60 20 (.force 45 30 (.fork 13 49 61)))))),
    (0x1000000000000000, .force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 29 17 (.force 18 30 (.force 12 46 (.force 8 4 (.fork 24 27 56)))))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404609001_1011044010004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404609001_1101044010004010,
     True.intro⟩

public theorem win_206208009_9060080000802 : Winning 26 0x206208009 0x9060080000802 :=
  nodePacked 60 2 false
    [(0xeff0d0fd390b77f4, .force 30 45 (.force 22 18 (.fork 20 23 40))),
    (0xd40000, .force 29 17 (.force 5 10 (.force 45 30 (.force 13 61 (.fork 37 49 53))))),
    (0x200040000000, .force 40 20 (.force 24 27 (.force 8 56 (.force 12 4 (.force 13 14 (.force 5 10 (.fork 37 49 53))))))),
    (0x80000000000, .force 40 20 (.force 29 17 (.force 5 10 (.force 45 30 (.force 13 61 (.fork 37 49 53))))))]
    [40, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006002404009_1000041214001040,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006002404009_1000041204001440,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006002404009_1400041204001040,
     True.intro⟩

public theorem win_206208009_9070000000802 : Winning 26 0x206208009 0x9070000000802 :=
  nodePacked 43 2 false
    [(0x7ff070fd795e77f4, .force 31 16 (.fork 63 23 47)),
    (0x80010000, .force 29 17 (.force 63 23 (.force 5 10 (.force 12 46 (.force 13 14 (.fork 37 49 53)))))),
    (0x8000800000800000, .force 17 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406401009_d0e0000000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10406401009_b0e0000000104,
     True.intro⟩

public theorem win_206208009_90e0000000802 : Winning 26 0x206208009 0x90e0000000802 :=
  nodePacked 40 2 false
    [(0xe4a0f0fd60ce77f4, .force 16 31 (.force 20 60 (.fork 24 27 28))),
    (0x91010000, .force 29 17 (.force 60 20 (.force 5 10 (.force 45 30 (.force 13 61 (.fork 37 49 53)))))),
    (0x1b50000000100000, .force 27 24 (.force 29 17 (.force 31 16 (.force 28 30 (.fork 19 22 23)))))]
    [27, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404609001_1001444040004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404609001_1011444000004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404609001_1101444000004010,
     True.intro⟩

public theorem win_206208009_b060000000802 : Winning 26 0x206208009 0xb060000000802 :=
  nodePacked 50 2 false
    [(0x7ff070ed604067f4, .force 27 24 (.force 31 16 (.force 23 19 (.fork 63 43 47)))),
    (0x1000, .force 17 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0x80008010999f0000, .force 10 5 (.force 14 38 (.force 6 2 (.fork 12 9 13))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004401821_22218098,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1004004401821_2238098,
     True.intro⟩

public theorem win_206208009_d060000000802 : Winning 26 0x206208009 0xd060000000802 :=
  nodePacked 49 2 false
    [(0xffd0f0ddf9df53d4, .force 37 13 (.fork 5 10 53)),
    (0x20002000002420, .force 27 24 (.force 31 16 (.force 23 19 (.fork 63 43 47))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_10040044010a1_22218818,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_10040044010a1_2238818,
     True.intro⟩

public theorem win_20620800a_1000222040400080 : Winning 26 0x20620800a 0x1000222040400080 :=
  nodePacked 52 0 false
    [(0xefeddddd999d7f75, .fork 17 29 49),
    (0x2000020020000, .force 0 2 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206208208_1000222000400480 : Winning 26 0x206208208 0x1000222000400480 :=
  nodePacked 52 0 false
    [(0xefeedddd59907977, .force 16 31 (.force 18 48 (.fork 17 19 29))),
    (0x10000a00f0000, .force 27 24 (.force 51 39 (.fork 12 6 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206208280_10222000400408 : Winning 26 0x206208280 0x10222000400408 :=
  nodePacked 60 0 false
    [(0xef67dd5560067977, .force 27 24 (.force 31 16 (.force 39 51 (.fork 23 19 55)))),
    (0x90090000, .force 17 29 (.force 1 49 (.force 13 5 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))),
    (0x88008809900000, .force 29 17 (.force 31 16 (.force 63 47 (.force 28 30 (.fork 12 44 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620a001_8000222020011000 : Winning 26 0x20620a001 0x8000222020011000 :=
  nodePacked 46 1 false
    [(0xa008009020b0a, .force 10 5 (.force 42 58 (.force 38 34 (.force 14 50 (.force 62 30 (.fork 2 6 22)))))),
    (0x7ff59d59d0dc4094, .force 5 10 (.force 1 9 (.force 17 49 (.force 51 34 (.fork 27 24 39))))),
    (0x460, .force 27 24 (.force 51 39 (.force 34 17 (.force 38 42 (.force 50 14 (.force 48 49 (.fork 18 2 3))))))),
    (0x400000000, .force 5 10 (.force 1 9 (.force 3 2 (.force 27 24 (.force 49 17 (.force 51 39 (.fork 48 18 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206212001_400b000080020002 : Winning 26 0x206212001 0x400b000080020002 :=
  nodePacked 50 2 false
    [(0x37f07b3d71dc0eec, .force 14 38 (.force 12 15 (.force 8 4 (.fork 42 59 63)))),
    (0x4000005010, .force 42 63 (.force 58 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43)))))),
    (0x8800040000000100, .force 24 27 (.force 20 28 (.force 60 40 (.force 14 38 (.force 15 12 (.force 30 45 (.fork 22 18 23))))))),
    (0x808008008000, .force 38 14 (.force 4 55 (.force 8 12 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206222001_8000222020011000 : Winning 26 0x206222001 0x8000222020011000 :=
  nodePacked 46 1 false
    [(0x2000000000002, .force 27 24 (.force 51 34 (.force 15 39 (.force 10 5 (.force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.force 19 35 (.force 23 31 (.fork 22 20 28))))))))))),
    (0x7ff59d59d0dc4094, .force 1 49 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 27 24 39))))),
    (0x8, .force 27 24 (.force 1 49 (.force 51 34 (.force 15 39 (.fork 5 9 10))))),
    (0x8009008f60, .force 34 51 (.force 38 42 (.force 50 14 (.force 2 18 (.fork 1 3 49))))),
    (0x400000000, .force 1 49 (.force 5 9 (.force 15 10 (.force 27 24 (.force 3 2 (.force 51 39 (.force 19 35 (.force 23 31 (.fork 22 20 28))))))))),
    (0x8000000000000, .force 1 49 (.force 5 9 (.force 10 15 (.force 42 58 (.force 38 34 (.force 2 3 (.force 6 14 (.fork 4 7 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206280088_1010222000408000 : Winning 26 0x206280088 0x1010222000408000 :=
  nodePacked 30 0 false
    [(0xeeeedddd09947f77, .force 29 17 (.fork 31 16 28)),
    (0x1000000b0030000, .force 48 18 (.force 24 27 (.force 51 35 (.fork 12 36 38))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246280088_1011222000408000,
     True.intro⟩

end TicTacToe.Qubic
