module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_7d_8a282 : Winning 27 0x7d 0x8a282 :=
  nodePacked 22 8 false
    [(0xed0ffc3ffd070d00, .force 38 54 (.force 21 55 (.force 60 41 (.fork 20 23 40)))),
    (0x12b0038002b01000, .force 14 10 (.force 38 54 (.force 26 50 (.force 62 42 (.fork 30 18 46))))),
    (0x40004000004000, .force 12 8 (.force 41 60 (.force 42 62 (.force 63 21 (.fork 43 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7d_8000000a282 : Winning 27 0x7d 0x8000000a282 :=
  nodePacked 38 8 false
    [(0x3b3bf3bfff9f0d00, .force 22 54 (.force 42 62 (.fork 21 55 63))),
    (0x40000000401000, .force 14 10 (.force 21 55 (.force 42 63 (.force 50 26 (.fork 34 18 46))))),
    (0xc484040000204000, .force 12 8 (.force 25 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_bd_1020000000642 : Winning 27 0xbd 0x1020000000642 :=
  nodePacked 21 8 false
    [(0x400100, .force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0x7030002000000800, .force 8 12 (.force 55 38 (.force 63 42 (.fork 23 39 43)))),
    (0x9cef9dffd9ff000, .force 42 63 (.force 22 62 (.fork 37 52 53))),
    (0x8400040000000000, .force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000bd_1020002000642,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000bd_201020000000642,
     True.intro⟩

public theorem win_109d_1000004000004142 : Winning 27 0x109d 0x1000004000004142 :=
  nodePacked 22 5 false
    [(0xeea3b9ebbbe2620, .force 37 52 (.force 42 62 (.force 32 47 (.force 48 16 (.fork 15 11 26))))),
    (0xe000400040008800, .force 52 37 (.force 36 20 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))),
    (0x111002100010000, .force 15 11 (.force 42 62 (.force 63 21 (.force 23 43 (.force 31 47 (.force 39 55 (.fork 27 19 51))))))),
    (0x840000000000, .force 52 37 (.force 36 20 (.force 48 24 (.force 18 33 (.force 34 50 (.force 26 30 (.force 17 51 (.fork 16 19 32))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20809b_8000002002002824,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20809b_8002002000002824,
     True.intro⟩

public theorem win_112d_1000000000c52 : Winning 27 0x112d 0x1000000000c52 :=
  nodePacked 42 7 false
    [(0xa7fee1ffe5b7e280, .force 25 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))),
    (0x80018001a080000, .force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))),
    (0x5000020000400000, .force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1169_1000000000e14 : Winning 27 0x1169 0x1000000000e14 :=
  nodePacked 25 1 false
    [(0xedb0edbfedb7e082, .force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))),
    (0x1246120010480000, .force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51)))),
    (0x4000000000, .force 42 59 (.force 21 63 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x8000000000000, .force 42 59 (.force 63 21 (.force 46 29 (.force 43 23 (.force 41 40 (.force 22 60 (.fork 38 34 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1169_8000000000000e14 : Winning 27 0x1169 0x8000000000000e14 :=
  nodePacked 60 1 false
    [(0x6efeeeeeeeeee082, .force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))),
    (0x1011101110000, .force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54)))),
    (0x100010000000, .force 40 20 (.force 22 41 (.force 38 54 (.force 25 51 (.force 24 56 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))),
    (0x100000000000000, .force 41 22 (.force 44 28 (.force 38 35 (.force 40 20 (.force 25 51 (.fork 42 43 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11c9_20000400e10 : Winning 27 0x11c9 0x20000400e10 :=
  nodePacked 25 1 false
    [(0x7677b1bbd19fe026, .force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))),
    (0x200000, .force 59 42 (.force 51 38 (.force 55 63 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))))),
    (0x88000c0028000000, .force 2 1 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))),
    (0x400000000, .force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38)))))))),
    (0x4000000000, .force 1 2 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x80400000000000, .force 42 59 (.force 21 63 (.force 51 38 (.fork 17 29 34))))]
    [26, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209c11_20044001e0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209c11_80000020040001e0,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209c11_100020040001e0,
     True.intro⟩

public theorem win_11c9_8000000404230 : Winning 27 0x11c9 0x8000000404230 :=
  nodePacked 48 1 false
    [(0xeee6feeeeeae8c04, .force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60)))),
    (0x100000100012000, .force 1 2 (.force 24 36 (.force 15 11 (.force 33 18 (.force 26 37 (.force 25 27 (.force 17 49 (.force 21 29 (.fork 42 59 63))))))))),
    (0x1010011011100000, .force 32 16 (.force 15 11 (.force 37 26 (.force 42 47 (.force 1 2 (.force 25 59 (.force 49 13 (.fork 33 17 18))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a780000_80200b0840000,
     True.intro⟩

public theorem win_148b_420a24 : Winning 27 0x148b 0x420a24 :=
  nodePacked 42 4 false
    [(0x88848402a000110, .force 26 58 (.force 21 63 (.force 41 61 (.force 16 31 (.force 48 32 (.force 33 18 (.fork 37 15 45))))))),
    (0x7773b3bbd599e040, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8004000400040000, .force 8 4 (.force 26 58 (.force 25 59 (.force 27 24 (.force 51 38 (.force 15 39 (.force 13 14 (.fork 37 48 49)))))))),
    (0x200000, .force 8 4 (.force 26 58 (.force 25 59 (.force 38 51 (.force 46 34 (.force 27 24 (.force 63 29 (.force 23 43 (.force 31 19 (.force 15 47 (.fork 14 13 50)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_148d_40000400862 : Winning 27 0x148d 0x40000400862 :=
  nodePacked 48 4 false
    [(0xffb0fbb8ffb0c110, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.force 34 50 (.force 17 51 (.fork 16 19 28))))))))]
    [9, 13, 16, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_80000b1080001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_80000e1080001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_280000a1080001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_80000a1080009,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_80008a1080001,
     True.intro⟩

public theorem win_148d_40000400a22 : Winning 27 0x148d 0x40000400a22 :=
  nodePacked 13 4 false
    [(0xfffffbffffbf0110, .fork 14 6 15)]
    [6, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_348d_40000400a62,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_348d_40000404a22,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_348d_40000408a22,
     True.intro⟩

public theorem win_148d_40000404822 : Winning 27 0x148d 0x40000404822 :=
  nodePacked 48 4 false
    [(0xfff0fbb8fbb08150, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x100002000, .force 9 6 (.force 8 4 (.force 18 33 (.force 34 50 (.force 24 36 (.force 40 56 (.force 20 60 (.force 17 51 (.fork 16 19 28))))))))),
    (0xe0046040e0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))]
    [9, 16] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_80000b1040001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a630000_280000a1040001,
     True.intro⟩

public theorem win_902d_8008000000004442 : Winning 27 0x902d 0x8008000000004442 :=
  nodePacked 60 4 false
    [(0x10111111100110, .force 45 30 (.force 41 22 (.force 37 33 (.force 11 7 (.fork 26 48 56))))),
    (0x6666eeeeeeef2a80, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x101000000000000, .force 22 41 (.force 42 62 (.force 8 4 (.force 28 44 (.fork 25 19 59)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007680000_44418110000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007680000_444018110000,
     True.intro⟩

public theorem win_1102b_20000100200a04 : Winning 27 0x1102b 0x20000100200a04 :=
  nodePacked 51 4 false
    [(0xffd7fff0ffd0e0d0, .force 19 35 (.fork 17 18 34)),
    (0x60100, .force 10 15 (.force 25 38 (.force 19 35 (.force 28 22 (.force 20 24 (.fork 60 40 44)))))),
    (0x400, .force 8 4 (.force 19 35 (.fork 17 18 34))),
    (0xe00080000, .force 38 25 (.force 8 4 (.force 15 10 (.force 39 27 (.force 37 36 (.force 14 13 (.fork 26 48 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11449_4100200304 : Winning 27 0x11449 0x4100200304 :=
  nodePacked 60 1 false
    [(0xee7feeaeeecee8a2, .force 20 40 (.fork 28 24 44)),
    (0x100011011100000, .force 22 41 (.force 15 5 (.force 30 45 (.force 26 18 (.force 7 11 (.fork 37 48 52)))))),
    (0x100000000000, .force 5 15 (.force 4 7 (.force 20 40 (.force 36 52 (.fork 24 28 48)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a02002_8002000020121020,
     transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a02002_8002400000121020,
     True.intro⟩

public theorem win_11449_4100200310 : Winning 27 0x11449 0x4100200310 :=
  nodePacked 55 1 false
    [(0x2, .force 14 2 (.fork 15 5 13)),
    (0x4004, .force 15 5 (.force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.fork 17 18 34)))))),
    (0xff7fffbeffdea8a0, .fork 2 1 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_11449_4100204300 : Winning 27 0x11449 0x4100204300 :=
  nodePacked 60 1 false
    [(0xee7beeaeeacea8a6, .force 20 40 (.fork 28 24 44)),
    (0x100011011100000, .force 22 41 (.force 15 5 (.force 30 45 (.force 26 18 (.force 42 58 (.fork 2 1 62)))))),
    (0x100000000000, .force 5 15 (.force 4 7 (.force 20 40 (.force 36 52 (.fork 24 28 48)))))]
    [4, 26, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a02002_8002000020121200,
     transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a02002_8002000000121208,
     transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a02002_8002000000121240,
     transportedSparse sym180 (by decide +kernel) (by decide +kernel) win_2006a02002_8002400000121200,
     True.intro⟩

public theorem win_11449_80004100200300 : Winning 27 0x11449 0x80004100200300 :=
  nodePacked 4 1 false
    [(0x4006, .fork 5 7 15),
    (0xff7fffbeffdea8a0, .fork 2 1 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_13089_12002002480000 : Winning 27 0x13089 0x12002002480000 :=
  nodePacked 28 1 false
    [(0xffedffdfedb60776, .fork 15 11 14),
    (0xc800, .force 60 44 (.fork 20 24 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900b_2000020100200024 : Winning 27 0x1900b 0x2000020100200024 :=
  nodePacked 37 4 false
    [(0xdef8fdd8999807d0, .force 48 26 (.force 33 18 (.force 49 17 (.fork 13 14 25)))),
    (0x101000004000800, .force 13 14 (.force 49 25 (.force 17 33 (.force 19 18 (.fork 51 34 35))))),
    (0x6000662466000, .force 8 4 (.force 48 26 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1900d_40100404402 : Winning 27 0x1900d 0x40100404402 :=
  nodePacked 26 4 false
    [(0x8420000080200370, .force 11 7 (.force 41 56 (.force 37 48 (.force 45 33 (.force 60 30 (.force 28 44 (.fork 20 24 40))))))),
    (0x1000000000880, .force 4 8 (.force 9 6 (.force 21 31 (.force 38 55 (.force 25 51 (.force 24 27 (.force 28 20 (.force 41 57 (.fork 44 35 60))))))))),
    (0x7bdefbde7b9e2000, .force 37 48 (.force 7 11 (.force 21 31 (.force 5 53 (.fork 6 4 9)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208900b_24800202204,
     True.intro⟩

public theorem win_1900d_1040000404082 : Winning 27 0x1900d 0x1040000404082 :=
  nodePacked 51 4 false
    [(0xffe6fbd3ffb02f70, .force 19 35 (.fork 17 18 34)),
    (0x400020000, .force 6 9 (.force 5 10 (.force 38 25 (.force 39 27 (.force 37 36 (.force 21 53 (.fork 4 8 55))))))),
    (0x8000c0000, .force 27 39 (.force 25 38 (.force 26 24 (.force 21 31 (.fork 17 29 34)))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006620200_1008020020140001,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006620200_8030020140001,
     True.intro⟩

public theorem win_19083_2000020084200800 : Winning 27 0x19083 0x2000020084200800 :=
  nodePacked 56 2 false
    [(0xdefbfdbf7bde015c, .force 13 14 (.fork 5 9 10)),
    (0x4004000006620, .force 48 32 (.force 24 36 (.fork 8 4 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_19085_1040000404012 : Winning 27 0x19085 0x1040000404012 :=
  nodePacked 51 3 false
    [(0x8000c0808, .force 27 39 (.force 25 38 (.force 26 24 (.force 21 31 (.fork 17 29 34))))),
    (0xfff6fbf3ffb02760, .force 3 11 (.force 19 35 (.fork 17 18 34))),
    (0x400020000, .force 39 27 (.force 23 55 (.force 3 11 (.force 43 63 (.fork 35 19 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19085_1040000404022 : Winning 27 0x19085 0x1040000404022 :=
  nodePacked 51 3 false
    [(0xc00060808, .force 4 8 (.force 39 27 (.force 55 23 (.fork 38 21 25)))),
    (0xfff6fbf3ffb00550, .force 3 11 (.force 19 35 (.fork 17 18 34))),
    (0x80000, .force 27 39 (.force 25 38 (.force 26 24 (.force 21 31 (.fork 17 29 34)))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006520040_1000004081880001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006520040_1000004009880001,
     True.intro⟩

public theorem win_19488_1000100000861 : Winning 27 0x19488 0x1000100000861 :=
  nodePacked 51 1 false
    [(0x77767776f7766316, .force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))),
    (0x800080000, .force 14 13 (.force 38 25 (.force 26 50 (.force 21 31 (.force 55 4 (.fork 39 23 27)))))),
    (0x8880888008800000, .force 25 38 (.force 13 14 (.force 37 49 (.force 22 52 (.fork 19 28 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19805_100020084200002 : Winning 27 0x19805 0x100020084200002 :=
  nodePacked 61 3 false
    [(0xdefffdff7bde0198, .force 14 13 (.fork 10 5 6)),
    (0x6660, .force 3 7 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19828_1000100000681 : Winning 27 0x19828 0x1000100000681 :=
  nodePacked 51 1 false
    [(0x7776f77077766156, .force 19 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))),
    (0x800080000, .force 14 13 (.force 38 25 (.force 26 50 (.force 39 27 (.force 37 36 (.fork 21 31 53)))))),
    (0x8880088688800000, .force 14 13 (.force 38 25 (.force 26 50 (.force 35 19 (.fork 41 44 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2050b_100004000200214 : Winning 27 0x2050b 0x100004000200214 :=
  nodePacked 55 5 false
    [(0xfe74ffb0fdd8e8e0, .force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))),
    (0x3000b02051000, .force 15 5 (.force 7 11 (.force 39 23 (.fork 51 27 34)))),
    (0x400000000, .force 33 49 (.force 15 5 (.force 7 11 (.force 39 23 (.force 18 48 (.force 19 16 (.fork 51 27 35))))))),
    (0x8000000000000, .force 33 49 (.force 48 18 (.force 15 5 (.force 7 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2050b_180000000200214 : Winning 27 0x2050b 0x180000000200214 :=
  nodePacked 38 5 false
    [(0xee64ffb1ffd0f8e0, .force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x1013000a00090000, .force 15 5 (.force 7 11 (.force 51 34 (.force 27 39 (.force 25 12 (.force 42 59 (.fork 26 24 58))))))),
    (0x40000, .force 33 49 (.force 34 51 (.force 35 32 (.force 42 46 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))),
    (0x400000000, .force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 12 (.force 42 59 (.force 22 28 (.fork 26 30 58)))))))),
    (0x8000000000000, .force 15 5 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21189_80008400a10 : Winning 27 0x21189 0x80008400a10 :=
  nodePacked 59 1 false
    [(0xf7f7f3bbf5bde466, .force 51 34 (.fork 25 38 42)),
    (0x44002000000, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x8000400000000, .force 1 2 (.force 42 25 (.force 21 63 (.force 41 61 (.force 33 49 (.force 37 45 (.force 32 47 (.fork 48 16 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21189_800000008400a10 : Winning 27 0x21189 0x800000008400a10 :=
  nodePacked 43 1 false
    [(0x77ffb3ff5505e466, .force 63 23 (.force 29 46 (.fork 21 25 42))),
    (0x80180000, .force 51 34 (.force 25 38 (.force 21 29 (.fork 63 23 42)))),
    (0x8000440022a00000, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21189_800080000400a10 : Winning 27 0x21189 0x800080000400a10 :=
  nodePacked 27 1 false
    [(0xf777f73377156466, .force 51 34 (.force 39 15 (.force 23 55 (.fork 19 31 35)))),
    (0x8800c880a88000, .force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 23 31 (.force 39 55 (.fork 51 15 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2801b_20240184 : Winning 27 0x2801b 0x20240184 :=
  nodePacked 12 5 false
    [(0x6660, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0xfffbfffbdfd90800, .force 5 10 (.fork 9 6 13)),
    (0x4000000000000, .force 34 51 (.force 5 10 (.fork 9 6 13)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2901b_420240184,
     True.intro⟩

public theorem win_2801b_220200184 : Winning 27 0x2801b 0x220200184 :=
  nodePacked 12 5 false
    [(0x660, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0xfffffffddfdd0800, .force 5 10 (.fork 9 6 13)),
    (0x6000, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2801b_420200184 : Winning 27 0x2801b 0x420200184 :=
  nodePacked 12 5 false
    [(0x6660, .force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 22 28 (.force 27 39 (.fork 26 24 30)))))))),
    (0xfffbfffbdfd90800, .force 5 10 (.fork 9 6 13))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2901b_420240184,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2901b_4000420200184,
     True.intro⟩

public theorem win_2801b_420240104 : Winning 27 0x2801b 0x420240104 :=
  nodePacked 50 5 false
    [(0x620, .force 49 33 (.force 51 48 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0x8c0, .force 49 33 (.force 48 51 (.force 37 26 (.force 13 25 (.fork 5 9 10))))),
    (0xfffbfffbdfd97000, .force 7 11 (.fork 5 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2801b_4000420200104 : Winning 27 0x2801b 0x4000420200104 :=
  nodePacked 18 5 false
    [(0xfff8fff9dfd97ee0, .fork 33 48 49),
    (0x3000200000000, .force 7 11 (.fork 5 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_2801d_402200442 : Winning 27 0x2801d 0x402200442 :=
  nodePacked 41 5 false
    [(0xeeeeddd0b99d7320, .force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))),
    (0x202044000880, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.fork 16 19 32)))))),
    (0x1000000000400000, .force 11 7 (.force 12 8 (.force 14 13 (.force 26 56 (.force 38 50 (.force 35 44 (.force 19 51 (.force 18 16 (.fork 48 33 37))))))))),
    (0x111000b00000000, .force 12 8 (.force 13 14 (.force 60 22 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2801d_8000002200442 : Winning 27 0x2801d 0x8000002200442 :=
  nodePacked 41 5 false
    [(0x200041000d2020, .force 12 8 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x2002004000880, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.fork 16 19 32)))))),
    (0xfec4fd9cf9904300, .force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 16 19 32))))),
    (0x400000, .force 11 7 (.force 12 8 (.force 13 14 (.force 26 56 (.force 37 48 (.force 45 33 (.force 29 61 (.force 46 63 (.force 44 47 (.fork 60 28 30)))))))))),
    (0x111000200000000, .force 12 8 (.force 13 14 (.force 60 22 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020180d_1022000008442,
     True.intro⟩

public theorem win_28039_20002002202400 : Winning 27 0x28039 0x20002002202400 :=
  nodePacked 49 1 false
    [(0xffddffdffddd5306, .fork 7 6 11),
    (0x8c0, .fork 1 2 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_28039_22002002200400 : Winning 27 0x28039 0x22002002200400 :=
  nodePacked 13 1 false
    [(0x206, .fork 12 8 14),
    (0xddddffdffddd59c0, .fork 1 2 9)]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a039_222002002200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a039_2022002002200400,
     True.intro⟩

public theorem win_280d8_8000400001821 : Winning 27 0x280d8 0x8000400001821 :=
  nodePacked 38 1 false
    [(0xeea2dd99bbb96702, .force 22 54 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52))))),
    (0x105222244040004, .force 21 55 (.force 25 29 (.force 22 54 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 19 27 28))))))),
    (0x10000000000000, .force 55 21 (.force 39 23 (.force 37 36 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 54 60))))))),
    (0x40000000000000, .force 55 21 (.force 39 23 (.force 37 36 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x1000000000000000, .force 55 21 (.force 39 23 (.force 37 36 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 54)))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001d01_1040000048218,
     True.intro⟩

public theorem win_29281_22200c40 : Winning 27 0x29281 0x22200c40 :=
  nodePacked 2 1 false
    [(0xa, .force 4 8 (.force 14 13 (.force 34 51 (.force 50 18 (.force 38 26 (.force 42 46 (.force 22 62 (.force 37 52 (.force 36 39 (.force 32 47 (.fork 48 16 24))))))))))),
    (0xffffffffdddd0110, .force 1 3 (.fork 13 5 14)),
    (0x6020, .force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.fork 3 1 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29848_8000400000381 : Winning 27 0x29848 0x8000400000381 :=
  nodePacked 60 1 false
    [(0xeef6ddd0bbb96436, .force 45 30 (.force 41 22 (.force 37 33 (.fork 26 48 56)))),
    (0x101022b04440000, .force 13 14 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0x200040000000, .force 14 13 (.force 41 22 (.force 26 56 (.force 44 28 (.fork 38 35 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a019_2002002200420 : Winning 27 0x2a019 0x2002002200420 :=
  nodePacked 53 1 false
    [(0xffddffdffddd0ac6, .fork 12 8 14),
    (0x5100, .force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a019_22002002200400 : Winning 27 0x2a019 0x22002002200400 :=
  nodePacked 5 1 false
    [(0x206, .fork 12 8 14),
    (0xddddffdffddd59c0, .fork 1 2 9)]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a039_222002002200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a039_2022002002200400,
     True.intro⟩

public theorem win_2b009_422204040 : Winning 27 0x2b009 0x422204040 :=
  nodePacked 48 1 false
    [(0x2000020000000006, .force 10 5 (.force 16 32 (.fork 18 19 33))),
    (0xdffefdf0ddd00fb0, .force 2 1 (.force 16 32 (.fork 18 19 33))),
    (0xb000d0000, .force 24 36 (.force 26 37 (.force 5 10 (.force 2 1 (.force 8 4 (.force 11 7 (.fork 56 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b00c_2000200404202 : Winning 27 0x2b00c 0x2000200404202 :=
  nodePacked 25 0 false
    [(0xffd0dfd0d0d0df1, .force 29 21 (.force 63 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))),
    (0xf000f200f0b00000, .force 7 11 (.force 51 38 (.force 27 39 (.force 26 24 (.force 34 0 (.force 18 50 (.fork 19 16 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b808_22204082 : Winning 27 0x2b808 0x22204082 :=
  nodePacked 41 0 false
    [(0xeeeedddd999d0775, .force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))),
    (0x200400000, .force 9 6 (.force 10 8 (.force 26 56 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.fork 43 23 40)))))))),
    (0x111002004000000, .force 6 9 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 34 0 (.force 27 39 (.force 43 59 (.fork 42 40 46))))))))),
    (0x1000200040000000, .force 26 56 (.force 48 37 (.force 18 33 (.force 19 16 (.force 51 35 (.force 50 49 (.fork 34 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_33009_40102240100 : Winning 27 0x33009 0x40102240100 :=
  nodePacked 59 1 false
    [(0x266, .force 15 14 (.force 11 7 (.force 27 43 (.fork 51 34 39)))),
    (0xf7ff7bdefdd8cc90, .force 9 6 (.fork 1 2 5))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206c00c00_8401000000048108,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206c00c00_421000000048108,
     True.intro⟩

public theorem win_33009_800000102240100 : Winning 27 0x33009 0x800000102240100 :=
  nodePacked 42 1 false
    [(0x266, .force 34 51 (.force 46 38 (.force 14 15 (.force 63 29 (.force 43 23 (.force 41 40 (.force 62 30 (.fork 60 22 61)))))))),
    (0xf7fffbfefdd8cc90, .force 9 6 (.fork 1 2 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_38109_40102040810 : Winning 27 0x38109 0x40102040810 :=
  nodePacked 37 1 false
    [(0xffdefbde79d872c6, .force 5 10 (.force 26 48 (.fork 21 31 53))),
    (0x20000080200020, .force 1 2 (.force 48 26 (.force 49 33 (.fork 51 34 50)))),
    (0x400, .force 26 48 (.force 21 31 (.force 1 2 (.force 41 61 (.fork 33 45 49))))),
    (0x1000004000000, .force 1 2 (.force 33 49 (.force 41 45 (.force 21 61 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_38109_42102000810 : Winning 27 0x38109 0x42102000810 :=
  nodePacked 47 1 false
    [(0xfff57bd2fdf056e6, .force 19 18 (.fork 51 34 35)),
    (0x40000, .force 51 34 (.force 39 27 (.fork 35 19 43))),
    (0x80000, .force 2 1 (.force 31 63 (.force 26 21 (.force 34 51 (.force 18 50 (.force 30 22 (.force 28 29 (.force 20 24 (.fork 60 40 45))))))))),
    (0x8000c00000000, .force 18 19 (.force 33 48 (.fork 1 2 49)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18800a009_842002004102,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18800a009_800842002004002,
     True.intro⟩

public theorem win_38109_840102000810 : Winning 27 0x38109 0x840102000810 :=
  nodePacked 37 1 false
    [(0xfff77bd2fdf076e6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 5 10 (.force 26 48 (.fork 21 31 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_39009_8004022200010 : Winning 27 0x39009 0x8004022200010 :=
  nodePacked 55 1 false
    [(0xff76ffbcddd06fe6, .force 48 32 (.fork 18 19 33)),
    (0x10003000c0000, .force 5 10 (.force 1 2 (.fork 13 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5d001_1004004402008 : Winning 27 0x5d001 0x1004004402008 :=
  nodePacked 60 1 false
    [(0xefbeeebfeaaa0fb6, .force 20 40 (.fork 28 24 44)),
    (0x10001100000, .force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))),
    (0x10000000, .force 30 45 (.force 20 40 (.force 5 10 (.force 4 8 (.force 52 36 (.force 46 62 (.force 29 63 (.force 17 19 (.force 25 21 (.force 51 34 (.force 7 6 (.force 54 57 (.force 39 27 (.fork 55 23 53)))))))))))))),
    (0x100000000000, .force 30 45 (.force 20 40 (.force 46 62 (.force 29 63 (.fork 28 24 31)))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002e00a00_8000020084108008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002e00a00_8000820004108008,
     True.intro⟩

public theorem win_61809_40022208100 : Winning 27 0x61809 0x40022208100 :=
  nodePacked 59 1 false
    [(0xf7fefbfcddd066f6, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 34 51 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_61809_800000022208100 : Winning 27 0x61809 0x800000022208100 :=
  nodePacked 42 1 false
    [(0x3000200000006, .force 51 34 (.fork 19 16 35)),
    (0xf7fcfbfdddd966f0, .force 1 2 (.fork 33 48 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_9100d_9000002400012 : Winning 27 0x9100d 0x9000002400012 :=
  nodePacked 50 5 false
    [(0xfff2fffbfdb0efe0, .fork 18 17 34),
    (0x20000, .force 6 9 (.force 14 10 (.force 26 38 (.force 21 31 (.force 13 15 (.force 63 42 (.force 29 46 (.force 34 18 (.force 61 45 (.force 60 62 (.force 20 40 (.fork 28 24 44))))))))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206220220_22021008003,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206220220_2022021008001,
     True.intro⟩

public theorem win_91089_10002012402000 : Winning 27 0x91089 0x10002012402000 :=
  nodePacked 49 1 false
    [(0xffe0ffd6edb6cf76, .force 51 35 (.fork 48 32 50)),
    (0xd000900000000, .force 4 8 (.fork 6 5 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_91089_12002012400000 : Winning 27 0x91089 0x12002012400000 :=
  nodePacked 13 1 false
    [(0xffedffdfedb60776, .fork 15 11 14),
    (0xc800, .force 51 35 (.fork 17 18 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_93009_2002012400080 : Winning 27 0x93009 0x2002012400080 :=
  nodePacked 52 1 false
    [(0xffe5ffd3edb0cf76, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 1 2 (.fork 9 5 6))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
