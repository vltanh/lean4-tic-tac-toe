module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_202088_2002002000400 : Winning 29 0x202088 0x2002002000400 :=
  nodePacked 63 0 false
    [(0x3220070000500007, .force 23 43 (.force 39 55 (.force 15 11 (.force 27 51 (.fork 31 19 47))))),
    (0x4dddf0dffd0fdb70, .force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x80000800000, .force 15 11 (.force 0 42 (.force 1 2 (.force 9 5 (.fork 12 6 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_2002002000800 : Winning 29 0x202088 0x2002002000800 :=
  nodePacked 0 1 false
    [(0x4000000000000006, .force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.force 22 20 (.force 41 60 (.force 35 44 (.fork 51 19 59)))))))),
    (0xffdf8ddfd0dd770, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd20000, .force 1 2 (.force 9 5 (.force 12 6 (.force 61 41 (.force 63 42 (.force 62 60 (.fork 29 45 46))))))),
    (0x50200000000, .force 1 2 (.force 5 9 (.force 4 6 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39))))))),
    (0x3000020000000000, .force 1 2 (.force 9 5 (.force 12 6 (.force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 23 39 43)))))))),
    (0x8000000000000000, .force 1 2 (.force 5 9 (.force 4 6 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 22 (.fork 12 8 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_2002002001000 : Winning 29 0x202088 0x2002002001000 :=
  nodePacked 38 0 false
    [(0x107, .force 4 55 (.force 6 5 (.force 22 54 (.force 23 20 (.force 60 41 (.force 63 43 (.force 61 62 (.force 45 29 (.fork 15 11 30))))))))),
    (0xce60, .force 55 4 (.force 23 39 (.force 22 20 (.force 63 43 (.force 41 60 (.force 0 42 (.fork 1 2 61))))))),
    (0xff7dff9ffddf0000, .force 4 55 (.force 5 6 (.force 15 11 (.force 0 10 (.fork 1 2 9)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202008201_1002000040028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202008201_1002000040408,
     True.intro⟩

public theorem win_202088_2002002004000 : Winning 29 0x202088 0x2002002004000 :=
  nodePacked 0 1 false
    [(0x8e66, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 55 39 (.force 38 4 (.force 35 44 (.fork 51 19 59)))))))),
    (0xfffdffdffddf1110, .force 1 2 (.force 15 11 (.fork 5 9 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_2002002008000 : Winning 29 0x202088 0x2002002008000 :=
  nodePacked 38 0 false
    [(0x270000000001661, .force 55 4 (.force 23 39 (.force 63 43 (.force 51 59 (.force 35 19 (.force 41 44 (.fork 22 20 60))))))),
    (0x7d0cf19ff90f4806, .force 4 55 (.force 6 5 (.force 22 54 (.force 23 20 (.force 12 9 (.force 63 43 (.fork 0 8 42))))))),
    (0xd00100, .force 4 55 (.force 5 6 (.force 1 9 (.force 0 2 (.force 41 61 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 35 19 44))))))))),
    (0x20000000000, .force 55 4 (.force 23 39 (.force 22 20 (.force 6 54 (.force 9 12 (.force 1 5 (.force 0 2 (.fork 63 42 43)))))))),
    (0x80000c0000000000, .force 55 4 (.force 23 39 (.force 22 20 (.force 6 54 (.force 9 12 (.force 1 5 (.fork 41 60 61)))))))]
    [4, 26, 48, 55] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202008201_1020000040028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202008201_1001020000040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202008201_1020000440008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202008201_1020000040408,
     True.intro⟩

public theorem win_202088_2022002000000 : Winning 29 0x202088 0x2022002000000 :=
  nodePacked 23 0 false
    [(0x7c755555f0575577, .force 43 63 (.force 15 11 (.force 39 55 (.force 51 27 (.fork 35 19 47))))),
    (0x100000004008800, .force 22 20 (.force 63 43 (.force 42 0 (.force 62 2 (.force 60 61 (.force 55 39 (.force 38 4 (.force 54 6 (.fork 51 57 59))))))))),
    (0x8008880809080000, .force 15 11 (.force 55 39 (.force 22 20 (.force 38 4 (.force 6 54 (.fork 12 9 14)))))),
    (0x80008000000000, .force 63 43 (.force 15 11 (.force 47 31 (.force 12 14 (.force 9 6 (.force 5 1 (.fork 0 10 42)))))))]
    [9, 33, 45, 57] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2880a0_1e400000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2880a0_56400000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2880a0_16440000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2880a0_17400000,
     True.intro⟩

public theorem win_202088_22002002000000 : Winning 29 0x202088 0x22002002000000 :=
  nodePacked 61 0 false
    [(0xdfddfddffddf0111, .force 15 11 (.force 12 14 (.force 9 6 (.fork 1 5 41)))),
    (0x20000000002, .force 15 11 (.force 45 29 (.force 60 30 (.force 63 62 (.force 23 43 (.force 20 22 (.fork 0 40 42))))))),
    (0xde64, .force 41 1 (.force 60 22 (.force 63 62 (.force 42 0 (.fork 43 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202088_202002002000000 : Winning 29 0x202088 0x202002002000000 :=
  nodePacked 41 0 false
    [(0xcdfddddd9d9d5775, .force 61 1 (.force 45 29 (.force 15 11 (.fork 60 22 30)))),
    (0x8802, .force 22 60 (.force 23 20 (.force 55 39 (.force 63 43 (.force 38 4 (.force 35 44 (.fork 51 19 59))))))),
    (0x1000200260420000, .force 15 11 (.force 12 14 (.force 9 6 (.fork 1 5 61))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_501028_8e01,
     True.intro⟩

public theorem win_208003_20248 : Winning 29 0x208003 0x20248 :=
  nodePacked 12 2 false
    [(0xff50ff9dfbd90084, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 37 48 (.fork 5 10 53)))))),
    (0xaf006204046d30, .force 61 41 (.force 63 42 (.force 46 29 (.force 60 62 (.force 40 20 (.force 44 28 (.fork 45 30 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_21208 : Winning 29 0x208003 0x21208 :=
  nodePacked 6 2 false
    [(0x7bfeb3de5b5c6994, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1000000800020, .force 61 41 (.force 63 42 (.force 60 62 (.force 30 45 (.force 31 47 (.force 28 29 (.force 16 26 (.fork 20 24 40)))))))),
    (0x400, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 7 4 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 30 18 45))))))))))),
    (0x184010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))),
    (0x402020000000, .force 5 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.fork 20 23 40))))))))),
    (0x84000c0000000000, .force 5 10 (.force 4 7 (.force 37 53 (.force 38 55 (.force 41 61 (.force 33 45 (.force 35 44 (.force 32 34 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_70008 : Winning 29 0x208003 0x70008 :=
  nodePacked 19 2 false
    [(0x892108900004, .force 5 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))),
    (0xffe70dc77007ff0, .force 63 42 (.force 31 47 (.force 23 27 (.force 61 41 (.force 60 62 (.fork 20 22 40)))))),
    (0xd000060080400000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x2000000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 42 63 (.fork 25 49 59)))))))]
    [33, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288003_200070008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288003_1000000070008,
     True.intro⟩

public theorem win_208003_b0008 : Winning 29 0x208003 0xb0008 :=
  nodePacked 18 2 false
    [(0x49d4ddd5bb907bd4, .force 41 61 (.force 5 10 (.force 37 53 (.force 26 48 (.force 45 33 (.fork 30 22 60)))))),
    (0x22002000000420, .force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x3601220244400000, .force 42 63 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 25 59 (.fork 37 49 53))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 48 26 (.force 36 24 (.fork 38 39 51))))))))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_248003_8000b0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_248003_80000000b0008,
     True.intro⟩

