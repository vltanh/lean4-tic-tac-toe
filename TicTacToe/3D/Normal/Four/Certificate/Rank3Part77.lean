module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_2000102 : Winning 30 0x200041 0x2000102 :=
  nodePacked 38 2 false
    [(0xf72ffb0ffd0ffe0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x89000b0009000b0, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_8021000000100000,
     True.intro⟩

public theorem win_200041_2000120 : Winning 30 0x200041 0x2000120 :=
  nodePacked 22 1 false
    [(0x9000b000190220a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x6fff0fffc0fdc94, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x1000000000000000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 42 63 (.force 34 46 (.force 51 17 (.force 62 2 (.force 27 15 (.force 31 19 (.force 16 26 (.force 32 48 (.fork 37 36 47))))))))))))),
    (0xa000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 62))))))))),
    (0x4000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 63)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8021000000000010,
     True.intro⟩

public theorem win_200041_2000202 : Winning 30 0x200041 0x2000202 :=
  nodePacked 5 2 false
    [(0x79de79de79de799c, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))),
    (0x421002104010000, .force 4 7 (.force 10 15 (.force 2 14 (.force 38 55 (.force 42 63 (.fork 22 54 62)))))),
    (0x8000840080000000, .force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 3 11 41)))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_20002000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_200000002000202,
     True.intro⟩

public theorem win_200041_2000220 : Winning 30 0x200041 0x2000220 :=
  nodePacked 22 1 false
    [(0x4000040000000004, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x90000900008, .force 38 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x2dfff0fffd0fdd90, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.fork 3 1 41))))),
    (0x1000000000000000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 42 (.force 43 3 (.force 47 35 (.force 15 31 (.fork 51 27 59))))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 44 28 (.fork 41 3 35)))))))]
    [1, 13, 41, 57] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_11000000100010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_11001000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1011000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_111000000000010,
     True.intro⟩

public theorem win_200041_2000402 : Winning 30 0x200041 0x2000402 :=
  nodePacked 4 2 false
    [(0xff0fff0ffd0ffb0c, .force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))),
    (0xb0000000a0, .force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x70000000500000, .force 7 5 (.force 12 8 (.force 55 38 (.force 23 39 (.force 63 42 (.force 59 51 (.fork 3 9 43))))))),
    (0x80004000800000, .force 5 7 (.force 12 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000420 : Winning 30 0x200041 0x2000420 :=
  nodePacked 22 1 false
    [(0x5000000000000006, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x8000000000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0fffd0ffb90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0xb0000900000, .force 38 54 (.force 4 55 (.force 42 63 (.force 2 62 (.force 3 1 (.fork 12 8 9)))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000802 : Winning 30 0x200041 0x2000802 :=
  nodePacked 22 2 false
    [(0xff2fff0ffd0ff70c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 38 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 50 18 (.fork 14 10 26)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000820 : Winning 30 0x200041 0x2000820 :=
  nodePacked 3 1 false
    [(0x6020000000000206, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 55 4 (.force 41 60 (.force 35 44 (.fork 51 19 59)))))))),
    (0x1290024000401110, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))),
    (0xd07fdbffd9fe480, .force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0x8048000000000000, .force 1 2 (.force 12 9 (.force 8 4 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2001002 : Winning 30 0x200041 0x2001002 :=
  nodePacked 38 2 false
    [(0xff2eff0ffc0fef0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9100b0009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000001400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2001020 : Winning 30 0x200041 0x2001020 :=
  nodePacked 38 1 false
    [(0xbbbbbbbd09bab9a, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x7404400425044404, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 43 3 (.force 47 35 (.force 15 31 (.fork 51 27 59))))))))),
    (0x8000000008000000, .force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 26 50 (.force 30 18 (.fork 62 42 46))))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 41 3 (.force 35 44 (.force 33 34 (.fork 37 7 45)))))))))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1002000000018,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1002000000810,
     True.intro⟩

