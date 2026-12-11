module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002e40800_8000000004128088 : Winning 26 0x2002e40800 0x8000000004128088 :=
  nodePacked 47 0 false
    [(0x77ff73de61017677, .force 42 32 (.force 59 8 (.force 27 43 (.fork 19 28 31)))),
    (0x800080098080100, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.force 45 29 (.force 42 32 (.force 46 44 (.force 2 62 (.fork 34 38 50))))))))),
    (0x40100000000, .force 19 28 (.force 27 31 (.force 43 59 (.force 39 35 (.force 49 13 (.force 53 5 (.force 57 61 (.force 38 36 (.force 54 6 (.force 4 55 (.fork 51 12 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e40800_8000000084108088 : Winning 26 0x2002e40800 0x8000000084108088 :=
  nodePacked 47 0 false
    [(0x7fff7fdf08007777, .force 19 28 (.fork 17 16 29)),
    (0x710b0000, .force 5 53 (.force 42 32 (.force 8 59 (.force 9 10 (.fork 13 1 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e40800_8000800004108088 : Winning 26 0x2002e40800 0x8000800004108088 :=
  nodePacked 31 0 false
    [(0x7fff7fdf61037777, .fork 19 27 28),
    (0x18080000, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e41000_8020004024100008 : Winning 26 0x2002e41000 0x8020004024100008 :=
  nodePacked 48 0 false
    [(0x6ec2ed97c903af77, .force 28 19 (.force 60 44 (.fork 52 7 56))),
    (0x110100000000080, .force 49 13 (.force 50 51 (.force 2 34 (.force 42 62 (.force 32 47 (.force 0 16 (.fork 8 4 59))))))),
    (0x8020810080000, .force 24 36 (.force 52 7 (.force 56 60 (.force 8 40 (.force 0 4 (.force 32 16 (.fork 42 47 59))))))),
    (0x1000000000000000, .force 19 28 (.force 7 52 (.force 16 17 (.force 31 27 (.force 13 49 (.force 0 32 (.force 4 8 (.force 5 6 (.fork 15 10 14)))))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002000403109_1000040142008014,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002000403109_1000240102008014,
     True.intro⟩

public theorem win_2002e41000_8021000024100008 : Winning 26 0x2002e41000 0x8021000024100008 :=
  nodePacked 58 0 false
    [(0x6a46ff0fd90bef67, .force 7 52 (.force 55 39 (.fork 38 4 51))),
    (0x180009000000010, .force 52 7 (.force 51 38 (.force 28 19 (.force 60 44 (.force 57 54 (.force 41 9 (.force 45 33 (.force 13 49 (.fork 15 14 30))))))))),
    (0x1010000000000080, .force 38 51 (.force 19 28 (.force 49 13 (.force 54 6 (.force 62 50 (.force 42 2 (.force 32 47 (.force 34 46 (.force 33 35 (.fork 17 1 16)))))))))),
    (0x8000000000000, .force 7 52 (.force 55 39 (.force 4 38 (.force 5 6 (.force 0 8 (.force 15 10 (.fork 13 14 49)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_1004024e00200_8000002002141048,
     True.intro⟩

public theorem win_2002e41000_8420000024100008 : Winning 26 0x2002e41000 0x8420000024100008 :=
  nodePacked 48 0 false
    [(0x7bd0fb9fd90b8bf7, .force 51 38 (.fork 49 13 50)),
    (0xe004000006000, .force 52 7 (.force 60 56 (.fork 28 19 44)))]
    [10, 42] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002000403109_840182008014,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1002000403109_8000840102008014,
     True.intro⟩

public theorem win_2002e48000_41210c8 : Winning 26 0x2002e48000 0x41210c8 :=
  nodePacked 9 0 false
    [(0xffddffdff9094d15, .force 5 53 (.fork 13 1 49)),
    (0x22000000002002, .force 19 28 (.force 31 27 (.force 41 57 (.force 33 45 (.force 47 63 (.force 32 42 (.force 35 34 (.force 39 43 (.fork 38 36 44)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e48200_41210e8,
     True.intro⟩

public theorem win_2002e48000_4121288 : Winning 26 0x2002e48000 0x4121288 :=
  nodePacked 6 0 false
    [(0xefb7ef0f00006d37, .force 19 28 (.force 27 31 (.force 38 54 (.fork 39 36 51)))),
    (0x100060010000, .force 38 54 (.force 39 36 (.force 27 51 (.fork 19 28 31)))),
    (0x1000000099080000, .force 5 53 (.force 0 10 (.force 38 54 (.force 36 39 (.force 42 63 (.force 32 47 (.force 44 40 (.force 35 41 (.fork 34 33 46))))))))),
    (0x4800d000000000, .force 5 53 (.force 19 28 (.force 31 27 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e48000_8000004004124008 : Winning 26 0x2002e48000 0x8000004004124008 :=
  nodePacked 50 0 false
    [(0x7bd0ff1f61011ff7, .force 49 13 (.force 51 48 (.force 27 39 (.fork 19 28 31)))),
    (0x423000000002000, .force 7 52 (.force 19 28 (.force 27 31 (.fork 39 51 55)))),
    (0x8008098080000, .force 7 52 (.force 5 53 (.force 2 34 (.force 0 10 (.force 42 62 (.force 4 6 (.fork 8 12 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e48000_8000020004100888 : Winning 26 0x2002e48000 0x8000020004100888 :=
  nodePacked 56 0 false
    [(0x7efffddfc8007777, .force 19 28 (.fork 17 16 29)),
    (0x31030000, .force 5 53 (.force 13 49 (.force 12 14 (.force 0 10 (.force 38 51 (.fork 4 8 55)))))),
    (0x80000, .force 17 29 (.force 5 53 (.force 13 49 (.force 0 10 (.force 51 34 (.fork 12 14 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e48000_8004004004120008 : Winning 26 0x2002e48000 0x8004004004120008 :=
  nodePacked 14 0 false
    [(0x7ff9ff9ff9090ff7, .fork 13 12 49),
    (0x2000000003000, .force 7 52 (.force 19 28 (.force 27 31 (.fork 39 51 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e48000_8008000004180088 : Winning 26 0x2002e48000 0x8008000004180088 :=
  nodePacked 35 0 false
    [(0x600000001, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x5350ddd1d9015d54, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x400000000000220, .force 13 49 (.force 12 14 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 41 33 38))))))),
    (0x220000000000, .force 5 53 (.force 10 0 (.force 13 49 (.force 14 12 (.force 2 6 (.force 9 1 (.force 42 62 (.fork 8 11 59)))))))),
    (0x25000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 47 42 (.force 39 43 (.force 38 36 (.fork 41 44 45))))))))]
    [1, 13, 17, 29, 49, 55, 59, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_800800000418008a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_8008000004182088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_80080000041a0088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_8008000024180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_800a000004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_8088000004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_8808000004180088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_a008000004180088,
     True.intro⟩

public theorem win_2002e48000_80080000c0180008 : Winning 26 0x2002e48000 0x80080000c0180008 :=
  nodePacked 35 0 false
    [(0x7747ff070d037f07, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x1000d0100000d0, .force 29 17 (.force 13 49 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x20000000000020, .force 7 52 (.force 13 49 (.force 12 14 (.force 48 26 (.force 36 24 (.fork 39 38 55))))))]
    [29, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_80080000e0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_80880000c0180008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802e48000_88080000c0180008,
     True.intro⟩

public theorem win_2002e48000_8088000004100088 : Winning 26 0x2002e48000 0x8088000004100088 :=
  nodePacked 59 0 false
    [(0x7777ffdfc8007f77, .force 19 28 (.fork 17 16 29)),
    (0x31030000, .force 5 53 (.force 13 49 (.force 8 42 (.force 12 14 (.fork 0 4 10)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004608042_4000200000501d,
     True.intro⟩

public theorem win_2002e48000_80880000c0100008 : Winning 26 0x2002e48000 0x80880000c0100008 :=
  nodePacked 59 0 false
    [(0x4515fdd50d015dd5, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x2002020a00002202, .force 19 28 (.force 29 17 (.force 42 8 (.force 48 26 (.force 32 47 (.force 5 53 (.fork 0 10 16))))))),
    (0x60000000020020, .force 49 13 (.force 42 8 (.force 26 48 (.force 58 10 (.force 27 24 (.force 11 43 (.fork 56 41 57))))))),
    (0x1200000010000000, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))]
    [19, 29] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004608042_4000800000109d,
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1002000805219_4000702162),
     True.intro⟩

public theorem win_2002e48000_8100000004100888 : Winning 26 0x2002e48000 0x8100000004100888 :=
  nodePacked 41 0 false
    [(0x7efffddfc8007777, .force 19 28 (.fork 17 16 29)),
    (0x310b0000, .force 49 13 (.force 53 5 (.fork 57 9 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e48000_8808000004100088 : Winning 26 0x2002e48000 0x8808000004100088 :=
  nodePacked 55 0 false
    [(0x7777ffdfc8007f77, .force 19 28 (.fork 17 16 29)),
    (0x31030000, .force 53 5 (.force 54 52 (.fork 38 4 6)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004608044_4000200000501b,
     True.intro⟩

public theorem win_2002e48000_88080000c0100008 : Winning 26 0x2002e48000 0x88080000c0100008 :=
  nodePacked 55 0 false
    [(0x7767ff570d037f77, .fork 7 39 52),
    (0x8010000080, .force 29 17 (.force 53 5 (.force 54 52 (.fork 38 4 6)))),
    (0x10000800000000, .force 19 28 (.force 29 17 (.force 39 7 (.fork 38 4 36))))]
    [19, 29] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_5004608044_4000800000109b,
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100040400128d_444000400d42),
     True.intro⟩

public theorem win_2003e00001_10020008181010 : Winning 26 0x2003e00001 0x10020008181010 :=
  nodePacked 36 1 false
    [(0x66ef088644076eee, .force 42 63 (.force 32 47 (.force 40 44 (.fork 8 56 59)))),
    (0x1900f149b0008100, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 63 42 43))))),
    (0x8000040000000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.force 15 10 (.force 39 38 (.fork 7 11 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00001_10021008181000 : Winning 26 0x2003e00001 0x10021008181000 :=
  nodePacked 4 1 false
    [(0xff0ffd8ff407ef0e, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0xe00040000000e0, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00008_20008187000 : Winning 26 0x2003e00008 0x20008187000 :=
  nodePacked 15 0 false
    [(0xffeffddff4070777, .fork 7 11 52),
    (0x10000000000880, .force 5 53 (.force 0 10 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e00008_2000818b000 : Winning 26 0x2003e00008 0x2000818b000 :=
  nodePacked 14 0 false
    [(0xff07fd1ff4070f07, .force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))),
    (0xd00040000000d0, .force 17 29 (.force 63 43 (.force 53 5 (.force 48 58 (.force 33 18 (.force 1 49 (.fork 0 2 42))))))),
    (0x20, .force 7 52 (.force 39 55 (.force 43 63 (.force 47 35 (.force 42 32 (.force 62 2 (.force 46 30 (.fork 38 34 36)))))))),
    (0x20000000000000, .force 52 7 (.force 63 43 (.force 42 0 (.force 62 2 (.force 60 61 (.force 56 48 (.fork 8 40 59)))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e04008_2800818b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2003e04008_802000818b000,
     True.intro⟩

public theorem win_2003e00008_28008189000 : Winning 26 0x2003e00008 0x28008189000 :=
  nodePacked 51 0 false
    [(0x2440420020001, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 63 43 59))))),
    (0x7ff5b15bd4054ff6, .force 13 49 (.force 17 29 (.force 0 34 (.fork 63 42 43)))),
    (0x8000080000000000, .force 52 7 (.force 53 5 (.force 54 55 (.force 57 60 (.fork 49 13 61)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2222609000_1011204040022000,
     True.intro⟩

public theorem win_2003e00008_8020008189000 : Winning 26 0x2003e00008 0x8020008189000 :=
  nodePacked 39 0 false
    [(0xff67fd5ff4070f77, .fork 7 52 55),
    (0x90000000004080, .force 13 49 (.force 5 53 (.force 1 9 (.force 0 2 (.fork 63 42 43)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2262601000_101120400002a000,
     True.intro⟩

public theorem win_2003e08000_4014114008 : Winning 26 0x2003e08000 0x4014114008 :=
  nodePacked 50 0 false
    [(0x99008108040081, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0xff60ff1ce00a1f76, .force 49 13 (.force 51 48 (.force 39 27 (.fork 7 52 55)))),
    (0x2000200002000, .force 17 29 (.force 5 53 (.force 0 10 (.force 51 34 (.force 39 27 (.fork 7 52 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e08000_4004014110008 : Winning 26 0x2003e08000 0x4004014110008 :=
  nodePacked 14 0 false
    [(0xfff9ff9fe80e0ff7, .fork 13 12 49),
    (0x2000000003000, .force 5 53 (.force 7 52 (.force 10 0 (.fork 6 2 4))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004001189_44100200c10 : Winning 26 0x2004001189 0x44100200c10 :=
  nodePacked 55 1 false
    [(0xff6ebb90bb9b6266, .force 48 15 (.force 18 33 (.fork 22 30 52))),
    (0x1000000008000, .force 23 39 (.force 22 52 (.force 18 30 (.force 2 1 (.force 63 43 (.force 34 50 (.fork 51 17 59))))))),
    (0x10000a40440000, .force 15 48 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 39 23 51)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000422648000_80a80000c0020001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000422648000_88280000c0020001,
     True.intro⟩

public theorem win_2004001189_44500000c10 : Winning 26 0x2004001189 0x44500000c10 :=
  nodePacked 46 1 false
    [(0xff6ebb80bb8b6266, .force 22 52 (.force 18 30 (.fork 48 15 33))),
    (0x1001040048000, .force 2 1 (.force 63 29 (.force 23 43 (.force 55 39 (.force 22 52 (.force 20 21 (.fork 60 40 41))))))),
    (0x10000000500000, .force 2 1 (.force 6 9 (.force 15 48 (.force 13 14 (.force 29 63 (.force 45 61 (.force 44 47 (.fork 60 28 30))))))))]
    [21, 33, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200480500b_40000712024,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200480500b_1712024,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200480500b_10712024,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200480500b_4000000000712024,
     True.intro⟩

public theorem win_2004001189_444100000c10 : Winning 26 0x2004001189 0x444100000c10 :=
  nodePacked 34 1 false
    [(0x5000200048006, .force 22 52 (.force 51 17 (.force 19 35 (.force 28 25 (.fork 60 41 44))))),
    (0xff7abb98fbdb6260, .force 2 1 (.force 18 50 (.fork 48 15 33)))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004021819_400222101a0,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004021819_8000000222101a0,
     True.intro⟩

public theorem win_2004001189_80044100000c10 : Winning 26 0x2004001189 0x80044100000c10 :=
  nodePacked 21 1 false
    [(0xff6ebb90bb9b6266, .force 48 15 (.force 18 33 (.fork 22 30 52))),
    (0x1000a40048000, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0x10000000400000, .force 48 15 (.force 33 18 (.force 41 45 (.fork 1 2 61))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004201189_80044500000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004201189_80444100000c10,
     True.intro⟩

public theorem win_2004008189_1040400040830 : Winning 26 0x2004008189 0x1040400040830 :=
  nodePacked 38 1 false
    [(0x2646, .force 50 14 (.force 39 36 (.force 23 55 (.force 63 43 (.force 27 51 (.fork 31 19 47)))))),
    (0xa000000001000, .force 2 1 (.force 22 52 (.force 6 54 (.fork 14 10 50)))),
    (0x4000000004000, .force 2 1 (.force 39 36 (.force 23 55 (.force 63 43 (.force 31 47 (.fork 27 19 51)))))),
    (0xfff0fb9bfbfb0000, .force 2 1 (.force 14 50 (.force 6 10 (.fork 12 9 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008189_1060400000830 : Winning 26 0x2004008189 0x1060400000830 :=
  nodePacked 38 1 false
    [(0x2004000000206646, .force 39 36 (.force 23 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))),
    (0xa000000001000, .force 2 1 (.force 22 52 (.force 6 54 (.fork 14 10 50)))),
    (0xdff0f09bfbdf0000, .force 2 1 (.force 14 50 (.force 6 10 (.fork 12 9 13))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200440d003_1000002322404,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_200440d003_1000022302404,
     True.intro⟩

public theorem win_20040880c8_1004012400820 : Winning 26 0x20040880c8 0x1004012400820 :=
  nodePacked 23 0 false
    [(0xff76ff1f01376717, .force 27 31 (.fork 39 51 55)),
    (0xe8001000, .force 51 35 (.force 55 39 (.fork 63 43 59))),
    (0x88008000000000, .force 12 9 (.force 63 43 (.fork 31 27 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208a08_10200000020a3 : Winning 26 0x2004208a08 0x10200000020a3 :=
  nodePacked 51 2 false
    [(0x7356f55e73565504, .force 27 39 (.force 43 59 (.force 23 63 (.fork 31 16 19)))),
    (0x8420000080080010, .force 6 12 (.force 8 10 (.force 27 39 (.force 59 43 (.fork 25 24 42))))),
    (0x880088108800000, .force 16 31 (.force 19 35 (.force 17 18 (.force 25 29 (.fork 12 6 38)))))]
    [6, 16] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006808089_9080088480800,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006808089_b000088480800,
     True.intro⟩

public theorem win_2004218088_1020080400811 : Winning 26 0x2004218088 0x1020080400811 :=
  nodePacked 12 1 false
    [(0x8420000000000262, .force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))),
    (0x7bdefddf7b9e0504, .force 5 53 (.force 13 14 (.fork 9 1 6))),
    (0x4000, .force 5 53 (.force 9 6 (.force 13 1 (.force 25 49 (.force 27 24 (.fork 51 38 39))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004219088_1020080402811,
     True.intro⟩

public theorem win_2004218088_21000080460800 : Winning 26 0x2004218088 0x21000080460800 :=
  nodePacked 63 0 false
    [(0x4000040000000003, .force 23 43 (.force 55 39 (.force 38 4 (.force 14 50 (.force 12 13 (.fork 51 25 59)))))),
    (0x1001003774, .force 43 23 (.force 42 0 (.force 41 40 (.force 61 1 (.force 60 62 (.fork 45 30 33)))))),
    (0x3fdefbcf7a984000, .force 0 42 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220228_222020002000003 : Winning 26 0x2004220228 0x222020002000003 :=
  nodePacked 61 2 false
    [(0xdddcfddd79d07dd4, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x1000000008000, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.fork 6 4 12))))),
    (0x10000, .force 48 15 (.force 18 33 (.force 22 30 (.force 7 52 (.fork 6 4 12))))),
    (0x2800c0000, .force 15 48 (.force 7 11 (.fork 6 4 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220228_2220020002000003 : Winning 26 0x2004220228 0x2220020002000003 :=
  nodePacked 49 2 false
    [(0xdddcfddd79d07dd4, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x1000000008000, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.fork 6 4 12))))),
    (0x2800d0000, .force 6 12 (.force 4 7 (.force 38 55 (.force 50 14 (.fork 48 15 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220901_8000e010a000000 : Winning 26 0x2004220901 0x8000e010a000000 :=
  nodePacked 40 1 false
    [(0xe0fff0de6044f4fe, .force 16 31 (.force 24 56 (.fork 20 28 60))),
    (0x1700000091990000, .force 9 10 (.force 12 4 (.force 15 48 (.fork 3 6 7))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2404304005_4000444140400040,
     True.intro⟩

public theorem win_2004238010_1040082000121 : Winning 26 0x2004238010 0x1040082000121 :=
  nodePacked 59 1 false
    [(0xf7eefbcf01007e4e, .force 18 19 (.force 22 30 (.force 52 7 (.fork 20 23 36)))),
    (0x70dc0080, .force 38 55 (.force 39 36 (.force 27 51 (.force 11 43 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))),
    (0x10001008000000, .force 19 18 (.force 55 38 (.force 51 63 (.force 3 35 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004238010_801040082000021 : Winning 26 0x2004238010 0x801040082000021 :=
  nodePacked 8 1 false
    [(0xf7eefbcf01007e4e, .force 18 19 (.force 22 30 (.force 52 7 (.fork 20 23 36)))),
    (0x1000100080, .force 38 55 (.force 14 50 (.force 12 13 (.force 18 19 (.force 22 30 (.force 6 54 (.force 10 2 (.fork 9 3 11)))))))),
    (0x40000, .force 38 55 (.force 14 50 (.force 36 39 (.force 20 52 (.force 24 28 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 33 45 49))))))))),
    (0x8080000, .force 38 55 (.force 14 50 (.force 12 13 (.force 36 39 (.force 20 52 (.force 28 24 (.force 60 44 (.force 30 45 (.fork 22 18 23))))))))),
    (0x10000070c00000, .force 19 18 (.force 38 55 (.force 14 50 (.force 12 13 (.force 39 36 (.force 51 27 (.force 3 35 (.force 9 6 (.fork 11 7 10)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004238080_1000082000131 : Winning 26 0x2004238080 0x1000082000131 :=
  nodePacked 12 1 false
    [(0xf7eefbdf31106e4e, .force 18 19 (.fork 22 30 52)),
    (0x480c0000, .force 14 13 (.force 38 50 (.force 39 36 (.force 23 55 (.fork 22 20 52))))),
    (0x10000000c00000, .force 3 11 (.force 9 6 (.force 14 13 (.force 19 18 (.force 38 50 (.force 51 35 (.fork 39 27 36)))))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004239080_1040082000131,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004239080_801000082000131,
     True.intro⟩

public theorem win_2004238080_1000082001031 : Winning 26 0x2004238080 0x1000082001031 :=
  nodePacked 8 1 false
    [(0xffe6ff8f30106e4e, .force 18 19 (.fork 22 30 52)),
    (0x40000, .force 22 52 (.force 20 23 (.force 24 28 (.force 56 40 (.fork 11 3 41))))),
    (0x48c80000, .force 11 3 (.force 41 56 (.force 1 61 (.fork 33 45 49)))),
    (0x10000000000000, .force 11 3 (.force 18 19 (.force 56 41 (.force 24 40 (.force 20 28 (.fork 22 23 30))))))]
    [24, 36, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238180_1000083001031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238180_1001082001031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238180_1004082001031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004238180_9000082001031,
     True.intro⟩

public theorem win_20042b0008_1020082440001 : Winning 26 0x20042b0008 0x1020082440001 :=
  nodePacked 38 1 false
    [(0x7576f0077110e466, .force 51 35 (.force 55 4 (.force 63 59 (.force 23 43 (.fork 39 7 36))))),
    (0x8000000000000080, .force 35 51 (.force 50 14 (.force 39 36 (.force 55 4 (.force 47 43 (.force 42 32 (.force 58 10 (.force 54 62 (.fork 53 5 52))))))))),
    (0x8000d0000801100, .force 51 35 (.force 50 14 (.force 5 53 (.force 4 55 (.force 7 6 (.force 15 11 (.fork 39 27 36))))))),
    (0x8008000800, .force 51 35 (.force 50 14 (.force 55 4 (.force 53 5 (.force 54 52 (.force 59 63 (.force 58 62 (.fork 57 56 60)))))))),
    (0x8000000000000, .force 50 14 (.force 39 36 (.force 55 4 (.force 23 7 (.force 43 63 (.force 47 35 (.force 42 32 (.force 58 10 (.force 54 62 (.fork 53 5 52)))))))))),
    (0x80000000000000, .force 51 35 (.force 5 53 (.force 39 36 (.force 15 27 (.force 7 11 (.force 6 4 (.force 14 50 (.fork 12 9 13))))))))]
    [4, 9, 35, 36, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000d1_10044000288028,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000d1_10044400208028,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000d1_10044000208128,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000d1_10044008208028,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000d1_10444000208028,
     True.intro⟩

public theorem win_20042c0044_4040044480400000 : Winning 26 0x20042c0044 0x4040044480400000 :=
  nodePacked 46 0 false
    [(0x1000000008001, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))),
    (0xbb9abb9b7b933b9a, .force 15 48 (.force 10 14 (.fork 5 0 53))),
    (0x20000000004420, .force 48 15 (.force 16 17 (.force 0 32 (.fork 3 1 33))))]
    [50, 58] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_60248c0004_12734000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_60248c0004_13724000,
     True.intro⟩

public theorem win_20042c0044_4044044080400000 : Winning 26 0x20042c0044 0x4044044080400000 :=
  nodePacked 58 0 false
    [(0x3b9abb9b7b937f9b, .force 53 5 (.fork 48 15 63)),
    (0x20000000000020, .force 48 15 (.force 16 17 (.force 0 32 (.fork 3 1 33)))),
    (0x8001000000008000, .force 17 16 (.force 53 5 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_50068000c4_14002000700030,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_50068000c4_34002000700010,
     True.intro⟩

public theorem win_200440900c_1024000200842 : Winning 26 0x200440900c 0x1024000200842 :=
  nodePacked 61 0 false
    [(0xf7ec997bb9b67a1, .force 30 18 (.force 60 45 (.fork 62 42 63))),
    (0xd000240040040000, .force 13 14 (.force 25 49 (.force 19 28 (.force 27 24 (.fork 51 35 39)))))]
    [4, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000426409000_1008002018120001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000426409000_1208002018020001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000426409000_1048002018020001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000426409000_1008012018020001,
     True.intro⟩

public theorem win_200440900c_1024000200850 : Winning 26 0x200440900c 0x1024000200850 :=
  nodePacked 55 0 false
    [(0xc000040000000021, .force 7 52 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 39 23 51))))),
    (0x1b1ae997fb9f6300, .force 42 62 (.force 10 58 (.fork 0 1 5))),
    (0x2464000000000400, .force 1 0 (.force 30 18 (.force 14 13 (.fork 62 42 46))))]
    [1, 7, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000406c08008_10080020401a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000406c08008_10080020400e0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000406c08008_10480020400a0001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000406c08008_12080020400a0001,
     True.intro⟩

public theorem win_200440900c_1024800000842 : Winning 26 0x200440900c 0x1024800000842 :=
  nodePacked 44 0 false
    [(0xcffecd97ab9b67b1, .force 30 18 (.fork 60 28 45)),
    (0x1000200050040000, .force 42 62 (.force 10 58 (.force 47 32 (.force 63 31 (.fork 0 5 21)))))]
    [21, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806009108_1124000204210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806009108_81124000004210,
     True.intro⟩

public theorem win_200440900c_1024800200840 : Winning 26 0x200440900c 0x1024800200840 :=
  nodePacked 44 0 false
    [(0xcf7ecd97ab9b67a1, .force 30 18 (.fork 60 28 45)),
    (0x1000200050040000, .force 42 62 (.force 10 58 (.fork 0 1 5))),
    (0x2000000000000000, .force 1 0 (.force 30 18 (.fork 60 28 45)))]
    [1, 4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806009108_1124000204210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806009108_1124000204202,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806009108_2001124000204200,
     True.intro⟩

public theorem win_200440900c_1124000000842 : Winning 26 0x200440900c 0x1124000000842 :=
  nodePacked 35 0 false
    [(0xdff0ed97e99707b1, .force 13 14 (.force 19 51 (.fork 25 28 49))),
    (0xe000012086000, .force 42 62 (.force 47 32 (.force 43 39 (.fork 63 23 31))))]
    [21, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440900c_1124000200842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440900c_2001124000000842,
     True.intro⟩

public theorem win_200440900c_1124000200840 : Winning 26 0x200440900c 0x1124000200840 :=
  nodePacked 35 0 false
    [(0xdf70ed97e99707a1, .force 13 14 (.force 19 51 (.fork 25 28 49))),
    (0xa000012086000, .force 42 62 (.force 10 58 (.fork 0 1 5))),
    (0x2004000000000000, .force 1 0 (.force 14 13 (.force 30 18 (.fork 62 42 46))))]
    [1, 4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440900c_1124000200842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440900c_1124000200850,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440900c_81124000200840,
     True.intro⟩

public theorem win_200440900c_81024000200840 : Winning 26 0x200440900c 0x81024000200840 :=
  nodePacked 4 0 false
    [(0x101, .force 14 13 (.force 30 18 (.fork 62 42 46))),
    (0xdf7eed97fb9f66a0, .fork 0 1 8),
    (0x2000000000000000, .force 1 0 (.force 14 13 (.force 30 18 (.fork 62 42 46))))]
    [1, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440901c_81024000200842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440901c_81024800200840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200440901c_81124000200840,
     True.intro⟩

public theorem win_200440900c_2001024000000842 : Winning 26 0x200440900c 0x2001024000000842 :=
  nodePacked 21 0 false
    [(0x8000880180910001, .force 14 13 (.force 30 18 (.fork 62 42 46))),
    (0x5ffe65967b0e67b0, .force 31 16 (.force 63 47 (.fork 23 20 43)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460900c_2001024800000842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460900c_2001124000000842,
     True.intro⟩

public theorem win_200440b001_10010000d2004000 : Winning 26 0x200440b001 0x10010000d2004000 :=
  nodePacked 29 1 false
    [(0x100000000000666, .force 52 7 (.force 4 8 (.force 20 36 (.force 21 23 (.fork 63 42 46))))),
    (0x4000000200040098, .force 46 63 (.force 61 45 (.force 5 10 (.force 1 9 (.fork 21 41 53))))),
    (0xaeeebfdd09bb0900, .force 5 10 (.force 9 1 (.force 6 3 (.fork 7 4 52))))]
    [46, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006808089_9080088480800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006808089_b000088480800,
     True.intro⟩

public theorem win_200440b001_1011000092004000 : Winning 26 0x200440b001 0x1011000092004000 :=
  nodePacked 56 1 false
    [(0xeceefddf09bf00ce, .force 10 5 (.force 11 41 (.fork 8 4 9))),
    (0x730, .force 41 11 (.force 45 33 (.force 29 61 (.force 63 46 (.force 42 21 (.force 32 47 (.force 43 40 (.force 3 23 (.fork 2 1 62))))))))),
    (0x200020020000800, .force 30 18 (.force 5 10 (.force 21 53 (.force 9 1 (.force 63 42 (.force 23 20 (.fork 3 6 43)))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1002104401801_404000005808c,
     True.intro⟩

public theorem win_2004418408_1840100240001 : Winning 26 0x2004418408 0x1840100240001 :=
  nodePacked 63 1 false
    [(0x7fee7bdefb9a7376, .fork 7 11 52),
    (0x10000000000880, .force 60 41 (.force 45 30 (.force 61 62 (.force 13 29 (.force 25 49 (.force 28 19 (.fork 12 14 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004420212_2200020022202000 : Winning 26 0x2004420212 0x2200020022202000 :=
  nodePacked 45 0 false
    [(0xcddcdddf99995ded, .force 15 48 (.fork 30 18 60)),
    (0x1001000040048000, .force 7 52 (.force 6 5 (.force 12 3 (.force 8 0 (.force 10 11 (.force 2 14 (.fork 42 58 62))))))),
    (0x20000000000000, .force 49 33 (.force 15 48 (.fork 30 18 60)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50068000a4_b0002000700010,
     True.intro⟩

public theorem win_2004420212_2202020022200000 : Winning 26 0x2004420212 0x2202020022200000 :=
  nodePacked 53 0 false
    [(0xdd0dfd0fd90ddd0d, .force 13 5 (.force 52 7 (.force 36 20 (.force 38 39 (.fork 54 6 55))))),
    (0xd000d0009000e0, .force 18 30 (.force 16 19 (.force 48 15 (.force 3 33 (.fork 0 2 32)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2444280044_4044444000404000,
     True.intro⟩

public theorem win_2004420230_210020022200002 : Winning 26 0x2004420230 0x210020022200002 :=
  nodePacked 61 0 false
    [(0x801000000009909, .force 6 7 (.force 30 18 (.force 38 54 (.force 36 39 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))),
    (0xd5eef9dfd99d6004, .force 6 7 (.force 12 3 (.force 0 8 (.fork 15 10 48)))),
    (0x400000004c0, .force 48 15 (.force 18 30 (.force 3 33 (.force 19 16 (.force 51 35 (.force 50 49 (.fork 34 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004421011_8000440022200100 : Winning 26 0x2004421011 0x8000440022200100 :=
  nodePacked 59 1 false
    [(0x77f63b5a11906eee, .force 34 51 (.force 48 15 (.force 16 32 (.fork 18 19 30)))),
    (0x98081c80d8000, .force 7 52 (.force 6 5 (.force 3 9 (.force 1 2 (.force 33 49 (.fork 41 45 60))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1024180400401_8420040004210020,
     True.intro⟩

public theorem win_2004422012_2000220022200200 : Winning 26 0x2004422012 0x2000220022200200 :=
  nodePacked 57 0 false
    [(0xcdfcdddd99995de5, .force 48 15 (.force 33 49 (.fork 18 3 30))),
    (0x1002000240040008, .force 52 7 (.force 36 20 (.force 38 39 (.force 14 50 (.fork 15 12 48))))),
    (0x1000000008000, .force 30 18 (.force 7 52 (.force 6 5 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600068_20804080008401 : Winning 26 0x2004600068 0x20804080008401 :=
  nodePacked 63 1 false
    [(0x7fcf7f9f7b9f7b06, .fork 7 4 52),
    (0x10000000000090, .fork 23 20 43)]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600068_8020004080008401 : Winning 26 0x2004600068 0x8020004080008401 :=
  nodePacked 47 1 false
    [(0x7bce7f9f7b9f7b06, .fork 7 4 52),
    (0x10, .force 52 7 (.force 60 41 (.force 48 56 (.fork 18 30 33)))),
    (0x10000000000080, .force 9 12 (.force 41 60 (.fork 1 13 61)))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_7002304001_900800140b000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_7002304001_100800940b000,
     True.intro⟩

end TicTacToe.Qubic