public theorem win_208003_e0008 : Winning 29 0x208003 0xe0008 :=
  nodePacked 16 2 false
    [(0x7ff67bf57bd07ff4, .force 63 42 (.fork 31 26 47)),
    (0x8000840284000000, .force 48 32 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218003_8000e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218003_10000000e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218003_80000000e0008,
     True.intro⟩

public theorem win_208003_200060008 : Winning 29 0x208003 0x200060008 :=
  nodePacked 48 2 false
    [(0xffdeffddfbd07bd4, .force 5 10 (.fork 37 26 53)),
    (0x20002000080420, .force 16 32 (.force 31 26 (.fork 63 42 47))),
    (0x4000000, .force 5 10 (.force 53 37 (.fork 63 42 58)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004220001_2000002002022,
     True.intro⟩

public theorem win_208003_8000a0008 : Winning 29 0x208003 0x8000a0008 :=
  nodePacked 51 2 false
    [(0x7fd67bd57bd07bd4, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 27 39 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 26 24 (.fork 31 16 47))))))),
    (0x8021842284000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 38 25 (.fork 4 8 55)))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_8000b00080,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_80000000b00080,
     True.intro⟩

public theorem win_208003_80008020800 : Winning 29 0x208003 0x80008020800 :=
  nodePacked 59 2 false
    [(0x73fef3de735c73d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x401002184810008, .force 5 10 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 42 8 63))))),
    (0x420, .force 63 42 (.force 41 61 (.force 3 2 (.force 31 47 (.force 26 16 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))))),
    (0x8000040000000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_200040440000 : Winning 29 0x208003 0x200040440000 :=
  nodePacked 26 2 false
    [(0x7bffdbffbb9b7bdc, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 16 31 (.fork 48 32 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_200044400000 : Winning 29 0x208003 0x200044400000 :=
  nodePacked 18 2 false
    [(0x400000000000000c, .force 5 10 (.force 13 9 (.force 37 53 (.force 42 63 (.force 25 49 (.force 8 59 (.fork 12 4 14))))))),
    (0xbff0dbf1bb907ff0, .force 3 2 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0xf000e000b0000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x40000000000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 34 50 (.force 38 55 (.fork 51 17 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_220240000000 : Winning 29 0x208003 0x220240000000 :=
  nodePacked 37 2 false
    [(0xffdfddddbfdf7bdc, .fork 5 10 53),
    (0x20000000000420, .force 42 63 (.force 32 47 (.fork 48 16 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_222040000000 : Winning 29 0x208003 0x222040000000 :=
  nodePacked 33 2 false
    [(0x400000c, .force 5 10 (.force 17 49 (.force 13 9 (.force 25 29 (.force 51 34 (.fork 12 14 38)))))),
    (0x100000000007ff0, .force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0xfeffddddbbdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000000060008 : Winning 29 0x208003 0x1000000060008 :=
  nodePacked 33 2 false
    [(0xdfdeddddffd07bd4, .force 5 10 (.force 41 61 (.fork 37 45 53))),
    (0x20002000000420, .force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x2000220000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 37 49 53)))))))]
    [16, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208003_1000000070008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208003_10000000e0008,
     True.intro⟩

public theorem win_208003_1000200020008 : Winning 29 0x208003 0x1000200020008 :=
  nodePacked 18 2 false
    [(0xd02104010004, .force 5 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))),
    (0xffe09dc3b987ff0, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 22 (.force 60 45 (.fork 61 41 62)))))),
    (0x70002200c0400000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 37 49 53))))))),
    (0x8000040000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 53 37 (.force 61 41 (.force 45 29 (.force 57 49 (.force 60 30 (.force 51 54 (.force 38 25 (.fork 4 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2040000400004 : Winning 29 0x208003 0x2040000400004 :=
  nodePacked 62 3 false
    [(0xffd90ff0b9b49d8, .force 61 41 (.force 60 63 (.force 45 30 (.force 13 29 (.fork 5 9 10))))),
    (0x84000420, .force 61 41 (.force 60 63 (.force 40 20 (.force 30 45 (.force 14 46 (.force 12 13 (.force 44 28 (.force 8 4 (.force 36 32 (.fork 24 48 56)))))))))),
    (0x690070043200, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))))),
    (0x20000000000, .force 5 10 (.force 13 9 (.force 14 12 (.force 30 46 (.force 60 45 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 47 61))))))))),
    (0x1000000000000000, .force 5 10 (.force 9 13 (.force 41 61 (.force 57 25 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 56 11 (.force 59 58 (.force 51 55 (.force 34 17 (.force 39 27 (.force 38 36 (.force 14 50 (.force 35 44 (.fork 33 32 45))))))))))))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 14 12 (.force 37 53 (.force 61 41 (.force 30 46 (.force 29 45 (.force 31 28 (.fork 26 16 48)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244208000_1600000040008,
     True.intro⟩

public theorem win_208003_8000000090008 : Winning 29 0x208003 0x8000000090008 :=
  nodePacked 35 2 false
    [(0x104000007b54, .force 42 63 (.force 5 10 (.force 37 53 (.force 47 32 (.force 43 39 (.fork 41 40 61)))))),
    (0x80000000000420, .force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0xdf77edb7ffd00080, .force 5 10 (.force 13 9 (.force 12 14 (.force 41 61 (.force 38 44 (.fork 4 8 55)))))),
    (0x2000020000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 42 63 (.fork 25 49 59)))))))]
    [17, 18] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_10000000d0001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_10000000b0001,
     True.intro⟩

public theorem win_208003_80000000a0008 : Winning 29 0x208003 0x80000000a0008 :=
  nodePacked 35 2 false
    [(0x7bd67bd77bd07bd4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000420, .force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))),
    (0x8401840084000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 41 61 (.force 38 44 (.fork 4 8 55)))))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_10000000d0001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_1000000070001,
     True.intro⟩

