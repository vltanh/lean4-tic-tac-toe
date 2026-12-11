module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208003_6000000024 : Winning 29 0x208003 0x6000000024 :=
  nodePacked 12 3 false
    [(0x1ffb0000db9f0b98, .force 13 14 (.force 61 41 (.force 63 42 (.fork 29 45 46)))),
    (0x2004000004000440, .force 4 8 (.force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x200020006000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))),
    (0x4000d90f00400000, .force 8 4 (.force 13 14 (.force 42 63 (.force 25 59 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 8 4 (.force 13 14 (.force 42 63 (.force 25 59 (.force 29 17 (.force 45 61 (.force 60 30 (.force 20 40 (.force 22 23 (.fork 28 19 44)))))))))),
    (0x8000040000000000, .force 8 4 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_22200000120,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_208019_222000000120,
     True.intro⟩

public theorem win_208003_6000400040 : Winning 29 0x208003 0x6000400040 :=
  nodePacked 54 2 false
    [(0xc, .force 10 5 (.force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 16 31 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))))),
    (0x521000004000810, .force 5 10 (.force 9 13 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 57 25 51))))))),
    (0x420, .force 2 3 (.force 63 42 (.force 61 41 (.force 60 62 (.force 51 57 (.force 45 30 (.force 29 13 (.fork 17 25 34)))))))),
    (0xa8ef90ffb9f7300, .force 3 2 (.force 10 5 (.force 42 63 (.force 26 58 (.force 41 61 (.fork 11 7 56)))))),
    (0x3000020000000000, .force 3 2 (.force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 27 24 (.fork 51 34 39))))))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.force 57 51 (.force 53 49 (.force 52 55 (.force 48 56 (.fork 63 58 62)))))))))),
    (0x4000000000000000, .force 5 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.force 57 51 (.force 53 49 (.force 52 55 (.force 48 56 (.fork 63 42 58)))))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 12 14 (.force 2 3 (.force 60 30 (.force 8 4 (.force 57 51 (.force 53 49 (.force 40 20 (.force 56 24 (.fork 52 48 55)))))))))))))]
    [7, 36, 39, 52] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102c00008_9000000030001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102c00008_d000000010001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102c00008_b000000010001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102c00008_9000400010001,
     True.intro⟩