public theorem win_200041_2002002 : Winning 30 0x200041 0x2002002 :=
  nodePacked 5 2 false
    [(0x7bde7bdef9de5b9c, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x8400, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.fork 12 8 9))))))),
    (0x21800100010000, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x8400040004000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_2002002002,
     True.intro⟩

public theorem win_200041_2002020 : Winning 30 0x200041 0x2002020 :=
  nodePacked 3 1 false
    [(0x2, .force 9 12 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 41 60 (.force 55 4 (.force 7 39 (.force 15 11 (.force 44 35 (.force 47 31 (.force 45 46 (.fork 37 33 52))))))))))))),
    (0x3000000000000004, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0xffdd1dfdd0fdf90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc000280020900000, .force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x400000, .force 42 63 (.force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 34 46 (.force 51 17 (.force 41 61 (.fork 35 19 44))))))))),
    (0x20000000000, .force 2 1 (.force 9 12 (.force 14 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))))),
    (0x40000000000, .force 1 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 54 (.fork 4 8 55)))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_2002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_2000002002020,
     True.intro⟩

public theorem win_200041_2004002 : Winning 30 0x200041 0x2004002 :=
  nodePacked 38 2 false
    [(0xff2fff0ffd0fbf0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x800020000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 50 62))))))))))),
    (0x50001000500000, .force 4 55 (.force 5 7 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))))),
    (0x8000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2004020 : Winning 30 0x200041 0x2004020 :=
  nodePacked 22 1 false
    [(0x4200040000000206, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2dfff8fffd0fbd90, .force 20 23 (.force 60 40 (.force 3 41 (.force 42 63 (.fork 2 1 62))))),
    (0x1000010000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2008002 : Winning 30 0x200041 0x2008002 :=
  nodePacked 38 2 false
    [(0xff2fff0ffd0f7f0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x400000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 42 63 (.force 47 32 (.force 35 43 (.force 44 41 (.fork 46 34 45))))))))),
    (0x40000000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 3 9 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2008020 : Winning 30 0x200041 0x2008020 :=
  nodePacked 22 1 false
    [(0x4000840080000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2fff70ff7d0f7f90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2010002 : Winning 30 0x200041 0x2010002 :=
  nodePacked 22 2 false
    [(0xff2fff0ffd0eff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2010020 : Winning 30 0x200041 0x2010020 :=
  nodePacked 22 1 false
    [(0xb000090000a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x5000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x2ffff0fffd0eff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2020002 : Winning 30 0x200041 0x2020002 :=
  nodePacked 22 2 false
    [(0xff2dff0dfd0dff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000010110000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000001110000,
     True.intro⟩

public theorem win_200041_2020020 : Winning 30 0x200041 0x2020020 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0fffd0dff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2040002 : Winning 30 0x200041 0x2040002 :=
  nodePacked 22 2 false
    [(0xff2fff0ffd0bff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x100020000000b0, .force 42 63 (.force 20 23 (.force 60 40 (.force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 28 24 (.force 12 44 (.fork 3 9 41)))))))))),
    (0xc000d000900000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2040020 : Winning 30 0x200041 0x2040020 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0fffd0bff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2080002 : Winning 30 0x200041 0x2080002 :=
  nodePacked 22 2 false
    [(0xff2fff0f7507ff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0889000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 34 46 (.fork 50 18 26)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2080020 : Winning 30 0x200041 0x2080020 :=
  nodePacked 22 1 false
    [(0x8000a000090010a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x3000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x47fff1fffd07fe90, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 41 3 (.force 35 44 (.force 33 34 (.fork 37 7 45))))))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2100002 : Winning 30 0x200041 0x2100002 :=
  nodePacked 38 2 false
    [(0x8400000400040004, .force 4 55 (.force 12 8 (.force 5 7 (.force 15 10 (.force 14 13 (.force 26 50 (.fork 37 48 53))))))),
    (0xbbbbbbbd98babb8, .force 22 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x4000004004400, .force 4 55 (.force 5 7 (.force 54 22 (.force 37 53 (.force 12 8 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 36 24 39))))))))),
    (0x7040400020401000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))),
    (0x40000000000, .force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 26 48 (.force 14 50 (.fork 12 8 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2100020 : Winning 30 0x200041 0x2100020 :=
  nodePacked 12 1 false
    [(0x20002000000020a, .force 4 8 (.force 38 55 (.force 22 54 (.force 42 63 (.force 2 62 (.force 34 46 (.force 50 18 (.fork 14 10 26)))))))),
    (0x4, .force 4 8 (.force 38 55 (.force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 3 9 (.force 41 60 (.fork 35 19 44))))))))),
    (0x110, .force 3 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))),
    (0xd37fdbffd8fec80, .force 3 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x30c0004000400000, .force 8 4 (.force 9 3 (.force 10 11 (.force 14 2 (.force 15 13 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0xc008000000000000, .force 4 8 (.force 3 9 (.force 1 2 (.force 41 61 (.force 38 55 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2400002 : Winning 30 0x200041 0x2400002 :=
  nodePacked 5 2 false
    [(0x7bde7bdf69967b9c, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000400, .force 4 7 (.force 12 8 (.force 9 3 (.force 37 53 (.force 38 55 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 36 24 39))))))))),
    (0x8000, .force 4 7 (.force 12 8 (.force 3 9 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.fork 63 42 58))))))))),
    (0x8400800080010000, .force 4 7 (.force 12 8 (.force 15 10 (.force 14 13 (.force 37 53 (.force 38 55 (.fork 26 48 50))))))),
    (0x21002000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))),
    (0x40000000000, .force 4 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_2480002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_12400002,
     True.intro⟩

public theorem win_200041_2800002 : Winning 30 0x200041 0x2800002 :=
  nodePacked 26 2 false
    [(0x77de7bdf795e7a9c, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x20, .force 16 31 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 48 32 (.fork 15 13 37))))))))),
    (0x802080010100, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 18 30 (.force 3 33 (.force 12 9 (.force 36 24 (.fork 38 39 54))))))))))),
    (0x8000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 3 9 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 22 54 60))))))))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11)))))))),
    (0x8820000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2800020 : Winning 30 0x200041 0x2800020 :=
  nodePacked 22 1 false
    [(0xfbbb3bbf01bbb92, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x4, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))),
    (0x400, .force 38 54 (.force 4 55 (.force 12 8 (.force 42 63 (.force 2 62 (.fork 3 1 9)))))),
    (0xc00448040d044000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61)))))),
    (0x4000000000, .force 42 63 (.force 2 62 (.force 3 1 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))),
    (0x40000000000000, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.force 9 12 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58)))))))))),
    (0x3000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 42 63 (.fork 2 1 62))))))]
    [3, 42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000000400014,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000000014,
     True.intro⟩

public theorem win_200041_3000002 : Winning 30 0x200041 0x3000002 :=
  nodePacked 26 2 false
    [(0x7bfe7bde78de7b9c, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 20 23 (.force 30 18 (.force 28 29 (.force 60 40 (.force 3 41 (.fork 12 9 44))))))))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 38 55 (.force 50 14 (.force 51 49 (.force 17 34 (.force 18 19 (.fork 22 30 54))))))))))),
    (0x802180010000, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x401000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 12 8 (.force 38 55 (.fork 14 13 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_3000020 : Winning 30 0x200041 0x3000020 :=
  nodePacked 22 1 false
    [(0x1000b000090010a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x5000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x2efff0fff00ffe90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [26, 27] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_b000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_7000000000010,
     True.intro⟩

public theorem win_200041_6000002 : Winning 30 0x200041 0x6000002 :=
  nodePacked 38 2 false
    [(0xff2fff0ff00fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 42 63 (.force 2 62 (.force 46 34 (.force 10 14 (.force 15 5 (.fork 11 7 8))))))))))),
    (0xb0000000a0, .force 63 42 (.force 22 54 (.force 23 20 (.force 4 55 (.force 3 43 (.fork 12 8 9)))))),
    (0x10000000900000, .force 42 63 (.force 22 54 (.force 2 62 (.force 10 14 (.force 5 15 (.fork 4 7 55)))))),
    (0x400000, .force 4 55 (.force 5 7 (.force 37 53 (.force 39 36 (.force 15 10 (.force 42 63 (.force 34 46 (.fork 51 17 27)))))))),
    (0x40000000000000, .force 4 55 (.force 5 7 (.force 12 8 (.force 3 9 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53)))))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_b000000100000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_d000000100000,
     True.intro⟩

