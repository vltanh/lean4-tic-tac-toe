module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6025400220_8001401000801048 : Winning 25 0x6025400220 0x8001401000801048 :=
  nodePacked 43 0 false
    [(0x7bdeb78d5011ed97, .force 25 27 (.fork 21 17 53)),
    (0x2802a0000, .force 18 30 (.force 13 1 (.fork 25 27 49))),
    (0x40000000a000000, .force 53 21 (.force 13 1 (.force 18 30 (.force 45 61 (.force 41 33 (.force 56 11 (.fork 40 8 42)))))))]
    [18, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1604a200440_1008208000128021,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1604a200440_1048208000108021,
     True.intro⟩

public theorem win_6025400220_8001481000001048 : Winning 25 0x6025400220 0x8001481000001048 :=
  nodePacked 23 0 false
    [(0x7bdeb78dda0bed97, .fork 21 20 53),
    (0x200300000, .force 18 30 (.force 25 27 (.fork 13 1 49))),
    (0x400000000000000, .force 53 21 (.force 25 27 (.fork 13 1 49)))]
    [18, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6025c00220_8001481000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6025c00220_8021481000001048,
     True.intro⟩

public theorem win_6025400220_8021401000001048 : Winning 25 0x6025400220 0x8021401000001048 :=
  nodePacked 58 0 false
    [(0x3b0ab38f9a3b0993, .force 18 30 (.force 50 14 (.force 62 54 (.fork 42 2 10)))),
    (0x40d404004000e404, .force 25 27 (.force 28 19 (.force 20 16 (.fork 21 17 23))))]
    [18, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_12646200400_1008200008128021,
     transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_12646200400_1208200000128021,
     transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_12646200400_1048200000128021,
     True.intro⟩

public theorem win_6026300100_8102010001420002 : Winning 25 0x6026300100 0x8102010001420002 :=
  nodePacked 33 0 false
    [(0x7e6dfe0dd88dfeed, .force 36 39 (.fork 4 52 55)),
    (0x90009000000010, .force 41 45 (.force 9 57 (.force 10 11 (.fork 42 58 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6026300100_8102010201420000 : Winning 25 0x6026300100 0x8102010201420000 :=
  nodePacked 1 0 false
    [(0x7e6dfe0dd88dfeed, .force 36 39 (.fork 4 52 55)),
    (0x90009000000010, .force 5 53 (.force 9 13 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6032218000_b000000004023080 : Winning 25 0x6032218000 0xb000000004023080 :=
  nodePacked 62 0 false
    [(0xf6fff0fc84c4f6f, .force 36 39 (.force 20 24 (.fork 4 52 55))),
    (0x90009001900010, .force 30 31 (.force 46 14 (.force 42 34 (.fork 22 2 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6032218000_b000100004023000 : Winning 25 0x6032218000 0xb000100004023000 :=
  nodePacked 62 0 false
    [(0xf6fef0fc8cc4fef, .force 36 39 (.force 20 24 (.fork 4 52 55))),
    (0x90009001100010, .force 22 19 (.force 30 31 (.force 46 14 (.fork 42 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6032218000_d000000004023080 : Winning 25 0x6032218000 0xd000000004023080 :=
  nodePacked 61 0 false
    [(0xfffff9fc8044f7f, .force 22 19 (.fork 20 23 24)),
    (0x1d80000, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6032218000_d000100004023000 : Winning 25 0x6032218000 0xd000100004023000 :=
  nodePacked 61 0 false
    [(0xfffef9fc8044fff, .force 22 19 (.fork 20 23 24)),
    (0x1d80000, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6036200200_1000120800421020 : Winning 25 0x6036200200 0x1000120800421020 :=
  nodePacked 3 0 false
    [(0xefffed97099cedd7, .fork 31 16 30),
    (0xc0010000, .force 15 48 (.force 7 11 (.force 55 4 (.fork 39 23 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_603c100004_82eb0000 : Winning 25 0x603c100004 0x82eb0000 :=
  nodePacked 18 0 false
    [(0xfffbff9b4100bffb, .fork 50 14 34),
    (0x4000400004000, .force 39 36 (.fork 15 48 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_6051021040_864d2000 : Winning 25 0x6051021040 0x864d2000 :=
  nodePacked 21 0 false
    [(0xfffeff0f2010cfbf, .fork 36 39 48),
    (0x1009000000000, .force 4 55 (.fork 5 7 53))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6051221040_86cd2000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6051221040_8e4d2000,
     True.intro⟩

public theorem win_6062400802_2100220084202000 : Winning 25 0x6062400802 0x2100220084202000 :=
  nodePacked 16 0 false
    [(0xdeefdc0f0006d66d, .force 28 19 (.force 20 24 (.force 36 39 (.fork 52 4 7)))),
    (0x10019019980190, .force 12 51 (.force 46 63 (.force 62 14 (.fork 42 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6062410002_2000220084202800 : Winning 25 0x6062410002 0x2000220084202800 :=
  nodePacked 56 0 false
    [(0xdeefdd0f0006d76d, .force 28 19 (.force 20 24 (.force 36 39 (.fork 52 4 7)))),
    (0x10009019980090, .force 12 51 (.force 46 63 (.force 62 14 (.fork 42 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6062410002_2100220084202000 : Winning 25 0x6062410002 0x2100220084202000 :=
  nodePacked 11 0 false
    [(0xdeefdc0f0006d66d, .force 28 19 (.force 20 24 (.force 36 39 (.fork 52 4 7)))),
    (0x10019019980190, .force 12 51 (.force 46 63 (.force 62 14 (.fork 42 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6092440001_41004291008 : Winning 25 0x6092440001 0x41004291008 :=
  nodePacked 10 1 false
    [(0xffa6fb8768922302, .force 6 54 (.force 5 15 (.force 14 2 (.fork 7 4 52)))),
    (0x50000000004894, .force 13 49 (.force 15 5 (.force 29 30 (.force 45 61 (.force 41 33 (.force 47 63 (.fork 44 35 46)))))))]
    [5, 6, 15, 24, 35, 48, 51] (by decide +kernel)
    ⟨moveForcesPacked 6 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440441_40041004291028),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440401_41004291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440401_41004299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440401_41005291008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440401_41804291008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440401_1041004291008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6092440401_8041004291008,
     True.intro⟩

public theorem win_6092820002_45712000 : Winning 25 0x6092820002 0x45712000 :=
  nodePacked 18 0 false
    [(0xfff6ff0f20000ffd, .force 27 19 (.force 51 12 (.fork 39 15 36))),
    (0x8000000001000, .force 33 49 (.force 41 45 (.force 35 44 (.force 32 34 (.force 47 42 (.fork 39 36 43)))))),
    (0x1009008084000, .force 33 49 (.force 41 45 (.force 44 35 (.fork 12 51 60)))),
    (0x8000, .force 19 27 (.force 33 49 (.force 3 48 (.fork 51 12 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6100488220_8808800201048 : Winning 25 0x6100488220 0x8808800201048 :=
  nodePacked 43 0 false
    [(0x1000084010401, .force 25 28 (.fork 13 1 49)),
    (0xfff677167b966996, .force 48 26 (.fork 0 10 16))]
    [] (by decide +kernel)
    True.intro

public theorem win_6102461000_b001404000041 : Winning 25 0x6102461000 0xb001404000041 :=
  nodePacked 50 1 false
    [(0xfff0ff8ae9b0efbe, .fork 19 16 28),
    (0x10090000, .force 52 7 (.force 21 29 (.force 42 47 (.force 62 2 (.force 54 58 (.fork 53 5 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6102488020_9008810200048 : Winning 25 0x6102488020 0x9008810200048 :=
  nodePacked 9 0 false
    [(0xfff07714ed935d95, .fork 13 1 49),
    (0x2002, .force 41 57 (.force 42 47 (.force 43 40 (.force 8 59 (.fork 10 0 11))))),
    (0x80000000000, .force 47 42 (.fork 13 1 49)),
    (0x4000000000000, .force 49 13 (.force 10 0 (.force 8 11 (.fork 42 47 59))))]
    [18, 33, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6102488220_9008810240048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6102488220_9008a10200048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6102488220_9808810200048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6102488220_b008810200048,
     True.intro⟩

public theorem win_6104621000_100000201005b : Winning 25 0x6104621000 0x100000201005b :=
  nodePacked 2 5 false
    [(0x20, .force 7 52 (.fork 42 47 62)),
    (0x4000440004080, .force 5 53 (.fork 42 47 62)),
    (0xfffaff9ab998af00, .force 18 30 (.fork 50 14 34))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6104621004_100000205005b,
     True.intro⟩

public theorem win_6104621000_100000201005d : Winning 25 0x6104621000 0x100000201005d :=
  nodePacked 1 5 false
    [(0x4000000000020, .force 7 52 (.force 41 61 (.fork 33 45 49))),
    (0x200a200000000080, .force 5 53 (.force 13 9 (.fork 14 15 50))),
    (0xdff0dd9cf99cab00, .force 33 49 (.fork 41 45 61)),
    (0x20000000400, .force 14 50 (.force 13 15 (.fork 5 9 53))),
    (0x200000000, .force 18 30 (.force 36 39 (.force 41 61 (.fork 44 35 40))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6104621002_100000201405d,
     True.intro⟩

public theorem win_6104621000_1000002050059 : Winning 25 0x6104621000 0x1000002050059 :=
  nodePacked 33 1 false
    [(0xdff0dd9cf998ef04, .force 1 49 (.fork 41 45 61)),
    (0x20, .force 7 52 (.force 41 45 (.fork 1 49 61))),
    (0x200e220000000080, .force 5 53 (.force 42 47 (.fork 34 35 46)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6304621000_100000205005b,
     True.intro⟩

public theorem win_6104a04400_1084000000118021 : Winning 25 0x6104a04400 0x1084000000118021 :=
  nodePacked 40 1 false
    [(0xeb7b5a9eaa4e3bde, .fork 42 47 58),
    (0x400840000000000, .fork 36 39 44)]
    [24, 28, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084000001118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084000010118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084000040118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16104a04400_1084200000118021,
     True.intro⟩

public theorem win_6104a04400_1084000040018021 : Winning 25 0x6104a04400 0x1084000040018021 :=
  nodePacked 45 1 false
    [(0xeb7b5a9ebb4e3bde, .fork 42 47 58),
    (0x10000000000, .force 20 22 (.fork 42 47 58)),
    (0x400840000000000, .force 6 2 (.fork 22 20 54))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_24414c00a00_8104580000001048,
     True.intro⟩

public theorem win_6104a04400_1084200000018021 : Winning 25 0x6104a04400 0x1084200000018021 :=
  nodePacked 30 1 false
    [(0xef7bde9ebb0a3bde, .fork 22 18 20),
    (0x440000, .fork 42 47 58),
    (0x10000000000, .force 20 22 (.fork 42 47 58))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6144a04400_1084200000118021,
     True.intro⟩

public theorem win_6114220008_1020002490201 : Winning 25 0x6114220008 0x1020002490201 :=
  nodePacked 57 1 false
    [(0x2022700600002022, .force 39 36 (.force 55 4 (.force 47 42 (.force 43 35 (.fork 23 7 63))))),
    (0xdddc0110e994ddd4, .force 42 47 (.force 34 46 (.force 33 35 (.force 49 1 (.fork 53 5 61))))),
    (0x8c8800000000, .force 50 14 (.force 55 4 (.force 53 5 (.force 54 52 (.force 60 51 (.force 62 58 (.fork 61 49 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6114220008_201020002490001 : Winning 25 0x6114220008 0x201020002490001 :=
  nodePacked 9 1 false
    [(0xedfeec0ee994edb6, .force 12 6 (.force 36 39 (.fork 44 40 60))),
    (0x1040, .force 5 53 (.force 1 13 (.force 42 47 (.force 34 46 (.fork 33 35 49))))),
    (0x1000119000000000, .force 4 55 (.force 5 53 (.fork 6 7 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6144a04000_1084200000018021 : Winning 25 0x6144a04000 0x1084200000018021 :=
  nodePacked 10 1 false
    [(0xef7bde9ebb0a3bde, .fork 22 18 20),
    (0x440000, .fork 42 47 58),
    (0x10000000000, .force 20 22 (.fork 42 47 58))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6144a04400_1084200000118021,
     True.intro⟩

public theorem win_6144a04000_1084200000118001 : Winning 25 0x6144a04000 0x1084200000118001 :=
  nodePacked 40 1 false
    [(0xef7bce0eaa4e3bde, .fork 36 39 44),
    (0x109000000400, .force 5 53 (.force 42 47 (.fork 46 34 62)))]
    [5, 24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04000_1084200000118021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04000_1084200001118001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16144a04000_1084200010118001,
     True.intro⟩

public theorem win_61a4200400_8401000002018021 : Winning 25 0x61a4200400 0x8401000002018021 :=
  nodePacked 53 1 false
    [(0x3bd23b9a08843bde, .force 30 28 (.force 42 47 (.force 46 34 (.fork 14 50 62)))),
    (0x400cc404500a4000, .force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54)))),
    (0x1500000, .force 14 50 (.force 42 47 (.force 46 34 (.fork 30 28 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61a4208000_8021000002010421 : Winning 25 0x61a4208000 0x8021000002010421 :=
  nodePacked 58 1 false
    [(0x3bd03b9a09d83bda, .force 42 47 (.force 46 34 (.force 14 50 (.fork 30 28 62)))),
    (0x400ec40400064004, .force 30 28 (.force 45 60 (.force 61 13 (.fork 41 1 33)))),
    (0x50000000, .force 55 4 (.force 39 36 (.force 27 51 (.fork 23 7 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61a4208000_8401000002010421 : Winning 25 0x61a4208000 0x8401000002010421 :=
  nodePacked 53 1 false
    [(0x3bd23b9a08843bde, .force 42 47 (.force 30 28 (.force 46 34 (.fork 14 50 62)))),
    (0x400cc404500a4000, .force 39 36 (.force 55 4 (.force 7 23 (.fork 52 22 54)))),
    (0x1500000, .force 42 47 (.force 14 50 (.force 46 34 (.fork 30 28 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6202248040_8044401031 : Winning 25 0x6202248040 0x8044401031 :=
  nodePacked 8 1 false
    [(0x2000020022202, .force 42 59 (.force 32 47 (.fork 34 35 46))),
    (0xfffdff1d99994c8c, .force 49 13 (.fork 17 1 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_6202c81000_b001010040018 : Winning 25 0x6202c81000 0xb001010040018 :=
  nodePacked 50 0 false
    [(0xfff0ff8d6003afe7, .force 20 21 (.force 26 14 (.fork 27 24 31))),
    (0x8d004000, .force 6 54 (.force 41 45 (.force 35 44 (.force 32 34 (.force 47 42 (.force 39 43 (.fork 7 52 55))))))),
    (0x300000, .force 52 7 (.force 26 14 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6204281008_1000120012440200 : Winning 25 0x6204281008 0x1000120012440200 :=
  nodePacked 57 0 false
    [(0xeceaed9de9930df7, .force 15 48 (.fork 14 13 50)),
    (0x11500000000e000, .force 35 51 (.force 39 36 (.force 47 43 (.fork 32 34 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6204c01400_8401080000040248 : Winning 25 0x6204c01400 0x8401080000040248 :=
  nodePacked 53 0 false
    [(0x7bdef79dfb0be997, .fork 21 5 20),
    (0x300020, .force 39 36 (.fork 7 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_6207408000_1028008241002 : Winning 25 0x6207408000 0x1028008241002 :=
  nodePacked 61 0 false
    [(0xdd0cfd1df01b4d1d, .force 49 13 (.force 53 57 (.force 52 7 (.fork 54 6 55)))),
    (0x2b00000008022a0, .force 14 50 (.force 6 54 (.force 2 10 (.force 62 42 (.force 30 46 (.fork 60 45 63)))))),
    (0x40000000000040, .force 50 14 (.force 19 28 (.force 7 52 (.force 3 11 (.force 35 51 (.force 32 34 (.force 47 42 (.force 63 31 (.force 60 62 (.force 13 49 (.fork 45 29 30))))))))))),
    (0x2000000000000, .force 54 6 (.force 50 14 (.force 62 58 (.force 63 60 (.force 47 31 (.fork 42 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6207408000_2001028008241000 : Winning 25 0x6207408000 0x2001028008241000 :=
  nodePacked 1 0 false
    [(0xdffcfd1df0994ffd, .fork 49 13 17),
    (0x2000000022000, .force 6 54 (.force 7 52 (.force 3 11 (.force 0 2 (.fork 5 4 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6214200208_12000200024d0000 : Winning 25 0x6214200208 0x12000200024d0000 :=
  nodePacked 17 0 false
    [(0xcd95fd9de990ddd5, .force 1 49 (.fork 5 13 53)),
    (0x2022000000002022, .force 12 6 (.force 36 39 (.fork 48 15 24)))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220208_12080200024d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220208_12400200024d0000,
     True.intro⟩

public theorem win_6214200208_12080200024c0000 : Winning 25 0x6214200208 0x12080200024c0000 :=
  nodePacked 54 0 false
    [(0xed07fd9de990fdc7, .force 53 5 (.fork 55 4 52)),
    (0xb0000000020030, .force 16 31 (.force 48 15 (.force 24 20 (.fork 36 12 39))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_102c001642000_a00220e008002,
     True.intro⟩

public theorem win_6214200208_12400200024c0000 : Winning 25 0x6214200208 0x12400200024c0000 :=
  nodePacked 51 0 false
    [(0xedb6fd0d61127df7, .force 16 31 (.force 39 36 (.fork 15 27 48))),
    (0x1009088808000, .force 4 55 (.force 6 12 (.fork 5 7 53)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1006482400401_84200400042b0000,
     True.intro⟩

public theorem win_6214220008_10000200024d0200 : Winning 25 0x6214220008 0x10000200024d0200 :=
  nodePacked 57 0 false
    [(0xcdddfd9de990ddd5, .force 49 1 (.fork 53 5 61)),
    (0x2022000000002022, .force 39 36 (.force 55 4 (.force 7 23 (.fork 15 11 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6214220008_12000200024d0000 : Winning 25 0x6214220008 0x12000200024d0000 :=
  nodePacked 9 0 false
    [(0xcd95fd9de990ddd5, .force 1 49 (.fork 5 13 53)),
    (0x2022000000002022, .force 12 6 (.force 36 39 (.fork 48 15 24)))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220208_12080200024d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220208_12400200024d0000,
     True.intro⟩

public theorem win_6214220200_2000200024d0008 : Winning 25 0x6214220200 0x2000200024d0008 :=
  nodePacked 60 0 false
    [(0xcdd5fd95e990ddd5, .force 1 49 (.fork 5 13 53)),
    (0x2022000000002022, .force 36 39 (.force 12 44 (.fork 48 15 24)))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400166a000_700220e000002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400166a000_b00220e000002,
     True.intro⟩

public theorem win_6214220200_12000200024d0000 : Winning 25 0x6214220200 0x12000200024d0000 :=
  nodePacked 3 0 false
    [(0xcd95fd9de990ddd5, .force 1 49 (.fork 5 13 53)),
    (0x2022000000002022, .force 12 6 (.force 36 39 (.fork 48 15 24)))]
    [51, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220208_12080200024d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220208_12400200024d0000,
     True.intro⟩

public theorem win_6224400600_8001400000841048 : Winning 25 0x6224400600 0x8001400000841048 :=
  nodePacked 43 0 false
    [(0x7bde008dda3be9b7, .force 41 45 (.fork 42 40 58)),
    (0x950001000000, .force 36 39 (.force 11 8 (.fork 41 45 56))),
    (0x20220000000000, .force 58 42 (.force 11 8 (.force 36 39 (.force 27 59 (.force 25 24 (.force 49 13 (.fork 17 1 21)))))))]
    [36, 58] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1604a200440_1008208000128021,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_1604a200440_1048208000108021,
     True.intro⟩

public theorem win_6224400600_8001401000041048 : Winning 25 0x6224400600 0x8001401000041048 :=
  nodePacked 24 0 false
    [(0x7ade058dda3be0b7, .force 41 45 (.fork 11 8 56)),
    (0x120b20000000900, .force 58 42 (.force 25 27 (.force 49 13 (.fork 17 1 21))))]
    [23, 43, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225400600_8001401000841048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225400600_8001481000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225400600_8401401000041048,
     True.intro⟩

public theorem win_6224400600_8001480000041048 : Winning 25 0x6224400600 0x8001480000041048 :=
  nodePacked 23 0 false
    [(0x6a4eb70dda3be937, .force 7 52 (.fork 39 36 55)),
    (0x10b0008000000080, .force 58 42 (.force 41 45 (.fork 11 8 56))),
    (0x100000001000000, .force 36 39 (.force 20 21 (.fork 52 4 7)))]
    [36, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6224c00600_8001481000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6224c00600_8401480000041048,
     True.intro⟩

public theorem win_6224400600_8401400000041048 : Winning 25 0x6224400600 0x8401400000041048 :=
  nodePacked 53 0 false
    [(0x7ade058dda3be0b7, .force 41 45 (.fork 11 8 56)),
    (0x100b20001000900, .force 36 39 (.force 21 5 (.force 4 55 (.fork 20 23 52))))]
    [23, 36, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26423840000_8021481200001008,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26423840000_8001481200001208,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_26423840000_8401481200001008,
     True.intro⟩

public theorem win_6242200104_100000445000b : Winning 25 0x6242200104 0x100000445000b :=
  nodePacked 32 4 false
    [(0xe7fe799c9998fef0, .force 17 29 (.fork 42 47 59)),
    (0x1800840020000000, .force 41 45 (.fork 35 34 44))]
    [17, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6342200104_100000447000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6342200104_102000445000b,
     True.intro⟩

public theorem win_6242200104_100010444000b : Winning 25 0x6242200104 0x100010444000b :=
  nodePacked 16 4 false
    [(0xcff0dd989998def0, .force 13 49 (.force 29 17 (.fork 45 41 61))),
    (0x2006200420022000, .force 55 4 (.force 59 42 (.fork 51 12 63))),
    (0x1008000000000000, .force 41 45 (.force 4 55 (.force 5 53 (.force 6 7 (.force 9 57 (.fork 10 11 14))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6242210104_102010444000b,
     True.intro⟩

public theorem win_6242200104_102000444000b : Winning 25 0x6242200104 0x102000444000b :=
  nodePacked 60 4 false
    [(0xe6fe3990b99af6f0, .force 42 59 (.force 32 47 (.fork 34 35 46))),
    (0x800c40c00000000, .force 15 45 (.force 39 36 (.fork 51 12 27)))]
    [11, 16, 32, 56] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608004_5007004011001,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608004_1007004011011,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608004_1007004011101,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28103608004_1007004015001,
     True.intro⟩

public theorem win_6246200040_14000a0041208 : Winning 25 0x6246200040 0x14000a0041208 :=
  nodePacked 63 0 false
    [(0x7f5ebf0d19dbed07, .force 36 39 (.force 5 53 (.fork 4 7 55))),
    (0xa00080000000b0, .force 49 13 (.force 1 17 (.fork 41 45 61))),
    (0x1000000000, .force 24 27 (.force 5 53 (.fork 4 7 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6246200200_14000a0041048 : Winning 25 0x6246200200 0x14000a0041048 :=
  nodePacked 63 0 false
    [(0x7dfe9d9d1053edb7, .force 24 27 (.fork 41 45 57)),
    (0x200220009880000, .force 36 39 (.force 13 49 (.fork 5 1 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6912100010_1000119001001001 : Winning 25 0x6912100010 0x1000119001001001 :=
  nodePacked 48 1 false
    [(0xeefe2a00ecefeeee, .force 34 33 (.fork 42 46 47)),
    (0xc40600000000, .force 22 19 (.fork 21 23 55))]
    [8, 56] (by decide +kernel)
    ⟨transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_1000251228001_18e4d0000,
     transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_1000251228001_186cd0000,
     True.intro⟩

public theorem win_7002304001_100800940b000 : Winning 25 0x7002304001 0x100800940b000 :=
  nodePacked 51 1 false
    [(0xfff6ff0bd48d0ffe, .fork 17 29 34),
    (0x420020000, .fork 4 52 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_7002304001_900800140b000 : Winning 25 0x7002304001 0x900800140b000 :=
  nodePacked 27 1 false
    [(0xff62ff0fb08b0fee, .force 50 26 (.fork 4 52 55)),
    (0x90000044040010, .force 42 63 (.force 59 8 (.force 43 11 (.fork 40 41 60))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_700a304001_d00800140b000,
     True.intro⟩

public theorem win_7004204048_4008000401033 : Winning 25 0x7004204048 0x4008000401033 :=
  nodePacked 8 2 false
    [(0x404, .force 15 48 (.force 11 7 (.force 56 41 (.force 40 24 (.force 31 16 (.force 32 44 (.fork 47 42 63))))))),
    (0x8b000080818880, .force 10 2 (.force 42 58 (.force 25 59 (.force 17 29 (.force 32 47 (.force 40 44 (.fork 24 27 56))))))),
    (0xff70ff0f7b1e0000, .force 16 31 (.force 15 48 (.force 11 7 (.fork 10 2 9))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7004204148_4008000401233,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7004204148_4008000403033,
     True.intro⟩

public theorem win_7004204048_4008000401223 : Winning 25 0x7004204048 0x4008000401223 :=
  nodePacked 13 2 false
    [(0xff60ff0d60040904, .force 4 55 (.force 16 31 (.force 25 49 (.force 24 27 (.fork 20 28 52))))),
    (0x9200009b818080, .force 10 2 (.force 42 58 (.force 34 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))),
    (0x100400, .force 15 48 (.force 11 7 (.force 41 56 (.force 45 33 (.force 29 61 (.fork 25 17 49)))))),
    (0x90002000a0000, .force 4 55 (.force 16 31 (.force 20 52 (.force 24 28 (.fork 25 27 49)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7004206048_4008000401233,
     True.intro⟩

public theorem win_7004204048_4008000403023 : Winning 25 0x7004204048 0x4008000403023 :=
  nodePacked 9 2 false
    [(0x404, .force 15 48 (.force 11 7 (.force 41 56 (.force 44 35 (.force 31 16 (.force 32 40 (.fork 47 42 63))))))),
    (0x8b000000818880, .force 10 2 (.force 42 58 (.force 32 47 (.force 34 46 (.force 44 40 (.fork 35 33 41)))))),
    (0x100000100, .force 4 55 (.force 15 48 (.force 16 31 (.force 20 52 (.force 24 28 (.force 25 27 (.force 41 57 (.fork 11 7 56)))))))),
    (0xff70ff0efb1e0000, .force 15 48 (.force 11 7 (.fork 10 2 8)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7004204248_4008000403033,
     True.intro⟩

public theorem win_7005281000_1008012510001 : Winning 25 0x7005281000 0x1008012510001 :=
  nodePacked 32 1 false
    [(0xfefe0006e886e6fe, .force 40 44 (.force 42 47 (.force 56 8 (.fork 41 11 43)))),
    (0x100fe0800000900, .force 4 55 (.force 5 53 (.force 14 50 (.force 13 15 (.force 9 1 (.fork 6 3 7))))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7105281000_1018012510001,
     True.intro⟩

public theorem win_700c401200_248028003008000 : Winning 25 0x700c401200 0x248028003008000 :=
  nodePacked 60 0 false
    [(0xeca6fd0db0bb6d37, .force 3 6 (.force 18 30 (.force 48 33 (.fork 52 7 56)))),
    (0x10000000000088, .force 30 18 (.force 28 44 (.force 31 29 (.force 21 16 (.fork 23 19 20))))),
    (0x101000240040040, .force 44 28 (.force 52 7 (.force 40 32 (.fork 20 0 4))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7022218000_9000008004423000 : Winning 25 0x7022218000 0x9000008004423000 :=
  nodePacked 41 0 false
    [(0x421080000000421, .force 45 33 (.force 44 35 (.force 47 46 (.fork 32 40 42)))),
    (0xbde640699984bde, .force 44 35 (.force 5 53 (.force 32 40 (.fork 0 10 48)))),
    (0x810900000000, .force 4 55 (.force 5 53 (.force 9 57 (.force 7 6 (.force 11 3 (.fork 10 0 8)))))),
    (0x4000000000000000, .force 61 1 (.force 5 53 (.force 44 35 (.force 32 40 (.fork 0 10 48)))))]
    [18, 30, 44, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26200e18000_8008200007100088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26200e18000_800820000e100088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26200e18000_8008200806100088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26200e18000_8088200006100088,
     True.intro⟩

end TicTacToe.Qubic