public theorem win_208003_6002002000 : Winning 29 0x208003 0x6002002000 :=
  nodePacked 49 2 false
    [(0x700009002050000c, .force 17 33 (.force 10 5 (.force 51 34 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 50))))))),
    (0xff5d00fdd8f4ff0, .force 42 63 (.force 3 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x220000000000, .force 5 10 (.force 3 2 (.force 33 17 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))))),
    (0x8000040000000000, .force 3 2 (.force 11 7 (.force 33 17 (.force 18 48 (.force 41 61 (.force 26 56 (.fork 22 30 60)))))))]
    [12, 36, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204220001_1001000000440008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204220001_1011000000040008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204220001_1101000000040008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_204220001_1001020000040008,
     True.intro⟩

public theorem win_208003_7000000020 : Winning 29 0x208003 0x7000000020 :=
  nodePacked 39 2 false
    [(0x8000000080088c, .force 51 27 (.force 17 34 (.force 29 25 (.force 49 33 (.force 61 41 (.force 45 13 (.force 57 53 (.fork 60 30 54)))))))),
    (0x7f7ff30fff5f7750, .force 3 2 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80000c0000000000, .force 41 61 (.force 3 2 (.force 7 11 (.force 23 55 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_7000000040 : Winning 29 0x208003 0x7000000040 :=
  nodePacked 39 2 false
    [(0x80000000804c8c, .force 51 27 (.force 17 34 (.force 29 25 (.force 49 33 (.force 61 41 (.force 45 13 (.force 57 53 (.fork 60 30 54)))))))),
    (0x7f3ff30fff1f3330, .force 3 2 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80000c0000000000, .force 3 2 (.force 7 11 (.force 23 55 (.force 41 61 (.fork 22 20 60)))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001108_222000200020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001108_20222000000020,
     True.intro⟩

public theorem win_208003_7000000200 : Winning 29 0x208003 0x7000000200 :=
  nodePacked 39 2 false
    [(0xc0000c, .force 10 5 (.force 27 51 (.force 42 63 (.force 26 58 (.force 41 61 (.force 11 56 (.fork 43 40 59))))))),
    (0x3fff33037f1f7df0, .force 3 2 (.force 63 42 (.force 47 31 (.fork 43 23 35)))),
    (0xc000cc0c80000000, .force 3 2 (.force 7 11 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_7000000400 : Winning 29 0x208003 0x7000000400 :=
  nodePacked 39 2 false
    [(0x80800000008048cc, .force 51 27 (.force 17 34 (.force 29 25 (.force 49 33 (.force 61 41 (.force 45 13 (.force 57 53 (.fork 60 30 54)))))))),
    (0x7f7ff30fff5f3030, .force 3 2 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0xc0000000300, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 7 11 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_7000000800 : Winning 29 0x208003 0x7000000800 :=
  nodePacked 39 2 false
    [(0xa040000000c, .force 10 5 (.force 27 51 (.force 42 63 (.force 26 58 (.force 31 16 (.force 25 24 (.force 29 17 (.force 28 30 (.fork 19 22 23))))))))),
    (0x7fff21037f5f77f0, .force 63 42 (.force 47 31 (.force 43 35 (.fork 3 2 23)))),
    (0x8000d40880800000, .force 3 2 (.force 5 10 (.force 9 13 (.force 41 61 (.force 25 57 (.force 51 27 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_7000002000 : Winning 29 0x208003 0x7000002000 :=
  nodePacked 39 2 false
    [(0xc0000c, .force 10 5 (.force 27 51 (.force 42 63 (.force 26 58 (.force 41 61 (.force 11 56 (.fork 43 40 59))))))),
    (0x3ffd33037d1f5ff0, .force 3 2 (.force 63 42 (.force 47 31 (.fork 43 23 35)))),
    (0xc000cc0c80000000, .force 41 61 (.force 3 2 (.force 7 11 (.force 23 55 (.fork 22 20 60)))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001108_222004000800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001108_100222000000800,
     True.intro⟩

public theorem win_208003_e000000020 : Winning 29 0x208003 0xe000000020 :=
  nodePacked 36 2 false
    [(0x400004, .force 41 61 (.force 42 63 (.force 40 43 (.force 32 44 (.force 48 16 (.force 12 24 (.force 4 8 (.fork 20 52 60)))))))),
    (0x900008, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0xffff10fff0f7fd0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000c0000000000, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.force 32 48 (.force 40 44 (.fork 60 20 22)))))))),
    (0x1000000000000000, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 61 (.force 26 56 (.fork 31 16 47)))))))),
    (0x2000000000000000, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200208011_226000000020,
     True.intro⟩

public theorem win_208003_e000000040 : Winning 29 0x208003 0xe000000040 :=
  nodePacked 36 2 false
    [(0xc, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 16 31 (.force 48 32 (.force 8 9 (.fork 12 4 24))))))))),
    (0xfbf7007ff0f7fb0, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x5000090800100000, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xa000860000800000, .force 5 10 (.force 13 9 (.force 12 14 (.force 2 3 (.force 8 4 (.force 24 48 (.force 40 56 (.force 60 20 (.fork 44 28 32)))))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200208011_222002000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200208011_200222000000200,
     True.intro⟩

public theorem win_208003_e000000200 : Winning 29 0x208003 0xe000000200 :=
  nodePacked 36 2 false
    [(0x100000000050000c, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 12 24 (.force 8 4 (.force 13 14 (.force 25 59 (.force 29 17 (.fork 61 41 45))))))))))),
    (0xffff10fff0f7df0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xe0000e0000800000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 20 52 (.force 60 40 (.force 24 48 (.fork 28 16 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_e000000400 : Winning 29 0x208003 0xe000000400 :=
  nodePacked 36 2 false
    [(0x404004, .force 41 61 (.force 42 63 (.force 40 43 (.force 32 44 (.force 48 16 (.force 12 24 (.force 4 8 (.fork 20 52 60)))))))),
    (0x900048, .force 63 42 (.force 47 31 (.force 61 41 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0xffff10fff0f3bb0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000c0000000000, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.force 32 48 (.force 40 44 (.fork 60 20 22)))))))),
    (0x1000000000000000, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 61 (.force 26 56 (.fork 31 16 47)))))))),
    (0x2000000000000000, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200208011_226000000400,
     True.intro⟩

public theorem win_208003_e000000800 : Winning 29 0x208003 0xe000000800 :=
  nodePacked 36 2 false
    [(0x50000c, .force 5 10 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 12 4 (.force 24 48 (.fork 40 43 56))))))))),
    (0xffff10fff0f77f0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000e0000800000, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 20 52 (.force 24 48 (.force 28 16 (.fork 60 40 44))))))))),
    (0x3000000000000000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 63 42 (.force 23 43 (.fork 20 22 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_e000002000 : Winning 29 0x208003 0xe000002000 :=
  nodePacked 36 2 false
    [(0x50000c, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27)))))))),
    (0x4ffd110add0f5ff0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000000000800000, .force 5 10 (.force 3 2 (.force 7 11 (.force 41 61 (.force 60 22 (.force 20 40 (.fork 4 6 52))))))),
    (0x200020000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0xcc0500000000, .force 5 10 (.force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 4 6 52))))))),
    (0x20000000000, .force 2 3 (.force 10 5 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))),
    (0x1000000000000000, .force 5 10 (.force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 61 (.force 26 56 (.fork 31 16 47))))))))),
    (0x2000000000000000, .force 5 10 (.force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200208011_222000400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200208011_10222000000080,
     True.intro⟩

public theorem win_208003_80008000808 : Winning 29 0x208003 0x80008000808 :=
  nodePacked 59 2 false
    [(0x55ddd1ffd55f50d4, .force 5 10 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 42 8 63))))),
    (0x20000000800720, .force 63 42 (.force 31 47 (.force 26 16 (.force 51 55 (.force 17 34 (.force 49 33 (.fork 48 37 50))))))),
    (0x2202220022002000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x40000000000, .force 5 10 (.force 41 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20c208000_2002002020002,
     True.intro⟩

public theorem win_208003_80008000880 : Winning 29 0x208003 0x80008000880 :=
  nodePacked 59 2 false
    [(0x73de73df73de705c, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002000000620, .force 3 2 (.force 63 42 (.force 51 55 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))),
    (0x8401840084010100, .force 3 2 (.force 5 10 (.force 9 13 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_88008000800 : Winning 29 0x208003 0x88008000800 :=
  nodePacked 59 2 false
    [(0x73de735773de70dc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420002084000720, .force 3 2 (.force 63 42 (.force 51 55 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))),
    (0x8001040000010000, .force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20c208000_2202000000020002,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20c208000_2022000000020002,
     True.intro⟩

public theorem win_208003_88800000800 : Winning 29 0x208003 0x88800000800 :=
  nodePacked 47 2 false
    [(0x77ff737777df77fc, .fork 63 31 42),
    (0x8000040080000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_e00020002,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_2000e00000002,
     True.intro⟩

public theorem win_208003_88808000000 : Winning 29 0x208003 0x88808000000 :=
  nodePacked 47 2 false
    [(0x77ff737777df77fc, .fork 63 31 42),
    (0x8000040080000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_e00020002,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_2000e00020000,
     True.intro⟩

public theorem win_208003_88880000000 : Winning 29 0x208003 0x88880000000 :=
  nodePacked 47 2 false
    [(0x7fdf73567fdf7bdc, .force 5 10 (.force 37 53 (.fork 42 32 63))),
    (0x420, .force 3 2 (.force 11 7 (.force 42 63 (.force 41 61 (.force 26 56 (.fork 37 32 48)))))),
    (0x8020042100000000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_200020000028 : Winning 29 0x208003 0x200020000028 :=
  nodePacked 51 2 false
    [(0x5f7703bbdd5d4ec4, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080dc0000800110, .force 17 34 (.force 49 33 (.force 39 27 (.force 48 50 (.force 37 26 (.force 38 36 (.fork 25 12 13))))))),
    (0x4402023000, .force 61 41 (.force 27 39 (.force 63 42 (.force 31 47 (.force 23 19 (.force 60 62 (.fork 20 22 40)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_202d00,
     True.intro⟩

public theorem win_208003_880880000000 : Winning 29 0x208003 0x880880000000 :=
  nodePacked 39 2 false
    [(0x3880020008d0088c, .force 5 10 (.force 37 53 (.force 26 48 (.force 38 36 (.force 14 50 (.fork 13 9 12)))))),
    (0xc77f7577770f7770, .force 3 2 (.force 7 11 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_888000000800 : Winning 29 0x208003 0x888000000800 :=
  nodePacked 35 2 false
    [(0x73de7356735e73d4, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x8, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 13 14 (.fork 5 9 10)))))),
    (0x8421042184810420, .force 3 2 (.force 41 61 (.force 38 44 (.force 51 19 (.force 12 25 (.fork 4 8 55))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_111001000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_100111000000100,
     True.intro⟩

public theorem win_208003_888008000000 : Winning 29 0x208003 0x888008000000 :=
  nodePacked 35 2 false
    [(0xc, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x36f0, .force 3 2 (.force 42 63 (.force 41 61 (.force 38 44 (.force 51 19 (.fork 34 17 46)))))),
    (0xf7ff7777f7df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_111001000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_100111001000000,
     True.intro⟩

public theorem win_208003_888080000000 : Winning 29 0x208003 0x888080000000 :=
  nodePacked 35 2 false
    [(0x3adc, .force 5 10 (.force 37 53 (.force 41 61 (.force 48 26 (.force 32 16 (.fork 33 34 45)))))),
    (0x420, .force 3 2 (.force 42 63 (.force 41 61 (.force 38 44 (.force 51 19 (.fork 34 17 46)))))),
    (0xffff77777fdf4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2002002100000 : Winning 29 0x208003 0x2002002100000 :=
  nodePacked 13 2 false
    [(0xfffdffdffdcf59dc, .fork 5 9 10),
    (0x620, .force 12 14 (.force 63 42 (.force 29 46 (.fork 61 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2006000002000 : Winning 29 0x208003 0x2006000002000 :=
  nodePacked 25 2 false
    [(0xc, .force 10 5 (.force 42 63 (.force 8 59 (.force 9 11 (.fork 41 57 61))))),
    (0x7775fb0ffddf5050, .force 10 5 (.force 3 2 (.force 42 63 (.force 8 59 (.fork 11 7 9))))),
    (0x888000000000fa0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 10 5 (.force 3 2 (.force 11 7 (.force 9 8 (.fork 41 57 61)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_601088_80044400000010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_601088_80444000000010,
     True.intro⟩

public theorem win_208003_2020000000028 : Winning 29 0x208003 0x2020000000028 :=
  nodePacked 51 2 false
    [(0x67f5b1bbdd1d6ec4, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x88004c0000801110, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 48 37 (.fork 16 31 32)))))),
    (0x400020000, .force 39 27 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 38 36 (.fork 55 4 59))))))),
    (0x4022000000, .force 27 39 (.force 63 42 (.force 31 47 (.force 19 23 (.force 16 26 (.fork 17 18 34))))))]
    [22, 60] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2002408020_8000000000200281,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2002408020_40000200281,
     True.intro⟩

public theorem win_208003_2020000400008 : Winning 29 0x208003 0x2020000400008 :=
  nodePacked 60 2 false
    [(0x6bdcf1de7b1e7bd4, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x421002100810420, .force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.fork 61 13 62)))))),
    (0x8000000004000000, .force 5 10 (.force 13 9 (.force 53 37 (.force 20 40 (.force 12 14 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))))))),
    (0xc0080000000, .force 5 10 (.force 13 9 (.force 45 30 (.force 29 61 (.force 12 14 (.force 44 28 (.fork 46 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2040000400020 : Winning 29 0x208003 0x2040000400020 :=
  nodePacked 26 2 false
    [(0xbffcfbde7b9e7fd8, .force 16 31 (.fork 48 32 37)),
    (0x1002180010000, .force 41 61 (.force 11 56 (.fork 3 2 7))),
    (0x4000000000000000, .force 2 3 (.force 16 31 (.fork 48 32 37)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240100c_4020000200042,
     True.intro⟩

public theorem win_208003_2040000400400 : Winning 29 0x208003 0x2040000400400 :=
  nodePacked 26 2 false
    [(0xbffcfbde7b9e7bf8, .force 16 31 (.fork 48 32 37)),
    (0x1002180010000, .force 41 61 (.force 11 56 (.fork 3 2 7))),
    (0x4000000000000000, .force 2 3 (.force 16 31 (.fork 48 32 37)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240100c_4020000200202,
     True.intro⟩

public theorem win_208003_2044400000000 : Winning 29 0x208003 0x2044400000000 :=
  nodePacked 46 2 false
    [(0x40040000004400dc, .force 5 10 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 12 14 63))))),
    (0x400000000003720, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x4000800, .force 10 5 (.force 2 3 (.force 14 6 (.force 12 13 (.force 62 30 (.force 63 29 (.fork 61 41 60))))))),
    (0xbbf9bbbbfb9b4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2444000000000 : Winning 29 0x208003 0x2444000000000 :=
  nodePacked 34 2 false
    [(0x40000000004019dc, .force 5 10 (.force 9 13 (.force 41 61 (.force 17 51 (.fork 25 29 57))))),
    (0x400000004002620, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.fork 51 17 27))))))),
    (0xbbfdbbbbfb9f4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8008000080008 : Winning 29 0x208003 0x8008000080008 :=
  nodePacked 35 2 false
    [(0x7bd67b577bd67bd4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000010420, .force 61 41 (.force 63 42 (.force 60 62 (.force 45 30 (.force 29 13 (.force 47 31 (.fork 46 12 44))))))),
    (0x8401840084000000, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_8008800000008 : Winning 29 0x208003 0x8008800000008 :=
  nodePacked 19 2 false
    [(0x7bd67356fbd67bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8401040104010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288003_8088800000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288003_8808800000008,
     True.intro⟩

public theorem win_208003_40006000000040 : Winning 29 0x208003 0x40006000000040 :=
  nodePacked 22 2 false
    [(0x300002000000000c, .force 42 63 (.force 10 5 (.force 26 58 (.force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24)))))))),
    (0xcfbffd0fff9f7fb0, .force 41 61 (.fork 3 2 60))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100c_2000e000000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100c_20007000000020,
     True.intro⟩

public theorem win_208003_800000008000808 : Winning 29 0x208003 0x800000008000808 :=
  nodePacked 43 2 false
    [(0x57fff0fff7df77f4, .force 41 61 (.fork 42 40 63)),
    (0x2000030000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8000040000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_800080008000008 : Winning 29 0x208003 0x800080008000008 :=
  nodePacked 11 2 false
    [(0x50ff71ff71de76f4, .force 63 42 (.force 41 61 (.force 26 56 (.fork 31 16 47)))),
    (0x2300020002000100, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400840084010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208803_8800080008000008,
     True.intro⟩

public theorem win_208003_800080008000080 : Winning 29 0x208003 0x800080008000080 :=
  nodePacked 11 2 false
    [(0xd4dcf5dff3df735c, .force 5 10 (.force 37 53 (.force 41 61 (.fork 26 48 56)))),
    (0x23002000000420, .force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))),
    (0x2300020004000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 4 8 (.force 37 53 (.force 38 55 (.fork 25 49 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_800088000000800 : Winning 29 0x208003 0x800088000000800 :=
  nodePacked 27 2 false
    [(0x73de735773de70dc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421002004010720, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 31 19 (.fork 63 42 47)))))),
    (0x8000040080000000, .force 3 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_140100c_100011100000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_140100c_100111000000100,
     True.intro⟩

public theorem win_208003_800088008000000 : Winning 29 0x208003 0x800088008000000 :=
  nodePacked 11 2 false
    [(0x8c, .force 10 5 (.force 41 61 (.force 26 56 (.fork 42 58 63)))),
    (0xf7ff7777f7df7770, .fork 3 2 7)]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208803_800088808000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208803_800888008000000,
     True.intro⟩

public theorem win_208003_800088800000000 : Winning 29 0x208003 0x800088800000000 :=
  nodePacked 47 2 false
    [(0x77ff737777df77fc, .fork 63 31 42),
    (0x8000040080000000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [11, 27] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_2000e00000002,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008801_2000e00020000,
     True.intro⟩

public theorem win_208003_800888000000000 : Winning 29 0x208003 0x800888000000000 :=
  nodePacked 35 2 false
    [(0xc, .force 5 10 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x36f0, .force 3 2 (.force 42 63 (.force 51 19 (.force 34 17 (.force 41 61 (.fork 38 44 46)))))),
    (0xf7ff7777f7df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [11, 27] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_100111000000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040100c_100111001000000,
     True.intro⟩

public theorem win_208003_1000000010003000 : Winning 29 0x208003 0x1000000010003000 :=
  nodePacked 44 2 false
    [(0x6bde6bdf6bde4bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 41 61 (.force 31 47 (.fork 26 16 56)))))),
    (0x421842084010000, .force 3 2 (.force 7 11 (.force 41 61 (.force 38 35 (.force 4 55 (.fork 5 6 10)))))),
    (0x8000000000000000, .force 5 10 (.force 3 2 (.force 11 7 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000100000003000 : Winning 29 0x208003 0x1000100000003000 :=
  nodePacked 28 2 false
    [(0x6bde6bdeebde4bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420002100000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x1000004010000, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 25 (.fork 31 27 47))))))),
    (0x8000840000000000, .force 5 10 (.force 3 2 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 16 24 (.fork 26 31 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1000100080001000 : Winning 29 0x208003 0x1000100080001000 :=
  nodePacked 28 2 false
    [(0x6bde6bde6bde6bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 39 55 (.force 19 25 (.fork 51 27 35)))))))),
    (0x8401840104010000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1002020000000008 : Winning 29 0x208003 0x1002020000000008 :=
  nodePacked 22 2 false
    [(0xcc4cfd0fff0f7b04, .force 23 20 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x23b100d0000004f0, .force 23 20 (.force 63 42 (.force 31 47 (.force 19 27 (.force 25 28 (.force 17 29 (.fork 16 18 26))))))),
    (0x2000900000, .force 63 42 (.force 5 10 (.force 13 9 (.force 12 14 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1048000008000000 : Winning 29 0x208003 0x1048000008000000 :=
  nodePacked 57 2 false
    [(0xcdb7fdfff5df59dc, .force 5 10 (.force 9 13 (.fork 41 25 61))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x2000020002002200, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1048008000000000 : Winning 29 0x208003 0x1048008000000000 :=
  nodePacked 57 2 false
    [(0xcdb7fd7ffddf59dc, .force 5 10 (.force 9 13 (.fork 41 25 61))),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.force 41 61 (.force 3 2 (.fork 11 7 56)))))),
    (0x2000020002002200, .force 63 42 (.force 5 10 (.force 37 53 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1048200000000000 : Winning 29 0x208003 0x1048200000000000 :=
  nodePacked 57 2 false
    [(0xcd95ddddffdf7bdc, .force 5 10 (.force 53 37 (.fork 61 41 49))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x2022022200000000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1101002000000000 : Winning 29 0x208003 0x1101002000000000 :=
  nodePacked 52 2 false
    [(0x88c, .force 5 10 (.force 9 13 (.force 63 42 (.force 41 61 (.force 25 57 (.force 29 17 (.force 12 46 (.force 4 8 (.fork 38 51 55))))))))),
    (0x20004003770, .force 63 42 (.force 47 31 (.force 3 2 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xeeeefddffbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1208000008000000 : Winning 29 0x208003 0x1208000008000000 :=
  nodePacked 54 2 false
    [(0x6d967bde73de7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x8021842184010000, .force 5 10 (.force 3 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1208008000000000 : Winning 29 0x208003 0x1208008000000000 :=
  nodePacked 54 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.force 3 2 (.force 41 61 (.fork 11 7 56)))))),
    (0xedb7ff7fffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_1208200000000000 : Winning 29 0x208003 0x1208200000000000 :=
  nodePacked 54 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xedb7dfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000000000700 : Winning 29 0x208003 0x2000000000000700 :=
  nodePacked 11 2 false
    [(0x8c, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 41 56 (.force 33 45 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 29)))))))))),
    (0xdfffffffffdf7070, .fork 3 2 7)]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000020000028 : Winning 29 0x208003 0x2000000020000028 :=
  nodePacked 51 2 false
    [(0x7022b84050004, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xdff0ddd05bd85fd0, .force 17 34 (.force 49 33 (.force 48 50 (.force 26 37 (.fork 16 31 32))))),
    (0x400020000, .force 27 39 (.force 63 42 (.force 31 47 (.force 26 16 (.force 25 24 (.force 55 59 (.fork 38 4 12)))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_202e00,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_202d00,
     True.intro⟩

public theorem win_208003_2000000020000408 : Winning 29 0x208003 0x2000000020000408 :=
  nodePacked 51 2 false
    [(0xf7793bbdd5d4ae4, .force 42 63 (.force 34 17 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd0804c4002801110, .force 17 34 (.force 49 33 (.force 48 50 (.force 26 37 (.fork 16 31 32))))),
    (0x400020000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 31 47 (.force 26 16 (.fork 27 24 39)))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_2000000200e00,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002408020_2000000200d00,
     True.intro⟩

public theorem win_208003_2000000020002008 : Winning 29 0x208003 0x2000000020002008 :=
  nodePacked 45 2 false
    [(0x5fde5bde5bde5bd4, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 30 60 (.force 63 42 (.force 31 47 (.force 26 16 (.force 22 18 (.force 23 20 (.force 37 48 (.force 33 41 (.force 27 19 (.force 17 49 (.fork 51 34 39))))))))))),
    (0x40100010000, .force 5 10 (.force 37 53 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))),
    (0x1000004000000, .force 5 10 (.force 37 53 (.force 33 41 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.force 36 4 (.force 39 38 (.force 51 27 (.fork 17 34 49))))))))))),
    (0x8000000080000000, .force 5 10 (.force 37 53 (.force 33 41 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x2000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 60 30 (.force 20 40 (.force 16 31 (.force 28 24 (.force 12 44 (.force 8 4 (.force 25 59 (.fork 22 19 23))))))))))),
    (0x20800000000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000020003000 : Winning 29 0x208003 0x2000000020003000 :=
  nodePacked 45 2 false
    [(0x1000430050d0000c, .force 63 42 (.force 5 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x4fff9cff0f0f4ff0, .force 3 2 (.force 60 30 (.force 20 40 (.fork 22 23 41)))),
    (0x80000000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 60 30 41)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202003008_a000000020003,
     True.intro⟩

public theorem win_208003_2000000100000028 : Winning 29 0x208003 0x2000000100000028 :=
  nodePacked 12 2 false
    [(0x5777bbbafddd6ec4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888004402020110, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x8000440000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 37 48 (.force 39 36 (.fork 51 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000000100000408 : Winning 29 0x208003 0x2000000100000408 :=
  nodePacked 12 2 false
    [(0x5777bbbafddd60e4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888004402020b10, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x440000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.fork 49 33 37)))))),
    (0x8000000000000000, .force 13 14 (.force 5 9 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 25 49 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000002020000008 : Winning 29 0x208003 0x2000002020000008 :=
  nodePacked 13 2 false
    [(0xdfffffdfdfdf59d4, .fork 5 9 10),
    (0x620, .force 12 14 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208003_2000200000003000 : Winning 29 0x208003 0x2000200000003000 :=
  nodePacked 29 2 false
    [(0xbdedbde5bde4bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x21002104000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xd400040080010000, .force 5 10 (.force 17 25 (.force 37 53 (.force 49 33 (.force 51 34 (.fork 48 26 50))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
