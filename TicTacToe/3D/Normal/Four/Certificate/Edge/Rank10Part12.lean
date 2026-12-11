module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1006000c49402_2c00040400404d : Winning 23 0x1006000c49402 0x2c00040400404d :=
  nodePacked 17 4 false
    [(0xff42ff03fb312b30, .force 39 36 (.fork 7 52 55)),
    (0x90009800000080, .force 19 16 (.force 25 28 (.fork 21 20 29)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006000c69402_2c00040408404d,
     True.intro⟩

public theorem win_1006008001a19_880280004081e0 : Winning 23 0x1006008001a19 0x880280004081e0 :=
  nodePacked 23 1 false
    [(0x7776f51ff73f6406, .fork 43 59 63),
    (0x80000000000, .force 16 32 (.force 19 31 (.fork 18 17 33))),
    (0x800000000000000, .force 63 43 (.force 32 16 (.fork 42 21 47))),
    (0x8000000000000000, .force 59 43 (.force 16 32 (.force 18 33 (.fork 19 17 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006020308281_8020400004801078 : Winning 23 0x1006020308281 0x8020400004801078 :=
  nodePacked 43 1 false
    [(0x6eceb69fdb0f6d06, .force 60 40 (.fork 52 22 56)),
    (0x1110010000400000, .force 32 16 (.force 39 36 (.fork 47 35 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006042403408_400a470000004044 : Winning 23 0x1006042403408 0x400a470000004044 :=
  nodePacked 43 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .fork 18 26 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_1006042403408_400a4e0000004044 : Winning 23 0x1006042403408 0x400a4e0000004044 :=
  nodePacked 40 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .fork 26 15 18)]
    [] (by decide +kernel)
    True.intro

public theorem win_100608aa40008_800a808204488000 : Winning 23 0x100608aa40008 0x800a808204488000 :=
  nodePacked 1 0 false
    [(0x5d54751571130dc5, .force 55 4 (.force 5 53 (.force 9 13 (.fork 41 57 61)))),
    (0x200000000005010, .force 61 41 (.force 5 53 (.force 13 9 (.fork 29 17 45)))),
    (0x2020020000002220, .force 0 2 (.force 16 32 (.force 29 17 (.force 28 30 (.force 24 20 (.force 12 36 (.fork 4 8 55)))))))]
    [35, 43, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100608aa4000a_800a808a04488000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100608aa4000a_800a888204488000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100608aa4000a_808a808204488000,
     True.intro⟩

public theorem win_1006092440401_41005291048 : Winning 23 0x1006092440401 0x41005291048 :=
  nodePacked 9 1 false
    [(0x8022, .force 29 30 (.force 41 57 (.force 45 33 (.fork 13 49 61)))),
    (0xfff4fb8768924994, .force 13 49 (.fork 5 1 15)),
    (0x2000000002000, .force 15 5 (.force 41 57 (.force 45 33 (.fork 30 29 60))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_41805291048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_8041005291048,
     True.intro⟩

public theorem win_1006092440401_41005299008 : Winning 23 0x1006092440401 0x41005299008 :=
  nodePacked 9 1 false
    [(0xddd4d98508924176, .force 13 49 (.force 29 30 (.force 45 61 (.fork 41 33 57)))),
    (0x22000000000080, .force 11 8 (.force 6 54 (.force 14 2 (.force 30 29 (.force 41 57 (.force 45 33 (.force 46 62 (.fork 44 35 47)))))))),
    (0x2200220260000800, .force 7 52 (.force 6 54 (.force 13 49 (.fork 5 1 4))))]
    [13, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_4100529b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_41805299008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006092440601_8041005299008,
     True.intro⟩

public theorem win_1006092440401_41805291008 : Winning 23 0x1006092440401 0x41805291008 :=
  nodePacked 51 1 false
    [(0xfff0fb876892c9b6, .fork 49 13 50),
    (0x6000000002200, .force 6 54 (.force 7 52 (.fork 5 4 15)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_9006010408611_1024000004215068,
     True.intro⟩

public theorem win_1006092440401_8041005291008 : Winning 23 0x1006092440401 0x8041005291008 :=
  nodePacked 35 1 false
    [(0xed06fb8768826b06, .force 6 54 (.force 7 52 (.fork 5 4 15))),
    (0x12f00000001080b0, .force 13 49 (.force 29 30 (.force 41 44 (.fork 45 33 61))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006892440401_8041005291048,
     True.intro⟩

public theorem win_1006094220208_28102498021 : Winning 23 0x1006094220208 0x28102498021 :=
  nodePacked 10 1 false
    [(0x6000200044002, .force 12 6 (.force 29 30 (.force 42 58 (.fork 46 34 63)))),
    (0xfff0fd1c619039d4, .force 33 18 (.force 49 1 (.fork 50 14 51)))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006094220608_2810a498021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006094220608_8028102498021,
     True.intro⟩

public theorem win_1006094220208_2810a498001 : Winning 23 0x1006094220208 0x2810a498001 :=
  nodePacked 51 1 false
    [(0xfff0fd1e619439d6, .fork 50 14 49),
    (0x6000000004400, .force 5 53 (.force 4 55 (.fork 6 7 12)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_9006010408611_1024000004215068,
     True.intro⟩

public theorem win_1006094220208_8028102498001 : Winning 23 0x1006094220208 0x8028102498001 :=
  nodePacked 27 1 false
    [(0x22000200042002, .force 4 55 (.force 12 6 (.force 36 24 (.force 52 20 (.fork 60 44 56))))),
    (0xffd4fd1c61905dd4, .force 5 53 (.force 33 18 (.fork 1 13 49)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100609c220208_8028102498021,
     True.intro⟩

public theorem win_10060e4400801_8040000012a48088 : Winning 23 0x10060e4400801 0x8040000012a48088 :=
  nodePacked 43 1 false
    [(0x7ebe6507091b7776, .force 39 36 (.force 35 47 (.fork 41 44 56))),
    (0x801800000000, .force 14 50 (.force 62 46 (.force 41 56 (.fork 42 2 40)))),
    (0x100120000000000, .force 39 36 (.force 47 35 (.fork 32 16 42)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10860e4400801_8040008012a48088,
     True.intro⟩

public theorem win_10060e4400801_8040080012248088 : Winning 23 0x10060e4400801 0x8040080012248088 :=
  nodePacked 23 1 false
    [(0x7ebec59008007776, .force 32 16 (.force 41 56 (.force 33 45 (.fork 35 34 44)))),
    (0x3007000b0000, .force 36 39 (.force 56 41 (.force 24 12 (.force 60 52 (.fork 40 8 20))))),
    (0x100020801100000, .force 50 14 (.force 51 49 (.force 34 17 (.force 42 46 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100800060d821_800440048024d0 : Winning 23 0x100800060d821 0x800440048024d0 :=
  nodePacked 58 1 false
    [(0x7b5ebb1bfb1f030e, .fork 53 37 63),
    (0x2000000000, .force 27 51 (.force 63 53 (.force 47 31 (.fork 43 35 59)))),
    (0x8020000000000000, .force 51 27 (.force 34 17 (.force 32 16 (.force 50 49 (.force 18 2 (.fork 33 3 35))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2104027480009_1011000218071002,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2104027480009_1101000218071002,
     True.intro⟩

public theorem win_100800060d821_800444008024d0 : Winning 23 0x100800060d821 0x800444008024d0 :=
  nodePacked 46 1 false
    [(0xff7c3b1a791e030e, .force 26 37 (.fork 16 31 32)),
    (0x2802180010000, .force 24 36 (.force 30 62 (.force 27 51 (.fork 26 18 25)))),
    (0x2000000, .force 24 36 (.force 30 62 (.force 27 51 (.fork 26 18 37))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104404080a489_4000402000704864,
     True.intro⟩

public theorem win_100800060d821_804440008024d0 : Winning 23 0x100800060d821 0x804440008024d0 :=
  nodePacked 34 1 false
    [(0xfb76bb3bf31d030e, .fork 51 17 27),
    (0x408000008020000, .force 26 37 (.fork 16 31 32))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100840060d821_804440048024d0,
     True.intro⟩

public theorem win_1008016508009_1000007041281010 : Winning 23 0x1008016508009 0x1000007041281010 :=
  nodePacked 55 1 false
    [(0xef5eff0fa8076746, .fork 7 11 23),
    (0x20000000800880, .force 5 10 (.force 18 33 (.force 2 1 (.force 50 34 (.fork 51 27 49)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1044a88600009_808882a100048002,
     True.intro⟩

public theorem win_1008016508009_1000007041281020 : Winning 23 0x1008016508009 0x1000007041281020 :=
  nodePacked 53 1 false
    [(0x6b5ef70fa8076746, .force 7 11 (.force 63 58 (.fork 23 43 55))),
    (0x8400080000800880, .force 18 33 (.force 2 1 (.force 34 50 (.fork 51 17 27))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004802609405_d0400040c4128,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004802609405_d040204084128,
     True.intro⟩

public theorem win_1008016508009_1080007041281000 : Winning 23 0x1008016508009 0x1080007041281000 :=
  nodePacked 4 1 false
    [(0xef7eff0fa8876306, .force 5 10 (.fork 7 6 11)),
    (0xcc0, .force 1 2 (.force 33 18 (.force 17 49 (.fork 51 27 34))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008016508019_1080007041281020,
     True.intro⟩

public theorem win_1008042281409_801000d448300 : Winning 23 0x1008042281409 0x801000d448300 :=
  nodePacked 56 1 false
    [(0x7ef6ba7f909168f6, .force 29 17 (.fork 63 42 46)),
    (0x20020000, .force 1 2 (.force 60 52 (.force 61 41 (.fork 63 42 62)))),
    (0x8000440000000000, .force 29 17 (.force 60 52 (.fork 28 31 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008042281409_10800000d448300 : Winning 23 0x1008042281409 0x10800000d448300 :=
  nodePacked 40 1 false
    [(0x7ef6b87f909160f6, .force 29 17 (.fork 63 42 46)),
    (0x8000440020020000, .force 32 16 (.force 44 36 (.fork 60 20 28)))]
    [11, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1018042281409_10800000d448b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1018042281409_10802000d448300,
     True.intro⟩

public theorem win_1008066280081_800020807880a : Winning 23 0x1008066280081 0x800020807880a :=
  nodePacked 49 2 false
    [(0xf7f4f77d01907774, .fork 28 22 31),
    (0x90400000, .force 63 42 (.force 53 58 (.fork 37 5 13)))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200c000429928_2080002022a020d0,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200c000429928_80202022a020d0,
     True.intro⟩

public theorem win_1008066280081_8080208078808 : Winning 23 0x1008066280081 0x8080208078808 :=
  nodePacked 59 1 false
    [(0xf774f77d01107774, .force 23 55 (.fork 28 22 31)),
    (0x80000090c00000, .force 63 42 (.force 53 58 (.force 5 37 (.force 4 6 (.fork 12 8 46)))))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_2040224009291_2100232002002d00,
     transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_2040224009291_2100222003002d00,
     True.intro⟩

public theorem win_1008066280081_a000208078808 : Winning 23 0x1008066280081 0xa000208078808 :=
  nodePacked 1 2 false
    [(0xf7f4f77d01907774, .fork 28 22 31),
    (0x90400000, .force 55 23 (.force 4 38 (.force 63 42 (.fork 12 8 46))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008066280083_a080208078808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008066280083_80a000208078808,
     True.intro⟩

public theorem win_1008066280081_808000208078808 : Winning 23 0x1008066280081 0x808000208078808 :=
  nodePacked 43 1 false
    [(0xf774f77d01107774, .force 55 23 (.fork 28 22 31)),
    (0x80000090c00000, .force 63 42 (.force 12 46 (.force 4 8 (.force 5 6 (.fork 53 37 58)))))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1088066280081_80800020807880a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1088066280081_80a000208078808,
     True.intro⟩

public theorem win_1008094120809_800000aec9000 : Winning 23 0x1008094120809 0x800000aec9000 :=
  nodePacked 38 1 false
    [(0xfff6ff3e600007f6, .fork 16 24 32),
    (0x101012000, .force 14 50 (.force 56 41 (.fork 60 40 52)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c094120809_800000aecd000,
     True.intro⟩

public theorem win_1008094120809_800400aec8000 : Winning 23 0x1008094120809 0x800400aec8000 :=
  nodePacked 12 1 false
    [(0xf7b6fb3e600066a6, .force 4 8 (.fork 16 24 32)),
    (0x840040101010100, .force 6 9 (.fork 60 40 44))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008094121809_800400aec8010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008094121809_800400aec8040,
     True.intro⟩

public theorem win_10080c6221008_84880000280d8000 : Winning 23 0x10080c6221008 0x84880000280d8000 :=
  nodePacked 59 0 false
    [(0x6026fd7f119065b7, .force 9 6 (.force 41 57 (.force 56 11 (.fork 60 22 52)))),
    (0x1250020000400a40, .force 36 24 (.force 38 37 (.force 42 8 (.force 46 34 (.fork 14 50 62))))),
    (0x100000000000000, .force 9 6 (.force 8 42 (.force 0 4 (.force 41 57 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10080c6221008_8c080000280d8000 : Winning 23 0x10080c6221008 0x8c080000280d8000 :=
  nodePacked 55 0 false
    [(0x7076f70f10d067e7, .force 38 4 (.fork 36 24 37)),
    (0x4000000010, .force 23 7 (.force 22 20 (.force 41 60 (.fork 9 6 57)))),
    (0x3001000000, .force 6 9 (.force 7 23 (.fork 4 5 38)))]
    [11, 43, 56, 57] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004204209388_322022002870,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004204209388_2000322002002870,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004204209388_722002002870,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004204209388_b22002002870,
     True.intro⟩

public theorem win_100a006304410_8000100180b023 : Winning 23 0x100a006304410 0x8000100180b023 :=
  nodePacked 9 2 false
    [(0x300020000000908, .force 2 6 (.force 16 31 (.force 17 29 (.force 50 38 (.fork 18 19 34))))),
    (0xfc7efd4ff84f00c0, .force 41 57 (.fork 11 8 56))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100a006304610_8000100180b027,
     True.intro⟩

public theorem win_100a006304410_8000100180b221 : Winning 23 0x100a006304410 0x8000100180b221 :=
  nodePacked 1 2 false
    [(0x7770ff0dd84d0984, .force 50 38 (.force 49 51 (.fork 17 29 33))),
    (0x200000008, .force 6 2 (.force 41 61 (.force 42 58 (.force 43 40 (.fork 47 32 35))))),
    (0x880e004020020000, .force 42 58 (.force 47 32 (.force 43 35 (.fork 41 40 61))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100a006304412_8000100180b261,
     True.intro⟩

public theorem win_100c038700008_b010481000881000 : Winning 23 0x100c038700008 0xb010481000881000 :=
  nodePacked 62 0 false
    [(0xfeeb72f0206eff7, .force 16 24 (.fork 31 26 30)),
    (0xc5010000, .force 54 6 (.force 50 58 (.fork 51 15 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c038700008_d010481000881000 : Winning 23 0x100c038700008 0xd010481000881000 :=
  nodePacked 61 0 false
    [(0xfee372d03036ff7, .force 30 31 (.fork 18 26 33)),
    (0x800284048000, .force 16 24 (.force 0 32 (.fork 1 2 41)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_10404c4c21080_800048020805c808,
     True.intro⟩

public theorem win_100c180601408_8488842004808000 : Winning 23 0x100c180601408 0x8488842004808000 :=
  nodePacked 59 0 false
    [(0x73367b1e7b1f69b7, .fork 6 9 54),
    (0x40000000000240, .force 0 16 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100e000c04212_1001100010144d : Winning 23 0x100e000c04212 0x1001100010144d :=
  nodePacked 60 5 false
    [(0x800000002020a0, .force 15 26 (.force 45 30 (.force 33 41 (.force 49 17 (.fork 51 27 50))))),
    (0xef6eee0eff0f8900, .force 5 13 (.fork 55 7 21))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2040224009291_2100232002002d00,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2040224009291_2100222003002d00,
     True.intro⟩

public theorem win_100e000c04212_101000100010144d : Winning 23 0x100e000c04212 0x101000100010144d :=
  nodePacked 40 5 false
    [(0x20, .force 15 26 (.fork 55 7 21)),
    (0xefeaee0feb2f2980, .fork 26 15 50),
    (0x4000004008000, .force 5 13 (.fork 21 53 55))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101e000c04212_101000101010144d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101e000c04212_101010100010144d,
     True.intro⟩

public theorem win_1010406c18008_10480020401e0001 : Winning 23 0x1010406c18008 0x10480020401e0001 :=
  nodePacked 57 1 false
    [(0x6db676db39007ff6, .force 63 43 (.fork 31 21 47)),
    (0x8000880080200000, .force 11 7 (.fork 41 9 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010406c18008_12080020401e0001 : Winning 23 0x1010406c18008 0x12080020401e0001 :=
  nodePacked 54 1 false
    [(0x6db676db39007ff6, .force 63 43 (.fork 31 21 47)),
    (0x8000880080200000, .force 11 7 (.force 24 27 (.fork 56 8 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010602209204_a00280002202b : Winning 23 0x1010602209204 0xa00280002202b :=
  nodePacked 19 4 false
    [(0xbdf4f0d1ed954dd0, .force 22 28 (.force 42 62 (.fork 41 43 57))),
    (0x40010400000, .force 24 36 (.force 26 27 (.force 56 8 (.fork 41 11 57)))),
    (0x42000a0000000000, .force 36 24 (.force 44 32 (.fork 28 22 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101081a620010_10800002109010b : Winning 23 0x101081a620010 0x10800002109010b :=
  nodePacked 2 5 false
    [(0x3e76e0b7c414fee0, .force 42 62 (.force 41 43 (.fork 38 44 55))),
    (0x80004000800000, .force 42 62 (.force 43 41 (.force 47 39 (.force 37 32 (.force 5 53 (.fork 7 6 52)))))),
    (0xc0001e0000000000, .force 23 20 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101081a620010_10800002109010d : Winning 23 0x101081a620010 0x10800002109010d :=
  nodePacked 1 5 false
    [(0x5676ecb7c494fee0, .force 38 55 (.fork 41 44 61)),
    (0x2080124000000000, .force 20 23 (.force 49 33 (.force 52 36 (.fork 37 7 13)))),
    (0x8800000000000000, .force 41 61 (.fork 38 44 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_10140043012a0_100000001018d0b : Winning 23 0x10140043012a0 0x100000001018d0b :=
  nodePacked 2 4 false
    [(0x80000000000050, .force 37 53 (.fork 22 23 52)),
    (0xfe7efebfface6000, .fork 4 6 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_101401a620002_10800002109010d : Winning 23 0x101401a620002 0x10800002109010d :=
  nodePacked 35 4 false
    [(0xdef6ecb7c494eee0, .fork 41 44 61),
    (0x2000120000001000, .force 4 55 (.force 6 54 (.force 7 5 (.force 49 33 (.fork 37 13 52)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101481a620002_10800002109011d,
     True.intro⟩

public theorem win_101401a620004_10800002109010b : Winning 23 0x101401a620004 0x10800002109010b :=
  nodePacked 35 4 false
    [(0xbef6e0b7c494eee0, .force 41 44 (.fork 42 43 62)),
    (0x40001e0000001000, .force 4 55 (.force 6 54 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101481a620004_10800002109011b,
     True.intro⟩

public theorem win_1014110280409_400060c84110800 : Winning 23 0x1014110280409 0x400060c84110800 :=
  nodePacked 56 1 false
    [(0xfafee8a26ac6e2f6, .force 36 44 (.fork 24 8 12)),
    (0x101001001100, .force 2 1 (.force 6 14 (.fork 22 25 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014110280409_500060c84110000 : Winning 23 0x1014110280409 0x500060c84110000 :=
  nodePacked 11 1 false
    [(0xf0fef8b26bc67356, .fork 15 5 7),
    (0x80a0, .force 4 55 (.fork 8 9 12))]
    [57, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014110280c09_700060c84110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014110280c09_d00060c84110000,
     True.intro⟩

public theorem win_1014110280809_100060c84110400 : Winning 23 0x1014110280809 0x100060c84110400 :=
  nodePacked 58 1 false
    [(0xfa76f8b26986e2e6, .force 4 55 (.force 12 8 (.fork 25 22 51))),
    (0x88000002401110, .force 36 44 (.force 37 39 (.fork 53 5 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014110280809_500060c84110000 : Winning 23 0x1014110280809 0x500060c84110000 :=
  nodePacked 10 1 false
    [(0xf0fef8b26bc67356, .fork 15 5 7),
    (0x80a0, .force 4 55 (.fork 8 9 12))]
    [57, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014110280c09_700060c84110000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014110280c09_d00060c84110000,
     True.intro⟩

public theorem win_1014610081048_1048000001170201 : Winning 23 0x1014610081048 0x1048000001170201 :=
  nodePacked 57 1 false
    [(0xedb6a0b0eee0edb6, .force 42 46 (.force 41 43 (.fork 35 32 44))),
    (0x1a0900000000, .force 22 25 (.force 42 46 (.force 2 62 (.force 14 10 (.force 15 13 (.fork 26 37 50)))))),
    (0x440000000000, .force 32 35 (.force 36 44 (.force 37 39 (.force 25 22 (.force 13 49 (.fork 15 14 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1016002403408_400a0e0040004044 : Winning 23 0x1016002403408 0x400a0e0040004044 :=
  nodePacked 46 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .force 7 52 (.fork 15 11 26))]
    [] (by decide +kernel)
    True.intro

public theorem win_1016002403408_400a4e0000004044 : Winning 23 0x1016002403408 0x400a4e0000004044 :=
  nodePacked 30 0 false
    [(0xbff4b00fbcbf8bb3, .fork 36 24 39),
    (0x9001000000, .fork 26 15 18)]
    [] (by decide +kernel)
    True.intro

public theorem win_101800020904d_9000007000110212 : Winning 23 0x101800020904d 0x9000007000110212 :=
  nodePacked 52 5 false
    [(0x420, .force 13 14 (.force 51 27 (.force 34 17 (.fork 18 33 50)))),
    (0xfeefe0feece0980, .fork 14 10 13),
    (0x6000, .force 5 10 (.force 51 27 (.force 34 17 (.fork 50 18 49))))]
    [24, 28, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_104040e684002_440400601104000d,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_104040e684002_44400601104000d,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_104040e684002_40400701104000d,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_104040e684002_40400e01104000d,
     True.intro⟩

public theorem win_101800020904d_9010007000010212 : Winning 23 0x101800020904d 0x9010007000010212 :=
  nodePacked 20 5 false
    [(0x420, .force 13 14 (.force 23 22 (.fork 7 11 55))),
    (0xfeefe0fff0e0980, .force 22 23 (.fork 10 5 14)),
    (0x6000, .force 5 10 (.force 23 22 (.fork 7 11 55))),
    (0xc00000, .force 7 11 (.fork 10 5 14))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101800030904d_b010007000010212,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101800030904d_d010007000010212,
     True.intro⟩

public theorem win_101800020904d_b000007000010212 : Winning 23 0x101800020904d 0xb000007000010212 :=
  nodePacked 62 5 false
    [(0x420, .force 13 14 (.force 18 33 (.force 51 27 (.fork 50 34 49)))),
    (0xfeefe0fffce0980, .fork 14 10 13),
    (0x6000, .force 5 10 (.force 51 27 (.force 18 33 (.fork 50 34 49))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1044886400424_44280020012d0008,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1044886400424_44280020012e0008,
     True.intro⟩

public theorem win_101800020904d_d000007000010212 : Winning 23 0x101800020904d 0xd000007000010212 :=
  nodePacked 61 5 false
    [(0x420, .force 13 14 (.force 51 27 (.force 34 17 (.fork 18 33 50)))),
    (0xfeefe0fffce0980, .fork 14 10 13),
    (0x6000, .force 5 10 (.force 51 27 (.force 34 17 (.fork 50 18 49))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_1040256600810_5002220010c1101,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_1040256600810_4002320010c1101,
     True.intro⟩

public theorem win_101c24008000d_8c0c04440402 : Winning 23 0x101c24008000d 0x8c0c04440402 :=
  nodePacked 58 4 false
    [(0xfbee6200bbb2fb70, .force 36 37 (.fork 32 16 44)),
    (0x10100100010080, .force 37 36 (.force 45 41 (.fork 60 15 20))),
    (0x3000000000, .force 32 16 (.force 60 20 (.force 15 45 (.force 51 27 (.force 57 54 (.fork 56 52 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101c24008000d_4008c0c04440002 : Winning 23 0x101c24008000d 0x4008c0c04440002 :=
  nodePacked 10 4 false
    [(0xfbee6200bbb2fb70, .force 36 37 (.fork 32 16 44)),
    (0x10100100010080, .force 37 36 (.force 15 5 (.fork 45 41 60))),
    (0x3000000000, .force 32 16 (.force 15 5 (.fork 60 20 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101e010c00012_101010100010104d : Winning 23 0x101e010c00012 0x101010100010104d :=
  nodePacked 9 5 false
    [(0xef6eee0fef0fa920, .fork 55 7 21),
    (0x80000000200080, .force 13 5 (.fork 25 19 49))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101e010c00212_101010100010144d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101e010c00212_101010100010504d,
     True.intro⟩

public theorem win_102081c011081_1008000142488808 : Winning 23 0x102081c011081 0x1008000142488808 :=
  nodePacked 45 1 false
    [(0xedb6dde6a0a66776, .fork 24 20 36),
    (0x1001100000, .force 21 31 (.force 4 8 (.fork 38 44 55)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1057040810808_3100028004740001,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1057040810808_1100028004740003,
     True.intro⟩

public theorem win_102081c011081_1008200102488808 : Winning 23 0x102081c011081 0x1008200102488808 :=
  nodePacked 30 1 false
    [(0xedb6dde6a0a66776, .fork 24 20 36),
    (0x1001100000, .fork 31 21 29)]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102085c011081_1048200102488808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102085c011081_1208200102488808,
     True.intro⟩

public theorem win_102081c011081_1048000102488808 : Winning 23 0x102081c011081 0x1048000102488808 :=
  nodePacked 57 1 false
    [(0xedb6cca6a0a66776, .force 38 44 (.fork 24 20 36)),
    (0x111001100000, .force 21 31 (.force 61 1 (.force 53 49 (.fork 63 42 58))))]
    [30, 38, 45] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_105704081000a_3100028004740001,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_105704081000a_b000028004740001,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_105704081000a_3000028004740801,
     True.intro⟩

public theorem win_102081c011081_1208000102488808 : Winning 23 0x102081c011081 0x1208000102488808 :=
  nodePacked 54 1 false
    [(0xedb6dde6a0a66776, .fork 24 20 36),
    (0x1001100000, .force 4 8 (.force 21 31 (.fork 38 44 55)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_10ec041082008_a01200e448080,
     transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_10ec041082008_1a01200e448000,
     True.intro⟩

end TicTacToe.Qubic
