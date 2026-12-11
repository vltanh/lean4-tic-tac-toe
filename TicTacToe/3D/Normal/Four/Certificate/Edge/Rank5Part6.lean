module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_31009_4102200010 : Winning 28 0x31009 0x4102200010 :=
  nodePacked 55 1 false
    [(0xff77ffb2fdd0efe6, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 6 9 (.force 2 1 (.force 14 10 (.force 51 34 (.force 63 59 (.force 23 43 (.force 7 39 (.fork 15 11 13)))))))),
    (0x8000c00000000, .force 18 19 (.force 1 2 (.fork 33 48 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_20102200200 : Winning 28 0x31009 0x20102200200 :=
  nodePacked 57 1 false
    [(0xddf7fdf2fdd0edf4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 51 34 (.force 60 54 (.force 28 44 (.fork 20 24 40)))),
    (0x2008000c00000000, .force 1 2 (.force 18 19 (.fork 33 48 49)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104600044_41000000050009,
     True.intro⟩

public theorem win_31009_40102200100 : Winning 28 0x31009 0x40102200100 :=
  nodePacked 59 1 false
    [(0xf7f77bd2fdd0eef6, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 2 1 (.force 6 9 (.force 10 14 (.force 51 34 (.force 63 55 (.force 43 23 (.force 27 11 (.fork 15 5 39)))))))),
    (0x8000c00000000, .force 18 19 (.force 33 48 (.fork 1 2 49)))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206400c00_8401000000048008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206400c00_421000000048008,
     True.intro⟩

public theorem win_31009_20000102200020 : Winning 28 0x31009 0x20000102200020 :=
  nodePacked 37 1 false
    [(0xffd7ffd2fdd0efd6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 1 2 (.force 8 4 (.force 33 49 (.force 41 45 (.force 60 22 (.force 28 44 (.fork 20 24 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_80000102200010 : Winning 28 0x31009 0x80000102200010 :=
  nodePacked 38 1 false
    [(0xff77ffb2fdd0efe6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 22 54 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_100000180880000 : Winning 28 0x31009 0x100000180880000 :=
  nodePacked 27 1 false
    [(0xee66, .force 51 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x110, .force 2 1 (.force 6 9 (.force 10 14 (.force 51 34 (.fork 15 5 39))))),
    (0xfefffffe77740080, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_100000188080000 : Winning 28 0x31009 0x100000188080000 :=
  nodePacked 23 1 false
    [(0x76ffb3fe5554e7f6, .force 63 43 (.force 29 46 (.fork 21 25 42))),
    (0x88004c0022200800, .force 2 1 (.force 6 9 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_200000102200200 : Winning 28 0x31009 0x200000102200200 :=
  nodePacked 41 1 false
    [(0xfdf7fdf2fdd0edf6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 60 22 (.force 28 44 (.fork 20 24 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_800000102200100 : Winning 28 0x31009 0x800000102200100 :=
  nodePacked 42 1 false
    [(0xf7f7fbf2fdd0eef6, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 6 9 (.force 34 51 (.force 38 46 (.force 22 54 (.fork 2 1 62))))),
    (0x8000c00000000, .force 1 2 (.force 33 49 (.fork 18 19 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_4000000180880000 : Winning 28 0x31009 0x4000000180880000 :=
  nodePacked 27 1 false
    [(0x40ee66, .force 51 34 (.force 25 38 (.force 8 4 (.force 42 59 (.fork 21 29 63))))),
    (0x40000000110, .force 2 1 (.force 6 9 (.force 10 14 (.force 51 34 (.fork 15 5 39))))),
    (0xbffffbfe77340080, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_4000000188080000 : Winning 28 0x31009 0x4000000188080000 :=
  nodePacked 23 1 false
    [(0x3ff7b3b00554eff6, .force 51 34 (.force 25 38 (.force 21 29 (.fork 63 42 43)))),
    (0x80084c4e72200000, .force 6 9 (.force 4 8 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_31009_8000000100240040 : Winning 28 0x31009 0x8000000100240040 :=
  nodePacked 22 1 false
    [(0x30001b1001100002, .force 51 34 (.force 25 38 (.fork 19 28 35))),
    (0x4fffe0eeee88efb4, .force 60 41 (.force 20 40 (.fork 28 24 44))),
    (0x40010000000, .force 51 34 (.force 35 19 (.force 38 25 (.fork 41 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_51009_4100204010 : Winning 28 0x51009 0x4100204010 :=
  nodePacked 55 1 false
    [(0x400000006, .force 19 17 (.force 51 35 (.force 33 48 (.force 63 59 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xff73ffbafbd0afe0, .force 17 19 (.force 34 51 (.fork 2 1 50))),
    (0x80000000a0000, .force 1 2 (.force 48 33 (.force 24 36 (.force 20 28 (.force 40 60 (.force 8 56 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204600050_41000001041008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204600050_41001001040008,
     True.intro⟩

public theorem win_51009_4104204000 : Winning 28 0x51009 0x4104204000 :=
  nodePacked 50 1 false
    [(0x80000000000006, .force 4 8 (.force 19 17 (.force 51 35 (.fork 48 33 49)))),
    (0xff7bffbafbdaafe0, .fork 2 1 34),
    (0x400000000, .force 17 19 (.force 33 48 (.fork 1 2 49)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206200202_201000001041008,
     True.intro⟩

public theorem win_51009_4004100204000 : Winning 28 0x51009 0x4004100204000 :=
  nodePacked 26 1 false
    [(0x800000000a0002, .force 4 8 (.force 6 9 (.force 5 7 (.force 48 33 (.fork 15 10 37))))),
    (0xb000200000004, .force 19 17 (.force 22 30 (.force 60 41 (.fork 28 25 44)))),
    (0xff70ffbcfbd0afe0, .force 17 19 (.force 33 48 (.fork 1 2 49)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20a8009_2002800402080,
     True.intro⟩

public theorem win_59001_1000004420008 : Winning 28 0x59001 0x1000004420008 :=
  nodePacked 60 1 false
    [(0xeffeeeffeaa86ff6, .force 28 44 (.fork 20 24 40)),
    (0x110001100000, .force 13 14 (.force 5 10 (.force 1 9 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62))))))),
    (0x10000000, .force 30 45 (.force 20 40 (.force 10 5 (.force 14 13 (.force 2 6 (.force 4 8 (.force 62 46 (.force 61 63 (.force 50 34 (.force 52 36 (.force 54 58 (.force 53 55 (.fork 57 49 51)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_59001_1000004480008 : Winning 28 0x59001 0x1000004480008 :=
  nodePacked 60 1 false
    [(0xeff6eef7eaa26ff6, .force 28 44 (.fork 20 24 40)),
    (0x110001100000, .force 13 14 (.force 5 10 (.force 1 9 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62)))))))]
    [28, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002600a00_20004008428,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002600a00_400020004008408,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002600a00_60004008408,
     True.intro⟩

public theorem win_59001_1000044400040 : Winning 28 0x59001 0x1000044400040 :=
  nodePacked 38 1 false
    [(0xfff6ffbba9b06fbe, .force 17 19 (.fork 51 25 34)),
    (0x100a0000, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x2000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 17 19 51))))),
    (0x8000400000000, .force 4 8 (.force 17 19 (.force 21 55 (.force 63 42 (.fork 29 25 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_59001_1020004400008 : Winning 28 0x59001 0x1020004400008 :=
  nodePacked 60 1 false
    [(0xeefee0ffeaaa67f6, .force 20 40 (.fork 28 24 44)),
    (0x1d0011100000, .force 10 5 (.force 14 13 (.force 2 6 (.force 34 50 (.fork 17 19 51)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002600a00_1020004048008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2002600a00_1020204008008,
     True.intro⟩

public theorem win_59001_1001000004400008 : Winning 28 0x59001 0x1001000004400008 :=
  nodePacked 41 1 false
    [(0x60000000006a6, .force 8 4 (.force 14 13 (.force 17 19 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))))),
    (0x48000400080010, .force 5 10 (.force 13 14 (.force 1 9 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0xeea0fdbbfbb00900, .force 10 5 (.force 14 13 (.force 2 6 (.force 34 50 (.fork 17 19 51))))),
    (0x4000006000, .force 8 4 (.force 10 5 (.force 9 11 (.force 17 19 (.force 25 57 (.force 42 59 (.fork 21 29 63))))))),
    (0x20000, .force 8 4 (.force 10 5 (.force 9 11 (.force 25 57 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))))))]
    [6, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_300409001_1001022000000208,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_300409001_1101022000000008,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_300409001_1011022000000008,
     True.intro⟩

public theorem win_61009_4000004084004 : Winning 28 0x61009 0x4000004084004 :=
  nodePacked 38 1 false
    [(0xfff3ffbbf9f1abb2, .fork 51 25 34),
    (0x8000402000400, .force 6 9 (.force 8 4 (.force 22 54 (.force 48 33 (.force 24 36 (.force 40 56 (.fork 60 20 41)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_602001009_2002800002202,
     True.intro⟩

public theorem win_61009_4004004080004 : Winning 28 0x61009 0x4004004080004 :=
  nodePacked 14 1 false
    [(0xfffbffbffbf10002, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 13)))),
    (0xd90, .force 9 6 (.force 33 48 (.force 1 49 (.force 51 34 (.fork 13 5 15))))),
    (0x260, .force 4 8 (.force 13 15 (.force 48 33 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0xa000, .force 4 8 (.force 6 9 (.force 48 33 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_804220100 : Winning 28 0x91009 0x804220100 :=
  nodePacked 25 1 false
    [(0xffb7ffb7e994ecb6, .force 22 28 (.force 38 51 (.fork 6 9 54))),
    (0x48004000000240, .force 28 22 (.force 20 24 (.fork 60 40 44))),
    (0x10400000, .force 1 2 (.force 9 6 (.force 13 5 (.force 37 49 (.force 38 51 (.force 36 39 (.fork 48 24 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_806220000 : Winning 28 0x91009 0x806220000 :=
  nodePacked 29 1 false
    [(0xeefeeee0c0c4eee6, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x110, .force 63 46 (.force 23 43 (.force 48 32 (.force 31 27 (.force 24 36 (.fork 28 20 30)))))),
    (0x1101111710100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600160_4000000000b011,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600160_4000000000d011,
     True.intro⟩

public theorem win_91009_824220000 : Winning 28 0x91009 0x824220000 :=
  nodePacked 25 1 false
    [(0xefffeef78880eff6, .force 28 22 (.force 20 24 (.fork 60 40 44))),
    (0x1000110051540000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_b04200000 : Winning 28 0x91009 0xb04200000 :=
  nodePacked 34 1 false
    [(0xfff7fff0fbd0eff6, .fork 17 18 51),
    (0x8000000060000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_2012400080 : Winning 28 0x91009 0x2012400080 :=
  nodePacked 52 1 false
    [(0xffe5ffd3edb0cf76, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 4 8 (.force 48 32 (.fork 36 20 24)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600060_1000001041208,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202600060_1001000041208,
     True.intro⟩

public theorem win_91009_2012402000 : Winning 28 0x91009 0x2012402000 :=
  nodePacked 49 1 false
    [(0xffe0ffd6edb6cf76, .force 51 35 (.fork 48 32 50)),
    (0xd000900000000, .force 1 2 (.fork 17 18 33))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202600220_1000001041048,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202600220_1001000041048,
     True.intro⟩

public theorem win_91009_1000002420010 : Winning 28 0x91009 0x1000002420010 :=
  nodePacked 21 1 false
    [(0x7f76735731106f66, .force 31 26 (.force 27 23 (.force 51 35 (.force 15 39 (.fork 63 42 47))))),
    (0x80808c0000000080, .force 2 1 (.force 6 9 (.force 10 14 (.force 31 26 (.force 27 23 (.force 51 35 (.fork 15 5 39))))))),
    (0x800a8cc848000, .force 1 2 (.force 9 6 (.force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.fork 13 5 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_1000002440010 : Winning 28 0x91009 0x1000002440010 :=
  nodePacked 15 1 false
    [(0x6666, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0xfffeffffb9b20980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99009_1000006440010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99009_1000042440010,
     True.intro⟩

public theorem win_91009_1000402400010 : Winning 28 0x91009 0x1000402400010 :=
  nodePacked 15 1 false
    [(0x6666, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0xfffefffbfdb60980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_1000802400010 : Winning 28 0x91009 0x1000802400010 :=
  nodePacked 15 1 false
    [(0x6662, .force 17 18 (.force 51 34 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0xfffefff7fdb60980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99009_1000802400014,
     True.intro⟩

public theorem win_91009_2000012402000 : Winning 28 0x91009 0x2000012402000 :=
  nodePacked 37 1 false
    [(0xfff5ffd3edb0cff6, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 9 6 (.force 8 4 (.force 11 10 (.force 48 32 (.fork 15 7 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_2002012400000 : Winning 28 0x91009 0x2002012400000 :=
  nodePacked 13 1 false
    [(0xffe5ffd3edb0cf76, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 1 2 (.fork 9 5 6))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_93009_2002012400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_93009_12002012400000,
     True.intro⟩

public theorem win_91009_10000012400080 : Winning 28 0x91009 0x10000012400080 :=
  nodePacked 37 1 false
    [(0xffeeffdcedb0ef76, .force 48 32 (.fork 18 17 33)),
    (0x1000300060000, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91009_10002012400000 : Winning 28 0x91009 0x10002012400000 :=
  nodePacked 7 1 false
    [(0xffe5ffd3edb0cf76, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 4 8 (.fork 6 5 9))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91089_10002012402000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91089_12002012400000,
     True.intro⟩

public theorem win_181009_2e20000 : Winning 28 0x181009 0x2e20000 :=
  nodePacked 29 1 false
    [(0xefeeeeee4804eee6, .force 60 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x110, .force 6 9 (.force 2 1 (.force 10 14 (.force 60 40 (.force 28 44 (.force 30 31 (.fork 15 5 45))))))),
    (0x1011111195010000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_181009_4e10000 : Winning 28 0x181009 0x4e10000 :=
  nodePacked 31 1 false
    [(0x4000000000006, .force 4 8 (.force 6 9 (.force 5 7 (.force 60 40 (.force 28 44 (.force 30 29 (.fork 15 10 45))))))),
    (0x190, .force 6 9 (.force 2 1 (.force 10 14 (.force 60 40 (.force 28 44 (.force 30 29 (.fork 15 5 45))))))),
    (0x200002400000e660, .force 4 8 (.force 1 2 (.force 51 35 (.force 17 34 (.force 36 52 (.force 48 24 (.fork 49 33 50))))))),
    (0xdffbfdbf3b020800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600442_80ad,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600442_882d,
     True.intro⟩

public theorem win_181009_4e40000 : Winning 28 0x181009 0x4e40000 :=
  nodePacked 30 1 false
    [(0xeeeeeecf2a02ee66, .force 4 8 (.force 60 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111103011000190, .force 6 9 (.force 2 1 (.force 60 40 (.force 15 45 (.fork 14 10 13))))),
    (0x1000010000000000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600842_80ad,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2600842_848d,
     True.intro⟩

public theorem win_181009_20e20000 : Winning 28 0x181009 0x20e20000 :=
  nodePacked 25 1 false
    [(0xfff7ffb7dd05eff6, .fork 51 35 38),
    (0x8004800000000, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_181009_40e40000 : Winning 28 0x181009 0x40e40000 :=
  nodePacked 26 1 false
    [(0xefeeeeeeaa02eee6, .force 60 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x1011111111010110, .force 51 35 (.force 38 25 (.force 14 50 (.force 2 1 (.fork 6 9 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_181009_80e10000 : Winning 28 0x181009 0x80e10000 :=
  nodePacked 26 1 false
    [(0x200c024c22064006, .force 4 8 (.force 6 9 (.force 36 52 (.force 48 24 (.force 15 37 (.fork 7 5 11)))))),
    (0xdff3fdb35900aff0, .force 51 35 (.force 38 25 (.force 50 14 (.force 2 1 (.fork 34 17 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188009_800e00040 : Winning 28 0x188009 0x800e00040 :=
  nodePacked 4 1 false
    [(0xff9fff97ff076006, .force 8 12 (.force 10 5 (.fork 11 7 9))),
    (0x20002000001ea0, .force 52 36 (.force 60 40 (.force 48 56 (.force 18 33 (.fork 16 17 32))))),
    (0x100, .force 1 2 (.force 10 5 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 12 24 (.force 13 14 (.force 33 18 (.force 49 17 (.fork 37 25 26)))))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_188019_4800e00040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_188019_40000800e00040,
     True.intro⟩

public theorem win_188009_800e00080 : Winning 28 0x188009 0x800e00080 :=
  nodePacked 37 1 false
    [(0xff7eff507b007f76, .force 48 26 (.force 18 33 (.fork 16 17 32))),
    (0x1000580010000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 25 (.force 60 40 (.force 45 30 (.fork 33 17 41))))))),
    (0x60000, .force 60 40 (.force 30 45 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 4 56))))))),
    (0x4000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 14 12 (.force 49 25 (.force 17 33 (.force 60 40 (.force 16 18 (.force 30 45 (.force 32 48 (.force 42 47 (.force 46 62 (.fork 34 38 51))))))))))))),
    (0x200000000, .force 1 2 (.force 48 26 (.force 60 40 (.force 52 56 (.force 36 4 (.force 24 12 (.fork 16 28 32)))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000188009_8800e00080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000188009_80000800e00080,
     True.intro⟩

public theorem win_188009_800e00200 : Winning 28 0x188009 0x800e00200 :=
  nodePacked 48 1 false
    [(0xfffefff0ff007df6, .force 16 32 (.fork 18 17 33)),
    (0x600070000, .force 5 10 (.force 60 40 (.force 52 56 (.force 4 36 (.fork 7 6 11))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 16 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188009_800e00400 : Winning 28 0x188009 0x800e00400 :=
  nodePacked 48 1 false
    [(0xfffefff0ff007bf6, .force 16 32 (.fork 18 17 33)),
    (0x600070000, .force 7 11 (.force 60 40 (.force 30 45 (.force 52 56 (.force 4 36 (.force 6 5 (.fork 12 8 9))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.fork 17 16 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188009_20000e00002 : Winning 28 0x188009 0x20000e00002 :=
  nodePacked 61 2 false
    [(0x902200000004, .force 5 10 (.force 7 11 (.force 6 4 (.force 60 40 (.force 45 30 (.force 13 29 (.fork 12 9 14))))))),
    (0xfdf00dd9f070990, .force 10 5 (.force 60 40 (.force 30 45 (.force 62 63 (.force 14 46 (.force 6 2 (.fork 12 9 13))))))),
    (0xd020650020007460, .force 51 35 (.force 17 34 (.force 16 18 (.force 24 28 (.force 27 39 (.force 26 25 (.fork 48 32 37))))))),
    (0x40000200, .force 51 35 (.force 60 40 (.force 17 34 (.force 57 54 (.force 49 53 (.force 48 50 (.fork 16 18 32))))))),
    (0x80000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 8 12 (.force 51 35 (.force 17 34 (.force 16 18 (.force 24 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_e20040 : Winning 28 0x189008 0xe20040 :=
  nodePacked 38 0 false
    [(0xfff7ffb7dd056fb7, .fork 51 25 35),
    (0x820000000, .force 25 51 (.force 14 13 (.force 26 50 (.force 24 27 (.fork 48 36 37))))),
    (0x8000000000000, .force 14 13 (.force 26 50 (.force 48 37 (.force 36 24 (.force 52 4 (.force 56 60 (.fork 11 7 41)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_4740020,
     True.intro⟩

public theorem win_189008_2e20000 : Winning 28 0x189008 0x2e20000 :=
  nodePacked 29 0 false
    [(0x4fff0fff0d050ff7, .force 63 46 (.force 31 47 (.force 30 28 (.force 45 60 (.fork 13 14 61))))),
    (0x2000, .force 6 9 (.force 7 11 (.force 63 46 (.force 31 47 (.force 28 30 (.force 24 16 (.force 51 35 (.force 36 48 (.fork 4 5 52))))))))),
    (0x4000, .force 6 9 (.force 7 11 (.force 4 5 (.force 8 0 (.force 51 35 (.force 39 27 (.force 36 52 (.force 37 38 (.fork 48 24 26))))))))),
    (0xb000f000d0000000, .force 7 11 (.force 14 13 (.force 6 9 (.force 5 4 (.fork 10 0 2)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_4e40000 : Winning 28 0x189008 0x4e40000 :=
  nodePacked 30 0 false
    [(0xfff8bff0b020ff3, .force 14 13 (.force 60 45 (.force 28 44 (.force 46 62 (.fork 29 31 63))))),
    (0xe000540030006004, .force 6 9 (.force 7 11 (.force 60 45 (.force 0 40 (.fork 4 5 8))))),
    (0x1000200000000000, .force 7 11 (.force 14 13 (.force 6 9 (.force 5 4 (.fork 10 0 2)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2600842_848d,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2600842_80ad,
     True.intro⟩

public theorem win_189008_20e20000 : Winning 28 0x189008 0x20e20000 :=
  nodePacked 25 0 false
    [(0xfff7ffb7dd056ff7, .fork 51 35 38),
    (0x8004800000000, .force 7 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_40e40000 : Winning 28 0x189008 0x40e40000 :=
  nodePacked 26 0 false
    [(0xfff3ffb7b9030ff7, .force 14 13 (.force 51 35 (.fork 38 25 50))),
    (0xc004802006000, .force 6 9 (.force 7 11 (.force 48 37 (.force 36 24 (.fork 4 5 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_20000e00002 : Winning 28 0x189008 0x20000e00002 :=
  nodePacked 61 0 false
    [(0x380000000000db5, .force 9 6 (.force 14 13 (.force 51 35 (.force 39 27 (.force 38 25 (.force 26 50 (.fork 37 36 48))))))),
    (0x40, .force 11 7 (.force 14 13 (.force 51 35 (.force 39 27 (.force 38 25 (.force 26 50 (.fork 37 36 48))))))),
    (0x200, .force 13 14 (.force 51 35 (.force 45 29 (.force 60 30 (.force 57 54 (.force 49 53 (.fork 25 37 38))))))),
    (0x2000, .force 51 35 (.force 39 27 (.force 38 25 (.force 9 6 (.force 11 7 (.force 8 10 (.force 4 0 (.fork 36 37 52)))))))),
    (0x4000, .force 7 11 (.force 51 35 (.force 39 27 (.force 38 25 (.force 36 37 (.force 4 52 (.fork 6 5 9))))))),
    (0xdc7ffdbff9070000, .force 7 11 (.force 14 13 (.force 6 9 (.force 5 4 (.fork 10 0 2))))),
    (0x4000000, .force 9 6 (.force 13 14 (.force 29 45 (.force 11 7 (.force 51 35 (.force 46 63 (.force 38 25 (.force 34 42 (.force 0 17 (.fork 8 4 10)))))))))),
    (0x4000000000, .force 13 14 (.force 11 7 (.force 45 29 (.force 60 30 (.force 0 40 (.force 10 5 (.fork 9 6 8)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_206200480_1000000048809,
     True.intro⟩

public theorem win_189008_8000000e00001 : Winning 28 0x189008 0x8000000e00001 :=
  nodePacked 63 1 false
    [(0x4ff70ffb0f050ff6, .force 31 47 (.force 29 46 (.force 30 28 (.force 13 14 (.fork 45 60 61))))),
    (0x2000, .force 31 47 (.force 29 46 (.force 28 30 (.force 24 16 (.force 6 9 (.force 7 11 (.force 44 60 (.force 36 48 (.force 32 40 (.fork 4 5 52)))))))))),
    (0x2000000000004000, .force 31 47 (.force 29 46 (.force 6 9 (.force 7 11 (.force 4 5 (.force 36 52 (.force 24 48 (.fork 28 16 30)))))))),
    (0x90000000, .force 29 46 (.force 6 9 (.force 7 11 (.force 4 5 (.force 13 14 (.force 61 45 (.force 36 52 (.force 48 24 (.force 53 58 (.force 49 57 (.fork 37 25 26))))))))))),
    (0x200040000000, .force 31 47 (.force 6 9 (.force 7 11 (.force 4 5 (.force 46 29 (.force 36 52 (.force 48 24 (.force 18 33 (.force 37 26 (.force 38 39 (.force 34 42 (.force 2 50 (.fork 14 10 13))))))))))))),
    (0x1000900000000000, .force 29 46 (.force 6 9 (.force 7 11 (.force 4 5 (.force 13 14 (.force 36 52 (.force 48 24 (.force 58 53 (.force 37 26 (.force 45 61 (.fork 33 18 41)))))))))))]
    [17, 29, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002600840_400400c088,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002600840_400400a088,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002600840_4004004008088,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002600840_2004004008088,
     True.intro⟩

public theorem win_189008_8000000e00020 : Winning 28 0x189008 0x8000000e00020 :=
  nodePacked 36 0 false
    [(0x10000000000111, .force 9 6 (.force 7 11 (.force 13 14 (.force 48 24 (.force 37 26 (.force 25 49 (.force 41 57 (.fork 33 18 45)))))))),
    (0x7f87fb8bff056006, .force 4 52 (.force 8 0 (.force 9 6 (.fork 11 7 10)))),
    (0x8040044400020ec0, .force 24 48 (.force 28 16 (.force 60 44 (.force 0 40 (.fork 4 8 52)))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_210029008_1000002022200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_210029008_1020000022200020,
     True.intro⟩

public theorem win_189008_8000000e00040 : Winning 28 0x189008 0x8000000e00040 :=
  nodePacked 38 0 false
    [(0xffc0ff8de8000f17, .force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.force 16 28 (.fork 18 17 33)))))),
    (0x210070000, .force 14 13 (.force 26 50 (.force 48 37 (.force 36 24 (.force 52 4 (.force 56 60 (.fork 11 7 41))))))),
    (0x20001003000000, .force 11 7 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.force 60 28 (.force 45 30 (.fork 37 33 48)))))))),
    (0x10000000000000, .force 7 11 (.force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.force 16 28 (.fork 18 17 33)))))))]
    [5, 7, 13, 14, 26, 37, 48, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_1000000700060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_1000000700030,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_1000000704020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_1000000702020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_1000002700020,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819011_1004000700120),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_9000000700020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_5000000700020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000819001_3000000700020,
     True.intro⟩

public theorem win_189008_8000000e00080 : Winning 28 0x189008 0x8000000e00080 :=
  nodePacked 37 0 false
    [(0xff76ff4d6a006f77, .force 48 26 (.force 18 33 (.force 24 36 (.fork 16 17 28)))),
    (0x1091030000, .force 9 6 (.force 13 14 (.force 25 49 (.force 41 57 (.force 33 45 (.fork 48 18 26)))))),
    (0x200040000, .force 13 14 (.force 9 6 (.force 5 1 (.force 10 0 (.force 8 11 (.force 26 48 (.force 42 58 (.fork 25 49 59)))))))),
    (0x4000000, .force 9 6 (.force 13 14 (.force 5 1 (.force 10 0 (.force 8 11 (.force 25 49 (.force 41 57 (.force 33 45 (.force 42 59 (.force 32 47 (.force 34 35 (.force 18 48 (.force 50 2 (.force 16 17 (.force 24 28 (.fork 40 43 56))))))))))))))))]
    [39, 48, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000189008_8008000e00080,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000189048_9000000e00280),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000189008_88000000e00080,
     True.intro⟩

public theorem win_189008_8000000e00200 : Winning 28 0x189008 0x8000000e00200 :=
  nodePacked 48 0 false
    [(0xec06fd8ffa076547, .force 26 37 (.force 36 24 (.force 52 4 (.force 56 60 (.fork 11 7 41))))),
    (0x3f00270040008b0, .force 18 33 (.force 16 17 (.force 28 24 (.force 0 32 (.fork 60 40 44))))),
    (0x1000000001000000, .force 26 37 (.force 14 13 (.force 50 38 (.force 18 33 (.force 2 34 (.force 16 17 (.fork 0 1 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_8000000e00400 : Winning 28 0x189008 0x8000000e00400 :=
  nodePacked 48 0 false
    [(0xffe6ffeffe076007, .force 7 11 (.force 36 24 (.force 4 52 (.fork 6 5 9)))),
    (0x10001000000bf0, .force 18 33 (.force 16 17 (.force 28 24 (.force 0 32 (.fork 60 40 44))))),
    (0x1000000, .force 18 33 (.force 16 17 (.force 26 37 (.force 0 32 (.force 14 13 (.force 50 38 (.fork 2 1 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_8000000e00800 : Winning 28 0x189008 0x8000000e00800 :=
  nodePacked 0 1 false
    [(0x20002000006666, .force 60 40 (.force 28 44 (.force 16 24 (.force 18 17 (.fork 48 32 33))))),
    (0xffd7ffdfff070190, .force 6 9 (.force 10 5 (.fork 2 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_8000000e02000 : Winning 28 0x189008 0x8000000e02000 :=
  nodePacked 48 0 false
    [(0xfff6ffedee004ff7, .force 18 33 (.force 24 36 (.fork 16 17 28))),
    (0x210070000, .force 7 11 (.force 36 24 (.force 4 52 (.fork 6 5 9)))),
    (0x1001000000, .force 18 33 (.force 16 17 (.force 7 11 (.force 6 9 (.force 0 32 (.fork 5 4 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189008_2000000000e00002 : Winning 28 0x189008 0x2000000000e00002 :=
  nodePacked 41 0 false
    [(0xddb7fdb7fd076db5, .force 9 6 (.force 51 35 (.fork 25 38 57))),
    (0x248004802000240, .force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.force 60 30 (.force 44 28 (.force 40 0 (.force 32 36 (.fork 42 43 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002b_8000000000001444 : Winning 28 0x20002b 0x8000000000001444 :=
  nodePacked 14 4 false
    [(0x5ddd9ddddddd8090, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2022b00, .force 37 53 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))))),
    (0x200000200000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 56 24 (.force 11 26 (.force 7 15 (.force 48 52 (.force 16 32 (.force 18 33 (.fork 17 19 29)))))))))))))),
    (0x2000200000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x2000000000000, .force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))))))]
    [29, 41, 46, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201831_8000000000800708,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201831_8000004000000708,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201831_8000080000000708,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201831_8020000000000708,
     True.intro⟩

public theorem win_20002b_8000000000800444 : Winning 28 0x20002b 0x8000000000800444 :=
  nodePacked 14 4 false
    [(0x9dcdddddd5d9990, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2002200, .force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x623202220020000, .force 13 9 (.force 12 15 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x7000020000000000, .force 13 9 (.force 15 12 (.force 37 53 (.force 48 26 (.force 16 32 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