public theorem win_200041_6000020 : Winning 30 0x200041 0x6000020 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0fff00fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_b000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_d000000000010,
     True.intro⟩

public theorem win_200041_a000002 : Winning 30 0x200041 0xa000002 :=
  nodePacked 26 2 false
    [(0x4469000400040004, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x3312fbbbf1db3b08, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x8800040000080b0, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 20 23 (.force 30 18 (.force 28 29 (.force 60 40 (.force 3 41 (.fork 12 9 44))))))))))),
    (0x4040000004400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 18 30 (.force 20 23 (.force 19 17 (.force 60 40 (.fork 3 33 41))))))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 12 8 (.force 38 55 (.fork 14 13 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_a000020 : Winning 30 0x200041 0xa000020 :=
  nodePacked 22 1 false
    [(0x8000a000090090a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x3000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x47fff1fff00ff690, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [24, 26] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_7000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_d000000000010,
     True.intro⟩

public theorem win_200041_12000002 : Winning 30 0x200041 0x12000002 :=
  nodePacked 22 2 false
    [(0xff2fff0fed0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_12000020 : Winning 30 0x200041 0x12000020 :=
  nodePacked 22 1 false
    [(0xb000090000a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0xc000000000000004, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 3 41 (.fork 12 8 9)))))),
    (0x2ffff0ffed0fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 41 3 (.force 35 44 (.force 33 34 (.fork 37 7 45))))))))))),
    (0x1000000000000000, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_22000002 : Winning 30 0x200041 0x22000002 :=
  nodePacked 22 2 false
    [(0xff2fff0fdd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_22000020 : Winning 30 0x200041 0x22000020 :=
  nodePacked 22 1 false
    [(0x3000000000000002, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x7fff8ffdd0ffe94, .force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.fork 61 1 62))))),
    (0x800020000000108, .force 23 20 (.force 38 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0xc000010000900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61)))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_42000002 : Winning 30 0x200041 0x42000002 :=
  nodePacked 38 2 false
    [(0xff2fff0fbd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_42000020 : Winning 30 0x200041 0x42000020 :=
  nodePacked 22 1 false
    [(0x80003000090010a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x7fff8ffbd0ffe94, .force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.fork 61 1 62))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x7000000000000000, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_82000002 : Winning 30 0x200041 0x82000002 :=
  nodePacked 22 2 false
    [(0xff2fff0f7507ff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0089800b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 34 46 (.fork 50 18 26)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_82000020 : Winning 30 0x200041 0x82000020 :=
  nodePacked 22 1 false
    [(0x4000040000002202, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0xffff0ff7507dd94, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x3000090008980000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_102000002 : Winning 30 0x200041 0x102000002 :=
  nodePacked 22 2 false
    [(0xff2fee0efd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9011b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_102000020 : Winning 30 0x200041 0x102000020 :=
  nodePacked 22 1 false
    [(0x3000090220a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x7000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0xffff8fefd0fdd90, .force 42 63 (.force 2 62 (.force 3 1 (.force 20 23 (.fork 60 40 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_202000002 : Winning 30 0x200041 0x202000002 :=
  nodePacked 22 2 false
    [(0xff2dff0dfd0dff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000010110000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000011100000,
     True.intro⟩

public theorem win_200041_202000020 : Winning 30 0x200041 0x202000020 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0fdfd0fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_402000002 : Winning 30 0x200041 0x402000002 :=
  nodePacked 22 2 false
    [(0xff2fff0bfd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x10002000000010, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 42 63 (.force 2 62 (.force 10 14 (.force 11 8 (.force 26 58 (.force 30 18 (.fork 15 5 7))))))))))),
    (0x20, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 42 63 (.force 2 62 (.force 10 14 (.force 11 8 (.force 26 58 (.force 30 18 (.fork 15 7 45))))))))))),
    (0x80, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 42 63 (.force 2 62 (.force 10 14 (.force 11 8 (.force 26 58 (.force 30 18 (.fork 15 5 45))))))))))),
    (0xc000d000900000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_402000020 : Winning 30 0x200041 0x402000020 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0fbfd0fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_802000002 : Winning 30 0x200041 0x802000002 :=
  nodePacked 22 2 false
    [(0xff2fff07fd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_802000020 : Winning 30 0x200041 0x802000020 :=
  nodePacked 22 1 false
    [(0xc00002000000000e, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2ffff0f7fd0fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62)))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 56 48 (.force 41 3 (.force 26 11 (.force 16 31 (.force 28 24 (.fork 12 8 44)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1002000002 : Winning 30 0x200041 0x1002000002 :=
  nodePacked 38 2 false
    [(0x640444040d044404, .force 22 54 (.force 20 23 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0xbbbbbabf09bbbb8, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x9040000000400000, .force 4 55 (.force 5 7 (.force 15 10 (.force 12 8 (.force 14 13 (.force 26 50 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1002000020 : Winning 30 0x200041 0x1002000020 :=
  nodePacked 38 1 false
    [(0x770ff0affd0fec86, .force 63 42 (.force 22 54 (.force 23 20 (.force 4 55 (.force 3 43 (.fork 12 8 9)))))),
    (0x8b00b0000901318, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 41 61 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 35 19 44))))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2002000002 : Winning 30 0x200041 0x2002000002 :=
  nodePacked 22 2 false
    [(0x7404400424044404, .force 63 42 (.force 23 20 (.force 38 54 (.force 3 43 (.force 12 9 (.fork 4 8 55)))))),
    (0xbb9bb9bd99b8bb8, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 34 46 (.fork 50 18 26)))))),
    (0x40004000001000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58)))))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.fork 3 9 41))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1001000101000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000001101000,
     True.intro⟩

public theorem win_200041_2002000020 : Winning 30 0x200041 0x2002000020 :=
  nodePacked 3 1 false
    [(0x3000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0xffdf0dffd8fdf90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xc000090000100000, .force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x400000, .force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0x40000000000, .force 1 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 54 (.fork 4 8 55)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_2002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_2002002000020,
     True.intro⟩

public theorem win_200041_4002000002 : Winning 30 0x200041 0x4002000002 :=
  nodePacked 26 2 false
    [(0x7bf67b9e79de6b9c, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x2000008020, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 20 23 (.force 30 18 (.force 28 29 (.force 60 40 (.force 3 41 (.fork 12 9 44))))))))))),
    (0x40000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 20 23 (.force 18 30 (.force 19 17 (.force 60 40 (.fork 3 33 41))))))))))),
    (0x800180010000, .force 42 63 (.force 10 58 (.force 15 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11))))))),
    (0x401000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 12 8 (.force 36 24 (.force 20 52 (.force 22 23 (.force 18 30 (.fork 3 9 33)))))))))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_8000002101000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_288001_8004000101000,
     True.intro⟩

