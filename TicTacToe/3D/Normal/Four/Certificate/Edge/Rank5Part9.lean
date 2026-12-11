module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_201029_1002000008042 : Winning 28 0x201029 0x1002000008042 :=
  nodePacked 26 2 false
    [(0x77763b9ed9dd6e84, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888400022020110, .force 16 31 (.force 63 42 (.force 23 43 (.force 20 22 (.force 28 24 (.fork 60 40 44)))))),
    (0x40100000000, .force 31 16 (.force 4 8 (.force 38 55 (.force 25 51 (.force 27 24 (.force 19 23 (.force 29 17 (.fork 28 22 30)))))))),
    (0x4000000000, .force 31 16 (.force 63 42 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 29 17 46)))))),
    (0x8000800000000000, .force 4 8 (.force 38 55 (.force 14 50 (.force 51 25 (.force 19 35 (.force 17 34 (.fork 16 18 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1002000008044 : Winning 28 0x201029 0x1002000008044 :=
  nodePacked 26 1 false
    [(0x7774bb9bf9dd0a82, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88a000002022110, .force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 29 46 (.fork 31 16 28)))))),
    (0x4400000000, .force 31 16 (.force 63 42 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 29 17 46)))))),
    (0x40000000000, .force 4 8 (.force 31 16 (.force 38 55 (.force 25 51 (.force 27 24 (.force 19 23 (.force 29 17 (.fork 28 22 30)))))))),
    (0x8000400000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 17 34 (.fork 16 18 31))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408049_8004000001222,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2408049_8004000001d00,
     True.intro⟩

