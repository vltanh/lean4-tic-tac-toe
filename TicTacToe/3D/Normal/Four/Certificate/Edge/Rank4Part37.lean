module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_7080000000 : Winning 29 0x200029 0x7080000000 :=
  nodePacked 39 1 false
    [(0x7f7ff30f7f5f7056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80000000008f80, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x80000c0000800000, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8028008000 : Winning 29 0x200029 0x8028008000 :=
  nodePacked 51 1 false
    [(0x26002602062206, .force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))),
    (0xffd1ff59d5d95dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 17 34 (.fork 49 25 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8408008000 : Winning 29 0x200029 0x8408008000 :=
  nodePacked 51 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 59))))))),
    (0x2ff7787b770f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000870080d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.fork 38 25 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b000000100 : Winning 29 0x200029 0xb000000100 :=
  nodePacked 38 1 false
    [(0xff7fff0fffdf7206, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x80000000008cd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000010 : Winning 29 0x200029 0xe000000010 :=
  nodePacked 36 1 false
    [(0x2000000000000006, .force 15 10 (.force 63 42 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xffff10fff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x5000080000d00000, .force 10 15 (.force 42 63 (.force 26 58 (.force 1 2 (.force 9 13 (.force 11 8 (.fork 41 56 61))))))),
    (0x8000060000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000100 : Winning 29 0x200029 0xe000000100 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xffff10fff0ffed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000200 : Winning 29 0x200029 0xe000000200 :=
  nodePacked 36 1 false
    [(0x4000000000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xffff10fff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x500000, .force 1 2 (.force 41 61 (.force 10 15 (.force 42 63 (.force 40 43 (.force 32 44 (.force 16 48 (.fork 26 31 58)))))))),
    (0x8000000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 15 10 (.force 4 52 (.fork 7 6 11))))))),
    (0x30000a0000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 42 63 (.force 20 52 (.fork 22 23 62))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 4 52 (.force 7 6 (.fork 15 10 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000400 : Winning 29 0x200029 0xe000000400 :=
  nodePacked 36 1 false
    [(0x2000000000000002, .force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 32 44 (.force 48 16 (.force 12 24 (.fork 4 8 52)))))))),
    (0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0xf7ff80fff0ffb50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1080010000900080, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.fork 12 6 46))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 4 52 (.force 12 8 (.fork 6 7 9))))))),
    (0xc000040000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 41 61 (.force 20 52 (.fork 22 23 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000080000 : Winning 29 0x200029 0xe000080000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xffffff0fffd74000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e010000000 : Winning 29 0x200029 0xe010000000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xbfd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xffffff0fefdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e020000000 : Winning 29 0x200029 0xe020000000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xffffff0fdfdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e080000000 : Winning 29 0x200029 0xe080000000 :=
  nodePacked 36 1 false
    [(0x2, .force 15 10 (.force 7 11 (.force 4 6 (.force 20 52 (.force 60 40 (.fork 22 23 41)))))),
    (0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))))))),
    (0xbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xffffff0f7fdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000008082 : Winning 29 0x200029 0x10000008082 :=
  nodePacked 48 2 false
    [(0x7bdef0dfffdf7f54, .force 63 42 (.fork 53 37 58)),
    (0x420022000000000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x80000c0000000000, .force 37 53 (.force 33 18 (.force 41 45 (.force 60 22 (.force 56 52 (.force 26 11 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000d000 : Winning 29 0x200029 0x1000000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 63 42 (.fork 23 20 43)))))))),
    (0xfffffeffffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000e000 : Winning 29 0x200029 0x1000000e000 :=
  nodePacked 12 1 false
    [(0xfffffeffffdf0c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 53 37 (.force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 48 58 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000010402 : Winning 29 0x200029 0x20000010402 :=
  nodePacked 38 2 false
    [(0xff7ffdbfffdee004, .force 4 55 (.force 12 8 (.fork 6 7 9))),
    (0x80000000001bd0, .force 37 53 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.force 51 19 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000010404 : Winning 29 0x200029 0x20000010404 :=
  nodePacked 6 1 false
    [(0xfffffdffffdee802, .force 4 7 (.fork 12 8 9)),
    (0x90, .force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x1300, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000014004 : Winning 29 0x200029 0x20000014004 :=
  nodePacked 6 1 false
    [(0xfffffdffffde3302, .force 7 4 (.fork 15 10 11)),
    (0x8c90, .force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000018002 : Winning 29 0x200029 0x20000018002 :=
  nodePacked 38 2 false
    [(0xff7ffdbfffde6c04, .force 4 55 (.force 12 8 (.fork 6 7 9))),
    (0x800000000013d0, .force 37 53 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.force 51 19 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000018004 : Winning 29 0x200029 0x20000018004 :=
  nodePacked 38 1 false
    [(0xff7ffdbfffde6c02, .force 4 55 (.force 12 8 (.fork 6 7 9))),
    (0x800000000013d0, .force 37 53 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.force 51 19 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20002000202 : Winning 29 0x200029 0x20002000202 :=
  nodePacked 57 2 false
    [(0x79de79de79de79d4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 53 37 (.force 63 42 (.force 58 48 (.force 59 56 (.force 51 55 (.force 60 54 (.fork 61 49 62))))))),
    (0x8000, .force 53 37 (.force 49 61 (.force 63 42 (.force 48 58 (.force 51 50 (.force 54 60 (.fork 55 52 59))))))),
    (0x21002100010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x4000000, .force 63 42 (.force 43 23 (.force 53 37 (.force 58 48 (.force 15 10 (.force 59 56 (.fork 11 7 27))))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 59 27 (.force 55 51 (.force 58 56 (.force 38 4 (.force 50 14 (.force 62 54 (.force 60 61 (.force 30 45 (.force 40 20 (.force 36 39 (.force 44 32 (.fork 28 12 29))))))))))))))))))),
    (0x800000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 33 18 (.force 32 16 (.force 42 63 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27))))))))))),
    (0x8000000000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 33 18 (.force 32 16 (.force 42 47 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20002000240 : Winning 29 0x200029 0x20002000240 :=
  nodePacked 57 1 false
    [(0x75de70df79de3092, .force 37 53 (.force 15 10 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4404, .force 53 37 (.force 63 42 (.force 58 48 (.force 59 56 (.force 51 55 (.force 60 54 (.fork 61 49 62))))))),
    (0x800890084008900, .force 1 2 (.force 53 37 (.force 49 61 (.force 33 17 (.force 48 18 (.fork 63 42 58)))))),
    (0x21002000010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 2 1 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 59 27 (.force 55 51 (.force 58 56 (.force 38 4 (.force 50 14 (.force 18 34 (.force 30 22 (.force 60 45 (.fork 62 54 61))))))))))))))))),
    (0x8000000000000000, .force 15 10 (.force 2 1 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20002008002 : Winning 29 0x200029 0x20002008002 :=
  nodePacked 48 2 false
    [(0x71def0dffddf7cd4, .force 63 42 (.fork 53 37 58)),
    (0x800040000000100, .force 16 32 (.force 18 33 (.force 37 53 (.force 26 31 (.force 22 30 (.force 20 23 (.force 52 7 (.fork 60 40 56)))))))),
    (0x420092000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 6 7 9))))))))]
    [9, 57, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8022200000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8222000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8008022000000002,
     True.intro⟩

public theorem win_200029_20002010200 : Winning 29 0x200029 0x20002010200 :=
  nodePacked 57 1 false
    [(0x6023212300460006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x11dc50dcfd90fcd0, .force 1 2 (.force 53 37 (.force 49 61 (.force 63 42 (.force 33 17 (.fork 48 18 58)))))),
    (0x8c008c0000080100, .force 10 15 (.force 2 1 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 54 38 (.fork 60 40 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_22000008100 : Winning 29 0x200029 0x22000008100 :=
  nodePacked 33 1 false
    [(0x2000000000006, .force 48 18 (.force 42 63 (.force 32 16 (.force 34 35 (.force 38 46 (.force 4 55 (.force 6 7 (.force 12 9 (.fork 51 17 25))))))))),
    (0xfff0fdd0fdd85ed0, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x4000002002000, .force 48 18 (.force 32 16 (.force 34 35 (.force 1 2 (.fork 17 49 51))))),
    (0x900050000, .force 1 2 (.force 9 13 (.force 12 6 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))),
    (0x8000000020000, .force 1 2 (.force 48 18 (.force 16 32 (.force 9 13 (.force 12 6 (.force 24 36 (.force 20 28 (.force 23 22 (.fork 63 42 43))))))))),
    (0x400000000, .force 1 2 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.force 9 13 (.force 12 6 (.force 24 36 (.force 20 28 (.force 23 22 (.fork 63 42 43)))))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_8020102001000,
     True.intro⟩

public theorem win_200029_22200000100 : Winning 29 0x200029 0x22200000100 :=
  nodePacked 45 1 false
    [(0x2000002003056, .force 15 10 (.force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0xa80, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 15 10 30)))))),
    (0x400, .force 1 2 (.force 63 42 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfffdddddfddf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8000, .force 1 2 (.force 63 42 (.force 43 23 (.force 13 9 (.force 29 61 (.force 46 12 (.force 47 44 (.force 35 39 (.force 51 19 (.fork 17 25 34))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_22220000000 : Winning 29 0x200029 0x22220000000 :=
  nodePacked 45 1 false
    [(0x100000000003b56, .force 15 10 (.force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0x4008080, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0xfeffdddddbdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_24000000402 : Winning 29 0x200029 0x24000000402 :=
  nodePacked 15 2 false
    [(0x7bde6996fbde7bd4, .force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))),
    (0x21002100010000, .force 63 42 (.force 43 23 (.force 47 31 (.force 11 7 (.force 27 59 (.fork 39 35 51)))))),
    (0x4000000, .force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))))),
    (0x40000000000, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))),
    (0x8400800000000000, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208029_24800000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208029_124000000402,
     True.intro⟩

public theorem win_200029_24000000404 : Winning 29 0x200029 0x24000000404 :=
  nodePacked 6 1 false
    [(0xffffedb7ffdfe802, .force 4 7 (.fork 12 8 9)),
    (0x90, .force 9 12 (.force 1 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0x1300, .force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_24800000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_124000000404,
     True.intro⟩

public theorem win_200029_24000400040 : Winning 29 0x200029 0x24000400040 :=
  nodePacked 54 1 false
    [(0x7b9e69967b9e7b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 53 37 (.force 63 42 (.force 58 48 (.force 62 50 (.force 60 61 (.force 51 57 (.fork 55 52 59))))))),
    (0x80008000, .force 53 37 (.force 52 55 (.force 63 42 (.force 48 58 (.force 60 56 (.force 57 51 (.fork 61 49 62))))))),
    (0x21000100010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x800004000000, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 15 10 14)))))))),
    (0x2000000000, .force 1 2 (.force 10 15 (.force 9 13 (.force 8 11 (.force 42 63 (.force 26 58 (.force 25 59 (.force 17 29 (.force 33 49 (.force 48 18 (.fork 16 31 32))))))))))),
    (0x8400040000000000, .force 53 37 (.force 2 1 (.force 15 10 (.force 7 11 (.force 55 52 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_8000000020001011,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_8000400000001011,
     True.intro⟩

public theorem win_200029_24002001000 : Winning 29 0x200029 0x24002001000 :=
  nodePacked 51 1 false
    [(0x50007104f0006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 63 23 42))))),
    (0xfdf2fdb0ed90edd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [9, 35, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_1022204000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_1022004000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_1222004000000,
     True.intro⟩

public theorem win_200029_24800000010 : Winning 29 0x200029 0x24800000010 :=
  nodePacked 44 1 false
    [(0x7bde69977bde7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x401000084018400, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 63 42 (.force 46 12 (.fork 45 47 61)))))))),
    (0x8020842000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.force 8 11 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_24800000040 : Winning 29 0x200029 0x24800000040 :=
  nodePacked 44 1 false
    [(0x7b9e61167b9e7b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4008400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 12 28 (.force 4 8 (.fork 52 7 36))))))))),
    (0x401888180010000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x8020042000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_842004000400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_400842000000400,
     True.intro⟩

public theorem win_200029_24800000400 : Winning 29 0x200029 0x24800000400 :=
  nodePacked 44 1 false
    [(0xb46, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 18 33 (.force 40 36 (.force 20 60 (.force 22 23 (.fork 26 15 30))))))))),
    (0x5100010011d01090, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 42 63 (.force 47 32 (.fork 45 46 61)))))))),
    (0xeffe8b7ee0fe000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 12 28 (.force 4 8 (.fork 6 7 9)))))))),
    (0xa000040000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 48 16 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_24800001000 : Winning 29 0x200029 0x24800001000 :=
  nodePacked 44 1 false
    [(0x7bd6698778de6bd6, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4008400, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 42 63 (.force 47 32 (.fork 45 46 61)))))))),
    (0x8000801081010000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x421002000000000, .force 15 10 (.force 2 1 (.force 7 11 (.force 4 6 (.force 42 63 (.force 22 62 (.force 20 23 (.force 36 52 (.fork 40 32 60))))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 26 48 (.force 22 52 (.force 20 23 (.force 30 18 (.fork 60 40 45)))))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_842000200001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_8000842000000001,
     True.intro⟩

public theorem win_200029_26000000400 : Winning 29 0x200029 0x26000000400 :=
  nodePacked 33 1 false
    [(0xfff2ed00fbd13bd0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x24000, .force 2 1 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 22 62 (.force 20 23 (.force 24 28 (.force 36 12 (.force 52 4 (.fork 60 40 56))))))))))),
    (0x50005040c8000, .force 1 2 (.force 42 63 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 9 6 13))))))),
    (0x8000000000000, .force 1 2 (.force 17 49 (.force 48 18 (.force 16 32 (.force 9 13 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 12 6 36)))))))))]
    [1, 2, 35, 36, 39, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_20406000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_20406000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_20406000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_20407000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_2040e000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_100020406000000,
     True.intro⟩

public theorem win_200029_40002800100 : Winning 29 0x200029 0x40002800100 :=
  nodePacked 59 1 false
    [(0x4002000000002006, .force 37 53 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8004000005ad0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))),
    (0x8400, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 6 4 (.fork 9 12 13))))))),
    (0xb7f5fb9ffd1f0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2000400000, .force 2 1 (.force 15 10 (.force 11 7 (.force 27 43 (.force 51 39 (.force 55 63 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40070000000 : Winning 29 0x200029 0x40070000000 :=
  nodePacked 31 1 false
    [(0xffdefbdf0bde7bd6, .force 37 53 (.force 15 10 (.fork 26 16 48))),
    (0x8400, .force 1 2 (.force 13 9 (.force 41 61 (.force 26 16 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x21002004010000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400b0000000 : Winning 29 0x200029 0x400b0000000 :=
  nodePacked 30 1 false
    [(0xcbffd0ff0b0f5bd6, .force 15 10 (.force 60 45 (.force 20 40 (.fork 22 23 41)))),
    (0x8400, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x34002b0004d02000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400e0000000 : Winning 29 0x200029 0x400e0000000 :=
  nodePacked 28 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 20 23 40)))))),
    (0x8400400004009cd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x2300, .force 37 53 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))),
    (0x7bffbbff0bdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40800000802 : Winning 29 0x200029 0x40800000802 :=
  nodePacked 22 2 false
    [(0xeffff8f7ff0ff7d4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40800000804 : Winning 29 0x200029 0x40800000804 :=
  nodePacked 22 1 false
    [(0xeffff8f7ff0ff7d2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26))))),
    (0x1000030000000000, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_44400080000 : Winning 29 0x200029 0x44400080000 :=
  nodePacked 46 1 false
    [(0x4000000000206, .force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x400d5d0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0xfffbbbbbfbd72800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_44410000000 : Winning 29 0x200029 0x44410000000 :=
  nodePacked 46 1 false
    [(0x4000000000206, .force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x400d5d0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0xfffbbbbbebdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_60000800200 : Winning 29 0x200029 0x60000800200 :=
  nodePacked 25 1 false
    [(0x4022002200402006, .force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 7 6 (.fork 15 10 11)))))),
    (0xbfddf0dddd1dddd0, .force 1 2 (.force 17 29 (.force 37 53 (.fork 49 13 33)))),
    (0x20020000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.fork 38 51 55))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_44420000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_444020000040,
     True.intro⟩

public theorem win_200029_70000800000 : Winning 29 0x200029 0x70000800000 :=
  nodePacked 43 1 false
    [(0x4000000000403256, .force 37 53 (.force 15 10 (.force 11 7 (.force 27 59 (.force 26 48 (.force 31 16 (.force 39 51 (.fork 47 35 63)))))))),
    (0xbffff0ffff1f4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x8d00, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 35 19 (.force 39 47 (.fork 38 12 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_82000000102 : Winning 29 0x200029 0x82000000102 :=
  nodePacked 38 2 false
    [(0xff7ff79fffdf7204, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x80000000000810, .force 42 63 (.force 46 34 (.force 10 15 (.force 26 58 (.force 14 50 (.force 2 6 (.fork 62 22 30))))))),
    (0x84c0, .force 63 42 (.force 55 4 (.force 51 59 (.force 25 12 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_82000000104 : Winning 29 0x200029 0x82000000104 :=
  nodePacked 41 1 false
    [(0x2000000002000002, .force 15 10 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47))))),
    (0x7ff71defd9ffed0, .force 61 1 (.force 63 42 (.fork 60 22 62))),
    (0xd800840100400000, .force 1 61 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_88804000000 : Winning 29 0x200029 0x88804000000 :=
  nodePacked 47 1 false
    [(0x7fdf7356fbdfffd6, .force 42 63 (.fork 37 32 53)),
    (0x8020042100000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d0000800000 : Winning 29 0x200029 0xd0000800000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26)))),
    (0xdffff0ffff5fffd0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000800000 : Winning 29 0x200029 0xe0000800000 :=
  nodePacked 40 1 false
    [(0x200000002005356, .force 15 10 (.force 37 53 (.force 26 48 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 7 11 52))))))),
    (0x8080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 56 (.force 20 60 (.force 16 28 (.fork 48 32 36)))))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 20 60 (.force 36 52 (.force 37 53 (.fork 38 39 55)))))))),
    (0xfdfff0fffd5f2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100007000000 : Winning 29 0x200029 0x100007000000 :=
  nodePacked 27 1 false
    [(0x73ffe3fff05f7256, .force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42)))),
    (0x8c000c0000808d80, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000e000000 : Winning 29 0x200029 0x10000e000000 :=
  nodePacked 24 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x200200000ff50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfffdefdff0df0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_102000008002 : Winning 29 0x200029 0x102000008002 :=
  nodePacked 12 2 false
    [(0xfffeefdffbdf6c04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 35 38)))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_2804008010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_1002800008010,
     True.intro⟩

public theorem win_200029_124000000010 : Winning 29 0x200029 0x124000000010 :=
  nodePacked 35 1 false
    [(0x7bff21337b5f7bc6, .force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 39)))),
    (0x8400cc8084808400, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400000000, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_124000000040 : Winning 29 0x200029 0x124000000040 :=
  nodePacked 35 1 false
    [(0x7bbf21337b1f3b92, .force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 39)))),
    (0x400000004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400cc808480c400, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220809_100020004440000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220809_100020044040000,
     True.intro⟩

public theorem win_200029_124000000400 : Winning 29 0x200029 0x124000000400 :=
  nodePacked 35 1 false
    [(0x7000300064006, .force 37 53 (.force 63 42 (.force 43 23 (.force 39 47 (.force 51 19 (.force 27 15 (.fork 59 11 55))))))),
    (0xfff0edb0fbd1bbd0, .force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x8000404080000, .force 42 63 (.force 2 1 (.force 22 62 (.force 23 20 (.force 37 53 (.force 7 52 (.force 47 32 (.fork 39 43 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_124000001000 : Winning 29 0x200029 0x124000001000 :=
  nodePacked 35 1 false
    [(0x6bf72133695f6bd6, .force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 39)))),
    (0x8400cc8086808400, .force 51 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400000000, .force 51 19 (.force 15 10 (.force 39 27 (.force 43 47 (.fork 63 23 42)))))]
    [28, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220809_111020004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220809_101020004008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220809_1101020004000000,
     True.intro⟩

public theorem win_200029_202020002000 : Winning 29 0x200029 0x202020002000 :=
  nodePacked 61 1 false
    [(0x2, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))),
    (0x200000004, .force 41 1 (.force 60 22 (.fork 63 42 62))),
    (0xdffddddddddfdfd0, .fork 1 2 41)]
    [25, 41, 49] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_20440000c_8000d00000001,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_20440000c_1000d00000001,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_20440000c_d00020001,
     True.intro⟩

public theorem win_200029_202200000100 : Winning 29 0x200029 0x202200000100 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0xdfffddddffdffed0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_204040008000 : Winning 29 0x200029 0x204040008000 :=
  nodePacked 60 1 false
    [(0xefffdcbfbf0f7fd6, .force 20 40 (.fork 22 23 41)),
    (0x10000d00000, .force 1 2 (.force 61 41 (.fork 63 42 62))),
    (0x20000000000, .force 20 40 (.force 23 22 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_222000000100 : Winning 29 0x200029 0x222000000100 :=
  nodePacked 33 1 false
    [(0x7bfe59dc7bda7ad6, .force 42 63 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 10 15 58))))),
    (0x8400, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8401840184050000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_222020000000 : Winning 29 0x200029 0x222020000000 :=
  nodePacked 33 1 false
    [(0x6, .force 48 18 (.force 16 32 (.force 10 15 (.force 26 31 (.fork 42 58 63))))),
    (0xdff4ddd0ddd8dfd0, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0xb000d02070000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [13, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_222020002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_2220020002000000,
     True.intro⟩

public theorem win_200029_444000080000 : Winning 29 0x200029 0x444000080000 :=
  nodePacked 34 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfbdabb99fbd33bd0, .force 2 1 (.force 18 50 (.force 37 53 (.force 15 10 (.fork 48 26 33))))),
    (0x42500220404c400, .force 1 2 (.force 9 13 (.force 41 61 (.force 17 51 (.fork 25 29 57)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
