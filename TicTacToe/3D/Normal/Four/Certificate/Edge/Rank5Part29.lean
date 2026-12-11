module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100208009_8001006000000020 : Winning 28 0x100208009 0x8001006000000020 :=
  nodePacked 39 1 false
    [(0x7bd6ff10f7d57fd6, .force 51 27 (.force 34 17 (.fork 35 19 33))),
    (0xe080a0000, .force 1 2 (.force 7 11 (.force 23 55 (.force 22 20 (.fork 41 60 61))))),
    (0x8000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 45 30 (.force 44 36 (.force 47 46 (.fork 43 35 42))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800401009_1048006000000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1800401009_1208006000000040,
     True.intro⟩

public theorem win_100208009_8021800000010000 : Winning 28 0x100208009 0x8021800000010000 :=
  nodePacked 58 1 false
    [(0x6, .force 10 5 (.force 26 42 (.force 11 7 (.force 9 8 (.force 41 56 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 12 6 38))))))))),
    (0x58d0, .force 2 1 (.force 10 5 (.force 42 26 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x2620, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 33 37 (.force 34 35 (.fork 17 49 51))))))),
    (0x7bde7ffeffde0100, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8401800000010000 : Winning 28 0x100208009 0x8401800000010000 :=
  nodePacked 53 1 false
    [(0x7bde7fdeffde7bd6, .fork 5 10 37),
    (0x2000000420, .force 7 11 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 12 8 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100208009_8420800000010000 : Winning 28 0x100208009 0x8420800000010000 :=
  nodePacked 48 1 false
    [(0x220e000e00060006, .force 7 11 (.force 37 26 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0x59d07ff0ffd87ff0, .force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100218001_1842080000000 : Winning 28 0x100218001 0x1842080000000 :=
  nodePacked 3 1 false
    [(0x3002, .force 5 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 19 35 (.fork 17 18 34)))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 20 23 (.force 25 57 (.fork 28 19 24)))))))))),
    (0xfffe7bce7ede0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x4ee0, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))))),
    (0x1001000100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100228001_8000800400010020 : Winning 28 0x100228001 0x8000800400010020 :=
  nodePacked 12 1 false
    [(0x7f777fbadddc6ece, .force 4 8 (.force 25 29 (.fork 38 51 55))),
    (0x80000000000110, .force 13 14 (.force 25 29 (.force 37 49 (.force 48 26 (.force 36 24 (.fork 38 39 51)))))),
    (0x22000000, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 37 48 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))),
    (0x8004000000000, .force 4 8 (.force 13 14 (.force 29 25 (.force 45 61 (.force 60 30 (.force 40 20 (.fork 44 28 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100228001_8000800400010400 : Winning 28 0x100228001 0x8000800400010400 :=
  nodePacked 12 1 false
    [(0x77777fbadddc6aee, .force 25 29 (.force 38 51 (.fork 4 8 55))),
    (0x880000000000110, .force 13 14 (.force 25 29 (.force 37 49 (.force 26 48 (.force 51 38 (.fork 27 24 39)))))),
    (0x22000000, .force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 37 48 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))),
    (0x8004000000000, .force 4 8 (.force 13 14 (.force 25 29 (.force 37 49 (.force 5 53 (.force 6 7 (.fork 9 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100228001_8008800000010020 : Winning 28 0x100228001 0x8008800000010020 :=
  nodePacked 1 2 false
    [(0x88c, .force 33 49 (.force 35 34 (.force 41 61 (.force 45 37 (.force 60 30 (.force 40 20 (.fork 44 36 38))))))),
    (0x66605dd8fb987750, .force 3 2 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))),
    (0x115002604440000, .force 3 2 (.force 11 7 (.force 25 29 (.force 41 61 (.force 9 57 (.force 8 10 (.fork 12 4 6))))))),
    (0x20000000000, .force 3 2 (.force 7 11 (.force 25 29 (.force 33 49 (.force 48 18 (.force 26 37 (.force 24 27 (.force 12 36 (.force 4 8 (.force 14 13 (.fork 38 50 55))))))))))),
    (0x200000000000, .force 3 2 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 60 61))))))),
    (0x2000000000000, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x1000000000000000, .force 3 2 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 61)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228003_8088800000010020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228003_8808800000010020,
     True.intro⟩

public theorem win_100228001_8008800000010400 : Winning 28 0x100228001 0x8008800000010400 :=
  nodePacked 60 1 false
    [(0x67770eae0dcc6bfe, .force 29 25 (.force 30 45 (.force 40 20 (.force 28 31 (.fork 44 12 36))))),
    (0x7050f2001000, .force 20 40 (.force 22 23 (.force 3 41 (.force 1 2 (.force 33 49 (.force 48 18 (.force 37 26 (.fork 52 7 56)))))))),
    (0x10000100000, .force 29 25 (.force 45 30 (.force 61 13 (.force 41 1 (.force 37 33 (.force 3 22 (.force 11 7 (.fork 26 48 56))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_200a401100_244c001000000,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_200a401100_204c401000000,
     True.intro⟩

public theorem win_100281001_800000070010 : Winning 28 0x100281001 0x800000070010 :=
  nodePacked 60 1 false
    [(0xefff6eeeeec0efee, .force 44 28 (.fork 40 20 36)),
    (0x10000100000, .force 28 44 (.force 63 42 (.force 61 62 (.force 22 25 (.fork 41 1 3))))),
    (0x101011000000, .force 20 40 (.force 63 42 (.force 61 62 (.force 22 23 (.fork 41 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100281001_800000070100 : Winning 28 0x100281001 0x800000070100 :=
  nodePacked 60 1 false
    [(0xefff6eeeeec0eefe, .force 44 28 (.fork 40 20 36)),
    (0x11001100000, .force 42 63 (.force 28 44 (.force 22 25 (.force 2 62 (.fork 3 1 41))))),
    (0x100010000000, .force 42 63 (.force 20 40 (.force 22 23 (.force 3 41 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100281001_8800000070000 : Winning 28 0x100281001 0x8800000070000 :=
  nodePacked 41 1 false
    [(0x77776026ffd0eeee, .force 4 8 (.force 38 55 (.force 44 35 (.force 40 36 (.fork 42 43 63))))),
    (0x88801dd800000110, .force 1 61 (.force 3 2 (.force 9 6 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_20004040810 : Winning 28 0x100401009 0x20004040810 :=
  nodePacked 56 1 false
    [(0xeeeeecee6a80e7e6, .force 48 16 (.force 60 52 (.force 40 20 (.fork 36 24 44)))),
    (0x10111110911b0000, .force 2 1 (.force 42 62 (.force 6 9 (.force 38 54 (.force 46 34 (.fork 63 21 29)))))),
    (0x200000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.fork 48 16 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_20044040800 : Winning 28 0x100401009 0x20044040800 :=
  nodePacked 56 1 false
    [(0xfefef0eebabae6e6, .force 8 4 (.force 24 40 (.fork 48 16 36))),
    (0xc0000000110, .force 48 16 (.force 60 52 (.force 40 20 (.fork 36 24 44)))),
    (0x1011001010000, .force 6 9 (.force 2 1 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_40000014044 : Winning 28 0x100401009 0x40000014044 :=
  nodePacked 10 1 false
    [(0xfffffbfeffbe2002, .force 8 4 (.force 11 9 (.fork 15 5 7))),
    (0x8bb0, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_400000b0004 : Winning 28 0x100401009 0x400000b0004 :=
  nodePacked 18 1 false
    [(0xefffe8eeeea0eff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011100000, .force 4 8 (.force 6 9 (.force 5 7 (.force 26 30 (.force 38 54 (.force 14 50 (.fork 15 10 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_400000d0004 : Winning 28 0x100401009 0x400000d0004 :=
  nodePacked 17 1 false
    [(0xeffbe8eaeea0eff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1004131011100000, .force 34 51 (.force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 33 35 49)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100421009_404000d0004,
     True.intro⟩

public theorem win_100401009_40001110004 : Winning 28 0x100401009 0x40001110004 :=
  nodePacked 28 1 false
    [(0xefffe9feeeaeeff2, .fork 60 41 44),
    (0x1000120000000000, .force 6 9 (.force 38 54 (.fork 25 19 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_40010110004 : Winning 28 0x100401009 0x40010110004 :=
  nodePacked 24 1 false
    [(0xfefeeaeeeeaeeee2, .force 8 4 (.force 36 48 (.fork 40 44 56))),
    (0x101111000000110, .force 9 6 (.force 41 60 (.force 25 57 (.force 26 27 (.force 51 38 (.force 34 17 (.fork 35 19 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_40011010004 : Winning 28 0x100401009 0x40011010004 :=
  nodePacked 20 1 false
    [(0xeffff8feeeaeeff2, .fork 60 40 41),
    (0x1000030000000000, .force 6 9 (.force 21 23 (.force 38 54 (.fork 4 8 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_40044010400 : Winning 28 0x100401009 0x40044010400 :=
  nodePacked 58 1 false
    [(0xeaffe8ee2a8ee3f6, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x100111001100800, .force 41 60 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35))))),
    (0x1000020010000000, .force 2 1 (.force 6 9 (.force 54 38 (.force 50 62 (.force 34 18 (.force 35 33 (.fork 51 17 19)))))))]
    [21, 31] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628100_8000000020005011,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628100_400020005011,
     True.intro⟩

public theorem win_100401009_40080210004 : Winning 28 0x100401009 0x40080210004 :=
  nodePacked 26 1 false
    [(0x3000131011100002, .force 4 8 (.force 6 9 (.force 5 7 (.force 38 54 (.force 14 50 (.fork 15 10 13)))))),
    (0xcfffe8ee6a8eeff0, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_40084010004 : Winning 28 0x100401009 0x40084010004 :=
  nodePacked 21 1 false
    [(0xebfff8fe7306ebf2, .force 20 23 (.fork 60 40 41)),
    (0x1000030008980000, .force 6 9 (.force 38 54 (.fork 4 8 55)))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601009_40084010404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601009_400040084010004,
     True.intro⟩

public theorem win_100401009_40400050004 : Winning 28 0x100401009 0x40400050004 :=
  nodePacked 50 1 false
    [(0xeffba8aaeea0eff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011100000, .force 6 9 (.force 38 54 (.force 14 26 (.force 4 8 (.force 15 13 (.fork 5 7 10))))))]
    [17, 19, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_2000000020002023,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_200020002023,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_2000202b,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_20002027,
     True.intro⟩

public theorem win_100401009_40400140004 : Winning 28 0x100401009 0x40400140004 :=
  nodePacked 50 1 false
    [(0xfff0bbb2eca0eff2, .force 48 16 (.force 51 49 (.force 19 35 (.fork 25 28 38)))),
    (0xb0008130b0000, .force 6 9 (.force 38 54 (.force 14 26 (.force 15 13 (.force 7 11 (.fork 4 5 8))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_8000202b,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_80002027,
     True.intro⟩

public theorem win_100401009_44400010004 : Winning 28 0x100401009 0x44400010004 :=
  nodePacked 46 1 false
    [(0xeffba8a2eeaaeff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x100000, .force 4 8 (.force 60 41 (.force 63 29 (.force 62 61 (.force 30 14 (.force 45 15 (.fork 44 28 47))))))),
    (0x1000100811000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 52 37 (.force 63 29 (.force 23 43 (.fork 20 21 36))))))),
    (0x11000000000, .force 63 29 (.force 43 23 (.force 60 41 (.force 44 28 (.force 45 47 (.force 30 15 (.fork 62 14 61))))))),
    (0x20000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 11 15 (.force 52 37 (.force 36 20 (.force 63 29 (.force 44 40 (.force 43 23 (.force 28 60 (.force 25 19 (.force 27 59 (.fork 24 26 48)))))))))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000188009_8800e00080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000188009_80000800e00080,
     True.intro⟩

public theorem win_100401009_50000010044 : Winning 28 0x100401009 0x50000010044 :=
  nodePacked 15 1 false
    [(0xeeeed8dcfbba2332, .force 41 60 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26))))),
    (0x2000000400, .force 14 13 (.force 11 7 (.force 41 60 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25))))))),
    (0x4000, .force 10 5 (.force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))),
    (0x1101000204040000, .force 7 11 (.force 10 5 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38))))))),
    (0x10200000000000, .force 41 60 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))]
    [7, 11, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100409009_500000100c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100409009_50000010844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100409009_70000010044,
     True.intro⟩

public theorem win_100401009_50000010204 : Winning 28 0x100401009 0x50000010204 :=
  nodePacked 23 1 false
    [(0xe677e8b6ec06e0e2, .force 41 60 (.force 4 8 (.force 21 20 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x980000001000d10, .force 43 63 (.force 60 41 (.force 21 20 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x1008120810080000, .force 43 63 (.force 4 8 (.force 20 21 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x300000, .force 4 8 (.force 43 63 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 5 (.force 11 15 (.force 37 52 (.fork 39 36 55))))))))))),
    (0x2000000, .force 21 20 (.force 41 60 (.force 61 1 (.force 63 43 (.force 29 46 (.force 13 45 (.force 15 14 (.force 7 11 (.force 10 5 (.force 55 39 (.fork 4 8 38))))))))))),
    (0x4000000000, .force 4 8 (.force 20 21 (.force 52 36 (.force 7 37 (.force 39 55 (.force 5 6 (.fork 15 10 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_60000010014 : Winning 28 0x100401009 0x60000010014 :=
  nodePacked 40 1 false
    [(0xefefe8eeefaeefe2, .force 44 36 (.fork 60 20 28)),
    (0x1000000010100000, .force 6 9 (.force 36 44 (.force 38 54 (.force 37 39 (.force 7 52 (.force 15 11 (.fork 48 24 26))))))),
    (0x10001000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 20 44)))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_502001009_44800010102,
     True.intro⟩

public theorem win_100401009_64000010004 : Winning 28 0x100401009 0x64000010004 :=
  nodePacked 34 1 false
    [(0xfff7d090ffb4eff2, .force 35 33 (.fork 51 17 19)),
    (0x202000080000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 17 51 (.fork 33 35 49)))))))]
    [17, 33, 35, 40, 43, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_64000030004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_64200010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_64800010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_74000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_e4000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_8064000010004,
     True.intro⟩

public theorem win_100401009_70000010004 : Winning 28 0x100401009 0x70000010004 :=
  nodePacked 43 1 false
    [(0x7d3ff0beec0eeca2, .force 6 9 (.force 38 54 (.force 23 63 (.force 21 20 (.fork 4 8 55))))),
    (0x80000001000110, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 63 23 (.force 61 62 (.force 29 46 (.force 45 13 (.fork 30 15 31)))))))))),
    (0x240004010000240, .force 23 63 (.force 20 21 (.force 4 8 (.force 52 36 (.force 7 37 (.force 39 55 (.force 35 47 (.force 51 19 (.fork 34 17 33))))))))),
    (0x8000000000b00000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 37 52 (.force 36 39 (.force 25 51 (.force 13 49 (.fork 15 11 14)))))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2018009001_140007002000,
     True.intro⟩

public theorem win_100401009_70000100004 : Winning 28 0x100401009 0x70000100004 :=
  nodePacked 43 1 false
    [(0x6d37b0bedd0deca2, .force 6 9 (.force 38 54 (.force 25 51 (.force 63 23 (.force 29 46 (.force 21 17 (.fork 4 8 55))))))),
    (0x350, .force 48 16 (.force 18 33 (.force 26 30 (.force 37 15 (.force 24 36 (.force 52 7 (.force 60 56 (.force 28 44 (.fork 25 19 27))))))))),
    (0x92c8404022a20000, .force 8 4 (.force 9 6 (.force 10 11 (.force 48 16 (.force 18 33 (.force 26 30 (.fork 15 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_70010000004 : Winning 28 0x100401009 0x70010000004 :=
  nodePacked 43 1 false
    [(0xa110001084a00112, .force 6 9 (.force 38 54 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 51 17 25)))))),
    (0x5eeef0ee6a0eeee0, .force 23 63 (.force 20 21 (.force 48 16 (.force 36 24 (.fork 4 8 52))))),
    (0x1000001110000, .force 6 9 (.force 38 54 (.force 25 51 (.force 63 23 (.force 29 46 (.force 21 17 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_71000000004 : Winning 28 0x100401009 0x71000000004 :=
  nodePacked 43 1 false
    [(0x7d3ff0aefd0feca2, .force 23 63 (.force 6 9 (.force 38 54 (.force 21 20 (.fork 4 8 55))))),
    (0x8080000000b00110, .force 48 16 (.force 33 18 (.force 6 9 (.force 34 35 (.force 38 54 (.fork 51 17 25)))))),
    (0x240004002000240, .force 63 23 (.force 46 29 (.force 48 16 (.force 18 33 (.force 30 26 (.force 14 62 (.force 15 13 (.force 45 60 (.fork 47 31 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_e0000010004 : Winning 28 0x100401009 0xe0000010004 :=
  nodePacked 40 1 false
    [(0xefffe0eeefaeeff2, .force 44 36 (.fork 60 20 28)),
    (0x1000000010100000, .force 8 4 (.force 24 56 (.fork 36 44 48))),
    (0x101000000000, .force 6 9 (.force 20 60 (.force 21 23 (.force 38 54 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_e0000100004 : Winning 28 0x100401009 0xe0000100004 :=
  nodePacked 40 1 false
    [(0xfffee0a6feaeeff2, .force 36 44 (.fork 48 16 24)),
    (0x1000801010000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 44 36 60))))),
    (0x105000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 48 16 (.fork 15 11 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_e0010000004 : Winning 28 0x100401009 0xe0010000004 :=
  nodePacked 40 1 false
    [(0xfffee0eeeeaeeff2, .force 48 16 (.fork 36 24 44)),
    (0x1101001010000, .force 4 8 (.force 6 9 (.force 20 60 (.force 21 23 (.fork 38 54 55))))),
    (0x100000, .force 36 44 (.fork 48 16 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_e1000000004 : Winning 28 0x100401009 0xe1000000004 :=
  nodePacked 40 1 false
    [(0xeeeef0eeeeaeeee2, .force 8 4 (.force 16 48 (.force 20 60 (.fork 24 28 56)))),
    (0x111000001010110, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 20 44))))),
    (0x1000000010100000, .force 6 9 (.force 38 54 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 51 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_140000010044 : Winning 28 0x100401009 0x140000010044 :=
  nodePacked 15 1 false
    [(0xeefee9dcbbba2302, .force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))),
    (0x1101020244040010, .force 7 11 (.force 10 5 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38))))))),
    (0x420, .force 14 13 (.force 4 8 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))),
    (0x80, .force 4 8 (.force 5 10 (.force 14 13 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))))),
    (0x800, .force 4 8 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 52 7 (.fork 20 36 40))))))),
    (0x4000, .force 10 5 (.force 4 8 (.force 41 60 (.force 7 11 (.force 37 52 (.force 33 45 (.fork 48 18 26))))))),
    (0x2000000000, .force 11 7 (.force 14 13 (.force 41 60 (.force 26 56 (.force 18 30 (.force 38 50 (.force 25 51 (.force 24 27 (.fork 48 33 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_140000010204 : Winning 28 0x100401009 0x140000010204 :=
  nodePacked 51 1 false
    [(0xfff7ebf0ffb0edf2, .force 34 17 (.fork 35 19 33)),
    (0xe000e0000, .force 38 25 (.force 54 6 (.fork 60 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_440400010004 : Winning 28 0x100401009 0x440400010004 :=
  nodePacked 38 1 false
    [(0xffbbbbbaffbaedb2, .fork 6 9 54),
    (0x40000000000240, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000288009_8800d00080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2000288009_80000800d00080,
     True.intro⟩

public theorem win_100401009_444000010004 : Winning 28 0x100401009 0x444000010004 :=
  nodePacked 34 1 false
    [(0xfff7bbb0ffb4eff2, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 60 41 (.force 44 28 (.fork 40 20 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_1040000004044 : Winning 28 0x100401009 0x1040000004044 :=
  nodePacked 10 1 false
    [(0xeffee8eeefafabb2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131010100000, .force 8 4 (.force 11 9 (.fork 15 5 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_1040004048000 : Winning 28 0x100401009 0x1040004048000 :=
  nodePacked 37 1 false
    [(0xeafee8ceebab63f6, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1100131010100800, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 7 5 52)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002088009_800c000401040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002088009_4800c000401000,
     True.intro⟩

public theorem win_100401009_1040400040004 : Winning 28 0x100401009 0x1040400040004 :=
  nodePacked 50 1 false
    [(0xeffaa8aaefabeff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131010100000, .force 6 9 (.force 38 54 (.force 14 26 (.force 4 8 (.force 15 13 (.fork 5 7 10))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_200202b,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_2002027,
     True.intro⟩

public theorem win_100401009_1042000048000 : Winning 28 0x100401009 0x1042000048000 :=
  nodePacked 26 1 false
    [(0xeffec8ccebab6ff6, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000331210100000, .force 2 1 (.force 6 9 (.force 38 54 (.fork 14 10 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_10e0000000004 : Winning 28 0x100401009 0x10e0000000004 :=
  nodePacked 40 1 false
    [(0xeffee0eeefafeff2, .force 44 36 (.fork 60 20 28)),
    (0x1000000000100000, .force 4 8 (.force 6 9 (.force 7 5 (.force 36 44 (.force 38 54 (.fork 37 39 52)))))),
    (0x101010000000, .force 20 60 (.force 21 23 (.force 4 8 (.force 38 55 (.fork 6 9 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_1140000000044 : Winning 28 0x100401009 0x1140000000044 :=
  nodePacked 15 1 false
    [(0xe7eee80efdaf2022, .force 4 8 (.force 7 11 (.force 52 37 (.force 20 36 (.fork 60 40 41))))),
    (0x80000d002000010, .force 5 10 (.force 14 13 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41))))))),
    (0x10000000100d80, .force 14 13 (.force 60 41 (.force 30 45 (.force 26 18 (.force 46 62 (.force 29 63 (.force 28 31 (.force 25 19 (.fork 38 50 51))))))))),
    (0x4200, .force 10 5 (.force 4 8 (.force 7 11 (.force 52 37 (.force 20 36 (.fork 60 40 41)))))),
    (0x1000030000000000, .force 4 8 (.force 7 11 (.force 52 37 (.force 20 36 (.force 23 21 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100409009_1142000000044,
     True.intro⟩

public theorem win_100401009_1140000000204 : Winning 28 0x100401009 0x1140000000204 :=
  nodePacked 51 1 false
    [(0xfff6ebf0ffb5edf2, .force 35 19 (.fork 34 17 33)),
    (0xe000a0000, .force 38 25 (.force 54 6 (.fork 60 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_1140002000004 : Winning 28 0x100401009 0x1140002000004 :=
  nodePacked 51 1 false
    [(0xf7f6ebf0fdb5eef2, .force 35 19 (.fork 34 17 33)),
    (0x6000a0000, .force 60 41 (.force 40 20 (.force 8 4 (.force 56 24 (.force 9 6 (.force 57 54 (.force 59 58 (.force 63 55 (.force 43 23 (.fork 11 10 27)))))))))),
    (0x800000000, .force 17 34 (.force 9 6 (.force 41 60 (.force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 21 61 (.force 37 53 (.fork 33 45 49)))))))))),
    (0x800000000000000, .force 8 4 (.force 35 19 (.fork 34 17 33)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2006a01000_8021008020400000,
     True.intro⟩

public theorem win_100401009_4040000050004 : Winning 28 0x100401009 0x4040000050004 :=
  nodePacked 34 1 false
    [(0xeffbe8eaeea0eff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011180000, .force 17 51 (.force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 33 35 49)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_4040000070004,
     True.intro⟩

public theorem win_100401009_4040000140004 : Winning 28 0x100401009 0x4040000140004 :=
  nodePacked 34 1 false
    [(0xfff3fbf0ffa1eff2, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 4 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 38 54 (.force 39 36 (.fork 55 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_4040400010004 : Winning 28 0x100401009 0x4040400010004 :=
  nodePacked 18 1 false
    [(0xeffba8aaeeaaeff2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131011100000, .force 4 8 (.force 6 9 (.force 5 7 (.force 26 30 (.force 38 54 (.force 48 33 (.fork 15 10 37)))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100441009_4044400010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100441009_4440400010004,
     True.intro⟩

public theorem win_100401009_5040000040004 : Winning 28 0x100401009 0x5040000040004 :=
  nodePacked 34 1 false
    [(0xfff2fbf0ffb0eff2, .force 51 17 (.fork 35 19 33)),
    (0xa000b0000, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_500401009_d040000040004,
     True.intro⟩

public theorem win_100401009_b004000000040 : Winning 28 0x100401009 0xb004000000040 :=
  nodePacked 50 1 false
    [(0xeff0ecaeefafefb6, .force 60 41 (.force 44 28 (.fork 40 20 36))),
    (0x101010100000, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60))))),
    (0x1000030000000000, .force 2 1 (.force 42 62 (.force 4 8 (.force 37 47 (.force 52 7 (.force 20 36 (.fork 21 23 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_d004000000040 : Winning 28 0x100401009 0xd004000000040 :=
  nodePacked 49 1 false
    [(0xeff0ecaeebafafb6, .force 60 41 (.force 44 28 (.fork 40 20 36))),
    (0x1000131010100000, .force 2 1 (.force 42 62 (.force 37 47 (.force 25 13 (.fork 8 4 59)))))]
    [14, 26] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a41000_20004440a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002a41000_100000004440a000,
     True.intro⟩

public theorem win_100401009_10040004040400 : Winning 28 0x100401009 0x10040004040400 :=
  nodePacked 58 1 false
    [(0xeaefe0eeebabe3f6, .force 60 41 (.force 44 28 (.fork 40 20 36))),
    (0x20000000800, .force 2 1 (.force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 63 53 (.fork 23 21 43))))))),
    (0x1100191010100000, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 34 17 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_10040400040004 : Winning 28 0x100401009 0x10040400040004 :=
  nodePacked 50 1 false
    [(0xefeba8aaefabefe2, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000131010100010, .force 6 9 (.force 48 16 (.force 51 49 (.fork 38 25 54))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_800202b,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2000628200_8002027,
     True.intro⟩

public theorem win_100401009_10070000000004 : Winning 28 0x100401009 0x10070000000004 :=
  nodePacked 43 1 false
    [(0x7d0ff0befd0feca2, .force 23 63 (.force 6 9 (.force 38 54 (.force 21 20 (.fork 4 8 55))))),
    (0x8000000000b00110, .force 48 16 (.force 33 18 (.force 6 9 (.force 34 35 (.force 38 54 (.fork 51 17 25)))))),
    (0x2e0000000000240, .force 48 16 (.force 24 36 (.force 18 33 (.force 26 30 (.force 25 27 (.force 19 28 (.fork 51 35 38))))))),
    (0x4002000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 48 16 (.force 18 33 (.force 26 30 (.fork 15 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_100e0000000004 : Winning 28 0x100401009 0x100e0000000004 :=
  nodePacked 40 1 false
    [(0xefefe0eeefafefe2, .force 44 36 (.fork 60 20 28)),
    (0x1000101010100010, .force 6 9 (.force 38 54 (.force 48 16 (.force 18 33 (.force 26 30 (.force 14 50 (.fork 15 13 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_14040000040004 : Winning 28 0x100401009 0x14040000040004 :=
  nodePacked 34 1 false
    [(0xffe3fbf0ffb1eff2, .force 35 33 (.fork 51 17 19)),
    (0x8000a000a0000, .force 60 41 (.force 44 28 (.fork 40 20 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_40060000010040 : Winning 28 0x100401009 0x40060000010040 :=
  nodePacked 40 1 false
    [(0xefbfe8eeefaeefb6, .force 44 36 (.fork 60 20 28)),
    (0x1000000010100000, .force 36 44 (.force 24 48 (.fork 8 4 56))),
    (0x1000000000, .force 60 20 (.force 28 44 (.force 19 25 (.force 35 51 (.force 33 34 (.force 18 48 (.force 30 26 (.force 15 45 (.force 14 13 (.force 46 62 (.fork 29 31 63))))))))))),
    (0x100000000000, .force 8 4 (.force 1 2 (.force 24 56 (.force 48 36 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_100020004040010 : Winning 28 0x100401009 0x100020004040010 :=
  nodePacked 11 1 false
    [(0xfefffcfefabb6006, .force 9 6 (.force 10 8 (.fork 15 5 7))),
    (0x10001000760, .force 2 1 (.force 42 62 (.force 37 47 (.fork 7 15 52)))),
    (0x8080, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 16 24 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100401009_100020044040000 : Winning 28 0x100401009 0x100020044040000 :=
  nodePacked 11 1 false
    [(0xfefffdfebbbbe0a6, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 2 1 (.force 42 62 (.force 37 47 (.fork 7 15 52))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