public theorem win_201029_1002000008050 : Winning 28 0x201029 0x1002000008050 :=
  nodePacked 26 1 false
    [(0x7420030000d00006, .force 16 31 (.force 63 42 (.force 29 46 (.force 17 25 (.force 19 18 (.fork 51 34 35)))))),
    (0xbde78df7b0f6f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000840080000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 11 56 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1002000008240 : Winning 28 0x201029 0x1002000008240 :=
  nodePacked 26 1 false
    [(0x70460b8b08dd0c86, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0xb98705473026110, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8420840080000000, .force 8 4 (.force 1 2 (.force 41 61 (.force 56 11 (.force 40 24 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1002000008440 : Winning 28 0x201029 0x1002000008440 :=
  nodePacked 26 1 false
    [(0x7420830080d00002, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0xbde78df7b0f6b90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408049_8004000001222,
     True.intro⟩

public theorem win_201029_1002000008a00 : Winning 28 0x201029 0x1002000008a00 :=
  nodePacked 26 1 false
    [(0x7f703b1ad1dd60c6, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x40100000010, .force 1 2 (.force 16 31 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))),
    (0x808ec0c42a020400, .force 8 4 (.force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.fork 16 24 31)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408049_8004000001d00,
     True.intro⟩

public theorem win_201029_1002000018002 : Winning 28 0x201029 0x1002000018002 :=
  nodePacked 26 2 false
    [(0xfffeffdffbde6c04, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 29 46 (.force 28 31 (.fork 25 17 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1002400008002 : Winning 28 0x201029 0x1002400008002 :=
  nodePacked 26 2 false
    [(0xfffeffdbfbdf6c04, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 46 29 (.force 62 14 (.fork 60 41 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1002800008010 : Winning 28 0x201029 0x1002800008010 :=
  nodePacked 26 1 false
    [(0x2246, .force 31 16 (.force 63 42 (.force 29 46 (.force 30 28 (.force 22 18 (.fork 23 20 43)))))),
    (0xfffeffd7fbdf4d80, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_1802000008040 : Winning 28 0x201029 0x1802000008040 :=
  nodePacked 26 1 false
    [(0x71102a0140d04406, .force 42 63 (.force 31 16 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0xeee51de3b0f2b90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000000000000000, .force 31 16 (.force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25)))))))]
    [31, 42] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2086408001_8021040000280020),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408049_8124000001020,
     True.intro⟩

public theorem win_201029_8000000080018080 : Winning 28 0x201029 0x8000000080018080 :=
  nodePacked 47 1 false
    [(0x2246, .force 8 4 (.force 37 53 (.force 42 32 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fff7fff7fde4d10, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_8000004000008012 : Winning 28 0x201029 0x8000004000008012 :=
  nodePacked 48 2 false
    [(0x6ffe6c0e6e0e6fc4, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0x100010000, .force 37 53 (.force 36 24 (.force 33 18 (.force 9 6 (.force 41 45 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 49 13 50))))))))),
    (0x1000139011d00000, .force 37 53 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))),
    (0x2000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 29 25 (.force 31 26 (.force 28 30 (.fork 24 20 36)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600003_70000028020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600003_e0000028020,
     True.intro⟩

public theorem win_201029_8000800000018080 : Winning 28 0x201029 0x8000800000018080 :=
  nodePacked 31 1 false
    [(0x2246, .force 4 8 (.force 38 55 (.force 37 53 (.force 51 25 (.force 19 35 (.force 23 27 (.force 17 34 (.force 20 22 (.fork 36 39 52))))))))),
    (0x7fff7fff7fde4d10, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_8001800000008040 : Winning 28 0x201029 0x8001800000008040 :=
  nodePacked 31 1 false
    [(0x7100220020006e06, .force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 17 34 (.fork 16 18 26)))))),
    (0x10110, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0xade5dff5bde0080, .force 26 16 (.force 1 2 (.force 9 13 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))),
    (0x400000000000000, .force 53 37 (.force 26 16 (.force 1 2 (.force 9 13 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [26, 53] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080201029_8021800004008040),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2089201_1208000800000028,
     True.intro⟩

public theorem win_201029_8021000000000280 : Winning 28 0x201029 0x8021000000000280 :=
  nodePacked 58 1 false
    [(0x6, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 10 15 26)))))),
    (0x884804082004150, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 10 15 26)))))),
    (0x4008400, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55)))))),
    (0x735a7bbf79df2800, .force 10 15 (.force 26 42 (.force 2 1 (.force 14 6 (.force 4 8 (.fork 38 50 55)))))),
    (0x40000000000, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_8088004000000010 : Winning 28 0x201029 0x8088004000000010 :=
  nodePacked 59 1 false
    [(0x2246, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x7777ffbfffdfcd80, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201029_8880004000000010 : Winning 28 0x201029 0x8880004000000010 :=
  nodePacked 51 1 false
    [(0x2246, .force 53 37 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x7777ffbfffdfcd80, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_4448020 : Winning 28 0x201089 0x4448020 :=
  nodePacked 30 1 false
    [(0x4000040000000006, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 29 17 (.force 28 31 (.force 44 60 (.fork 41 35 57)))))))),
    (0x3bfebbdf9b9b0910, .force 6 9 (.force 63 42 (.force 46 29 (.force 14 62 (.fork 2 1 10))))),
    (0x8400400020006640, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c009_400e001040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c009_800000e001040,
     True.intro⟩

public theorem win_201089_4448200 : Winning 28 0x201089 0x4448200 :=
  nodePacked 30 1 false
    [(0xe404460020004006, .force 4 8 (.force 5 6 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))),
    (0xbfab99f9b9b2970, .force 63 42 (.force 46 29 (.force 62 14 (.force 61 60 (.fork 1 2 41))))),
    (0x1000004000000400, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 2 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c009_400e001020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c009_800000e001020,
     True.intro⟩

public theorem win_201089_40448020 : Winning 28 0x201089 0x40448020 :=
  nodePacked 26 1 false
    [(0x84004000006756, .force 16 31 (.force 48 32 (.force 24 36 (.force 25 27 (.force 20 28 (.force 29 17 (.fork 63 42 46))))))),
    (0xef7bdfbfbb9b0800, .force 2 1 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 9 10)))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408019_400020221040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408019_8000000020221040,
     True.intro⟩

public theorem win_201089_40448200 : Winning 28 0x201089 0x40448200 :=
  nodePacked 26 1 false
    [(0x84004000006d76, .force 16 31 (.force 48 32 (.force 24 36 (.force 25 27 (.force 20 28 (.force 29 17 (.fork 63 42 46))))))),
    (0xef7bdfbfbb9b0000, .force 2 1 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 5 10)))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408019_400020221400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408019_8000000020221400,
     True.intro⟩

public theorem win_201089_44408020 : Winning 28 0x201089 0x44408020 :=
  nodePacked 18 1 false
    [(0x6f32d30fb31b2e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x80800ce000800110, .force 48 33 (.force 16 32 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x4c001008004040, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39))))]
    [45, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241089_200044408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241089_1000044408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241089_1000000044408020,
     True.intro⟩

public theorem win_201089_800408014 : Winning 28 0x201089 0x800408014 :=
  nodePacked 41 1 false
    [(0xbdb7f9b3dd9d2922, .force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))),
    (0x240, .force 61 1 (.force 63 42 (.force 62 60 (.force 23 43 (.force 39 55 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.fork 13 45 49)))))))))),
    (0x4040004020024400, .force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 8 56 (.force 25 59 (.fork 9 6 57))))))))),
    (0x2000000, .force 9 6 (.force 61 1 (.force 63 42 (.force 62 60 (.force 23 43 (.force 39 55 (.force 29 46 (.force 45 13 (.force 37 33 (.force 53 5 (.force 49 57 (.force 48 58 (.fork 36 24 38))))))))))))),
    (0x8000400000000, .force 9 6 (.force 25 57 (.force 29 17 (.fork 63 42 46)))),
    (0x200000000000000, .force 9 6 (.force 61 1 (.force 63 42 (.force 62 60 (.force 23 43 (.force 39 55 (.force 29 46 (.force 45 13 (.force 37 33 (.force 38 36 (.fork 25 17 51)))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040900a_20004082801,
     True.intro⟩

public theorem win_201089_2004408020 : Winning 28 0x201089 0x2004408020 :=
  nodePacked 48 1 false
    [(0xeeeeeeceb08a6e46, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111043100110, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x108010000, .force 4 8 (.force 42 63 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8004000081018,
     True.intro⟩

public theorem win_201089_4000108012 : Winning 28 0x201089 0x4000108012 :=
  nodePacked 48 2 false
    [(0x7fee3b80ddc06f64, .force 16 32 (.force 18 33 (.force 17 19 (.force 63 42 (.fork 29 25 46))))),
    (0x800b220f0000, .force 63 42 (.force 23 43 (.force 53 58 (.force 37 5 (.force 52 22 (.fork 55 39 54)))))),
    (0x400000000, .force 63 42 (.force 46 29 (.force 23 43 (.force 6 9 (.force 55 39 (.force 53 58 (.force 52 54 (.fork 37 5 22)))))))),
    (0x8010442000000000, .force 36 24 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 26 30 31)))))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_400010a022,
     True.intro⟩

public theorem win_201089_4000408012 : Winning 28 0x201089 0x4000408012 :=
  nodePacked 16 2 false
    [(0x4000000c10040004, .force 26 31 (.force 48 32 (.force 24 36 (.force 25 27 (.force 29 17 (.fork 63 42 46)))))),
    (0x3fbe3b90cd906f20, .force 48 32 (.force 18 33 (.force 17 19 (.force 63 42 (.fork 29 25 46))))),
    (0x320020000, .force 6 9 (.force 31 26 (.force 63 42 (.force 23 43 (.force 19 27 (.force 51 35 (.fork 55 39 59))))))),
    (0x80000, .force 6 9 (.force 26 31 (.force 48 32 (.force 24 36 (.force 63 42 (.force 23 43 (.force 25 27 (.fork 29 17 46)))))))),
    (0x2000000, .force 6 9 (.force 31 26 (.force 48 32 (.force 18 33 (.force 63 42 (.force 23 43 (.fork 19 17 27))))))),
    (0x2000000000, .force 6 9 (.force 26 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 24 27 36))))))),
    (0x8040c40000000000, .force 6 9 (.force 48 32 (.force 18 33 (.force 17 19 (.force 24 36 (.force 25 29 (.fork 26 27 31))))))),
    (0x1000000000000, .force 63 42 (.force 23 43 (.force 46 29 (.force 55 39 (.force 51 59 (.force 17 34 (.fork 19 18 35)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211089_4000408052,
     True.intro⟩

public theorem win_201089_4000808012 : Winning 28 0x201089 0x4000808012 :=
  nodePacked 48 2 false
    [(0x7ffe3b9055506f64, .force 16 32 (.force 18 33 (.force 17 19 (.force 63 42 (.fork 29 25 46))))),
    (0x8009aa0b0000, .force 36 24 (.force 33 18 (.force 63 42 (.force 53 58 (.force 37 5 (.force 22 52 (.fork 41 45 60))))))),
    (0x402600040000, .force 6 9 (.force 36 24 (.force 32 16 (.force 40 44 (.force 42 63 (.force 41 43 (.fork 60 20 22))))))),
    (0x8000040000000000, .force 6 9 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 24 36 (.fork 26 27 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_4002008012 : Winning 28 0x201089 0x4002008012 :=
  nodePacked 48 2 false
    [(0xeffeec0eec0e6f64, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0x1000138111010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 22 52 (.fork 23 20 43))))),
    (0x1000500000, .force 6 9 (.force 16 32 (.force 18 33 (.force 31 26 (.force 63 42 (.force 23 43 (.fork 19 17 27))))))),
    (0x2000800000, .force 6 9 (.force 36 24 (.force 32 16 (.force 40 44 (.force 42 63 (.force 41 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_400400c010 : Winning 28 0x201089 0x400400c010 :=
  nodePacked 50 1 false
    [(0x40400006, .force 6 9 (.force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 48 49 (.force 16 32 (.force 18 33 (.fork 17 19 34))))))))),
    (0x7ff2bb1b90992f60, .force 2 1 (.force 34 18 (.force 17 51 (.force 29 25 (.fork 63 42 46))))),
    (0x844842b060000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 37 52 (.force 5 53 (.fork 9 6 13))))))),
    (0x8000000000000000, .force 6 9 (.force 2 1 (.force 18 34 (.force 48 33 (.force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 22 23 (.force 37 52 (.fork 42 47 62)))))))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206301000_1001000001440008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206301000_1020001440008,
     True.intro⟩

public theorem win_201089_4040008012 : Winning 28 0x201089 0x4040008012 :=
  nodePacked 48 2 false
    [(0x6ffe1b909dd06f64, .force 16 32 (.force 18 33 (.force 17 19 (.force 63 42 (.fork 29 25 46))))),
    (0x120010000, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.fork 37 5 52))))),
    (0x8000c40e020e0000, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0x2000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 29 25 (.fork 63 42 46)))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_104800108020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_24800108020,
     True.intro⟩

public theorem win_201089_6004008010 : Winning 28 0x201089 0x6004008010 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 18 33 (.force 17 19 (.force 29 25 (.fork 63 42 46))))),
    (0xffa700f7b8f2f60, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0008f0080100000, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x8000400000, .force 36 24 (.force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))))]
    [14, 36, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_800c000009020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_800400000b020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8004008009020,
     True.intro⟩

public theorem win_201089_14000008012 : Winning 28 0x201089 0x14000008012 :=
  nodePacked 22 2 false
    [(0x7feff2afff0f6f64, .force 23 20 (.fork 63 42 43)),
    (0x80100c1000900000, .force 9 6 (.force 41 60 (.force 25 57 (.force 17 29 (.force 19 28 (.fork 51 34 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_24000000812 : Winning 28 0x201089 0x24000000812 :=
  nodePacked 26 2 false
    [(0x8620040002006664, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.fork 37 15 52))))),
    (0x79dee9b7f9df0100, .force 42 63 (.force 6 9 (.force 10 58 (.force 14 2 (.fork 15 5 13))))),
    (0x8000, .force 63 42 (.force 16 31 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 23 22 43)))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.force 22 52 (.fork 23 20 43)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408019_42100000184,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408019_842000000184,
     True.intro⟩

public theorem win_201089_24000008012 : Winning 28 0x201089 0x24000008012 :=
  nodePacked 48 2 false
    [(0x7ffe0090ddd06f64, .force 16 32 (.force 18 33 (.force 17 19 (.force 63 42 (.fork 29 25 46))))),
    (0xa003220f0000, .force 63 42 (.force 53 58 (.force 37 5 (.force 22 52 (.fork 23 20 43))))),
    (0x400400000000, .force 16 32 (.force 24 36 (.force 20 28 (.force 23 22 (.fork 63 42 43))))),
    (0x2000000000, .force 63 42 (.force 43 23 (.force 33 18 (.force 32 16 (.force 35 34 (.force 46 29 (.force 47 39 (.force 36 24 (.fork 44 40 45))))))))),
    (0x80000d0000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 31 26 (.force 29 25 (.force 28 30 (.fork 24 20 36)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_1000004040108020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_1000204000108020,
     True.intro⟩

public theorem win_201089_24000008042 : Winning 28 0x201089 0x24000008042 :=
  nodePacked 22 2 false
    [(0x7fffe1b7ff0f6f34, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 19 28 35)))))),
    (0x80000c0000000000, .force 4 8 (.force 20 23 (.fork 52 36 37)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601089_24800008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601089_124000008042,
     True.intro⟩

public theorem win_201089_24000400042 : Winning 28 0x201089 0x24000400042 :=
  nodePacked 54 2 false
    [(0x7a9ee9967b9e4114, .force 42 63 (.force 15 11 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x521000104010420, .force 4 8 (.force 11 15 (.force 63 42 (.force 46 29 (.force 43 23 (.force 59 27 (.force 51 55 (.force 60 57 (.force 44 28 (.force 47 45 (.fork 35 19 39))))))))))),
    (0x2000008a00, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 60 57 (.force 19 35 (.force 44 28 (.force 16 18 (.force 40 20 (.fork 32 36 48))))))))))),
    (0x80002000, .force 42 63 (.force 15 11 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))),
    (0x40000000000, .force 15 11 (.force 5 10 (.force 14 13 (.force 53 37 (.force 55 52 (.force 39 23 (.force 51 27 (.force 57 60 (.force 49 61 (.force 48 50 (.fork 63 58 59))))))))))),
    (0x8000000000000000, .force 15 11 (.force 5 10 (.force 53 37 (.force 55 52 (.force 39 23 (.force 51 27 (.force 17 34 (.force 29 25 (.force 57 60 (.force 61 49 (.fork 13 14 45)))))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104620008_8021000000810001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104620008_8401000000810001,
     True.intro⟩

public theorem win_201089_24004000012 : Winning 28 0x201089 0x24004000012 :=
  nodePacked 44 2 false
    [(0x6ebbe0bfa903a724, .force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x10400100525c0040, .force 63 42 (.force 43 23 (.force 46 29 (.force 47 45 (.fork 15 11 31))))),
    (0x80000c0000800000, .force 9 6 (.force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 11 10 15))))))),
    (0x100000000000000, .force 11 15 (.force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43)))))]
    [11, 14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040c009_42002002084,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040c009_42002000184,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040c009_800042002000084,
     True.intro⟩

public theorem win_201089_24800000012 : Winning 28 0x201089 0x24800000012 :=
  nodePacked 44 2 false
    [(0x7eff00b75bdf6764, .force 15 11 (.force 63 42 (.force 46 29 (.fork 47 31 45)))),
    (0x100e000a4008800, .force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x80000d0000000000, .force 15 11 (.force 13 14 (.force 5 10 (.force 28 60 (.force 37 53 (.force 25 49 (.fork 22 19 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_24800000042 : Winning 28 0x201089 0x24800000042 :=
  nodePacked 44 2 false
    [(0x7ebf00b75b9f6734, .force 15 11 (.force 63 42 (.force 46 29 (.fork 47 31 45)))),
    (0x8000ec00a4008800, .force 8 4 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x100010000000000, .force 63 42 (.force 43 23 (.force 46 29 (.force 47 45 (.fork 15 11 31)))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040c009_842004000480,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10040c009_400842000000480,
     True.intro⟩

public theorem win_201089_40800408010 : Winning 28 0x201089 0x40800408010 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))),
    (0x9ffff9f7ff9f6f60, .fork 1 2 61),
    (0x4000000000000000, .force 2 1 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040900a_20004082801,
     True.intro⟩

public theorem win_201089_44000008012 : Winning 28 0x201089 0x44000008012 :=
  nodePacked 48 2 false
    [(0xeffe280aee0e6f64, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0x1000138000500000, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 26 31 (.fork 24 27 36)))))),
    (0x801011800000, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 25 29 (.force 9 6 (.force 41 57 (.force 37 45 (.fork 22 52 60))))))))),
    (0x2000000000, .force 36 24 (.force 33 18 (.force 32 16 (.force 40 44 (.force 20 60 (.force 23 22 (.force 39 55 (.force 43 63 (.fork 35 34 47)))))))))]
    [16, 32, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8000004000128020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8000004020108020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8000004080108020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8000804000108020,
     True.intro⟩

public theorem win_201089_84000008012 : Winning 28 0x201089 0x84000008012 :=
  nodePacked 22 2 false
    [(0xeffff4bfff0f6f64, .force 20 23 (.fork 60 40 41)),
    (0x10000900000, .force 9 6 (.force 63 42 (.force 41 60 (.force 25 57 (.fork 29 17 46))))),
    (0x20000000000, .force 20 23 (.force 42 63 (.force 52 37 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))),
    (0x1000000000000000, .force 20 23 (.force 37 52 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 24 28 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_124000000012 : Winning 28 0x201089 0x124000000012 :=
  nodePacked 35 2 false
    [(0x7eff21337b5f6764, .force 15 11 (.force 63 42 (.force 43 23 (.fork 47 31 39)))),
    (0x100888084808800, .force 51 19 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x8000440400000000, .force 15 11 (.force 5 10 (.force 13 14 (.force 19 51 (.force 37 53 (.force 22 52 (.fork 25 28 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_124000000042 : Winning 28 0x201089 0x124000000042 :=
  nodePacked 35 2 false
    [(0x7db7a9b3cd95ed34, .force 51 19 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x2080000320a0200, .force 63 42 (.force 43 23 (.force 47 39 (.fork 15 11 31)))),
    (0x8000440400000000, .force 15 11 (.force 5 10 (.force 19 51 (.force 37 53 (.force 22 52 (.force 25 28 (.fork 13 14 49)))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100408019_842000200024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100408019_20842000000024,
     True.intro⟩

public theorem win_201089_200040408020 : Winning 28 0x201089 0x200040408020 :=
  nodePacked 60 1 false
    [(0xe000062200000006, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0xfffd9ddbb9b6f50, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200c600008_200000208e000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200c600008_200000208b000,
     True.intro⟩

public theorem win_201089_404000008012 : Winning 28 0x201089 0x404000008012 :=
  nodePacked 22 2 false
    [(0x7fefb3abff0f6f64, .force 23 20 (.fork 63 42 43)),
    (0x8000000000900000, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))),
    (0x10081400000000, .force 42 63 (.force 20 23 (.fork 60 40 41)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601089_444000008012,
     True.intro⟩

public theorem win_201089_804000408010 : Winning 28 0x201089 0x804000408010 :=
  nodePacked 48 1 false
    [(0x6, .force 6 9 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 24 36 (.fork 26 27 31))))))),
    (0x7fb07f3873902f20, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x8008108014000, .force 1 2 (.force 33 18 (.force 17 49 (.force 29 25 (.fork 63 42 46))))),
    (0x460006040e0000, .force 6 9 (.force 36 24 (.force 1 2 (.force 32 16 (.force 41 61 (.force 40 44 (.fork 42 43 63))))))),
    (0x80000000, .force 63 42 (.force 23 43 (.force 6 9 (.force 53 58 (.force 37 5 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))))]
    [6, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_4040000080a8,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_444000008028,
     True.intro⟩

public theorem win_201089_1000004408020 : Winning 28 0x201089 0x1000004408020 :=
  nodePacked 37 1 false
    [(0x7f32f31fb31b2e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x808c088008800110, .force 9 6 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 33 45 49)))))),
    (0x40004000004040, .force 1 2 (.force 41 61 (.force 33 45 (.force 17 49 (.force 29 25 (.fork 63 42 46)))))),
    (0x40000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 39 36 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201089_1000004448020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201089_1000044408020,
     True.intro⟩

public theorem win_201089_1002000408020 : Winning 28 0x201089 0x1002000408020 :=
  nodePacked 26 1 false
    [(0x7bbefb9ffb9f6006, .force 9 6 (.force 8 4 (.force 10 11 (.fork 42 58 63)))),
    (0x4000000750, .force 31 16 (.force 63 42 (.force 23 43 (.force 27 19 (.force 25 24 (.fork 29 17 46)))))),
    (0x8440040000000800, .force 2 1 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 9 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_1004004008010 : Winning 28 0x201089 0x1004004008010 :=
  nodePacked 37 1 false
    [(0xeeeafc9ffb0f2f66, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0x1110030000d00000, .force 1 2 (.force 5 53 (.fork 9 6 13)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201089_100400400c010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201089_5004004008010,
     True.intro⟩

public theorem win_201089_400400000c010 : Winning 28 0x201089 0x400400000c010 :=
  nodePacked 26 1 false
    [(0x7440470000500006, .force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 24 27 36)))))),
    (0xbbb38bf3b0f2f60, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x80008000c0800000, .force 1 2 (.force 41 61 (.force 56 11 (.force 60 22 (.force 40 20 (.force 24 8 (.fork 48 36 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_4004004008010 : Winning 28 0x201089 0x4004004008010 :=
  nodePacked 14 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 62 30 (.fork 60 41 61)))))),
    (0xfffaff9ffbdf2920, .force 2 1 (.fork 6 9 10)),
    (0x640, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203809_100022004008002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203809_101020004008002,
     True.intro⟩

public theorem win_201089_8004000008012 : Winning 28 0x201089 0x8004000008012 :=
  nodePacked 37 2 false
    [(0xefe7fc1ff70f6f64, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0x1010030000d00000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 29 25 46)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201089_8004008008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000201089_800c000008012,
     True.intro⟩

public theorem win_201089_8004000408010 : Winning 28 0x201089 0x8004000408010 :=
  nodePacked 41 1 false
    [(0xdfb7fd3ff79f6f20, .fork 1 2 61),
    (0x2040000000000000, .force 6 9 (.force 2 1 (.force 10 14 (.force 42 63 (.force 40 43 (.force 26 58 (.force 31 16 (.force 60 20 (.force 56 11 (.force 24 8 (.fork 48 36 52)))))))))))]
    [1, 2, 6, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040900a_8020002002081,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200440920a_9020002002841)),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040900a_8020002002201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040900a_8020402002001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200040900a_8020002022001,
     True.intro⟩

public theorem win_201089_8004008008010 : Winning 28 0x201089 0x8004008008010 :=
  nodePacked 39 1 false
    [(0x7f77f33ff75f6f66, .force 23 55 (.fork 63 42 43)),
    (0x80800c0000800000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_8004008008020 : Winning 28 0x201089 0x8004008008020 :=
  nodePacked 39 1 false
    [(0x7f77f33ff75f6f56, .force 23 55 (.fork 63 42 43)),
    (0x8080000000800000, .force 6 9 (.force 1 2 (.force 4 8 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0xc0000000000, .force 1 2 (.force 23 55 (.force 22 20 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_800c000008010 : Winning 28 0x201089 0x800c000008010 :=
  nodePacked 27 1 false
    [(0x30f0000000406666, .force 63 42 (.force 23 43 (.force 31 19 (.force 26 16 (.force 25 24 (.fork 29 17 46)))))),
    (0xcf07fd0ff78f0900, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))),
    (0x100000, .force 42 63 (.force 1 2 (.force 41 61 (.force 43 40 (.force 59 11 (.force 25 8 (.fork 9 6 57))))))),
    (0x20000000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408019_100b000001080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408019_1007000001080,
     True.intro⟩

public theorem win_201089_800c000008020 : Winning 28 0x201089 0x800c000008020 :=
  nodePacked 27 1 false
    [(0x77f7b30bf75f6006, .force 8 4 (.force 63 42 (.force 43 23 (.force 11 59 (.fork 9 6 10))))),
    (0x800400400000f50, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x80000c0000800000, .force 1 2 (.force 9 6 (.force 8 4 (.force 41 61 (.force 25 57 (.force 26 24 (.fork 11 10 56)))))))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408019_100b000001040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408019_1007000001040,
     True.intro⟩

public theorem win_201089_8040000400820 : Winning 28 0x201089 0x8040000400820 :=
  nodePacked 48 1 false
    [(0xa6e6eaeefc8ee042, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x910110002100710, .force 36 24 (.force 16 32 (.force 33 18 (.force 26 31 (.force 37 15 (.force 41 45 (.fork 1 2 61))))))),
    (0x5000001001010000, .force 2 1 (.force 4 8 (.force 38 55 (.force 18 33 (.force 50 34 (.force 14 26 (.fork 6 9 10))))))),
    (0x100000000, .force 4 8 (.force 55 38 (.force 23 39 (.force 36 24 (.force 63 43 (.force 53 58 (.fork 52 20 54)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600041_8040000004800018,
     True.intro⟩

public theorem win_201089_18000008008100 : Winning 28 0x201089 0x18000008008100 :=
  nodePacked 39 1 false
    [(0x7f07f37ff75f6e76, .force 23 55 (.fork 63 42 43)),
    (0x80000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80600c0000000000, .force 55 23 (.force 4 38 (.fork 6 5 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_18008000008100 : Winning 28 0x201089 0x18008000008100 :=
  nodePacked 27 1 false
    [(0x3000020000400016, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 26 24 (.force 31 16 (.fork 23 19 43))))))),
    (0xfe7f06ff78f6e60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000d1000100000, .force 1 2 (.force 6 9 (.force 4 5 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x8000000000000000, .force 1 2 (.force 6 9 (.force 4 5 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201089_30000000108010 : Winning 28 0x201089 0x30000000108010 :=
  nodePacked 36 1 false
    [(0xff06ffa0dcc06f66, .force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38)))))),
    (0x9004f030f0000, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))),
    (0x20000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 32 40 (.fork 48 16 24))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200203009_222000000028002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200203009_2022000000028002,
     True.intro⟩

public theorem win_201089_30001000008010 : Winning 28 0x201089 0x30001000008010 :=
  nodePacked 20 1 false
    [(0x7f0ff3efff0f6f66, .force 23 22 (.fork 63 42 43)),
    (0x80000c0000c00000, .force 1 2 (.force 9 6 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_223009_222000200008002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_223009_2022000200008002,
     True.intro⟩

public theorem win_201089_40024000000042 : Winning 28 0x201089 0x40024000000042 :=
  nodePacked 22 2 false
    [(0x7fbfe1b7ff0fef34, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 15 11 (.force 37 52 (.fork 5 10 53)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601089_40024800000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601089_40124000000042,
     True.intro⟩

end TicTacToe.Qubic
