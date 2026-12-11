module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6034201014_4080440002418100 : Winning 24 0x6034201014 0x4080440002418100 :=
  nodePacked 59 0 false
    [(0xb30bbb9fc99e2a0b, .force 14 50 (.force 5 53 (.fork 6 7 10))),
    (0x4740000000044e0, .force 30 31 (.force 44 60 (.force 41 35 (.force 61 1 (.fork 45 13 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6036600200_10001208000a1028 : Winning 24 0x6036600200 0x10001208000a1028 :=
  nodePacked 51 0 false
    [(0xeff7ed974004edd7, .force 16 31 (.fork 20 23 24)),
    (0x89910000, .force 18 30 (.force 49 13 (.fork 50 14 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6038009041_1000000087224020 : Winning 24 0x6038009041 0x1000000087224020 :=
  nodePacked 16 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 46 63 (.force 42 34 (.fork 32 47 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6051221040_86cd2000 : Winning 24 0x6051221040 0x86cd2000 :=
  nodePacked 27 0 false
    [(0xfffeff0f2010cfbf, .fork 36 39 48),
    (0x1009000000000, .force 5 53 (.fork 4 7 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_6051221040_8e4d2000 : Winning 24 0x6051221040 0x8e4d2000 :=
  nodePacked 23 0 false
    [(0xfffeff0f2010cfbf, .fork 36 39 48),
    (0x1009000000000, .force 4 55 (.fork 5 7 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_6051809800_8e494080 : Winning 24 0x6051809800 0x8e494080 :=
  nodePacked 21 0 false
    [(0xfffeff0f2010277f, .fork 36 39 48),
    (0x1009000000000, .fork 60 44 45)]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6051a09800_8e4b4080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6051a09800_8e4d4080,
     True.intro⟩

public theorem win_6090029041_1000000027214020 : Winning 24 0x6090029041 0x1000000027214020 :=
  nodePacked 27 1 false
    [(0xeff7ff1b40dc2f9e, .fork 51 34 39),
    (0x8008400000000, .force 23 19 (.force 63 47 (.fork 3 9 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6090029041_100000002e214020 : Winning 24 0x6090029041 0x100000002e214020 :=
  nodePacked 24 1 false
    [(0xeffeff0f40dc2f9e, .fork 36 39 48),
    (0x1009000000000, .force 47 63 (.force 42 32 (.fork 34 46 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6091009028_800000004e482040 : Winning 24 0x6091009028 0x800000004e482040 :=
  nodePacked 18 0 false
    [(0x7ffeff8d20b34f97, .fork 48 33 36),
    (0x1001200000000, .force 20 16 (.force 60 44 (.fork 0 10 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6091009041_100000002e214020 : Winning 24 0x6091009041 0x100000002e214020 :=
  nodePacked 17 1 false
    [(0xeffeff0f40dc2f9e, .fork 36 39 48),
    (0x1009000000000, .force 47 63 (.force 42 32 (.fork 34 46 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6092402028_222800000089240 : Winning 24 0x6092402028 0x222800000089240 :=
  nodePacked 61 0 false
    [(0xdddd5f9f0db74d97, .fork 29 30 45),
    (0x200060000000, .force 7 52 (.force 39 36 (.force 60 41 (.force 63 62 (.fork 23 43 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6092402028_2022800000089240 : Winning 24 0x6092402028 0x2022800000089240 :=
  nodePacked 57 0 false
    [(0xddc1d9d09b34d97, .force 30 29 (.force 41 60 (.force 18 26 (.fork 33 45 48)))),
    (0xd001620260040000, .force 36 39 (.force 52 7 (.force 20 4 (.force 16 24 (.fork 21 23 26))))),
    (0x4000000, .force 39 36 (.force 7 52 (.force 55 23 (.force 29 30 (.fork 21 4 17)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6092440401_41004291048 : Winning 24 0x6092440401 0x41004291048 :=
  nodePacked 9 1 false
    [(0x8022, .force 29 30 (.force 41 57 (.force 45 33 (.fork 13 49 61)))),
    (0xfff4fb8768924994, .force 13 49 (.fork 5 1 15)),
    (0x2000000002000, .force 30 29 (.force 41 57 (.force 45 33 (.fork 15 5 60))))]
    [24, 35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_41005291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_41804291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_1041004291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_8041004291048,
     True.intro⟩

public theorem win_6092440401_41004299008 : Winning 24 0x6092440401 0x41004299008 :=
  nodePacked 9 1 false
    [(0xddd4d98508924176, .force 13 49 (.force 29 30 (.force 45 61 (.fork 41 33 57)))),
    (0x22000000000080, .force 11 8 (.force 6 54 (.force 14 2 (.force 30 29 (.force 41 57 (.force 45 33 (.force 46 62 (.fork 44 35 47)))))))),
    (0x2200220260000800, .force 7 52 (.force 6 54 (.force 13 49 (.fork 5 1 4))))]
    [13, 24, 35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_4100429b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_41005299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_41804299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_1041004299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440601_8041004299008,
     True.intro⟩

public theorem win_6092440401_41005291008 : Winning 24 0x6092440401 0x41005291008 :=
  nodePacked 48 1 false
    [(0xffb0fb8368920bb2, .force 6 54 (.force 2 14 (.force 50 34 (.fork 49 13 51)))),
    (0x46000400006004, .force 15 5 (.force 30 29 (.force 52 7 (.fork 60 45 56))))]
    [6, 15, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440401_41005291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440401_41005299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440401_41805291008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440401_8041005291008,
     True.intro⟩

public theorem win_6092440401_41804291008 : Winning 24 0x6092440401 0x41804291008 :=
  nodePacked 51 1 false
    [(0xfff0fb836890c9b2, .force 34 17 (.force 50 2 (.fork 49 13 48))),
    (0x6000400022204, .force 6 54 (.force 7 52 (.fork 5 4 15)))]
    [6, 24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220208_28102498021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220208_2810a498001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006094220208_8028102498001,
     True.intro⟩

public theorem win_6092440401_1041004291008 : Winning 24 0x6092440401 0x1041004291008 :=
  nodePacked 24 1 false
    [(0xffa6fb8768922302, .force 6 54 (.force 5 15 (.force 14 2 (.fork 7 4 52)))),
    (0x50000000004894, .force 29 30 (.force 15 5 (.force 47 63 (.force 13 49 (.force 45 61 (.force 41 33 (.fork 44 35 46)))))))]
    [5, 6, 15, 35, 51] (by decide +kernel)
    ⟨moveForcesPacked 6 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440441_41041004291028),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440401_1041004291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440401_1041004299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440401_1041804291008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6093440401_9041004291008,
     True.intro⟩

public theorem win_6092440401_8041004291008 : Winning 24 0x6092440401 0x8041004291008 :=
  nodePacked 35 1 false
    [(0xed06fb8768826b06, .force 6 54 (.force 7 52 (.fork 5 4 15))),
    (0x12f00000001080b0, .force 29 30 (.force 41 44 (.force 45 33 (.fork 13 49 61))))]
    [6, 24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220208_1028002498021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220208_102800a498001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6194220208_9028002498001,
     True.intro⟩

public theorem win_6092848020_400045714000 : Winning 24 0x6092848020 0x400045714000 :=
  nodePacked 62 0 false
    [(0xbff7bf0f20023fdf, .force 27 19 (.fork 39 36 51)),
    (0x8009008080000, .force 63 47 (.force 13 49 (.force 1 9 (.force 0 10 (.fork 3 2 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6092848020_4000000045714000 : Winning 24 0x6092848020 0x4000000045714000 :=
  nodePacked 46 0 false
    [(0x3fff3b9a280a3fdf, .force 42 34 (.fork 47 32 63)),
    (0x8000800500000000, .force 27 19 (.fork 39 36 51))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a0841a0208_80004072e00080,
     True.intro⟩

public theorem win_6102488220_9008810240048 : Winning 24 0x6102488220 0x9008810240048 :=
  nodePacked 33 0 false
    [(0xfff07714ed935d95, .fork 13 1 49),
    (0x80000002002, .force 47 42 (.fork 41 45 57)),
    (0x4000000000000, .force 49 13 (.fork 41 45 57))]
    [47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6302488220_9808810240048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6302488220_b008810240048,
     True.intro⟩

public theorem win_6102488220_9008a10200048 : Winning 24 0x6102488220 0x9008a10200048 :=
  nodePacked 18 0 false
    [(0xfff07714ed935d95, .fork 13 1 49),
    (0x80000002002, .force 47 42 (.force 26 30 (.force 27 24 (.fork 31 23 63)))),
    (0x4000000000000, .force 49 13 (.force 10 0 (.force 8 11 (.fork 42 47 59))))]
    [47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61024c8220_9808a10200048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61024c8220_b008a10200048,
     True.intro⟩

public theorem win_6102488220_9808810200048 : Winning 24 0x6102488220 0x9808810200048 :=
  nodePacked 43 0 false
    [(0xfff07714ed935d95, .fork 13 1 49),
    (0x2002, .force 41 57 (.force 42 40 (.force 8 59 (.fork 10 0 11)))),
    (0x4000000000000, .force 49 13 (.force 10 0 (.force 8 11 (.force 42 59 (.fork 41 40 57)))))]
    [18, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16804211440_9101180420021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16804211440_9101580400021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16804211440_d101180400021,
     True.intro⟩

public theorem win_6102488220_b008810200048 : Winning 24 0x6102488220 0xb008810200048 :=
  nodePacked 50 0 false
    [(0xfff0771469920d95, .force 14 26 (.fork 13 1 12)),
    (0x80000000002, .force 47 42 (.force 26 14 (.force 27 24 (.fork 31 23 63)))),
    (0x84017000, .force 10 0 (.force 8 11 (.fork 42 47 59)))]
    [18, 33, 47] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004406242810_8000000142d121,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004406242810_8000000142d501,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004406242810_18000000142d101,
     True.intro⟩

public theorem win_6104621002_100000201405d : Winning 24 0x6104621002 0x100000201405d :=
  nodePacked 10 5 false
    [(0x20, .force 7 52 (.fork 42 47 58)),
    (0x7bde7b9cf998ab80, .force 5 53 (.fork 42 47 58)),
    (0x8420840000040000, .force 33 49 (.fork 41 45 61)),
    (0x200000000, .force 18 30 (.fork 42 47 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_6104621004_100000205005b : Winning 24 0x6104621004 0x100000205005b :=
  nodePacked 33 5 false
    [(0xc420840000000020, .force 7 52 (.force 35 34 (.fork 41 44 45))),
    (0x3bde7b9cf998ef80, .force 5 53 (.fork 42 47 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_6104721000_1001000042818011 : Winning 24 0x6104721000 0x1001000042818011 :=
  nodePacked 45 1 false
    [(0xecee1990b90c69ce, .force 33 41 (.force 34 35 (.fork 42 46 47))),
    (0x300020e00000200, .force 52 7 (.force 47 42 (.force 44 46 (.fork 36 39 40)))),
    (0xc40000000400, .force 5 53 (.force 36 39 (.force 44 40 (.fork 41 33 35))))]
    [5, 52] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2600a300128_28008000429013,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2600a300128_2800800040b013,
     True.intro⟩

public theorem win_6104721000_1001200042810011 : Winning 24 0x6104721000 0x1001200042810011 :=
  nodePacked 15 1 false
    [(0xeeeadf9eb90c0fee, .fork 14 13 50),
    (0x104000000006000, .force 52 7 (.force 6 54 (.force 3 9 (.force 39 36 (.force 47 42 (.force 35 43 (.fork 51 19 27)))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6104729000_1011200042810011,
     True.intro⟩

public theorem win_6104721000_1011000042810011 : Winning 24 0x6104721000 0x1011000042810011 :=
  nodePacked 56 1 false
    [(0xeeeecd90b90c67ee, .force 41 11 (.force 35 44 (.fork 33 34 45))),
    (0x120e00000800, .force 42 47 (.force 58 10 (.force 54 6 (.fork 50 14 62))))]
    [15, 45] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26000621824_102020000200809b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26000621824_2020004200809b,
     True.intro⟩

public theorem win_6104c48002_104004021008d : Winning 24 0x6104c48002 0x104004021008d :=
  nodePacked 63 4 false
    [(0x7ff0fb0eb11a0f70, .force 14 50 (.force 39 36 (.force 12 13 (.fork 51 25 27)))),
    (0x9000001000, .force 31 47 (.force 19 27 (.force 25 28 (.force 49 13 (.force 33 17 (.force 41 45 (.fork 35 34 44))))))),
    (0xe00000a006000, .force 39 36 (.force 47 31 (.force 35 43 (.force 41 44 (.fork 33 34 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6114221008_1020002490211 : Winning 24 0x6114221008 0x1020002490211 :=
  nodePacked 57 1 false
    [(0xedfeec0ee994ede6, .force 36 39 (.fork 44 40 60)),
    (0x1000119000000000, .force 42 47 (.force 14 50 (.force 46 34 (.force 30 62 (.fork 29 31 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6114221008_1020082490201 : Winning 24 0x6114221008 0x1020082490201 :=
  nodePacked 57 1 false
    [(0xedfeec0e6114edf6, .force 36 39 (.fork 44 40 60)),
    (0x1000119000000000, .force 4 55 (.force 5 53 (.force 7 6 (.force 15 11 (.fork 14 13 50)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623004_202200200700000b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623004_220200200700000b,
     True.intro⟩

public theorem win_6114221008_1020082c90001 : Winning 24 0x6114221008 0x1020082c90001 :=
  nodePacked 27 1 false
    [(0xed7eec0e6114ed76, .force 36 39 (.fork 44 40 60)),
    (0x1280119000000080, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_611c221008_1020082c90201,
     True.intro⟩

public theorem win_6114221008_102008a490001 : Winning 24 0x6114221008 0x102008a490001 :=
  nodePacked 23 1 false
    [(0xfd7efd0e6114ed66, .force 39 36 (.fork 55 4 7)),
    (0x280009000000090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114a21008_102008a490201,
     True.intro⟩

public theorem win_6143308000_1001004413011 : Winning 24 0x6143308000 0x1001004413011 :=
  nodePacked 8 1 false
    [(0xf7fe7b8eb88e4eee, .fork 42 47 59),
    (0x40000000000, .force 5 53 (.force 29 17 (.force 45 60 (.force 41 33 (.force 31 28 (.force 44 35 (.fork 47 46 63))))))),
    (0x800000000000, .force 40 56 (.force 42 59 (.force 41 43 (.fork 45 33 60)))),
    (0x800000000000000, .force 40 56 (.force 42 47 (.force 41 43 (.fork 45 33 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6143308000_1801004413001 : Winning 24 0x6143308000 0x1801004413001 :=
  nodePacked 8 1 false
    [(0x67fe0100988e4efe, .force 42 59 (.force 34 46 (.force 33 35 (.fork 45 41 60)))),
    (0x8004c8c20000000, .force 4 55 (.force 5 53 (.force 7 6 (.force 45 60 (.force 41 33 (.force 9 57 (.fork 11 3 10))))))),
    (0x300200000000, .force 53 5 (.force 55 4 (.force 54 52 (.force 56 40 (.force 59 42 (.force 51 63 (.fork 57 58 60))))))),
    (0x20000000000, .force 29 17 (.force 53 5 (.force 55 4 (.force 54 52 (.force 59 42 (.force 51 63 (.fork 60 45 57))))))),
    (0x9000000000000000, .force 29 17 (.force 42 59 (.force 34 46 (.force 33 35 (.force 53 5 (.force 55 4 (.force 40 56 (.force 52 54 (.fork 41 43 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6144a04400_1084200000118021 : Winning 24 0x6144a04400 0x1084200000118021 :=
  nodePacked 40 1 false
    [(0xef7bce0eaa4e3bde, .fork 36 39 44),
    (0x109000000000, .fork 42 47 58)]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04400_1084200001118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04400_1084200010118021,
     True.intro⟩

public theorem win_6214220208_12080200024d0000 : Winning 24 0x6214220208 0x12080200024d0000 :=
  nodePacked 54 0 false
    [(0xed07fd9de990fdc7, .force 53 5 (.fork 55 4 52)),
    (0xb0000000000030, .force 36 39 (.force 12 6 (.fork 48 15 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6214220208_12400200024d0000 : Winning 24 0x6214220208 0x12400200024d0000 :=
  nodePacked 51 0 false
    [(0xedb6fd0de1907df7, .force 39 36 (.fork 15 27 48)),
    (0x1009008008000, .force 0 34 (.fork 1 2 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_6224c00600_8001481000041048 : Winning 24 0x6224c00600 0x8001481000041048 :=
  nodePacked 24 0 false
    [(0x7ade058dda3be0b7, .force 41 45 (.fork 11 8 56)),
    (0x100b20000000900, .force 21 20 (.fork 25 17 27)),
    (0x20000000000000, .force 58 42 (.force 21 20 (.fork 25 17 27)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225c00600_8401481000041048,
     True.intro⟩

public theorem win_6224c00600_8401480000041048 : Winning 24 0x6224c00600 0x8401480000041048 :=
  nodePacked 53 0 false
    [(0x7bdeb78dda0be997, .fork 21 5 20),
    (0x1300020, .force 36 39 (.force 41 45 (.fork 11 8 56)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_56021a40040_8021481200001208,
     True.intro⟩

public theorem win_6225400220_8001401000841048 : Winning 24 0x6225400220 0x8001401000841048 :=
  nodePacked 43 0 false
    [(0x5bde958dda3bcd95, .force 45 41 (.fork 13 1 61)),
    (0x2000220000002002, .force 25 27 (.fork 21 17 53)),
    (0x400000000000000, .force 53 21 (.force 45 41 (.fork 13 1 61)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1644a200440_1048208000128021,
     True.intro⟩

public theorem win_6225400220_8001481000041048 : Winning 24 0x6225400220 0x8001481000041048 :=
  nodePacked 23 0 false
    [(0x7bdeb78dda0bed97, .fork 21 20 53),
    (0x300000, .force 25 27 (.fork 13 1 49)),
    (0x400000000000000, .force 53 21 (.force 13 1 (.fork 45 41 61)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225c00220_8021481000041048,
     True.intro⟩

public theorem win_6225400220_8021401000041048 : Winning 24 0x6225400220 0x8021401000041048 :=
  nodePacked 58 0 false
    [(0x79de958dd03bed97, .force 25 27 (.fork 41 45 57)),
    (0x20022000a000000, .force 50 14 (.force 62 54 (.fork 42 2 10)))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_1a646200400_1208200008128021,
     transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_1a646200400_1048200008128021,
     True.intro⟩

public theorem win_6225400600_8001401000841048 : Winning 24 0x6225400600 0x8001401000841048 :=
  nodePacked 43 0 false
    [(0x73deb78dd03be0b7, .force 27 25 (.fork 11 8 59)),
    (0x80000000a000900, .force 41 45 (.fork 42 40 58)),
    (0x20000000000000, .force 58 42 (.force 27 25 (.fork 11 8 59)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1644a200440_1048208000128021,
     True.intro⟩

public theorem win_6225400600_8001481000041048 : Winning 24 0x6225400600 0x8001481000041048 :=
  nodePacked 23 0 false
    [(0x7ade058dda3be0b7, .force 41 45 (.fork 11 8 56)),
    (0x100b20000000900, .force 21 20 (.fork 25 17 27)),
    (0x20000000000000, .force 58 42 (.force 21 20 (.fork 25 17 27)))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225c00600_8401481000041048,
     True.intro⟩

public theorem win_6225400600_8401401000041048 : Winning 24 0x6225400600 0x8401401000041048 :=
  nodePacked 53 0 false
    [(0x7bdeb78dd019e997, .force 25 27 (.fork 21 5 17)),
    (0xa220020, .force 11 8 (.fork 41 45 56))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26423840040_8021481200001208,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26423840040_8401481200001208,
     True.intro⟩

public theorem win_6242210104_102010444000b : Winning 24 0x6242210104 0x102010444000b :=
  nodePacked 60 4 false
    [(0xeef0dd9cb99a06f0, .force 13 49 (.force 15 45 (.fork 12 14 51))),
    (0xe20000000f000, .force 4 55 (.force 36 39 (.force 20 52 (.force 28 24 (.fork 29 17 31)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608014_5007004011101,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608014_1007004015101,
     True.intro⟩

public theorem win_6243308000_1001004443048 : Winning 24 0x6243308000 0x1001004443048 :=
  nodePacked 9 0 false
    [(0xfdfedd8db88b4db7, .fork 41 45 57),
    (0x20000000000, .force 60 45 (.force 29 17 (.fork 28 16 31))),
    (0x200200000000000, .force 29 17 (.fork 28 16 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_6243308000_1001004443208 : Winning 24 0x6243308000 0x1001004443208 :=
  nodePacked 6 0 false
    [(0x6b5efd8db88b4d07, .force 5 53 (.fork 4 7 55)),
    (0x84a0020000000090, .force 60 45 (.force 29 17 (.fork 28 16 31))),
    (0x1000000000000000, .force 41 45 (.force 4 55 (.fork 5 7 53)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6243308040_1001004443228,
     True.intro⟩

public theorem win_6304621000_100000205005b : Winning 24 0x6304621000 0x100000205005b :=
  nodePacked 2 5 false
    [(0xc420840000000020, .force 7 52 (.force 35 34 (.fork 41 44 45))),
    (0x3bde7b9cf998ef80, .force 5 53 (.fork 42 47 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_6342200104_100000447000b : Winning 24 0x6342200104 0x100000447000b :=
  nodePacked 19 4 false
    [(0xeffe3990b990fef0, .force 34 35 (.fork 42 46 47)),
    (0xc00000000, .force 51 12 (.fork 42 47 59)),
    (0x1000040000000000, .force 41 45 (.fork 35 34 44)),
    (0x400000000000, .force 34 35 (.fork 42 47 59)),
    (0x800000000000, .force 34 35 (.fork 42 46 59))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6342280104_102000447000b,
     True.intro⟩

public theorem win_6342200104_102000445000b : Winning 24 0x6342200104 0x102000445000b :=
  nodePacked 60 4 false
    [(0xe6fe799c9998f6f0, .force 17 29 (.fork 42 47 59)),
    (0x800840020000000, .force 13 49 (.force 15 45 (.fork 12 14 51)))]
    [11, 17, 56] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608104_5007004011011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608104_1007004111011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608104_1007004015011,
     True.intro⟩

public theorem win_7004204148_4008000401233 : Winning 24 0x7004204148 0x4008000401233 :=
  nodePacked 13 2 false
    [(0x4c40040400040404, .force 15 48 (.force 11 7 (.force 41 56 (.force 45 33 (.force 29 61 (.fork 25 17 49)))))),
    (0xb3b9fb0bf99b8880, .force 10 2 (.force 42 58 (.fork 25 49 59))),
    (0x2000002000000, .force 48 15 (.force 10 2 (.force 42 58 (.force 33 18 (.force 34 46 (.fork 32 35 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7004204148_4008000403033 : Winning 24 0x7004204148 0x4008000403033 :=
  nodePacked 9 2 false
    [(0x4, .force 15 48 (.fork 11 7 10)),
    (0xfffbff0ffb9f8080, .fork 10 2 11),
    (0x400, .force 15 48 (.force 11 7 (.force 41 56 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))),
    (0x800, .force 10 2 (.force 15 48 (.force 42 58 (.force 25 59 (.force 32 47 (.force 40 44 (.fork 24 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7004204248_4008000403033 : Winning 24 0x7004204248 0x4008000403033 :=
  nodePacked 8 2 false
    [(0x4, .force 15 48 (.fork 11 7 10)),
    (0xfffbff0ffb9f8080, .fork 10 2 11),
    (0x400, .force 15 48 (.force 11 7 (.force 41 56 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))),
    (0x800, .force 10 2 (.force 15 48 (.force 42 58 (.force 25 59 (.force 32 47 (.force 40 44 (.fork 24 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7004206048_4008000401233 : Winning 24 0x7004206048 0x4008000401233 :=
  nodePacked 8 2 false
    [(0x4c40040400040404, .force 15 48 (.force 11 7 (.force 41 56 (.force 45 33 (.force 29 61 (.fork 25 17 49)))))),
    (0xb3b9fb0bf99b8880, .force 10 2 (.force 42 58 (.fork 25 49 59))),
    (0x2000002000000, .force 48 15 (.force 10 2 (.force 42 58 (.force 33 18 (.force 34 46 (.fork 32 35 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7004c12001_810910d010 : Winning 24 0x7004c12001 0x810910d010 :=
  nodePacked 51 1 false
    [(0xfff7ff00b2200fee, .force 17 34 (.fork 18 19 30)),
    (0xe400e0000, .force 21 31 (.force 5 53 (.force 1 9 (.force 3 2 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7004c12001_800810110d010 : Winning 24 0x7004c12001 0x800810110d010 :=
  nodePacked 27 1 false
    [(0xaff09f0ea0200fee, .force 18 30 (.force 25 49 (.fork 19 17 28))),
    (0x20000, .force 18 30 (.force 25 49 (.fork 19 28 31))),
    (0x50076000420c0000, .force 21 31 (.force 5 53 (.force 1 9 (.force 63 42 (.fork 3 2 43))))),
    (0x10000000, .force 18 30 (.force 25 49 (.fork 19 17 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_700a304001_d00800140b000 : Winning 24 0x700a304001 0xd00800140b000 :=
  nodePacked 49 1 false
    [(0xff60ff0ff48f0fee, .fork 4 52 55),
    (0x90000000000010, .force 53 5 (.force 63 42 (.force 61 57 (.fork 60 40 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7022304001_100800842b010 : Winning 24 0x7022304001 0x100800842b010 :=
  nodePacked 51 1 false
    [(0x6ee64000958d0fe6, .force 40 60 (.force 44 32 (.force 41 35 (.fork 42 43 63)))),
    (0x8110bc0d40000008, .force 53 5 (.force 60 40 (.force 57 54 (.force 61 49 (.fork 41 1 9))))),
    (0x1000030200000000, .force 26 50 (.force 31 16 (.force 42 63 (.force 46 34 (.fork 30 28 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7022304001_900800042b010 : Winning 24 0x7022304001 0x900800042b010 :=
  nodePacked 27 1 false
    [(0xfff0ff0fd08d0fee, .fork 26 24 50),
    (0x5000000, .force 40 60 (.force 42 63 (.fork 32 44 47))),
    (0x2000000000000, .force 50 26 (.force 40 60 (.force 42 63 (.fork 32 44 47))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_702a304001_d00800042b010,
     True.intro⟩

public theorem win_7022308001_8021008000423010 : Winning 24 0x7022308001 0x8021008000423010 :=
  nodePacked 58 1 false
    [(0x40000000090002c6, .force 60 40 (.force 30 45 (.force 31 28 (.force 26 16 (.fork 10 5 42))))),
    (0x3bdefb0f408c4908, .force 10 5 (.force 26 42 (.force 24 27 (.fork 16 28 31)))),
    (0x420, .force 60 40 (.force 45 30 (.force 41 33 (.force 44 35 (.force 57 9 (.force 1 61 (.force 56 59 (.force 3 2 (.fork 11 7 26))))))))),
    (0x90010000, .force 40 60 (.force 44 32 (.force 10 5 (.force 41 35 (.force 9 57 (.force 8 11 (.fork 42 26 43))))))),
    (0x4000000, .force 40 60 (.force 44 32 (.force 10 5 (.force 41 35 (.force 9 57 (.force 8 11 (.fork 42 43 59))))))),
    (0x40000000000, .force 40 60 (.force 44 32 (.force 41 35 (.force 57 9 (.force 56 59 (.force 24 8 (.fork 26 11 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_704a600001_100b208004108000 : Winning 24 0x704a600001 0x100b208004108000 :=
  nodePacked 50 1 false
    [(0x2a80db0fb18f7fba, .force 54 6 (.force 62 58 (.fork 42 2 63))),
    (0xc520040000000044, .force 52 7 (.force 28 19 (.fork 29 17 31)))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1044426c00010_800048000024110d,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1044426c00010_8000480000241149,
     True.intro⟩

end TicTacToe.Qubic