public theorem win_200041_4002000020 : Winning 30 0x200041 0x4002000020 :=
  nodePacked 22 1 false
    [(0x20a, .force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 30 18 (.force 15 37 (.force 60 45 (.fork 20 23 40)))))))))),
    (0xff7f0bffd0fcd94, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x4000000000002000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 12 9 (.fork 41 60 61)))))),
    (0xb0000900000, .force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 3 1 (.fork 18 30 33)))))))),
    (0x2000000000000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.force 10 14 (.fork 42 62 63)))))),
    (0x8000000000000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.force 10 14 (.force 42 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))))]
    [12, 42, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1002000008010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000008010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000004008010,
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_100400700d208_c023008402440)))))),
     True.intro⟩

public theorem win_200041_8002000002 : Winning 30 0x200041 0x8002000002 :=
  nodePacked 22 2 false
    [(0xff0fff0ffd0fdd0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009022b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_8002000020 : Winning 30 0x200041 0x8002000020 :=
  nodePacked 38 1 false
    [(0x88003000090018a, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x73ff83ffd0ffe14, .force 22 54 (.force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.fork 61 1 62)))))),
    (0x40000000400000, .force 42 63 (.force 34 46 (.force 51 17 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x7000000000000000, .force 63 42 (.force 22 54 (.force 23 20 (.force 4 55 (.force 3 43 (.fork 12 8 9)))))),
    (0x8000000000000000, .force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_10002000002 : Winning 30 0x200041 0x10002000002 :=
  nodePacked 22 2 false
    [(0xff2fee0efd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9010b1009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_10002000020 : Winning 30 0x200041 0x10002000020 :=
  nodePacked 22 1 false
    [(0x8000a000090010a, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x3000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 63 42 43)))))),
    (0x47fff0fffd0ffe90, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 38 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_104650001_10520c0020000))),
     True.intro⟩

public theorem win_200041_20000000006 : Winning 30 0x200041 0x20000000006 :=
  nodePacked 38 3 false
    [(0xff2ffd0fff0fff08, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 28 44 (.force 16 24 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))))))),
    (0x5000b000d000a0, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2000000000a : Winning 30 0x200041 0x2000000000a :=
  nodePacked 22 2 false
    [(0xff0fdd8dff0fdd04, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0xb02032001022b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x800000, .force 63 42 (.force 38 54 (.force 55 4 (.force 51 59 (.force 25 12 (.fork 17 29 34)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000000022 : Winning 30 0x200041 0x20000000022 :=
  nodePacked 38 2 false
    [(0x7d77b9bbfdddcc8c, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x288000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1010000000100010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000001000100010,
     True.intro⟩

end TicTacToe.Qubic