public theorem win_208003_8000800010008 : Winning 29 0x208003 0x8000800010008 :=
  nodePacked 19 2 false
    [(0xdfd5dd95fdd44094, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x22204202023f60, .force 63 42 (.force 31 47 (.force 23 27 (.force 20 22 (.force 60 40 (.fork 61 41 62)))))),
    (0x2000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))),
    (0x2000020000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 42 63 (.fork 25 49 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8000800020008 : Winning 29 0x208003 0x8000800020008 :=
  nodePacked 19 2 false
    [(0x7bd67bd6fbd47bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 47 31 (.fork 46 12 44))))))),
    (0x840000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 27 23 (.force 25 24 (.fork 13 9 49))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 25 49 (.force 48 26 (.force 32 16 (.fork 42 47 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_11000000400080 : Winning 29 0x208003 0x11000000400080 :=
  nodePacked 37 2 false
    [(0xeeceffdfff9f7b5c, .fork 5 10 53),
    (0x20000000000420, .force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000208003_111000000400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000208003_1011000000400080,
     True.intro⟩

public theorem win_208003_11002000400000 : Winning 29 0x208003 0x11002000400000 :=
  nodePacked 7 2 false
    [(0x4, .force 5 10 (.force 6 4 (.force 9 13 (.fork 3 11 12)))),
    (0x8, .force 5 10 (.force 13 9 (.force 12 14 (.fork 4 6 8)))),
    (0xeeeeffdfff9f7770, .fork 3 2 11),
    (0x800, .force 5 10 (.force 6 4 (.force 9 13 (.fork 3 2 12))))]
    [56, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208083_111002000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208083_1011002000400000,
     True.intro⟩

public theorem win_208003_111000000400000 : Winning 29 0x208003 0x111000000400000 :=
  nodePacked 60 2 false
    [(0x4acef0dfff8f7f7c, .force 41 61 (.force 42 63 (.fork 40 20 43))),
    (0xa4200f0000100000, .force 5 10 (.force 13 9 (.force 12 14 (.force 28 44 (.force 30 45 (.force 29 31 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))))]
    [7, 37] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_800800d000000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002400048_800000d008000,
     True.intro⟩

public theorem win_208003_800080000020800 : Winning 29 0x208003 0x800080000020800 :=
  nodePacked 27 2 false
    [(0x73dcf7cff0dd40dc, .force 5 10 (.force 37 53 (.force 26 48 (.force 25 24 (.fork 13 9 49))))),
    (0x423003007003720, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 31 (.fork 51 35 39)))))),
    (0x8000000000000000, .force 3 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000000030001000 : Winning 29 0x208003 0x1000000030001000 :=
  nodePacked 44 2 false
    [(0x6bde6bdf0bde6bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 41 61 (.force 3 2 (.force 35 38 (.force 63 42 (.force 43 23 (.fork 47 31 39)))))),
    (0x840000000000, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32))))))]
    [30, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1000001110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1000010110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1001000000110001,
     True.intro⟩

public theorem win_208003_1000000040440000 : Winning 29 0x208003 0x1000000040440000 :=
  nodePacked 26 2 false
    [(0xeffefdde0b9a7ff4, .force 16 31 (.fork 48 32 37)),
    (0x10021b0010008, .force 41 61 (.force 10 5 (.fork 42 58 63))),
    (0x20000000000, .force 3 2 (.force 10 5 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000000044040000 : Winning 29 0x208003 0x1000000044040000 :=
  nodePacked 22 2 false
    [(0xc, .force 5 10 (.force 9 13 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffffbffbb9b7ff0, .force 42 63 (.fork 2 3 62)),
    (0xe000040000000000, .force 3 2 (.force 7 11 (.force 37 52 (.fork 5 10 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000000050001000 : Winning 29 0x208003 0x1000000050001000 :=
  nodePacked 44 2 false
    [(0x6bde6bdf0bde6bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 41 61 (.force 3 2 (.force 35 38 (.force 63 42 (.force 43 23 (.fork 47 31 39)))))),
    (0x8000840000000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1000001110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1000011010001,
     True.intro⟩

public theorem win_208003_1000000070000000 : Winning 29 0x208003 0x1000000070000000 :=
  nodePacked 31 2 false
    [(0x6fff6bff0fdf6ffc, .fork 63 42 47),
    (0x8000840000000000, .force 5 10 (.force 37 53 (.fork 26 16 48)))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2081108_8000000088808000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2081108_8000800088800000,
     True.intro⟩

public theorem win_208003_1000000090001000 : Winning 29 0x208003 0x1000000090001000 :=
  nodePacked 44 2 false
    [(0x6bde6bde0ace6bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000420, .force 3 2 (.force 7 11 (.force 41 61 (.force 38 35 (.force 55 4 (.force 63 42 (.fork 23 39 43))))))),
    (0x8401840105110000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1000010110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1000011010001,
     True.intro⟩

public theorem win_208003_10000000b0000000 : Winning 29 0x208003 0x10000000b0000000 :=
  nodePacked 30 2 false
    [(0x2bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 18 22 33)))))),
    (0xefffefff0fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1401088_1000010110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1401088_1000110110000,
     True.intro⟩

public theorem win_208003_10000000d0000000 : Winning 29 0x208003 0x10000000d0000000 :=
  nodePacked 29 2 false
    [(0xcfffcdff0f9f49d4, .force 5 10 (.force 61 41 (.fork 13 9 45))),
    (0x2000220000402628, .force 25 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))]
    [12, 44] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1000011010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_501088_1000111010000,
     True.intro⟩

public theorem win_208003_10000000e0000000 : Winning 29 0x208003 0x10000000e0000000 :=
  nodePacked 28 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 25 (.force 39 55 (.fork 51 27 35)))))))),
    (0xefffffff0fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000100030000000 : Winning 29 0x208003 0x1000100030000000 :=
  nodePacked 12 2 false
    [(0xefffefff0fdf09dc, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000808880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000880880000,
     True.intro⟩

public theorem win_208003_1000100040001000 : Winning 29 0x208003 0x1000100040001000 :=
  nodePacked 28 2 false
    [(0x6bde6bdeab9a6bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420002100440420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8001840004010000, .force 5 10 (.force 13 9 (.force 3 2 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000100050000000 : Winning 29 0x208003 0x1000100050000000 :=
  nodePacked 12 2 false
    [(0xefffefff0fdf09dc, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000808880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000888080000,
     True.intro⟩

public theorem win_208003_1000100090000000 : Winning 29 0x208003 0x1000100090000000 :=
  nodePacked 12 2 false
    [(0xefffefff0fdf09dc, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000880880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_8000888080000,
     True.intro⟩

public theorem win_208003_1000400040004000 : Winning 29 0x208003 0x1000400040004000 :=
  nodePacked 62 2 false
    [(0xc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2fffb9ffbf9f3ff0, .force 2 3 (.fork 42 22 63)),
    (0x8000060000400000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1010002000000080 : Winning 29 0x208003 0x1010002000000080 :=
  nodePacked 22 2 false
    [(0x4000000000c, .force 5 10 (.force 9 13 (.force 23 20 (.force 41 61 (.force 25 57 (.force 19 28 (.force 27 31 (.force 51 39 (.fork 17 29 34))))))))),
    (0x2eeefbdfff9f7f70, .force 2 3 (.fork 42 62 63)),
    (0x4000000000000000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 63 (.force 61 41 (.force 25 59 (.fork 29 17 45))))))))),
    (0x8000000000000000, .force 2 3 (.force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 42 62 (.force 61 41 (.force 25 59 (.fork 29 17 45)))))))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100c_8088004000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100c_8880004000000010,
     True.intro⟩

public theorem win_208003_1010002000400000 : Winning 29 0x208003 0x1010002000400000 :=
  nodePacked 7 2 false
    [(0x4, .force 5 10 (.force 6 4 (.force 9 13 (.fork 3 11 12)))),
    (0x8, .force 41 61 (.force 5 10 (.force 13 9 (.force 12 14 (.fork 4 6 8))))),
    (0xeeeeffdfff9f7770, .fork 3 2 11),
    (0x800, .force 5 10 (.force 6 4 (.force 9 13 (.fork 3 2 12))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208083_1011002000400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208083_1110002000400000,
     True.intro⟩

public theorem win_208003_1011000000400000 : Winning 29 0x208003 0x1011000000400000 :=
  nodePacked 56 2 false
    [(0xaeef9dffb9f735c, .force 41 61 (.force 26 11 (.force 10 5 (.fork 42 58 63)))),
    (0x4000000000000420, .force 2 3 (.force 41 61 (.force 63 42 (.force 26 11 (.fork 31 16 47))))),
    (0x40000000800, .force 5 10 (.force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xa400020004000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [7, 37] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_203401000_222040008000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_203401000_1000222000008000,
     True.intro⟩

public theorem win_208003_1011000040000000 : Winning 29 0x208003 0x1011000040000000 :=
  nodePacked 56 2 false
    [(0x88c, .force 5 10 (.force 63 42 (.force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0xceeefddfbb9f7770, .force 3 2 (.force 11 7 (.fork 41 26 61))),
    (0x2000022004400000, .force 3 2 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1011002000000000 : Winning 29 0x208003 0x1011002000000000 :=
  nodePacked 56 2 false
    [(0xeee79df7b9e777c, .force 41 61 (.force 26 11 (.force 31 16 (.fork 63 42 47)))),
    (0x800, .force 10 5 (.force 2 3 (.force 14 6 (.force 12 13 (.force 4 8 (.force 42 63 (.force 38 55 (.fork 26 50 58)))))))),
    (0xe000860084010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 7 11 (.fork 6 4 12)))))]
    [7, 22] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_203401000_1000222040000000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_203401000_1000222000008000,
     True.intro⟩

public theorem win_208003_1048000040000000 : Winning 29 0x208003 0x1048000040000000 :=
  nodePacked 57 2 false
    [(0xcdb7fdffbddf59dc, .force 5 10 (.force 9 13 (.fork 41 25 61))),
    (0x2000020002002620, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 43 23 (.force 59 27 (.force 58 56 (.fork 48 37 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1101000040000000 : Winning 29 0x208003 0x1101000040000000 :=
  nodePacked 52 2 false
    [(0x88c, .force 63 42 (.force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x6eeef1dfbb0f7770, .force 3 2 (.force 7 11 (.force 22 37 (.force 23 20 (.fork 63 42 43))))),
    (0x80000e2004d00000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1110000040000000 : Winning 29 0x208003 0x1110000040000000 :=
  nodePacked 48 2 false
    [(0xeeeeffde3bde7ffc, .force 16 32 (.fork 26 31 37)),
    (0x2184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1110002000000000 : Winning 29 0x208003 0x1110002000000000 :=
  nodePacked 48 2 false
    [(0x4eee79de7b9e7f7c, .force 16 32 (.force 31 26 (.force 41 61 (.fork 63 42 47)))),
    (0xa000860184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [7, 22] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004220001_100d001000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004220001_100d000001000,
     True.intro⟩

public theorem win_208003_1208000040000000 : Winning 29 0x208003 0x1208000040000000 :=
  nodePacked 54 2 false
    [(0x6d967bde3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x8021842184010000, .force 5 10 (.force 3 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1240000040000000 : Winning 29 0x208003 0x1240000040000000 :=
  nodePacked 51 2 false
    [(0xc8800c8008c0088c, .force 17 34 (.force 25 29 (.force 49 33 (.force 13 37 (.fork 5 9 10))))),
    (0x2537f37fb71f7770, .force 27 39 (.force 3 2 (.force 11 7 (.force 63 42 (.fork 43 23 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000000020028 : Winning 29 0x208003 0x2000000000020028 :=
  nodePacked 12 2 false
    [(0xfff0bff0fdd0fd4, .force 63 42 (.force 14 13 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x6000, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.force 31 47 (.force 26 16 (.force 24 27 (.fork 48 36 37)))))))),
    (0xd000d40050000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x2000a0000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 37 36 (.force 26 48 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000002000024 : Winning 29 0x208003 0x2000000002000024 :=
  nodePacked 60 3 false
    [(0xcffadeda11025fd8, .force 20 40 (.force 22 23 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))),
    (0x40004a00d2000, .force 45 30 (.force 20 40 (.force 22 23 (.force 41 3 (.force 37 33 (.force 48 26 (.fork 52 7 56))))))),
    (0x10000900000, .force 45 30 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 41 33 (.force 11 56 (.fork 3 7 22)))))))),
    (0x400000, .force 45 30 (.force 40 20 (.force 42 63 (.force 41 43 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))),
    (0x4000000, .force 45 30 (.force 20 40 (.force 22 23 (.force 41 3 (.force 37 33 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))))),
    (0x1002108000000, .force 20 40 (.force 22 23 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 63 42 47)))))),
    (0x200040000000, .force 42 63 (.force 20 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 37 52 (.force 32 47 (.fork 48 16 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000006000004 : Winning 29 0x208003 0x2000000006000004 :=
  nodePacked 22 3 false
    [(0x90012b0240040008, .force 5 10 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x4fded4ddb00b7bd0, .force 20 23 (.force 60 40 (.force 41 3 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x20002000000020, .force 63 42 (.force 47 31 (.force 23 20 (.force 43 3 (.force 39 35 (.force 55 7 (.fork 51 27 59))))))),
    (0x400, .force 20 23 (.force 60 40 (.force 41 3 (.force 45 30 (.force 37 33 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))))),
    (0x900000, .force 5 10 (.force 9 13 (.force 37 53 (.force 7 52 (.force 3 11 (.fork 6 4 12))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100c_400000000e000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100c_4000000007000002,
     True.intro⟩

public theorem win_208003_2000002000020008 : Winning 29 0x208003 0x2000002000020008 :=
  nodePacked 12 2 false
    [(0xdfffffdfffdd09d4, .force 5 10 (.fork 13 9 14)),
    (0x620, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x6000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 10 5 (.force 26 58 (.fork 27 24 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000002002000004 : Winning 29 0x208003 0x2000002002000004 :=
  nodePacked 13 3 false
    [(0xdfffffdffddf59d8, .fork 5 9 10),
    (0x200, .force 12 14 (.force 8 4 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))),
    (0x400, .force 9 5 (.force 12 14 (.force 6 3 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208091_80002000400120,
     True.intro⟩

public theorem win_208003_2000100010001000 : Winning 29 0x208003 0x2000100010001000 :=
  nodePacked 60 2 false
    [(0x34800d0000c, .force 5 10 (.force 37 53 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0xcfffecb7ef0f6ff0, .force 3 2 (.force 22 41 (.fork 20 23 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2004000000000028 : Winning 29 0x208003 0x2004000000000028 :=
  nodePacked 51 2 false
    [(0x5773fbbbdddd6c04, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x88800440000013d0, .force 27 39 (.force 17 34 (.force 25 29 (.force 49 33 (.force 26 24 (.fork 37 13 48)))))),
    (0x422020000, .force 63 42 (.force 31 47 (.force 39 27 (.force 26 16 (.force 37 48 (.force 38 36 (.fork 55 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_3000000010001000 : Winning 29 0x208003 0x3000000010001000 :=
  nodePacked 44 2 false
    [(0x49dc6bdf6bde6bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x623002004010420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x840080000000, .force 5 10 (.force 13 9 (.force 3 2 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 48 18 26)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100401088_1011000000010001,
     True.intro⟩

end TicTacToe.Qubic
