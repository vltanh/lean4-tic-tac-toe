module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20b801_100002000004448 : Winning 27 0x20b801 0x100002000004448 :=
  nodePacked 2 1 false
    [(0x7677ba9bfcdd02a2, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888010003020110, .force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x4400000000, .force 8 4 (.force 42 63 (.force 22 62 (.force 59 25 (.force 20 23 (.force 43 27 (.fork 40 41 60))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 46 47)))))))),
    (0x400000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 42 47)))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 27 39 (.force 34 17 (.force 18 50 (.force 42 46 (.force 22 62 (.force 30 26 (.force 60 45 (.fork 20 23 40)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210069_40000000000d404 : Winning 27 0x210069 0x40000000000d404 :=
  nodePacked 13 1 false
    [(0xfbdcfbd0d9d00b92, .force 37 53 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 25 29 49))))),
    (0x2002f060e0000, .force 42 63 (.force 1 9 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x21040020000000, .force 26 31 (.force 4 7 (.force 1 9 (.force 41 61 (.force 11 56 (.force 38 55 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21100d_1011000000400012 : Winning 27 0x21100d 0x1011000000400012 :=
  nodePacked 56 5 false
    [(0x400000084006660, .force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.fork 18 19 50))))),
    (0x6aeefbcf7b8e8900, .force 26 31 (.force 6 9 (.force 10 14 (.fork 42 58 63)))),
    (0x8000040000000000, .force 26 31 (.force 9 6 (.force 11 41 (.force 10 8 (.fork 15 5 7)))))]
    [7, 20, 36, 37] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20e201200_222061008000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20e201200_22202100a000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20e201200_2000222021008000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20e201200_1000222021008000,
     True.intro⟩

public theorem win_21100d_1101000000400012 : Winning 27 0x21100d 0x1101000000400012 :=
  nodePacked 52 5 false
    [(0x400000084006660, .force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.fork 18 19 50))))),
    (0x6aeefbff7b9e8980, .force 26 31 (.force 6 9 (.force 10 14 (.fork 42 58 63)))),
    (0x8000040000000000, .force 26 31 (.force 6 9 (.force 14 10 (.force 38 50 (.force 51 25 (.force 19 35 (.fork 17 18 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211049_1004080400210 : Winning 27 0x211049 0x1004080400210 :=
  nodePacked 60 1 false
    [(0xeffeeebf6e8eeda6, .force 20 40 (.fork 28 24 44)),
    (0x110011100000, .force 2 1 (.force 14 10 (.force 63 42 (.force 62 61 (.fork 46 29 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211089_4000408052 : Winning 27 0x211089 0x4000408052 :=
  nodePacked 54 2 false
    [(0xc4b0cfa000800404, .force 31 26 (.force 48 32 (.force 18 33 (.force 17 19 (.force 29 25 (.force 28 30 (.fork 24 20 36))))))),
    (0x3b0e301edb1e6b20, .force 63 42 (.force 46 29 (.force 23 43 (.force 48 32 (.force 53 58 (.fork 55 39 52)))))),
    (0x1000124000000, .force 63 42 (.force 23 43 (.force 55 39 (.force 51 59 (.force 60 57 (.force 28 44 (.fork 20 24 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211409_421040004000002 : Winning 27 0x211409 0x421040004000002 :=
  nodePacked 63 2 false
    [(0x7bdefbfffbde6004, .force 15 5 (.force 9 6 (.fork 11 7 8))),
    (0xbf0, .force 23 43 (.force 20 22 (.force 28 24 (.fork 60 40 44))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2006418400_1840108200001,
     True.intro⟩

public theorem win_211809_1040002400024 : Winning 27 0x211809 0x1040002400024 :=
  nodePacked 62 1 false
    [(0xbffefbffed96e002, .force 8 4 (.fork 9 6 10)),
    (0x4d0, .force 26 31 (.force 41 56 (.force 61 1 (.force 60 63 (.force 28 44 (.fork 20 24 40)))))),
    (0x200, .force 31 26 (.force 15 7 (.force 63 47 (.force 46 29 (.fork 14 13 30)))))]
    [8, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_206508400_1040081041008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_206508400_1040080041048,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_206508400_1040080041208,
     True.intro⟩

public theorem win_211809_1040002400120 : Winning 27 0x211809 0x1040002400120 :=
  nodePacked 59 1 false
    [(0x3110030000000002, .force 43 27 (.force 63 23 (.force 51 55 (.force 19 35 (.fork 17 18 34))))),
    (0x86eef8ff6896e6d0, .force 26 31 (.force 41 56 (.fork 1 2 61))),
    (0x4000000085000000, .force 2 1 (.force 15 7 (.force 27 43 (.force 51 39 (.force 17 34 (.fork 19 18 35))))))]
    [2, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206428400_1040081041008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206428400_1040080041208,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206428400_1040080041048,
     True.intro⟩

public theorem win_211809_1040002480020 : Winning 27 0x211809 0x1040002480020 :=
  nodePacked 28 1 false
    [(0xbffefbffed96e002, .force 8 4 (.fork 9 6 10)),
    (0x6d0, .force 60 44 (.fork 20 24 40)),
    (0x4000000000000000, .force 2 1 (.force 8 4 (.fork 9 6 10)))]
    [2, 8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_295009_1040012400120,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_295009_1040012400024,
     True.intro⟩

public theorem win_211809_1040012400020 : Winning 27 0x211809 0x1040012400020 :=
  nodePacked 19 1 false
    [(0xbffefbffed96e002, .force 8 4 (.fork 9 6 10)),
    (0x6d0, .force 51 35 (.fork 17 18 34)),
    (0x4000000000000000, .force 2 1 (.force 8 4 (.fork 9 6 10)))]
    [2, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_291809_1040012400024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_291809_1040012400120,
     True.intro⟩

public theorem win_219028_8001042100000001 : Winning 27 0x219028 0x8001042100000001 :=
  nodePacked 47 1 false
    [(0x8ce08ce8cce6406, .force 7 11 (.fork 6 4 9)),
    (0x7310731073100990, .force 13 14 (.fork 9 1 6)),
    (0x40, .force 14 13 (.force 11 7 (.force 26 31 (.force 41 56 (.force 38 50 (.force 44 35 (.fork 60 22 28))))))),
    (0x200, .force 11 7 (.force 14 13 (.force 26 31 (.force 38 50 (.force 41 56 (.force 35 44 (.fork 51 25 19)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_184001409_8401842000008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_184001409_8021842000008000,
     True.intro⟩

public theorem win_219028_8021000100000041 : Winning 27 0x219028 0x8021000100000041 :=
  nodePacked 58 1 false
    [(0x2100020000000a82, .force 14 13 (.force 26 31 (.force 50 38 (.force 42 10 (.force 62 54 (.force 22 2 (.fork 30 18 46))))))),
    (0x6404, .force 26 31 (.force 11 7 (.force 56 41 (.force 59 57 (.force 27 43 (.force 25 24 (.fork 51 38 39))))))),
    (0x5adefdfe7bde0110, .force 11 7 (.force 13 14 (.force 26 31 (.force 1 9 (.fork 41 56 61))))),
    (0x84000000, .force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 49 37 (.fork 17 29 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_219028_8021040100000001 : Winning 27 0x219028 0x8021040100000001 :=
  nodePacked 58 1 false
    [(0x8ce08ce8cce0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11)),
    (0x200, .force 31 26 (.force 7 11 (.force 4 6 (.force 38 55 (.force 51 25 (.force 27 39 (.fork 19 23 35))))))),
    (0x40, .force 31 26 (.force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 30 45 (.fork 28 29 44)))))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182608400_8401842004000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182608400_421842004000000,
     True.intro⟩

public theorem win_219408_8001042100000001 : Winning 27 0x219408 0x8001042100000001 :=
  nodePacked 47 1 false
    [(0x8ce08ce8cce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x200, .force 14 13 (.force 7 11 (.force 26 31 (.force 38 50 (.force 4 55 (.fork 6 2 5)))))),
    (0x40, .force 11 7 (.force 13 14 (.force 26 31 (.force 41 56 (.force 1 61 (.fork 9 8 5))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_184001029_8401842000008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_184001029_8021842000008000,
     True.intro⟩

public theorem win_219408_8001840100000001 : Winning 27 0x219408 0x8001840100000001 :=
  nodePacked 37 1 false
    [(0xcce08ce8cce6006, .force 53 5 (.force 11 7 (.fork 9 6 8))),
    (0x7310731073100990, .force 53 5 (.force 14 13 (.fork 6 9 2))),
    (0x60, .force 14 13 (.force 26 31 (.force 38 50 (.force 51 25 (.fork 39 27 36))))),
    (0x200, .force 11 7 (.force 26 31 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000219408_8021840100000001,
     True.intro⟩

public theorem win_219408_8021040100000001 : Winning 27 0x219408 0x8021040100000001 :=
  nodePacked 58 1 false
    [(0x8ce08ce8cce09a2, .force 14 13 (.fork 6 2 9)),
    (0x7310731073106014, .force 11 7 (.fork 9 8 6)),
    (0x200, .force 26 31 (.force 7 11 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 6 2 5)))))),
    (0x40, .force 26 31 (.force 13 14 (.force 11 7 (.force 41 56 (.force 1 61 (.fork 9 8 5))))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_102618400_8401842004000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_102618400_421842004000000,
     True.intro⟩

public theorem win_219408_8401040100000001 : Winning 27 0x219408 0x8401040100000001 :=
  nodePacked 53 1 false
    [(0x8ce08ce8cce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x800000000040, .force 37 5 (.force 31 26 (.force 13 14 (.force 25 49 (.force 17 29 (.force 19 18 (.fork 51 35 38))))))),
    (0x200, .force 37 5 (.force 31 26 (.force 7 11 (.force 22 52 (.force 20 23 (.force 28 24 (.fork 60 44 41)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_186400021_8021842000200000,
     True.intro⟩

public theorem win_220a09_20407000002 : Winning 27 0x220a09 0x20407000002 :=
  nodePacked 27 2 false
    [(0xfffffdfbf0dde0a4, .force 12 6 (.fork 8 4 10)),
    (0x1550, .force 15 7 (.force 51 39 (.force 59 43 (.fork 63 42 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220a09_2040e000002 : Winning 27 0x220a09 0x2040e000002 :=
  nodePacked 24 2 false
    [(0xfffffdfbf0dd7054, .force 15 7 (.fork 10 5 8)),
    (0x85a0, .force 12 6 (.force 48 36 (.force 16 32 (.fork 18 19 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220a09_100020407000000 : Winning 27 0x220a09 0x100020407000000 :=
  nodePacked 27 1 false
    [(0xfefffcfbf0dd7056, .force 15 7 (.fork 10 5 8)),
    (0x100000080a0, .force 8 10 (.fork 12 4 6)),
    (0x400, .force 43 59 (.fork 63 23 42))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1440509_80004020e000800,
     True.intro⟩

public theorem win_220a09_10002040e000000 : Winning 27 0x220a09 0x10002040e000000 :=
  nodePacked 24 1 false
    [(0xfefffdfbf0dd7056, .force 15 7 (.fork 10 5 8)),
    (0x85a0, .force 12 6 (.force 48 36 (.force 16 32 (.fork 18 19 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22100b_8001000420040004 : Winning 27 0x22100b 0x8001000420040004 :=
  nodePacked 50 4 false
    [(0x110, .force 49 33 (.force 61 41 (.force 53 57 (.force 9 6 (.fork 5 13 37))))),
    (0xaee0, .force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))),
    (0x7bdafffbdfd94000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_226203000_2124000024002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_226203000_2024800024002,
     True.intro⟩

public theorem win_22100b_8001020400040004 : Winning 27 0x22100b 0x8001020400040004 :=
  nodePacked 50 4 false
    [(0x110, .force 25 29 (.force 9 6 (.force 49 33 (.fork 13 5 37)))),
    (0x7b52fdbbddd9eee0, .force 25 29 (.force 4 8 (.fork 38 51 55))),
    (0x88004022000000, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_226203000_8002124000020002,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_226203000_8002024800020002,
     True.intro⟩

public theorem win_22100b_8021000020040004 : Winning 27 0x22100b 0x8021000020040004 :=
  nodePacked 58 4 false
    [(0xd8004000000110, .force 9 6 (.force 49 33 (.force 41 61 (.force 25 57 (.fork 13 5 37))))),
    (0x7b02ffbbddd9eee0, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x4000002000000, .force 34 51 (.force 49 33 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10e408800_100842001000180,
     True.intro⟩

public theorem win_22100b_8021020000040004 : Winning 27 0x22100b 0x8021020000040004 :=
  nodePacked 58 4 false
    [(0x7bd2fdbbddd9eff0, .force 25 29 (.fork 51 34 38)),
    (0x8004022000000, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))),
    (0x4000000000000, .force 34 51 (.force 49 33 (.force 25 29 (.force 9 6 (.fork 13 5 37)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10e408800_108842001000100,
     True.intro⟩

public theorem win_22100b_8401000020040004 : Winning 27 0x22100b 0x8401000020040004 :=
  nodePacked 53 4 false
    [(0x7bdaffdbdbd94d90, .force 5 37 (.fork 9 6 13)),
    (0x400200400a260, .force 34 51 (.force 49 33 (.fork 61 41 57)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_102620003_2000842020002004,
     True.intro⟩

public theorem win_22100b_8401020000040004 : Winning 27 0x22100b 0x8401020000040004 :=
  nodePacked 53 4 false
    [(0x7bd2fdbbddd9eff0, .force 25 29 (.fork 51 34 38)),
    (0x8004022000000, .force 9 6 (.fork 5 13 37)),
    (0x4000000000000, .force 34 51 (.force 49 33 (.force 37 5 (.fork 25 13 29))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_102620003_2008842020002000,
     True.intro⟩

public theorem win_22100d_1044400040002 : Winning 27 0x22100d 0x1044400040002 :=
  nodePacked 46 4 false
    [(0x7ffebbbbddd9eff0, .fork 29 25 63),
    (0x8000000022000000, .force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22100d_1440400040002 : Winning 27 0x22100d 0x1440400040002 :=
  nodePacked 38 4 false
    [(0xfff6bbbbddd9eff0, .fork 25 29 51),
    (0x8000022000000, .fork 4 8 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_221089_1000d08010 : Winning 27 0x221089 0x1000d08010 :=
  nodePacked 52 1 false
    [(0xffe7ffabdd0d6f66, .force 25 29 (.fork 51 34 38)),
    (0x22000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8004400000000, .force 63 42 (.fork 29 25 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_221089_10000000d08010 : Winning 27 0x221089 0x10000000d08010 :=
  nodePacked 36 1 false
    [(0xffe7ffabdd0d6f66, .force 25 29 (.fork 51 34 38)),
    (0x8004422000000, .force 48 24 (.force 16 32 (.fork 18 19 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_221301_1020402000050 : Winning 27 0x221301 0x1020402000050 :=
  nodePacked 15 1 false
    [(0xfffefdfbfddd600e, .fork 10 5 11),
    (0x880, .force 5 10 (.fork 13 1 14)),
    (0x400, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229301_1020402000070,
     True.intro⟩

public theorem win_223009_222000200008002 : Winning 27 0x223009 0x222000200008002 :=
  nodePacked 61 2 false
    [(0xdddddffddddd4ff4, .fork 29 25 45),
    (0x200022000000, .force 63 42 (.force 23 43 (.force 20 22 (.fork 60 40 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_223009_2022000200008002 : Winning 27 0x223009 0x2022000200008002 :=
  nodePacked 57 2 false
    [(0xddddfdfddddd4db4, .force 25 29 (.fork 9 6 41)),
    (0x20022000240, .force 4 8 (.force 51 34 (.force 55 38 (.fork 63 42 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224043_b288 : Winning 27 0x224043 0xb288 :=
  nodePacked 11 2 false
    [(0x8000040004000404, .force 41 61 (.force 33 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 54 22 (.force 53 52 (.fork 37 5 45))))))))),
    (0x5affd9ffdbdd0130, .force 10 2 (.force 41 61 (.force 26 56 (.fork 42 58 63)))),
    (0x2500220020000000, .force 2 10 (.force 34 51 (.force 50 18 (.force 38 26 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224043_ba08 : Winning 27 0x224043 0xba08 :=
  nodePacked 7 2 false
    [(0x7777bbbbffdd0004, .force 51 34 (.force 4 5 (.force 55 38 (.fork 63 42 59)))),
    (0x130, .force 10 2 (.force 42 63 (.force 26 58 (.force 38 50 (.fork 34 46 51))))),
    (0x8888444400000000, .force 5 4 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240c3_be08,
     True.intro⟩

public theorem win_224083_b848 : Winning 27 0x224083 0xb848 :=
  nodePacked 9 2 false
    [(0xddffddffdddd0534, .force 41 61 (.fork 25 29 57)),
    (0x2000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 61 41 57)))))),
    (0x2200220020000000, .force 51 34 (.force 49 33 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 50 26 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224083_ba08 : Winning 27 0x224083 0xba08 :=
  nodePacked 6 2 false
    [(0x7777bbbbffdd0004, .force 51 34 (.force 4 5 (.force 55 38 (.fork 63 42 59)))),
    (0x130, .force 10 2 (.force 42 63 (.force 26 58 (.force 38 50 (.fork 34 46 51))))),
    (0x8888444400000000, .force 5 4 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240c3_be08,
     True.intro⟩

public theorem win_224203_b0c8 : Winning 27 0x224203 0xb0c8 :=
  nodePacked 11 2 false
    [(0xddffddffdddd0504, .force 41 61 (.fork 25 29 57)),
    (0x22000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x2200220000000000, .force 8 10 (.force 42 63 (.fork 25 29 59)))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224a03_b0d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224a03_b0e8,
     True.intro⟩

public theorem win_224203_b848 : Winning 27 0x224203 0xb848 :=
  nodePacked 7 2 false
    [(0xddffddffdddd0534, .force 41 61 (.fork 25 29 57)),
    (0x2000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 61 41 57)))))),
    (0x2200220020000000, .force 51 34 (.force 49 33 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 50 26 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224803_b0c8 : Winning 27 0x224803 0xb0c8 :=
  nodePacked 9 2 false
    [(0xddffddffdddd0504, .force 41 61 (.fork 25 29 57)),
    (0x22000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x2200220000000000, .force 8 10 (.force 42 63 (.fork 25 29 59)))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224a03_b0d8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224a03_b0e8,
     True.intro⟩

public theorem win_224803_b288 : Winning 27 0x224803 0xb288 :=
  nodePacked 6 2 false
    [(0x8000040004000404, .force 41 61 (.force 33 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 54 22 (.force 53 52 (.fork 37 5 45))))))))),
    (0x5affd9ffdbdd0130, .force 10 2 (.force 41 61 (.force 26 56 (.fork 42 58 63)))),
    (0x2500220020000000, .force 2 10 (.force 34 51 (.force 50 18 (.force 38 26 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_225009_b000004000002020 : Winning 27 0x225009 0xb000004000002020 :=
  nodePacked 62 1 false
    [(0x6, .force 9 6 (.force 30 46 (.force 29 25 (.force 31 28 (.force 16 26 (.force 19 18 (.fork 51 34 35))))))),
    (0xff089b0dfd08fd0, .force 1 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x2000000050000, .force 2 1 (.force 9 6 (.force 22 42 (.force 51 34 (.force 46 30 (.force 19 35 (.fork 25 28 29))))))),
    (0x4560000080000, .force 1 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0x9200b00000000, .force 29 25 (.force 30 46 (.force 31 28 (.force 26 16 (.force 22 18 (.fork 2 1 42)))))),
    (0x400000000, .force 6 9 (.force 1 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.fork 30 22 46)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20642c000_82220a0002000,
     True.intro⟩

public theorem win_225009_d000004000002020 : Winning 27 0x225009 0xd000004000002020 :=
  nodePacked 61 1 false
    [(0x2, .force 9 6 (.force 25 29 (.force 57 41 (.force 49 53 (.force 51 34 (.force 48 50 (.force 16 32 (.fork 19 18 35)))))))),
    (0x4, .force 1 41 (.force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0xffffdbfffdd8fd0, .fork 1 2 41),
    (0x20000000000, .force 1 2 (.force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228049_8000002024001020 : Winning 27 0x228049 0x8000002024001020 :=
  nodePacked 46 1 false
    [(0x3000a000d0006, .force 34 51 (.force 38 42 (.force 22 54 (.force 20 23 (.fork 60 40 41))))),
    (0x7ff4bfd0dbd06f90, .force 51 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x8000500000000, .force 2 1 (.force 14 10 (.force 30 62 (.force 60 45 (.force 20 40 (.fork 22 23 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228109_4441802 : Winning 27 0x228109 0x4441802 :=
  nodePacked 30 2 false
    [(0x76ffb9ff999966f4, .force 25 29 (.fork 42 59 63)),
    (0x22000000, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 51 27 34))))),
    (0x8800440000000000, .force 51 34 (.force 29 25 (.force 27 39 (.force 31 28 (.fork 19 23 35)))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1c0900a_200e002081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1c0900a_200000e002081,
     True.intro⟩

public theorem win_228109_44401802 : Winning 27 0x228109 0x44401802 :=
  nodePacked 18 2 false
    [(0xfefefdfcbb9066f4, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 42 63 (.fork 25 29 59))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_268109_20044401802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_268109_100000044401802,
     True.intro⟩

public theorem win_228109_20004401802 : Winning 27 0x228109 0x20004401802 :=
  nodePacked 56 2 false
    [(0x76ffb9ff999966f4, .force 25 29 (.fork 42 59 63)),
    (0x8800440022000000, .force 51 34 (.force 27 39 (.force 19 35 (.force 40 24 (.force 60 20 (.force 48 52 (.fork 16 18 32)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206421100_1000001248808,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206421100_1000001248088,
     True.intro⟩

public theorem win_228109_100000004401802 : Winning 27 0x228109 0x100000004401802 :=
  nodePacked 41 2 false
    [(0x76ffb9ff999966f4, .force 25 29 (.fork 42 59 63)),
    (0x8800440022000000, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 37 45 (.fork 5 10 53))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000c0900a_200000e002081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000c0900a_2000007002081,
     True.intro⟩

public theorem win_229011_8008d00000000100 : Winning 27 0x229011 0x8008d00000000100 :=
  nodePacked 45 1 false
    [(0x17770fff9ddd0eee, .force 13 14 (.fork 29 25 61)),
    (0x6000, .force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.fork 38 39 55))))),
    (0x6800000062000000, .force 55 38 (.force 5 10 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222001109_8808000d00000010,
     True.intro⟩

public theorem win_229011_8008e00000000100 : Winning 27 0x229011 0x8008e00000000100 :=
  nodePacked 44 1 false
    [(0x2ce, .force 25 29 (.force 13 14 (.force 37 49 (.fork 5 10 53)))),
    (0x4800000040006420, .force 55 38 (.force 60 28 (.force 20 40 (.force 52 36 (.force 22 23 (.force 3 41 (.fork 7 11 37))))))),
    (0x37770fffbfdd0800, .force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100c0100d_d000111000000002,
     True.intro⟩

public theorem win_229011_8088c00000000100 : Winning 27 0x229011 0x8088c00000000100 :=
  nodePacked 59 1 false
    [(0x400000004000600e, .force 25 29 (.force 5 10 (.force 37 53 (.force 48 26 (.force 36 24 (.force 52 20 (.fork 7 6 22))))))),
    (0x6e0, .force 25 29 (.force 13 14 (.force 37 49 (.force 48 26 (.force 24 36 (.force 16 32 (.force 28 20 (.fork 19 18 22)))))))),
    (0x37770fffbfdd0800, .force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7))))]
    [44, 45] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_244608800_70222000040000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_244608800_b0222000040000,
     True.intro⟩

public theorem win_22b001_2022200004002 : Winning 27 0x22b001 0x2022200004002 :=
  nodePacked 45 2 false
    [(0xdffddddddddd0ffc, .fork 29 25 61),
    (0x2000000022000000, .force 4 8 (.force 42 63 (.force 38 55 (.fork 34 46 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22b001_2220200004002 : Winning 27 0x22b001 0x2220200004002 :=
  nodePacked 37 2 false
    [(0xffddddddffdd0bdc, .fork 5 10 53),
    (0x20000000000420, .force 25 29 (.fork 51 34 38))]
    [] (by decide +kernel)
    True.intro

public theorem win_231009_b000200400002 : Winning 27 0x231009 0xb000200400002 :=
  nodePacked 50 2 false
    [(0xc000440022000004, .force 26 31 (.force 4 8 (.fork 38 14 55))),
    (0x3ff0bbfddd9ceff0, .force 63 42 (.fork 29 25 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_238009_8021000282000000 : Winning 27 0x238009 0x8021000282000000 :=
  nodePacked 58 1 false
    [(0x7bd6fff17dd07ff6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238009_8401000282000000 : Winning 27 0x238009 0x8401000282000000 :=
  nodePacked 53 1 false
    [(0x7bdeffdd7ddc7bd6, .fork 5 10 37),
    (0x2000000420, .force 19 18 (.fork 51 34 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_24008d_42480802 : Winning 27 0x24008d 0x42480802 :=
  nodePacked 28 4 false
    [(0x7771f079a511f670, .force 63 42 (.force 23 43 (.force 34 50 (.force 51 17 (.fork 55 39 59))))),
    (0x88c0b8408800100, .force 48 33 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))),
    (0x2000200020000, .force 34 50 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 5 (.fork 12 8 9)))))),
    (0x8000040000000000, .force 48 33 (.force 16 32 (.force 24 20 (.force 12 36 (.force 6 9 (.fork 4 5 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24008d_50480802 : Winning 27 0x24008d 0x50480802 :=
  nodePacked 25 4 false
    [(0xfff3fffb0d91f770, .force 34 50 (.fork 17 29 51)),
    (0x400020000, .force 63 42 (.force 23 43 (.force 55 39 (.force 38 4 (.fork 51 12 59))))),
    (0xc000080000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 6 5 9)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_728018_20800d21,
     True.intro⟩

public theorem win_241089_200044408020 : Winning 27 0x241089 0x200044408020 :=
  nodePacked 60 1 false
    [(0xe100060200000806, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0xefed9ddbb9b6750, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [37, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_6003602001_700000401d000),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200c604008_200400208b000,
     True.intro⟩

public theorem win_241089_1000044408020 : Winning 27 0x241089 0x1000044408020 :=
  nodePacked 37 1 false
    [(0x6f32d31fb31b2e06, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x8c004000000110, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 32 36 47))))))),
    (0x80400c8008804040, .force 2 1 (.force 4 8 (.force 38 55 (.force 34 50 (.fork 51 17 25)))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000241089_1200044408020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000241089_1001000044408020,
     True.intro⟩

public theorem win_241089_1000000044408020 : Winning 27 0x241089 0x1000000044408020 :=
  nodePacked 45 1 false
    [(0xe000062000000006, .force 48 33 (.force 16 32 (.force 17 19 (.force 25 29 (.fork 51 34 38))))),
    (0xffed9ddbb9b6f50, .force 1 2 (.force 41 61 (.fork 33 37 48))),
    (0x200000000, .force 1 2 (.force 61 41 (.force 29 13 (.fork 63 42 46))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_242009801_1001000004440208,
     True.intro⟩

public theorem win_241109_1000020040008012 : Winning 27 0x241109 0x1000020040008012 :=
  nodePacked 45 2 false
    [(0x7f749b31dd96ee4, .force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))),
    (0x400020000, .force 42 63 (.force 25 59 (.force 51 38 (.force 48 33 (.force 49 50 (.force 37 13 (.fork 32 16 47))))))),
    (0xc000044022000000, .force 48 33 (.force 24 36 (.force 16 32 (.force 31 26 (.force 20 28 (.force 23 22 (.fork 19 17 27))))))),
    (0x2808900880000000, .force 63 42 (.force 29 46 (.force 17 25 (.force 48 33 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
