module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_81000000008040 : Winning 29 0x1029 0x81000000008040 :=
  nodePacked 37 1 false
    [(0x4406, .force 21 53 (.force 63 42 (.force 23 43 (.force 29 46 (.force 25 17 (.force 22 20 (.force 19 28 (.fork 51 35 38)))))))),
    (0x80e004002002310, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x7750fb9ffddf0880, .force 1 2 (.force 13 9 (.force 8 4 (.force 25 49 (.force 42 59 (.fork 21 53 63)))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 34 17 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_81000000008200 : Winning 29 0x1029 0x81000000008200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xf7ef1dffb0f6dd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x40004000000, .force 37 53 (.force 1 2 (.force 4 8 (.force 7 6 (.force 41 61 (.fork 22 52 60)))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 41 61 (.force 60 22 (.force 20 40 (.force 36 52 (.force 44 28 (.force 38 35 (.fork 37 39 53)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_81002000008200,
     True.intro⟩

public theorem win_1029_81000000200010 : Winning 29 0x1029 0x81000000200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7effbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_81000004008000 : Winning 29 0x1029 0x81000004008000 :=
  nodePacked 37 1 false
    [(0xff7effdffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_81002000008000 : Winning 29 0x1029 0x81002000008000 :=
  nodePacked 26 1 false
    [(0xff7effdffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_84000000200010 : Winning 29 0x1029 0x84000000200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7bffbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_88000000200010 : Winning 29 0x1029 0x88000000200010 :=
  nodePacked 38 1 false
    [(0x246, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28))))))),
    (0x7777ffbfffdfcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_e000020000000002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_b000020000000002,
     True.intro⟩

public theorem win_1029_a0000000000600 : Winning 29 0x1029 0xa0000000000600 :=
  nodePacked 48 1 false
    [(0xee0efeaeeecee8c6, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1100015011300010, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [8, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000420002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000400042004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2002000000004404,
     True.intro⟩

public theorem win_1029_b0000000000400 : Winning 29 0x1029 0xb0000000000400 :=
  nodePacked 54 1 false
    [(0xff0fffffffffe006, .force 6 9 (.fork 4 7 8)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104780000_e10810000),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104680000_e90000000,
     True.intro⟩

public theorem win_1029_e0000000000400 : Winning 29 0x1029 0xe0000000000400 :=
  nodePacked 52 1 false
    [(0xff0fffffffffe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13)),
    (0x40, .force 4 8 (.force 20 36 (.force 2 1 (.force 60 40 (.force 22 41 (.force 21 23 (.fork 42 62 63)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202610000_d90000000,
     True.intro⟩

public theorem win_1029_400000000200012 : Winning 29 0x1029 0x400000000200012 :=
  nodePacked 38 2 false
    [(0xcbb7edb7cd95ed84, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x1040100810480240, .force 51 25 (.force 15 10 (.force 14 13 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0x8000022020000, .force 15 10 (.force 14 13 (.force 6 9 (.force 11 7 (.force 26 50 (.force 41 56 (.fork 22 54 60)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_40020004000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_140020000000802,
     True.intro⟩

public theorem win_1029_400000000200042 : Winning 29 0x1029 0x400000000200042 :=
  nodePacked 41 2 false
    [(0xb0004224004cc84, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0xe0fef9ddbb9b2310, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33)))))),
    (0x1001000000400000, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25))))))),
    (0x4000000, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000000200440 : Winning 29 0x1029 0x400000000200440 :=
  nodePacked 51 1 false
    [(0x2, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0x7bd4fbf07bd0ab90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x8023000780074000, .force 2 1 (.force 25 38 (.force 19 35 (.force 22 28 (.force 42 62 (.fork 8 4 59)))))),
    (0x800000000, .force 2 1 (.force 34 17 (.force 50 18 (.force 49 48 (.force 25 38 (.force 13 37 (.force 15 14 (.force 7 11 (.force 39 27 (.force 55 23 (.force 8 4 (.fork 59 42 63))))))))))))]
    [2, 19, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_880000000800081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_880000000040081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_888000000000081,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_8880000000000081,
     True.intro⟩

public theorem win_1029_400000004020400 : Winning 29 0x1029 0x400000004020400 :=
  nodePacked 42 1 false
    [(0x6246, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0xfbfffbfffbfd8990, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000004200400 : Winning 29 0x1029 0x400000004200400 :=
  nodePacked 42 1 false
    [(0x88ef88ef08cee006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6)),
    (0x40, .force 2 1 (.force 8 4 (.force 25 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x200, .force 8 4 (.force 2 1 (.force 22 62 (.force 25 59 (.force 19 28 (.fork 51 38 35))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_20042100000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_20842000000020,
     True.intro⟩

public theorem win_1029_400000084000400 : Winning 29 0x1029 0x400000084000400 :=
  nodePacked 42 1 false
    [(0x88ef88ef08ce8990, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x10040, .force 21 63 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x200, .force 21 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_20842000000020,
     True.intro⟩

public theorem win_1029_400004000200010 : Winning 29 0x1029 0x400004000200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 63 43 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))))),
    (0xfb7fffbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1100080040008,
     True.intro⟩

public theorem win_1029_400040000200400 : Winning 29 0x1029 0x400040000200400 :=
  nodePacked 26 1 false
    [(0x88ef88ef88cfe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_20002004000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_20002004000060,
     True.intro⟩

public theorem win_1029_400040800000400 : Winning 29 0x1029 0x400040800000400 :=
  nodePacked 26 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xfbfffbf7fbff8990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209488_20002800000860),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209488_20102000000860),
     True.intro⟩

public theorem win_1029_400800004000400 : Winning 29 0x1029 0x400800004000400 :=
  nodePacked 42 1 false
    [(0x88ef08ef88efe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6)),
    (0x40, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x200, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_408000004000400 : Winning 29 0x1029 0x408000004000400 :=
  nodePacked 42 1 false
    [(0xfbf7fbfffbffe006, .force 4 8 (.fork 6 7 9)),
    (0xbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_420000004000400 : Winning 29 0x1029 0x420000004000400 :=
  nodePacked 42 1 false
    [(0x8ce88ef88ef8990, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x1000000000040, .force 63 21 (.force 8 4 (.force 46 29 (.force 25 59 (.fork 38 34 51))))),
    (0x200, .force 63 21 (.force 2 1 (.force 43 23 (.force 22 62 (.fork 41 40 60)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_8420002000000020,
     True.intro⟩

public theorem win_1029_420040000000400 : Winning 29 0x1029 0x420040000000400 :=
  nodePacked 26 1 false
    [(0x8ce88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_420002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_420002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8420002000000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_421002000000020,
     True.intro⟩

public theorem win_1029_421000000008000 : Winning 29 0x1029 0x421000000008000 :=
  nodePacked 63 1 false
    [(0x8ce8ccf88ef0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x40, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x200, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62)))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_8000840100200000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_840100200001,
     True.intro⟩

public theorem win_1029_480000000200010 : Winning 29 0x1029 0x480000000200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xfb7fffbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800000000200044 : Winning 29 0x1029 0x800000000200044 :=
  nodePacked 51 1 false
    [(0xf7f2f30fd0dd0292, .force 15 10 (.force 14 13 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0x4002000900, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.fork 15 10 14))))))),
    (0x50cb02d026000, .force 10 15 (.force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 8 4 11))))))),
    (0x8000, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_480000000800081,
     True.intro⟩

public theorem win_1029_800000002200100 : Winning 29 0x1029 0x800000002200100 :=
  nodePacked 42 1 false
    [(0x2006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xf7fffbffddddcc90, .force 1 2 (.fork 9 6 13)),
    (0x240, .force 2 1 (.force 15 10 (.force 11 7 (.force 22 62 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_80044400000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_80444000000010,
     True.intro⟩

public theorem win_1029_800000004000012 : Winning 29 0x1029 0x800000004000012 :=
  nodePacked 51 2 false
    [(0x5006700074004, .force 6 9 (.force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0x8640, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xf7f2ff90fbf02980, .force 6 9 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15))))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 10 15 (.force 2 14 (.fork 42 46 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800000004000042 : Winning 29 0x1029 0x800000004000042 :=
  nodePacked 60 2 false
    [(0xe6feeeeeeaeeee84, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x1011111110110, .force 15 10 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 63 21 61))))))),
    (0x100100000000000, .force 41 22 (.force 40 20 (.force 15 10 (.force 42 43 (.force 21 63 (.force 37 53 (.fork 45 30 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800040000200100 : Winning 29 0x1029 0x800040000200100 :=
  nodePacked 25 1 false
    [(0x2246, .force 51 38 (.force 19 35 (.force 15 10 (.force 11 7 (.force 22 28 (.force 27 39 (.force 41 60 (.fork 26 24 56)))))))),
    (0xf7fffbfffddfcc90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800044000000100 : Winning 29 0x1029 0x800044000000100 :=
  nodePacked 25 1 false
    [(0x40000000402006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xf7bfbbbbfdbfcc90, .force 9 6 (.fork 1 2 13)),
    (0x240, .force 2 1 (.force 15 10 (.force 11 7 (.force 13 14 (.force 37 49 (.force 21 53 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 39))))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_20000e0000000002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_2000070000000002,
     True.intro⟩

public theorem win_1029_800440000000100 : Winning 29 0x1029 0x800440000000100 :=
  nodePacked 25 1 false
    [(0x8088000000002006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x7777bbbffdffcc90, .force 38 51 (.force 9 6 (.fork 1 2 13))),
    (0x240, .force 2 1 (.force 51 38 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_2000070000000002,
     True.intro⟩

public theorem win_1029_840040000000100 : Winning 29 0x1029 0x840040000000100 :=
  nodePacked 25 1 false
    [(0xf7bffbfffdff6006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xd0, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x8e00, .force 2 1 (.force 51 38 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 48 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1008000000008040 : Winning 29 0x1029 0x1008000000008040 :=
  nodePacked 37 1 false
    [(0x2007000020026606, .force 4 8 (.force 21 53 (.force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 39 52))))))),
    (0xcd90dd5f95dd0990, .force 21 53 (.force 1 2 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))),
    (0x20020000200000, .force 8 4 (.force 1 2 (.force 13 9 (.force 25 49 (.force 42 59 (.force 32 47 (.force 48 16 (.force 36 24 (.force 33 18 (.force 34 35 (.fork 38 39 46))))))))))),
    (0x2000000, .force 1 2 (.force 13 9 (.force 8 4 (.force 21 53 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))))]
    [27, 30, 39, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_1008000400000201,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_1008000400000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_1008000000020201,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_1008000000020041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_1048000000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_1048000000000201,
     True.intro⟩

public theorem win_1029_1008000008008000 : Winning 29 0x1029 0x1008000008008000 :=
  nodePacked 39 1 false
    [(0x2206, .force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 37 53 (.fork 22 20 52))))))),
    (0xedb7df7fb7ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 30, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_1008000400000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_1008010400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_1008000400100001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_1208000400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_1048000400000001,
     True.intro⟩

public theorem win_1029_1008008000008000 : Winning 29 0x1029 0x1008008000008000 :=
  nodePacked 27 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xedb7df7fb7ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9, 30, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_1008000400000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_1008000400000201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_1008000400100001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_1008010400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_1048000400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_1208000400000001,
     True.intro⟩

public theorem win_1029_1048000000008000 : Winning 29 0x1029 0x1048000000008000 :=
  nodePacked 57 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xedb7df7fb7ff4d90, .force 1 2 (.fork 9 6 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 41 25 (.force 21 61 (.force 63 42 (.force 37 53 (.force 45 33 (.force 46 29 (.force 44 47 (.force 38 35 (.fork 4 8 55)))))))))))]
    [9, 27, 30, 39, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104680000_842002010000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104680000_842002000100,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104680000_842002002000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104680000_800842002000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104680000_2842002000000,
     True.intro⟩

public theorem win_1029_1080000000200010 : Winning 29 0x1029 0x1080000000200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xef7fffbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1800000002000100 : Winning 29 0x1029 0x1800000002000100 :=
  nodePacked 42 1 false
    [(0x2246, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xe7fffbfffdffcc90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000000020300 : Winning 29 0x1029 0x8000000000020300 :=
  nodePacked 60 1 false
    [(0x6aceeeeeeee06006, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 7 6 (.fork 15 10 11))))))),
    (0x531011101100890, .force 10 15 (.force 28 44 (.force 22 41 (.force 25 19 (.force 2 1 (.force 6 14 (.fork 38 51 54))))))),
    (0x1000100d8040, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.fork 48 24 56)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80040000800082,
     True.intro⟩

public theorem win_1029_8000000000200042 : Winning 29 0x1029 0x8000000000200042 :=
  nodePacked 41 2 false
    [(0x610000224004cc84, .force 60 22 (.force 20 40 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 36 48 52)))))),
    (0xefefdddbb9b2310, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x1001000000400000, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 38 50 (.force 51 25 (.fork 35 19 44))))))),
    (0x4000000, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000000200044 : Winning 29 0x1029 0x8000000000200044 :=
  nodePacked 48 1 false
    [(0xefeeeeeeeceaa82, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x7100110110110110, .force 33 18 (.force 15 10 (.force 14 13 (.force 26 37 (.force 24 36 (.force 25 27 (.fork 38 50 51))))))),
    (0x1001004000, .force 10 15 (.force 32 16 (.force 8 4 (.force 9 11 (.force 1 13 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000040020002001,
     True.intro⟩

public theorem win_1029_8000000000200440 : Winning 29 0x1029 0x8000000000200440 :=
  nodePacked 48 1 false
    [(0x200c020e000e0002, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x5ff2fdf0ffd0eb90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 40 60 (.force 32 44 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000040020002001,
     True.intro⟩

public theorem win_1029_8000000000208040 : Winning 29 0x1029 0x8000000000208040 :=
  nodePacked 48 1 false
    [(0x6eee6eee7ace6e86, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111105100110, .force 1 2 (.force 33 18 (.force 13 9 (.force 49 17 (.force 25 37 (.fork 51 38 50)))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_70000002001,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_e0000002001,
     True.intro⟩

public theorem win_1029_8000000080208000 : Winning 29 0x1029 0x8000000080208000 :=
  nodePacked 47 1 false
    [(0xcef0cef08ce0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 16, 26] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_1002100000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_19028_1002100000041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_1802100000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_1042100000001,
     True.intro⟩

public theorem win_1029_8000004000200010 : Winning 29 0x1029 0x8000004000200010 :=
  nodePacked 55 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x2040, .force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))),
    (0x7f7fffbfffdfcd80, .force 1 2 (.fork 9 6 13))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1020000840008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1020080040008,
     True.intro⟩

public theorem win_1029_8000040000000012 : Winning 29 0x1029 0x8000040000000012 :=
  nodePacked 22 2 false
    [(0x6537e9bfedb7ed84, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0xac8104012080240, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x1000020000000000, .force 6 9 (.force 15 10 (.force 14 13 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000040000000042 : Winning 29 0x1029 0x8000040000000042 :=
  nodePacked 48 2 false
    [(0xfeeeaeeeeeeee84, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x6010111011110110, .force 18 33 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 15 10 (.force 56 60 (.force 11 7 (.fork 26 37 41))))))),
    (0x1000000000000000, .force 33 18 (.force 24 36 (.force 15 10 (.force 14 13 (.force 26 37 (.force 25 27 (.fork 38 50 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000040000000044 : Winning 29 0x1029 0x8000040000000044 :=
  nodePacked 22 1 false
    [(0x6efe68ceeeaeaa82, .force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56)))))),
    (0x911111110110, .force 15 10 (.force 14 13 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))),
    (0x101002000004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))),
    (0x1000020000000000, .force 15 10 (.force 14 13 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 8 38))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_1000020000000222,
     True.intro⟩

public theorem win_1029_8000040000000240 : Winning 29 0x1029 0x8000040000000240 :=
  nodePacked 48 1 false
    [(0xcee88ee8cee8c86, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x7310731073106110, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 15 10 (.force 11 7 (.force 26 37 (.force 56 41 (.fork 52 20 60))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 15 10 (.force 14 13 (.fork 26 37 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000040000000280 : Winning 29 0x1029 0x8000040000000280 :=
  nodePacked 48 1 false
    [(0xeeefaeeeeeeec46, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x7110011011110110, .force 18 33 (.force 2 1 (.force 50 34 (.force 10 15 (.force 14 6 (.force 38 26 (.fork 51 25 49))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 15 10 (.force 50 51 (.force 14 13 (.fork 26 37 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000040000008040 : Winning 29 0x1029 0x8000040000008040 :=
  nodePacked 37 1 false
    [(0x6202220020426606, .force 4 8 (.force 21 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))),
    (0x19dc59df5d9d0990, .force 1 2 (.force 13 9 (.force 25 49 (.force 21 53 (.force 29 17 (.fork 61 41 45)))))),
    (0x421000000200000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))))))),
    (0x2000000, .force 1 2 (.force 13 9 (.force 21 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_1000104000041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_1000004010041,
     True.intro⟩

public theorem win_1029_8000040000400004 : Winning 29 0x1029 0x8000040000400004 :=
  nodePacked 62 1 false
    [(0x3ffffbffffbfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x240, .force 8 4 (.force 15 10 (.force 14 13 (.force 30 46 (.force 60 45 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000040004000400 : Winning 29 0x1029 0x8000040004000400 :=
  nodePacked 58 1 false
    [(0x8ef88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [9, 6] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_1040020090001),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_1040020090001),
     True.intro⟩

public theorem win_1029_8000040080008000 : Winning 29 0x1029 0x8000040080008000 :=
  nodePacked 47 1 false
    [(0xcef08ef0cef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19028_1000104000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_19028_1000104000041,
     True.intro⟩

public theorem win_1029_8000800000208000 : Winning 29 0x1029 0x8000800000208000 :=
  nodePacked 31 1 false
    [(0xcef0cef0ccf0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_1000104000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_1000104000041,
     True.intro⟩

public theorem win_1029_8000840000008000 : Winning 29 0x1029 0x8000840000008000 :=
  nodePacked 31 1 false
    [(0xcef08ce0cef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [6, 9, 32, 37] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_19408_1002100000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_1002100000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_1802100000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19408_1042100000001,
     True.intro⟩

public theorem win_1029_8004000000000012 : Winning 29 0x1029 0x8004000000000012 :=
  nodePacked 60 2 false
    [(0x6db3edb7edbfed84, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x248104812000240, .force 41 22 (.force 20 40 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56))))))),
    (0x20000400000, .force 9 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000000000210 : Winning 29 0x1029 0x8004000000000210 :=
  nodePacked 48 1 false
    [(0xa000d000f0006, .force 15 10 (.force 24 36 (.force 11 7 (.force 26 37 (.force 56 41 (.force 40 8 (.fork 60 20 52))))))),
    (0x7ff0fff0fff0edc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200000000, .force 36 24 (.force 16 32 (.force 15 10 (.force 37 26 (.force 38 39 (.force 25 51 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8021000000008000 : Winning 29 0x1029 0x8021000000008000 :=
  nodePacked 58 1 false
    [(0x8ce0ccf08ef2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2))]
    [6, 9, 26, 31, 37, 47] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182600000_842004080000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_842004080000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_1842004000000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_400842004000000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_842004008000,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_842004000400,
     True.intro⟩

public theorem win_1029_8080000000200010 : Winning 29 0x1029 0x8080000000200010 :=
  nodePacked 38 1 false
    [(0x800000000002006, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x240, .force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x7777ffbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_b000020000000002,
     True.intro⟩

public theorem win_1029_8400040000000400 : Winning 29 0x1029 0x8400040000000400 :=
  nodePacked 26 1 false
    [(0x8ce88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [6, 9, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_21002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_21002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8021002000000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_421002000000020,
     True.intro⟩

public theorem win_1029_8800040000000100 : Winning 29 0x1029 0x8800040000000100 :=
  nodePacked 25 1 false
    [(0x7777fbfffdff6006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x80000000008ed0, .force 51 38 (.force 34 17 (.force 35 19 (.force 2 1 (.force 18 50 (.fork 33 32 48))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_b000020000000002,
     True.intro⟩

public theorem win_1049_408202 : Winning 29 0x1049 0x408202 :=
  nodePacked 48 2 false
    [(0xeeeefeeeeeae4c84, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1010000000000010, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 40 (.force 38 41 (.fork 51 19 25))))))),
    (0x10000000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x100000000000000, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))]
    [5, 8, 13, 16, 20, 24, 32, 36, 40] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_10004000100018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_30004000100008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_10005000100008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_10004000120008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_1000400010000a,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_12004000100008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_10004020100008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600080_10004000102008,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2002600080_30004000018000,
     True.intro⟩

end TicTacToe.Qubic
