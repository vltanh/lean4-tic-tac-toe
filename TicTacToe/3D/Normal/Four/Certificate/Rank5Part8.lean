module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_201089_1000200000408020 : Winning 28 0x201089 0x1000200000408020 :=
  nodePacked 30 1 false
    [(0x6f37d30fb71f6e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0xc808f008800110, .force 6 9 (.force 63 42 (.force 46 29 (.force 14 62 (.fork 2 1 10))))),
    (0x8000000000000040, .force 4 8 (.force 1 2 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x40000000000, .force 2 1 (.force 4 8 (.force 55 38 (.force 23 39 (.force 63 43 (.force 46 29 (.force 14 62 (.fork 6 9 10))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010a1_200048808 : Winning 28 0x2010a1 0x200048808 :=
  nodePacked 48 1 false
    [(0xfffefffdffdb6606, .fork 4 6 8),
    (0x150, .force 63 42 (.fork 53 37 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010a1_1000000048808 : Winning 28 0x2010a1 0x1000000048808 :=
  nodePacked 33 1 false
    [(0xfffeffddfbdb6606, .fork 4 6 8),
    (0x4000150, .force 37 53 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002010a1_1002000048808,
     True.intro⟩

public theorem win_2010a1_10002004440000 : Winning 28 0x2010a1 0x10002004440000 :=
  nodePacked 30 1 false
    [(0xffeeffdfbb9b6e0e, .fork 4 6 8),
    (0x1000000000150, .force 15 10 (.force 14 13 (.force 46 62 (.fork 63 29 42))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1404049_400400e001000,
     True.intro⟩

public theorem win_2010a1_10002040440000 : Winning 28 0x2010a1 0x10002040440000 :=
  nodePacked 26 1 false
    [(0xffefffdfbb9bee0e, .fork 4 6 8),
    (0x150, .force 42 63 (.fork 10 15 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010a1_8000b000800000 : Winning 28 0x2010a1 0x8000b000800000 :=
  nodePacked 38 1 false
    [(0xff7fff0fff5fee0e, .fork 4 6 8),
    (0x150, .force 51 25 (.force 34 17 (.fork 42 46 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010a1_8000e000800000 : Winning 28 0x2010a1 0x8000e000800000 :=
  nodePacked 36 1 false
    [(0xff7fff0fff5fee0e, .fork 4 6 8),
    (0x150, .force 10 15 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010a8_1000000000408041 : Winning 28 0x2010a8 0x1000000000408041 :=
  nodePacked 38 1 false
    [(0xef5fde0fbf0f6f06, .force 37 53 (.force 39 36 (.fork 55 4 23))),
    (0x80000000800010, .force 37 53 (.force 25 51 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))),
    (0x20003000000000, .force 51 25 (.force 55 4 (.force 23 39 (.fork 63 43 59)))),
    (0x8000000000, .force 53 37 (.force 55 4 (.force 51 25 (.force 63 59 (.force 48 58 (.force 33 18 (.force 49 50 (.force 1 17 (.fork 61 41 57)))))))))]
    [20, 30, 40, 45] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2000401038_400420c080,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2000401038_4084208080,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2000401038_4004004208080,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_2000401038_4004218080,
     True.intro⟩

public theorem win_2010a8_1000000000408140 : Winning 28 0x2010a8 0x1000000000408140 :=
  nodePacked 38 0 false
    [(0xef5fdf0fbf1f6e07, .force 37 53 (.force 39 36 (.fork 55 4 23))),
    (0x80000000000010, .force 37 53 (.force 25 51 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))),
    (0x2000b000800000, .force 55 4 (.force 51 25 (.force 63 59 (.force 42 0 (.fork 46 29 34)))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000401038_8004400000841,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000401038_8004000020841,
     True.intro⟩

public theorem win_2010a8_1000000000508001 : Winning 28 0x2010a8 0x1000000000508001 :=
  nodePacked 40 1 false
    [(0xefffdeffbf8f6d06, .fork 6 4 9),
    (0x10, .force 9 6 (.force 1 13 (.force 41 61 (.force 43 42 (.force 63 23 (.force 29 46 (.fork 25 17 57))))))),
    (0x200, .force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.force 44 32 (.force 35 41 (.fork 51 19 25)))))))]
    [6, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040c041_1000004041408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040c041_1000005041008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20040c041_1001004041008,
     True.intro⟩

public theorem win_2010a8_1000000040408001 : Winning 28 0x2010a8 0x1000000040408001 :=
  nodePacked 45 1 false
    [(0xefffdeffbb8b6d06, .fork 6 4 9),
    (0x250, .force 37 53 (.force 41 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 23 43 (.force 39 55 (.force 38 36 (.fork 25 17 51)))))))))]
    [18, 20, 26, 40] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008a01_1000044041008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008a01_1000005041008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008a01_1000004441008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008a01_1001004041008,
     True.intro⟩

public theorem win_2010a8_1000000040408100 : Winning 28 0x2010a8 0x1000000040408100 :=
  nodePacked 45 0 false
    [(0xefffdfffbb9b6c07, .fork 6 4 9),
    (0x250, .force 37 53 (.force 41 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 42 0 (.fork 43 23 40)))))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008a01_1000044040018,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008a01_1000004440018,
     True.intro⟩

public theorem win_2010a8_1000010000408001 : Winning 28 0x2010a8 0x1000010000408001 :=
  nodePacked 20 1 false
    [(0xefffdeffbf8f6d06, .fork 6 4 9),
    (0x10, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 51 38 59))))))))),
    (0x200, .force 37 53 (.force 4 6 (.force 38 55 (.fork 36 39 52))))]
    [6, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_223028_8000402008201,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_223028_800040a008001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_223028_8008402008001,
     True.intro⟩

public theorem win_2010a8_1000200000408001 : Winning 28 0x2010a8 0x1000200000408001 :=
  nodePacked 30 1 false
    [(0xefffdeffbf8f6d06, .fork 6 4 9),
    (0x10, .force 9 6 (.force 13 1 (.force 37 53 (.force 25 49 (.force 38 51 (.force 39 36 (.force 23 55 (.force 63 43 (.fork 29 17 46))))))))),
    (0x200, .force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 18 33 (.force 51 25 (.force 19 35 (.force 16 17 (.force 26 31 (.fork 50 14 49)))))))))))]
    [6, 20, 40] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c041_1001004001408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c041_1001004041008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c041_1001204001008,
     True.intro⟩

public theorem win_2010a8_1000200000408100 : Winning 28 0x2010a8 0x1000200000408100 :=
  nodePacked 30 0 false
    [(0xefffdfffbf9f6c07, .fork 6 4 9),
    (0x10, .force 9 6 (.force 13 1 (.force 37 53 (.force 25 49 (.force 38 51 (.force 39 36 (.force 23 55 (.force 63 43 (.fork 29 17 46))))))))),
    (0x200, .force 4 6 (.force 38 55 (.force 25 51 (.force 29 17 (.force 31 28 (.force 26 16 (.force 14 50 (.fork 46 62 63))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c041_1001004001402,
     True.intro⟩

public theorem win_2010c8_4002408200 : Winning 28 0x2010c8 0x4002408200 :=
  nodePacked 0 1 false
    [(0xfdfffdbfed976c06, .fork 4 5 8),
    (0x20, .force 8 4 (.force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.force 24 56 (.force 60 20 (.force 36 48 (.fork 44 28 32))))))))),
    (0x100, .force 1 2 (.force 5 4 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))))]
    [4, 19, 28, 41, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_4002408210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_4002488200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_4012408200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_24002408200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_200004002408200,
     True.intro⟩

public theorem win_2010c8_1000040000408200 : Winning 28 0x2010c8 0x1000040000408200 :=
  nodePacked 48 0 false
    [(0x2401, .force 5 4 (.force 37 53 (.force 36 24 (.force 38 39 (.force 51 25 (.force 49 50 (.force 33 18 (.force 1 17 (.fork 41 45 61))))))))),
    (0x10002, .force 5 4 (.force 53 37 (.force 36 24 (.force 63 58 (.force 23 43 (.force 55 39 (.force 51 59 (.force 29 46 (.fork 25 17 38))))))))),
    (0x804802186004900, .force 4 5 (.force 55 38 (.force 23 39 (.force 36 24 (.force 52 20 (.force 53 54 (.fork 63 43 58))))))),
    (0x277a5b9e399e0000, .force 4 5 (.force 38 55 (.force 0 8 (.force 16 32 (.force 26 31 (.force 14 50 (.fork 2 1 10))))))),
    (0x8080004000000000, .force 4 5 (.force 18 33 (.force 0 8 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))))]
    [2, 4, 5, 30, 45, 62] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024000c1_8010024000800008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024000c1_8010024000000028,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024000c1_8010024000000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024000c1_8010024800000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024000c1_8010124000000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024000c1_80100a4000000008,
     True.intro⟩

public theorem win_201409_2000000870 : Winning 28 0x201409 0x2000000870 :=
  nodePacked 7 1 false
    [(0x3040000000500006, .force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 55 39 (.fork 51 38 59)))))),
    (0x4fbff09fff8fe300, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xb4000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.force 63 43 (.force 29 46 (.force 17 25 (.fork 51 34 59))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 16 31 (.force 44 28 (.fork 32 36 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2000000a22 : Winning 28 0x201409 0x2000000a22 :=
  nodePacked 13 2 false
    [(0x7b7bfb9ffbdf00c4, .force 4 8 (.force 38 55 (.force 14 15 (.force 26 50 (.fork 42 58 63))))),
    (0x48400000400c110, .force 63 42 (.force 29 46 (.force 23 43 (.force 22 20 (.force 61 45 (.fork 60 41 62)))))),
    (0x4000000000, .force 14 15 (.force 2 6 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000040000000000, .force 4 8 (.force 14 15 (.force 6 2 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2008000070 : Winning 28 0x201409 0x2008000070 :=
  nodePacked 7 1 false
    [(0x20000400206, .force 15 11 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x2fffd8ddf70fc900, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000250200902000, .force 1 2 (.force 41 61 (.force 11 15 (.force 9 8 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2008000222 : Winning 28 0x201409 0x2008000222 :=
  nodePacked 13 2 false
    [(0x7777bb9bf5ddc8c4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8000000000010, .force 15 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0x880404402020100, .force 14 15 (.force 2 6 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000040000000000, .force 4 8 (.force 14 15 (.force 6 2 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2080000070 : Winning 28 0x201409 0x2080000070 :=
  nodePacked 7 1 false
    [(0x2500000004008806, .force 63 42 (.force 23 43 (.force 29 46 (.force 25 17 (.force 55 39 (.fork 51 38 59)))))),
    (0x5aff79df7bdf6300, .force 1 2 (.force 41 61 (.force 11 15 (.force 26 56 (.fork 42 58 63))))),
    (0x820000000000, .force 15 11 (.force 14 13 (.force 42 63 (.force 26 58 (.force 38 50 (.force 34 46 (.fork 51 17 25))))))),
    (0x40000000000, .force 1 2 (.force 11 15 (.force 9 8 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 15 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2400000070 : Winning 28 0x201409 0x2400000070 :=
  nodePacked 7 1 false
    [(0x7000000000502206, .force 63 42 (.force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47)))))),
    (0xffff8dbff0fc900, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000800000, .force 2 1 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 18 30 (.fork 48 32 33))))))),
    (0x8000040000000000, .force 1 2 (.force 11 15 (.force 9 8 (.force 41 61 (.force 25 57 (.force 17 29 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2400000222 : Winning 28 0x201409 0x2400000222 :=
  nodePacked 13 2 false
    [(0x7f773b9addddc8c4, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x80004000000110, .force 14 15 (.force 63 42 (.force 46 29 (.force 23 43 (.force 22 20 (.force 62 30 (.fork 60 41 61))))))),
    (0x8008c40122020000, .force 4 8 (.force 14 15 (.force 6 2 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_42100000820 : Winning 28 0x201409 0x42100000820 :=
  nodePacked 47 1 false
    [(0x6246, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 31 15 (.force 23 43 (.force 27 19 (.fork 26 16 24))))))))),
    (0xffff7bdeffdf8190, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_42100010020 : Winning 28 0x201409 0x42100010020 :=
  nodePacked 47 1 false
    [(0x8cef08ce8cce8990, .force 6 9 (.fork 2 1 14)),
    (0x7310731073106006, .force 9 6 (.fork 8 4 11)),
    (0x40, .force 1 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x200, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 44 35 (.fork 60 28 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_42100020020 : Winning 28 0x201409 0x42100020020 :=
  nodePacked 47 1 false
    [(0xffff7bdeffdde006, .force 9 6 (.fork 8 4 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 15 (.force 26 16 (.force 29 46 (.fork 30 18 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_42100800020 : Winning 28 0x201409 0x42100800020 :=
  nodePacked 47 1 false
    [(0x6006, .force 9 6 (.fork 8 4 11)),
    (0xffff7bdeff5f8990, .force 6 9 (.fork 2 1 14)),
    (0x240, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_42108000020 : Winning 28 0x201409 0x42108000020 :=
  nodePacked 47 1 false
    [(0x6246, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 31 15 30))))))))),
    (0xffff7bdef7df8990, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_802000000070 : Winning 28 0x201409 0x802000000070 :=
  nodePacked 7 1 false
    [(0x4000000000000002, .force 42 63 (.force 26 58 (.force 31 16 (.force 11 15 (.force 41 56 (.force 60 22 (.fork 40 20 43))))))),
    (0x30100a1100d00004, .force 42 63 (.force 15 11 (.force 14 13 (.force 26 58 (.force 38 50 (.force 34 46 (.fork 51 17 25))))))),
    (0xfef71ceff0feb00, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 15 56)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_842000000070,
     True.intro⟩

public theorem win_201409_842000000050 : Winning 28 0x201409 0x842000000050 :=
  nodePacked 32 1 false
    [(0x2, .force 5 15 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 36 24 (.force 40 44 (.force 20 60 (.force 23 22 (.fork 63 43 46))))))))))),
    (0x4, .force 5 15 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))))),
    (0x4004000002402080, .force 5 15 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))),
    (0xbff07bd0fd98cb00, .force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xb000e00070000, .force 1 2 (.force 15 5 (.force 7 11 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.fork 44 28 36)))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201409_842000000070,
     True.intro⟩

public theorem win_201409_842000000060 : Winning 28 0x201409 0x842000000060 :=
  nodePacked 32 1 false
    [(0xe7ee0aceecceea86, .force 4 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1810711013100100, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1000000010000, .force 4 8 (.force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201409_842000000070,
     True.intro⟩

public theorem win_201409_842000000820 : Winning 28 0x201409 0x842000000820 :=
  nodePacked 32 1 false
    [(0x6246, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0xffff7bdeffdf8190, .force 2 1 (.fork 6 9 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_842000010020 : Winning 28 0x201409 0x842000010020 :=
  nodePacked 32 1 false
    [(0x8cef08ce8ccee006, .force 8 4 (.fork 9 6 11)),
    (0x7310731073100990, .force 2 1 (.fork 6 9 14)),
    (0x40, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x200, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 25 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_842000020020 : Winning 28 0x201409 0x842000020020 :=
  nodePacked 32 1 false
    [(0x6246, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0xffff7bdeffdd8990, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_842000800020 : Winning 28 0x201409 0x842000800020 :=
  nodePacked 32 1 false
    [(0x6246, .force 4 8 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0xffff7bdeff5f8990, .force 2 1 (.fork 6 9 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_842008000020 : Winning 28 0x201409 0x842008000020 :=
  nodePacked 32 1 false
    [(0xffff7bdef7dfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_2042000002020 : Winning 28 0x201409 0x2042000002020 :=
  nodePacked 25 1 false
    [(0xfffd7bdefddfc006, .force 9 6 (.fork 8 4 11)),
    (0xbd0, .force 1 2 (.force 17 29 (.fork 51 34 38)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601409_100421000000a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601409_108420000000a0,
     True.intro⟩

public theorem win_201409_2042002000020 : Winning 28 0x201409 0x2042002000020 :=
  nodePacked 13 1 false
    [(0xfffd7bdefddfc006, .force 8 4 (.fork 9 6 11)),
    (0xa90, .force 14 15 (.fork 2 1 6)),
    (0x40, .force 1 2 (.force 15 14 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 39 (.fork 4 8 38))))))))]
    [8, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201489_10042000400024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201489_10042100400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201489_10842000400020,
     True.intro⟩

public theorem win_201409_2042100000020 : Winning 28 0x201409 0x2042100000020 :=
  nodePacked 47 1 false
    [(0xfffd7bdefddfc006, .force 9 6 (.fork 8 4 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 15 (.force 26 16 (.force 30 18 (.fork 29 28 46)))))))))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104009028_800842000000500,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104009028_800842002000400,
     True.intro⟩

public theorem win_201409_2842000000020 : Winning 28 0x201409 0x2842000000020 :=
  nodePacked 32 1 false
    [(0x4246, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0xfffd7bdefddf8990, .force 6 9 (.fork 2 1 14))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201409_2842000002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100201409_2842002000020,
     True.intro⟩

public theorem win_201409_4002000000222 : Winning 28 0x201409 0x4002000000222 :=
  nodePacked 13 2 false
    [(0x7773bb9bfdddc8c4, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888004402020110, .force 14 15 (.force 63 42 (.force 23 43 (.force 20 22 (.force 46 29 (.force 62 30 (.fork 60 40 61))))))),
    (0x8000440000000000, .force 4 8 (.force 14 15 (.force 6 2 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_4042100000020 : Winning 28 0x201409 0x4042100000020 :=
  nodePacked 47 1 false
    [(0xfffb7bdeffdfe006, .force 9 6 (.fork 8 4 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 15 (.force 26 16 (.force 29 46 (.fork 30 18 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_4842000000020 : Winning 28 0x201409 0x4842000000020 :=
  nodePacked 32 1 false
    [(0x6246, .force 4 8 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0xfffb7bdeffdf8990, .force 2 1 (.fork 6 9 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_8002000000070 : Winning 28 0x201409 0x8002000000070 :=
  nodePacked 7 1 false
    [(0x20000000006, .force 15 11 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x5af7f95ff3df6300, .force 1 2 (.force 41 61 (.force 11 15 (.force 26 56 (.fork 42 58 63))))),
    (0x250000800c008800, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x40000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 22 60 (.force 20 23 (.force 26 56 (.force 16 31 (.force 24 28 (.fork 48 32 36))))))))),
    (0x8000000000000000, .force 1 2 (.force 11 15 (.force 8 9 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 56 24 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_20002000000070 : Winning 28 0x201409 0x20002000000070 :=
  nodePacked 7 1 false
    [(0x77573002dd5deb06, .force 63 42 (.force 29 46 (.force 23 43 (.force 55 39 (.force 25 17 (.fork 51 38 59)))))),
    (0x8888800422020000, .force 1 2 (.force 11 15 (.force 8 9 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 56 24 26))))))),
    (0x4b9900800000, .force 11 15 (.force 8 9 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x4000000000, .force 1 2 (.force 15 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 42 43))))))))),
    (0x40000000000, .force 1 2 (.force 15 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_20042100000020 : Winning 28 0x201409 0x20042100000020 :=
  nodePacked 47 1 false
    [(0x8ccf08ce8ccf8990, .force 6 9 (.fork 2 1 14)),
    (0x7310731073106006, .force 9 6 (.fork 8 4 11)),
    (0x40, .force 1 2 (.force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))),
    (0x200, .force 4 8 (.force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.fork 51 25 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_20842000000020 : Winning 28 0x201409 0x20842000000020 :=
  nodePacked 32 1 false
    [(0x8ccf08ce8ccfe006, .force 8 4 (.fork 9 6 11)),
    (0x7310731073100990, .force 2 1 (.fork 6 9 14)),
    (0x40, .force 4 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x200, .force 1 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_40002000000222 : Winning 28 0x201409 0x40002000000222 :=
  nodePacked 13 2 false
    [(0x7737fb9bddddc804, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x8880044020201d0, .force 14 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 62 30 (.fork 60 41 61))))))),
    (0x8000000020000000, .force 4 8 (.force 14 15 (.force 2 6 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 50 18 26))))))),
    (0x40000000000, .force 4 8 (.force 14 15 (.force 38 55 (.force 25 51 (.force 17 29 (.force 26 50 (.force 16 31 (.force 18 19 (.fork 48 32 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_40042100000020 : Winning 28 0x201409 0x40042100000020 :=
  nodePacked 47 1 false
    [(0xffbf7bdeffdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 15 (.force 26 16 (.force 30 18 (.fork 29 28 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_40842000000020 : Winning 28 0x201409 0x40842000000020 :=
  nodePacked 32 1 false
    [(0xffbf7bdeffdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_80042100000020 : Winning 28 0x201409 0x80042100000020 :=
  nodePacked 47 1 false
    [(0xff7f7bdeffdfe006, .force 9 6 (.fork 8 4 11)),
    (0xbd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 15 (.force 26 16 (.force 30 18 (.fork 29 28 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_80044400000010 : Winning 28 0x201409 0x80044400000010 :=
  nodePacked 46 1 false
    [(0x4246, .force 15 5 (.force 7 11 (.force 63 29 (.force 31 47 (.force 26 16 (.force 23 43 (.force 27 19 (.force 24 25 (.fork 48 36 37))))))))),
    (0xff7fbbbbffdfa9a0, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_80444000000010 : Winning 28 0x201409 0x80444000000010 :=
  nodePacked 34 1 false
    [(0x4246, .force 15 5 (.force 7 11 (.force 51 17 (.force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.force 28 25 (.fork 60 41 44))))))))),
    (0xff7fbbbbffdfa9a0, .force 2 1 (.fork 6 9 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_80842000000020 : Winning 28 0x201409 0x80842000000020 :=
  nodePacked 32 1 false
    [(0xff7f7bdeffdfe006, .force 8 4 (.fork 9 6 11)),
    (0xbd0, .force 1 2 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_400002000000070 : Winning 28 0x201409 0x400002000000070 :=
  nodePacked 7 1 false
    [(0x2000020000000006, .force 11 15 (.force 63 42 (.force 29 46 (.force 17 25 (.force 43 23 (.force 59 27 (.fork 51 34 55))))))),
    (0x4bff71deff0feb00, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x90008c0100d00000, .force 1 2 (.force 11 15 (.force 9 8 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_800002000000070 : Winning 28 0x201409 0x800002000000070 :=
  nodePacked 7 1 false
    [(0x2000020000000006, .force 15 11 (.force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x7eff1cfff0feb00, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0100c1000d00000, .force 1 2 (.force 11 15 (.force 41 61 (.force 9 8 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_80000020004000a0 : Winning 28 0x201409 0x80000020004000a0 :=
  nodePacked 52 1 false
    [(0x6246, .force 4 8 (.force 20 36 (.force 60 40 (.force 38 55 (.force 44 28 (.force 35 41 (.fork 51 19 25))))))),
    (0x7fefffdfff9f8910, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_8002002002000020 : Winning 28 0x201409 0x8002002002000020 :=
  nodePacked 13 1 false
    [(0x7ffdffdffddfc006, .force 8 4 (.fork 9 6 11)),
    (0xb90, .force 2 1 (.fork 14 6 15)),
    (0x40, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201409_8021002000000020 : Winning 28 0x201409 0x8021002000000020 :=
  nodePacked 58 1 false
    [(0x8ce8ccf88cf0990, .force 2 1 (.fork 6 9 14)),
    (0x7310731073106006, .force 8 4 (.fork 9 6 11)),
    (0x8200, .force 26 42 (.force 31 16 (.force 4 8 (.force 38 55 (.force 50 14 (.force 54 62 (.force 22 6 (.force 20 23 (.fork 60 40 41))))))))),
    (0x40, .force 26 42 (.force 31 16 (.force 1 2 (.force 41 61 (.force 56 11 (.force 57 59 (.force 25 9 (.force 17 29 (.fork 51 34 38)))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_106418000_8000842080000001,
     True.intro⟩

public theorem win_201409_8420002000000020 : Winning 28 0x201409 0x8420002000000020 :=
  nodePacked 48 1 false
    [(0x8ce8ccf8ccf8990, .force 6 9 (.fork 2 1 14)),
    (0x7310731073106006, .force 9 6 (.fork 8 4 11)),
    (0x40, .force 24 36 (.force 16 32 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0x200, .force 18 33 (.force 16 32 (.force 17 19 (.force 25 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201481_10002000408010 : Winning 28 0x201481 0x10002000408010 :=
  nodePacked 26 1 false
    [(0x7beffbcffb8f6b6e, .fork 42 58 63),
    (0x400000000000000, .force 16 31 (.force 63 42 (.force 29 46 (.force 25 17 (.force 24 27 (.fork 48 32 36))))))]
    [20, 36, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401841_100020005000108,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401841_100030004000108,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401841_100024004000108,
     moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2481841_108020014000108),
     True.intro⟩

public theorem win_201481_10002000500010 : Winning 28 0x201481 0x10002000500010 :=
  nodePacked 36 1 false
    [(0x7beefbce7a8eeb6e, .force 42 63 (.force 26 58 (.force 48 24 (.fork 16 31 32)))),
    (0x8401040185010000, .force 15 5 (.force 3 11 (.force 2 1 (.fork 6 9 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201481_10003000400010 : Winning 28 0x201481 0x10003000400010 :=
  nodePacked 20 1 false
    [(0x6a6e, .force 42 63 (.force 26 58 (.force 16 31 (.force 28 24 (.fork 60 40 44))))),
    (0xffefff0fff8f0100, .force 15 5 (.force 3 11 (.force 2 1 (.fork 6 9 14)))),
    (0x8000, .force 40 60 (.force 42 63 (.force 26 58 (.force 41 43 (.force 56 11 (.force 24 8 (.fork 16 28 31)))))))]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_222409_2022202000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_222409_2202202000002,
     True.intro⟩

end TicTacToe.Qubic
