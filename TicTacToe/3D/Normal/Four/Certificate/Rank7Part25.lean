module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2082640001_80210001000b0000 : Winning 26 0x2082640001 0x80210001000b0000 :=
  nodePacked 58 1 false
    [(0x7b46e60e7d00ee66, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 38 51 55))))),
    (0x90000000000088, .force 23 20 (.force 26 30 (.force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43))))))),
    (0x819d000901110, .force 7 52 (.force 26 30 (.force 10 42 (.force 15 5 (.force 3 11 (.force 1 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082680001_8000074110000 : Winning 26 0x2082680001 0x8000074110000 :=
  nodePacked 24 1 false
    [(0x7bd77bdf08867bde, .force 5 53 (.force 15 10 (.fork 63 42 47))),
    (0x20000000000020, .force 7 52 (.force 63 42 (.force 23 27 (.force 15 47 (.fork 3 11 43))))),
    (0x8400840000008400, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 27 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082680001_8000075100000 : Winning 26 0x2082680001 0x8000075100000 :=
  nodePacked 16 1 false
    [(0x77763bde0886effe, .force 42 63 (.fork 32 47 48)),
    (0x8881c40100001000, .force 17 18 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082809400_4750020 : Winning 26 0x2082809400 0x4750020 :=
  nodePacked 30 0 false
    [(0xfffdffdf20020bdf, .force 19 27 (.fork 13 14 49)),
    (0x2000009006000, .force 28 29 (.fork 60 44 45))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a8408408_17230020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a8408408_72b0020,
     True.intro⟩

public theorem win_2082809400_5710020 : Winning 26 0x2082809400 0x5710020 :=
  nodePacked 28 0 false
    [(0xfffdffdf280a0bdf, .fork 13 14 49),
    (0x2000000046000, .force 30 29 (.fork 60 44 45))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2092809400_45710020,
     True.intro⟩

public theorem win_2082809400_14710020 : Winning 26 0x2082809400 0x14710020 :=
  nodePacked 24 0 false
    [(0xfffdffdf280a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 38 51 (.fork 36 39 48))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2083809400_14750020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2083809400_54710020,
     True.intro⟩

public theorem win_2082809400_44710020 : Winning 26 0x2082809400 0x44710020 :=
  nodePacked 18 0 false
    [(0xfffdffdf280a0bdf, .fork 13 14 49),
    (0x2000000006000, .force 27 19 (.fork 51 38 39))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082849400_45710020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082849400_54710020,
     True.intro⟩

public theorem win_2084009090_8100c000e00000 : Winning 26 0x2084009090 0x8100c000e00000 :=
  nodePacked 20 0 false
    [(0xff7eff1f7b0f6507, .force 6 5 (.fork 3 9 11)),
    (0xa28, .force 0 8 (.force 60 40 (.force 30 45 (.fork 28 29 44))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208402a00a_2001220022200200,
     True.intro⟩

public theorem win_2084600009_1040300070000 : Winning 26 0x2084600009 0x1040300070000 :=
  nodePacked 19 1 false
    [(0xfffcfbd07300fff4, .fork 23 20 27),
    (0x2000008900000, .force 1 2 (.fork 41 60 61)),
    (0x400000000, .force 35 51 (.fork 23 20 27))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084680009_1040300070002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084680009_1040b00070000,
     True.intro⟩

public theorem win_2084600009_10403000d0000 : Winning 26 0x2084600009 0x10403000d0000 :=
  nodePacked 17 1 false
    [(0x300e020000000006, .force 5 53 (.force 15 10 (.fork 7 11 52))),
    (0xcff0f9d87b90fff0, .force 34 51 (.force 1 2 (.fork 41 60 61)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084620009_10407000d0000,
     True.intro⟩

public theorem win_2084600009_1040700050000 : Winning 26 0x2084600009 0x1040700050000 :=
  nodePacked 35 1 false
    [(0xfff0bb907302fff2, .force 19 51 (.fork 23 20 27)),
    (0xa000008900000, .force 41 60 (.fork 1 2 61)),
    (0x4000000000000, .force 2 1 (.force 20 23 (.fork 60 40 41)))]
    [2, 19, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884600009_1040700050004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884600009_10407000d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884600009_1044700050000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2884600009_1440700050000,
     True.intro⟩

public theorem win_2084600009_1040b00050000 : Winning 26 0x2084600009 0x1040b00050000 :=
  nodePacked 34 1 false
    [(0xeff0f8d07b08fff6, .force 17 51 (.force 20 23 (.fork 60 40 41))),
    (0x100e030000900000, .force 5 53 (.force 15 10 (.fork 7 11 52)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2484600009_1040b00070000,
     True.intro⟩

public theorem win_2084600011_1b890000 : Winning 26 0x2084600011 0x1b890000 :=
  nodePacked 20 1 false
    [(0xffefffcf6000ff6e, .fork 52 7 36),
    (0x10001000020080, .force 18 30 (.force 5 53 (.fork 15 10 48)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084700011_1b8d0000,
     True.intro⟩

public theorem win_2084620001_10401000d0008 : Winning 26 0x2084620001 0x10401000d0008 :=
  nodePacked 33 1 false
    [(0x2002220800000002, .force 51 34 (.force 5 53 (.force 15 10 (.force 27 39 (.fork 25 24 29))))),
    (0xdff4d9d47b90fff4, .force 41 45 (.fork 1 49 61))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2284620001_90401000d0008,
     True.intro⟩

public theorem win_2084620001_10403000d0000 : Winning 26 0x2084620001 0x10403000d0000 :=
  nodePacked 3 1 false
    [(0x300e020000000006, .force 5 53 (.force 15 10 (.fork 7 11 52))),
    (0xcff0f9d87b90fff0, .force 34 51 (.force 1 2 (.fork 41 60 61)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084620009_10407000d0000,
     True.intro⟩

public theorem win_2084680001_1040100070008 : Winning 26 0x2084680001 0x1040100070008 :=
  nodePacked 33 1 false
    [(0xfffefbdc7300fff6, .fork 23 20 27),
    (0x8900000, .force 5 53 (.force 15 10 (.force 28 25 (.force 30 29 (.fork 45 41 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084680001_1040300070000 : Winning 26 0x2084680001 0x1040300070000 :=
  nodePacked 3 1 false
    [(0xfffcfbd07300fff4, .fork 23 20 27),
    (0x2000008900000, .force 1 2 (.fork 41 60 61)),
    (0x400000000, .force 35 51 (.fork 23 20 27))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084680009_1040300070002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084680009_1040b00070000,
     True.intro⟩

public theorem win_2084809008_1800000682080 : Winning 26 0x2084809008 0x1800000682080 :=
  nodePacked 25 0 false
    [(0xfff67f1f70174f77, .force 27 24 (.fork 51 38 39)),
    (0x4009000000, .force 63 43 (.force 29 46 (.force 30 28 (.force 45 60 (.force 41 33 (.fork 9 6 57)))))),
    (0x8008000000000, .force 27 24 (.force 9 6 (.force 41 57 (.force 43 63 (.fork 11 56 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084809008_1800000684080 : Winning 26 0x2084809008 0x1800000684080 :=
  nodePacked 25 0 false
    [(0xfff67f1f70172f77, .force 27 24 (.fork 51 38 39)),
    (0x8004009000000, .force 63 43 (.force 29 46 (.force 30 28 (.force 45 60 (.fork 13 49 61))))),
    (0x8000000000, .force 43 63 (.force 27 24 (.force 11 59 (.force 41 56 (.fork 9 6 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084809008_1800002602080 : Winning 26 0x2084809008 0x1800002602080 :=
  nodePacked 29 0 false
    [(0xcee04cf080f0c67, .force 28 30 (.fork 63 43 46)),
    (0x7310331051104310, .force 19 27 (.fork 63 46 43)),
    (0x80000000000, .force 6 9 (.force 19 27 (.force 30 28 (.force 46 63 (.force 14 62 (.force 38 50 (.force 10 2 (.fork 42 34 58)))))))),
    (0x400000000000, .force 9 6 (.force 28 30 (.force 27 19 (.force 43 63 (.force 11 59 (.force 41 56 (.force 10 8 (.fork 42 40 58))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a4809008_8001800002602080,
     True.intro⟩

public theorem win_2084809008_1800002620080 : Winning 26 0x2084809008 0x1800002620080 :=
  nodePacked 29 0 false
    [(0x7ffe37df51156f77, .force 19 27 (.fork 63 43 46)),
    (0x8080000, .force 28 30 (.fork 63 43 46)),
    (0x8000480000000000, .force 13 14 (.force 45 61 (.fork 30 28 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084809008_1800002680080 : Winning 26 0x2084809008 0x1800002680080 :=
  nodePacked 28 0 false
    [(0x7ffe37df09176f77, .force 29 30 (.fork 63 43 46)),
    (0x400040000000, .force 14 13 (.force 38 50 (.force 36 39 (.force 43 63 (.force 44 60 (.force 40 32 (.fork 41 35 42))))))),
    (0x8000080000000000, .force 60 44 (.fork 30 29 45))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2094809008_1800022680080,
     True.intro⟩

public theorem win_2084809008_1800010680080 : Winning 26 0x2084809008 0x1800010680080 :=
  nodePacked 25 0 false
    [(0xfffc7fdf69170f77, .fork 13 14 49),
    (0x2000000006000, .force 27 24 (.fork 51 38 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_2084809008_1800022600080 : Winning 26 0x2084809008 0x1800022600080 :=
  nodePacked 17 0 false
    [(0xdff05f0f41150f77, .force 14 13 (.force 38 50 (.force 39 36 (.fork 27 19 51)))),
    (0x2000000000006000, .force 19 27 (.force 51 35 (.force 0 34 (.force 10 5 (.force 9 6 (.force 4 8 (.force 1 2 (.force 33 49 (.force 43 63 (.force 45 41 (.force 60 30 (.force 20 40 (.force 36 52 (.force 28 44 (.force 38 39 (.fork 16 18 24)))))))))))))))),
    (0x8000000, .force 6 9 (.force 14 13 (.force 2 10 (.force 43 63 (.force 50 38 (.force 34 18 (.fork 0 1 51))))))),
    (0x8008010000000, .force 19 27 (.force 6 9 (.force 14 13 (.force 2 10 (.force 1 0 (.force 50 38 (.fork 18 16 34))))))),
    (0x6205000000000, .force 6 9 (.force 19 27 (.force 16 18 (.force 51 35 (.force 0 34 (.force 2 1 (.fork 10 5 14)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2084829008_1800022680080,
     True.intro⟩

public theorem win_2086400408_20040010208021 : Winning 26 0x2086400408 0x20040010208021 :=
  nodePacked 63 1 false
    [(0x7fdff3df60067bd6, .force 27 24 (.fork 23 19 43)),
    (0x80009990000, .force 18 30 (.force 48 33 (.force 52 7 (.fork 60 41 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088408012_2080024800a00000 : Winning 26 0x2088408012 0x2080024800a00000 :=
  nodePacked 44 0 false
    [(0x70000000004ce5, .force 39 51 (.force 26 48 (.force 25 24 (.force 30 18 (.fork 28 19 29))))),
    (0x8, .force 7 52 (.force 5 6 (.force 0 10 (.force 12 8 (.fork 13 9 14))))),
    (0xdf0fed97771f3300, .force 7 52 (.force 5 6 (.force 0 10 (.fork 3 2 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088408012_208002c800200000 : Winning 26 0x2088408012 0x208002c800200000 :=
  nodePacked 44 0 false
    [(0x20000000000081, .force 23 19 (.force 26 48 (.force 30 18 (.force 60 45 (.fork 28 12 29))))),
    (0x50080000004c6c, .force 47 63 (.force 26 48 (.force 25 24 (.fork 19 23 28)))),
    (0xdf0f6517779f3300, .force 7 52 (.force 5 6 (.force 0 10 (.fork 3 2 11))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_28c2008012_2080b24000200000,
     True.intro⟩

public theorem win_2088408012_2080124000a00000 : Winning 26 0x2088408012 0x2080124000a00000 :=
  nodePacked 35 0 false
    [(0x57776517751f6fed, .force 39 51 (.fork 47 43 63)),
    (0x8808888002001000, .force 7 52 (.force 5 6 (.force 0 10 (.fork 3 2 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088408012_208012c000200000 : Winning 26 0x2088408012 0x208012c000200000 :=
  nodePacked 35 0 false
    [(0xdf7eed0760176f6d, .force 26 48 (.force 25 24 (.fork 19 23 28))),
    (0x80, .force 23 19 (.force 26 48 (.force 25 24 (.force 13 49 (.force 5 9 (.force 12 14 (.fork 0 8 10))))))),
    (0x1001017881000, .force 7 52 (.force 5 6 (.force 0 10 (.fork 3 2 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088600011_8088008000108020 : Winning 26 0x2088600011 0x8088008000108020 :=
  nodePacked 59 1 false
    [(0x7777bb5f45070e4e, .force 8 12 (.force 25 42 (.fork 19 23 28))),
    (0x10000080, .force 23 19 (.force 8 12 (.force 25 42 (.fork 26 16 24)))),
    (0x440022007100, .force 11 43 (.force 26 16 (.force 41 56 (.force 1 61 (.fork 3 2 60))))),
    (0x880000, .force 7 52 (.force 8 12 (.force 25 42 (.fork 26 16 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a400018_8000c004214000 : Winning 26 0x208a400018 0x8000c004214000 :=
  nodePacked 50 0 false
    [(0xff7bff1f6116bf67, .fork 19 23 28),
    (0x80, .force 23 19 (.force 49 13 (.force 41 60 (.force 33 45 (.fork 48 18 51))))),
    (0x10880000, .force 7 52 (.force 6 5 (.force 9 12 (.fork 41 57 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a400018_8400c004210000 : Winning 26 0x208a400018 0x8400c004210000 :=
  nodePacked 14 0 false
    [(0xff09ff1f719e0d07, .force 7 52 (.force 6 5 (.force 12 9 (.fork 13 15 49)))),
    (0x7200000000b2e0, .force 23 19 (.force 41 60 (.force 43 63 (.force 59 11 (.fork 42 8 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a404008_400c004210010 : Winning 26 0x208a404008 0x400c004210010 :=
  nodePacked 55 0 false
    [(0xff7bff1f6116bfe7, .fork 19 23 28),
    (0x10880000, .force 7 52 (.force 15 11 (.fork 13 12 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a404008_8400c004210000 : Winning 26 0x208a404008 0x8400c004210000 :=
  nodePacked 4 0 false
    [(0xff09ff1f719e0d07, .force 7 52 (.force 6 5 (.force 12 9 (.fork 13 15 49)))),
    (0x7200000000b2e0, .force 23 19 (.force 41 60 (.force 43 63 (.force 59 11 (.fork 42 8 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2094808008_1800022680000 : Winning 26 0x2094808008 0x1800022680000 :=
  nodePacked 17 0 false
    [(0x88008000000005, .force 11 7 (.force 41 56 (.force 45 33 (.force 60 30 (.force 12 44 (.force 43 63 (.force 42 40 (.force 9 6 (.fork 10 8 58))))))))),
    (0x800080408000002, .force 7 11 (.force 39 55 (.force 38 36 (.force 14 50 (.force 12 13 (.force 6 9 (.force 5 4 (.fork 10 0 2)))))))),
    (0xf772770b40112310, .force 7 11 (.force 39 55 (.force 38 36 (.force 14 50 (.force 51 27 (.force 0 34 (.force 10 5 (.fork 2 1 6)))))))),
    (0x4005001044460, .force 43 63 (.force 11 7 (.force 27 59 (.force 41 56 (.force 33 45 (.force 1 49 (.force 51 39 (.fork 0 2 34)))))))),
    (0x1000, .force 7 11 (.force 39 55 (.force 51 27 (.force 0 34 (.force 2 1 (.force 10 5 (.force 14 6 (.fork 38 36 50))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2094828008_1800022680080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2094828008_1800022680800,
     True.intro⟩

public theorem win_2102608040_8001044400010001 : Winning 26 0x2102608040 0x8001044400010001 :=
  nodePacked 46 1 false
    [(0x6ac6bb9afd9c7f0e, .force 7 52 (.fork 5 4 53)),
    (0x1510000000000090, .force 53 5 (.force 17 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x8000000000020, .force 17 29 (.force 7 52 (.force 3 11 (.force 12 9 (.fork 13 14 49)))))]
    [17, 53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14804601400_10080e0000880008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14804601400_10480e0000080008,
     True.intro⟩

public theorem win_2102608040_8001444000010001 : Winning 26 0x2102608040 0x8001444000010001 :=
  nodePacked 34 1 false
    [(0x6acebb9add9e6f0e, .force 7 52 (.fork 5 4 53)),
    (0x11100000000010b0, .force 29 17 (.force 13 49 (.force 33 35 (.fork 45 41 61)))),
    (0x400000000000000, .force 53 5 (.force 33 35 (.force 49 13 (.fork 17 1 29))))]
    [29, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2502608040_8001444020010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2502608040_8021444000010001,
     True.intro⟩

public theorem win_2102608040_8021044000010001 : Winning 26 0x2102608040 0x8021044000010001 :=
  nodePacked 58 1 false
    [(0x59c0bb9af99e0536, .force 13 49 (.force 12 14 (.force 3 9 (.fork 7 11 52)))),
    (0x8, .force 19 28 (.force 7 52 (.force 5 4 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))),
    (0x10000000000880, .force 13 49 (.force 12 14 (.force 3 9 (.force 28 19 (.fork 60 41 44))))),
    (0x200000000001200, .force 19 28 (.force 49 13 (.force 7 52 (.force 3 11 (.force 51 35 (.force 39 27 (.fork 23 20 55))))))),
    (0x200e000004006000, .force 7 52 (.force 3 11 (.force 9 12 (.fork 41 57 60))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1028006304000_800400840b040,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1028006304000_4800400840b000,
     True.intro⟩

public theorem win_2102808011_b000000701000 : Winning 26 0x2102808011 0xb000000701000 :=
  nodePacked 50 1 false
    [(0x3bf070ce780e6302, .force 5 10 (.force 47 42 (.force 63 31 (.force 3 43 (.fork 7 6 11))))),
    (0x800000cc, .force 10 5 (.force 42 47 (.force 26 58 (.force 24 27 (.force 8 59 (.force 56 40 (.fork 11 9 41))))))),
    (0x420, .force 47 42 (.force 63 31 (.force 43 3 (.force 35 39 (.force 33 34 (.force 41 45 (.force 38 44 (.force 26 14 (.force 11 56 (.fork 27 24 59)))))))))),
    (0x8000000000000800, .force 10 5 (.force 42 47 (.force 59 8 (.force 58 26 (.force 54 62 (.force 57 56 (.force 41 9 (.force 33 45 (.force 35 34 (.force 40 43 (.fork 44 36 38))))))))))),
    (0x4400030004010000, .force 5 10 (.force 7 6 (.force 3 11 (.force 63 43 (.fork 47 31 42))))),
    (0x80000000000, .force 10 5 (.force 42 47 (.force 8 59 (.force 11 9 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))),
    (0x800000000000, .force 5 10 (.force 7 6 (.force 3 11 (.force 2 1 (.force 34 18 (.force 33 35 (.force 43 63 (.force 41 45 (.force 9 57 (.force 42 40 (.force 39 55 (.force 59 8 (.fork 38 36 46)))))))))))))]
    [24, 36, 42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004004182808_8008000e0d000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004004182808_8000008e0d000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004004182808_8020000e0d000,
     True.intro⟩

public theorem win_2104608002_9020000030021 : Winning 26 0x2104608002 0x9020000030021 :=
  nodePacked 34 2 false
    [(0x4000000040000004, .force 7 52 (.force 3 11 (.force 47 42 (.force 63 31 (.fork 23 20 43))))),
    (0xbff079dabb987fd8, .force 18 30 (.force 42 47 (.fork 2 50 62))),
    (0x840000000000, .force 20 23 (.force 52 7 (.force 4 36 (.force 18 30 (.force 50 2 (.fork 38 14 55))))))]
    [18, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2504608002_9020000070021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2504608002_b020000030021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2504608002_d020000030021,
     True.intro⟩

public theorem win_2104608002_9020400010021 : Winning 26 0x2104608002 0x9020400010021 :=
  nodePacked 17 2 false
    [(0xfff4fdd899985fdc, .force 49 33 (.force 18 30 (.fork 25 13 29))),
    (0x262042000, .force 7 52 (.force 3 11 (.force 23 20 (.force 47 42 (.fork 63 31 43)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104628002_b020400010021,
     True.intro⟩

public theorem win_2104608002_9060000010021 : Winning 26 0x2104608002 0x9060000010021 :=
  nodePacked 25 2 false
    [(0xfff0f0dcd99c5fdc, .force 17 29 (.fork 49 13 33)),
    (0x20000000, .force 7 52 (.force 18 30 (.force 23 20 (.force 39 55 (.force 49 13 (.force 33 17 (.force 34 35 (.force 50 2 (.fork 38 14 36))))))))),
    (0x200000000, .force 7 52 (.force 3 11 (.force 17 29 (.force 20 23 (.force 28 19 (.force 30 18 (.force 60 45 (.force 12 44 (.fork 13 14 49))))))))),
    (0x4000000000000, .force 49 13 (.fork 17 29 33))]
    [13, 17, 40, 43, 49] (by decide +kernel)
    ⟨moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106648002_9060040012021),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106608002_9060000030021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106608002_9070000010021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106608002_90e0000010021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106608002_b060000010021,
     True.intro⟩

public theorem win_2104608002_b020000010021 : Winning 26 0x2104608002 0xb020000010021 :=
  nodePacked 50 2 false
    [(0x4000840040040004, .force 20 23 (.force 38 14 (.force 36 39 (.fork 4 52 55)))),
    (0xbff079dabb987fd8, .force 18 30 (.force 42 47 (.fork 2 34 62)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002004602804_4000004d0c8,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002004602804_4000004d288,
     True.intro⟩

public theorem win_2104608002_d020000010021 : Winning 26 0x2104608002 0xd020000010021 :=
  nodePacked 49 2 false
    [(0xfff0fddc99985fdc, .force 17 33 (.force 18 30 (.fork 25 13 29))),
    (0x262042000, .force 7 52 (.force 3 11 (.force 23 20 (.force 47 42 (.fork 63 31 43)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002004604804_4000004b0c8,
     True.intro⟩

public theorem win_21062a0000_9000028018001 : Winning 26 0x21062a0000 0x9000028018001 :=
  nodePacked 39 1 false
    [(0x2000ac0e0000760e, .force 5 53 (.force 22 28 (.force 7 52 (.fork 23 20 55)))),
    (0xdff45350d1d409d0, .force 49 13 (.force 33 1 (.force 35 34 (.fork 47 42 43))))]
    [5, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5806450000_9000041081048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5806450000_d000041081008,
     True.intro⟩

public theorem win_21062a0000_9008028010001 : Winning 26 0x21062a0000 0x9008028010001 :=
  nodePacked 15 1 false
    [(0x2220020200002022, .force 22 28 (.force 7 52 (.force 3 11 (.force 30 18 (.force 47 42 (.force 63 31 (.fork 23 20 43))))))),
    (0xddd4dd5cd1d05fd4, .force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57)))),
    (0x200000040008, .force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21062a8000_b008028010001,
     True.intro⟩

public theorem win_21062a0000_b000028010001 : Winning 26 0x21062a0000 0xb000028010001 :=
  nodePacked 50 1 false
    [(0xbff07b5a00807ffa, .force 42 47 (.force 22 28 (.force 2 62 (.fork 18 30 34)))),
    (0x40008404c1140004, .force 53 5 (.force 38 14 (.force 55 4 (.force 52 54 (.fork 22 7 28))))),
    (0x10400000, .force 42 47 (.force 58 10 (.force 54 62 (.force 38 14 (.force 55 4 (.fork 53 5 52))))))]
    [15, 39] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6002204122_2800000002b011,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6002204122_2000040002b011,
     True.intro⟩

public theorem win_2106380000_9000010430001 : Winning 26 0x2106380000 0x9000010430001 :=
  nodePacked 34 1 false
    [(0x77600b0ae984ffee, .force 42 47 (.force 38 46 (.force 4 55 (.fork 36 39 52)))),
    (0x8894d4d000000010, .force 49 13 (.force 33 35 (.force 53 5 (.force 41 45 (.fork 61 1 57))))),
    (0x200000000000, .force 35 33 (.force 42 47 (.force 38 46 (.force 44 41 (.fork 36 39 40)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506380000_b000010430001,
     True.intro⟩

public theorem win_2106380000_9000018018001 : Winning 26 0x2106380000 0x9000018018001 :=
  nodePacked 39 1 false
    [(0x7bc0ff0ae1047f4e, .force 5 53 (.force 22 23 (.force 36 38 (.fork 52 4 7)))),
    (0x5400c00090, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x8434000000000000, .force 49 13 (.force 23 22 (.force 38 36 (.fork 55 4 7))))]
    [5, 17, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5806c10000_9000081081048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5806c10000_90000810c1008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5806c10000_d000081081008,
     True.intro⟩

public theorem win_2106380000_9000018030001 : Winning 26 0x2106380000 0x9000018030001 :=
  nodePacked 34 1 false
    [(0xbff07b5aa1007ffa, .force 22 23 (.force 42 47 (.force 2 62 (.fork 18 30 50)))),
    (0x4004840040c40004, .force 49 13 (.force 33 35 (.force 41 45 (.force 57 9 (.fork 53 5 61)))))]
    [15, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506380000_9000018038001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506380000_9008018030001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2506380000_b000018030001,
     True.intro⟩

public theorem win_2106380000_9008018010001 : Winning 26 0x2106380000 0x9008018010001 :=
  nodePacked 15 1 false
    [(0x20002202e004200a, .force 22 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0xddd4dd5801c05fd4, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x220000400000020, .force 17 29 (.force 22 23 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106388000_9008018030001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106388000_b008018010001,
     True.intro⟩

public theorem win_2106380000_b000010410001 : Winning 26 0x2106380000 0xb000010410001 :=
  nodePacked 50 1 false
    [(0x7760ff0ae984bfee, .force 38 14 (.force 4 55 (.fork 36 39 52))),
    (0x10005400004010, .force 17 29 (.force 24 27 (.force 42 47 (.force 8 59 (.force 10 58 (.force 11 9 (.fork 56 40 41))))))),
    (0x8800008000000000, .force 17 29 (.force 38 14 (.force 53 5 (.force 55 4 (.force 54 52 (.force 42 47 (.fork 58 10 62))))))),
    (0x80000000000000, .force 17 29 (.force 38 14 (.force 36 39 (.force 42 47 (.force 34 46 (.force 35 33 (.fork 44 40 41)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002304180_1000000040b031,
     True.intro⟩

public theorem win_2106380000_b000018010001 : Winning 26 0x2106380000 0xb000018010001 :=
  nodePacked 50 1 false
    [(0x7760ff0ae1c43fee, .force 38 14 (.force 4 55 (.fork 36 39 52))),
    (0x8890005400004010, .force 17 29 (.force 22 23 (.force 42 47 (.force 58 10 (.fork 62 2 54)))))]
    [15, 17, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002304180_1800800000b011,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002304180_1000800000b031,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002304180_1000800800b011,
     True.intro⟩

public theorem win_2180401018_1040004210081 : Winning 26 0x2180401018 0x1040004210081 :=
  nodePacked 63 1 false
    [(0x2bfea99a0b9eab66, .force 29 46 (.force 28 30 (.fork 60 41 44))),
    (0x4000004450004000, .force 47 15 (.force 46 29 (.force 45 44 (.fork 41 33 60)))),
    (0x1000520020000000, .force 6 9 (.force 38 54 (.force 39 36 (.force 47 15 (.fork 43 23 35)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2422408041_8088444000001020,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2422408041_8808444000001020,
     True.intro⟩

public theorem win_2182420008_10004000d0005 : Winning 26 0x2182420008 0x10004000d0005 :=
  nodePacked 50 1 false
    [(0x1002220200002222, .force 21 29 (.force 47 42 (.force 15 63 (.fork 7 11 52)))),
    (0xeff8ddd87db0ddd0, .force 49 13 (.force 33 1 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182420008_50000000d0005 : Winning 26 0x2182420008 0x50000000d0005 :=
  nodePacked 34 1 false
    [(0xa00002002, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0xfff8ffd07db0dff0, .force 49 13 (.fork 33 1 35))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2582420008_70000000d0005,
     True.intro⟩

public theorem win_2182420008_b000800090001 : Winning 26 0x2182420008 0xb000800090001 :=
  nodePacked 50 1 false
    [(0x6ee07bd67db47776, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x110000000000880, .force 21 29 (.force 23 20 (.force 63 43 (.fork 47 15 42)))),
    (0x9000840000008000, .force 52 7 (.force 21 29 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182421000_10000000d0109 : Winning 26 0x2182421000 0x10000000d0109 :=
  nodePacked 33 1 false
    [(0x4000002004, .force 1 49 (.force 21 29 (.fork 41 45 61))),
    (0xfff4ff9c7db0cef0, .force 51 38 (.fork 49 1 13)),
    (0xa000000000000, .force 35 34 (.force 29 21 (.force 47 42 (.fork 63 15 46))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2382421000_10000000d010b,
     True.intro⟩

public theorem win_2182421000_10002000d0101 : Winning 26 0x2182421000 0x10002000d0101 :=
  nodePacked 3 1 false
    [(0xedfefddc7db0ecb6, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 29 21 (.force 47 42 (.fork 63 15 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182421000_10010000d0009 : Winning 26 0x2182421000 0x10010000d0009 :=
  nodePacked 33 1 false
    [(0x4000002004, .force 1 49 (.force 21 29 (.fork 41 45 61))),
    (0xfff4ff8c7db0cff0, .force 51 38 (.fork 49 1 13)),
    (0xa000000000000, .force 35 34 (.force 29 21 (.force 47 42 (.fork 63 15 46))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2382421000_10010000d000b,
     True.intro⟩

public theorem win_2182421000_10012000d0001 : Winning 26 0x2182421000 0x10012000d0001 :=
  nodePacked 3 1 false
    [(0xedfefdcc7db0edb6, .force 9 6 (.fork 41 57 60)),
    (0x1200020000000240, .force 29 21 (.force 47 42 (.fork 63 15 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182421000_9400020090001 : Winning 26 0x2182421000 0x9400020090001 :=
  nodePacked 3 1 false
    [(0x6ee03bde5db46776, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x9114840000008880, .force 49 13 (.force 9 6 (.force 33 1 (.fork 41 45 57))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182421008_b400020090001,
     True.intro⟩

public theorem win_2182440008_10004000b0005 : Winning 26 0x2182440008 0x10004000b0005 :=
  nodePacked 51 1 false
    [(0xedb6fd9a7db0efb2, .force 60 41 (.force 54 57 (.fork 38 6 12))),
    (0x240024000001040, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x1000000000000000, .force 26 30 (.force 27 24 (.force 15 39 (.fork 47 42 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2182440008_10004200b0001 : Winning 26 0x2182440008 0x10004200b0001 :=
  nodePacked 51 1 false
    [(0xedb6fd9a5db0efb6, .force 60 41 (.force 54 57 (.fork 38 6 12))),
    (0x240024000001040, .force 7 52 (.force 15 11 (.fork 47 42 63))),
    (0x1000000000000000, .force 26 30 (.force 27 24 (.force 15 39 (.fork 47 42 63))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
