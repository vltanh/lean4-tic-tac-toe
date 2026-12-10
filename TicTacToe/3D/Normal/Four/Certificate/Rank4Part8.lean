module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_2000000200600 : Winning 29 0x1029 0x2000000200600 :=
  nodePacked 60 1 false
    [(0xefe0eeee6acee0c6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x1d011185110800, .force 8 4 (.force 28 44 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 13 14 (.force 45 30 (.force 61 29 (.force 2 1 (.fork 62 42 63))))))))))))]
    [8, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80000000800281,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80000000040281,
     True.intro⟩

public theorem win_1029_2000000208040 : Winning 29 0x1029 0x2000000208040 :=
  nodePacked 60 1 false
    [(0xeeeceeefeece6e86, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001010110, .force 41 22 (.force 1 2 (.force 9 13 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))),
    (0x100000, .force 22 41 (.force 28 44 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62)))))),
    (0x100010000000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2000000208200 : Winning 29 0x1029 0x2000000208200 :=
  nodePacked 60 1 false
    [(0xeeeceeefeece60c6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x110011001100c00, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 4 7 8)))))),
    (0x1100010010000, .force 20 40 (.force 4 8 (.force 7 6 (.force 22 41 (.fork 52 36 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2000004000012 : Winning 29 0x1029 0x2000004000012 :=
  nodePacked 60 2 false
    [(0xedf5edb5a9b1ed84, .force 44 28 (.force 9 6 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x2080248004c0240, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x100052000000, .force 9 6 (.force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8000000100222,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_8000000102220,
     True.intro⟩

public theorem win_1029_2000004000042 : Winning 29 0x1029 0x2000004000042 :=
  nodePacked 60 2 false
    [(0xeeeceeedeaecee84, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x11011011110110, .force 15 10 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 63 21 61))))))),
    (0x100100000000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 10 15 (.force 9 11 (.force 25 57 (.fork 42 43 59)))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_18000000000222,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_18000000002220,
     True.intro⟩

public theorem win_1029_2000004000044 : Winning 29 0x1029 0x2000004000044 :=
  nodePacked 42 1 false
    [(0x7775bbbbf9ddaa82, .force 4 8 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x888004400000110, .force 15 10 (.force 14 13 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x24000, .force 10 15 (.force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))),
    (0x8000400000200000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))),
    (0x2000000, .force 4 8 (.force 21 63 (.force 38 55 (.force 37 53 (.force 32 47 (.force 36 39 (.fork 48 16 24)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_4002000000222,
     True.intro⟩

public theorem win_1029_2000004020002 : Winning 29 0x1029 0x2000004020002 :=
  nodePacked 33 2 false
    [(0xfffdfffdfbfdec04, .force 6 9 (.fork 4 7 8)),
    (0x10, .force 10 15 (.force 48 18 (.force 9 6 (.force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 11 56)))))))),
    (0x2c0, .force 10 15 (.force 8 4 (.force 48 18 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2000204000002 : Winning 29 0x1029 0x2000204000002 :=
  nodePacked 17 2 false
    [(0xfffdfffdfbfdec04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 51 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 42 63 (.force 19 35 (.force 32 47 (.fork 16 18 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000000200012 : Winning 29 0x1029 0x4000000200012 :=
  nodePacked 38 2 false
    [(0xcfb3edb7cd95ed84, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x1040100010400240, .force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0x8220a0000, .force 6 9 (.force 15 10 (.force 11 7 (.force 22 54 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))))),
    (0x8000000000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 42 62 (.force 58 26 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_80020004000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_180020000000802,
     True.intro⟩

public theorem win_1029_4000000200210 : Winning 29 0x1029 0x4000000200210 :=
  nodePacked 38 1 false
    [(0xfbf0fb0f78de0082, .force 15 10 (.force 13 14 (.force 25 51 (.force 37 49 (.force 48 26 (.fork 36 24 39)))))),
    (0x400040000000004, .force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 19 35 (.force 23 31 (.fork 43 59 63))))))),
    (0x300b08501ed40, .force 2 1 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46))))))),
    (0x2000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 42 62 (.force 58 26 (.force 46 34 (.force 41 60 (.force 44 35 (.force 43 40 (.fork 63 23 29))))))))))),
    (0x8000000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 42 62 (.force 58 26 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000000200300 : Winning 29 0x1029 0x4000000200300 :=
  nodePacked 60 1 false
    [(0xeeeaddddbb0b6056, .force 41 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 37 33 (.fork 26 48 56)))))),
    (0x110202244940880, .force 10 15 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 2 1 14))))))),
    (0x8000, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x1020000400000, .force 28 44 (.force 15 10 (.force 11 7 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_280000000800081,
     True.intro⟩

public theorem win_1029_4000000200440 : Winning 29 0x1029 0x4000000200440 :=
  nodePacked 60 1 false
    [(0xeeeaeeefeecea082, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13)))))),
    (0x111011001110a00, .force 8 4 (.force 22 41 (.force 28 44 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x4000, .force 2 1 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 45 30 (.force 13 14 (.force 2 1 (.force 61 29 (.fork 62 42 63))))))))))))]
    [2, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_2b0000000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_290000000040001,
     True.intro⟩

public theorem win_1029_4000000200600 : Winning 29 0x1029 0x4000000200600 :=
  nodePacked 60 1 false
    [(0xefe0eeee6acee0c6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x1b011185110800, .force 8 4 (.force 28 44 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 13 14 (.force 45 30 (.force 61 29 (.force 2 1 (.fork 62 42 63))))))))))))]
    [8, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_280000000800081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_280000000040081,
     True.intro⟩

public theorem win_1029_4000000208040 : Winning 29 0x1029 0x4000000208040 :=
  nodePacked 51 1 false
    [(0x6, .force 4 8 (.force 19 35 (.force 17 34 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xfff0ffd07bd06f90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x980090000, .force 1 2 (.force 13 9 (.force 25 38 (.force 49 37 (.fork 17 33 34))))),
    (0x3002600060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13)))))),
    (0x4000000, .force 38 25 (.force 2 1 (.force 35 19 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000000208200 : Winning 29 0x1029 0x4000000208200 :=
  nodePacked 48 1 false
    [(0xa000f840e0006, .force 4 8 (.force 36 24 (.force 7 6 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))),
    (0xfff0fff07bd06dd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000004000012 : Winning 29 0x1029 0x4000004000012 :=
  nodePacked 38 2 false
    [(0xedb0edb7e9bfed84, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))),
    (0x1243120010400240, .force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0x2000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 62))))))))),
    (0x8000800000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 60 41 (.force 20 40 (.force 21 23 (.fork 42 62 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000004000042 : Winning 29 0x1029 0x4000004000042 :=
  nodePacked 38 2 false
    [(0x7773bbbbf9ddee84, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0x8880440400220000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x8000002000000, .force 4 8 (.force 15 10 (.force 21 55 (.force 37 53 (.force 36 39 (.force 52 20 (.fork 7 11 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000004000210 : Winning 29 0x1029 0x4000004000210 :=
  nodePacked 38 1 false
    [(0x3000701270006, .force 15 10 (.force 11 7 (.force 51 25 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0xfdf0fdb070d0edc0, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000808080000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 60 41 (.force 44 28 (.force 20 40 (.force 21 23 (.fork 42 62 63))))))))),
    (0x2000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 62))))))))),
    (0x200000080000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 41 60 (.force 51 25 (.fork 35 19 44))))))),
    (0x20000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 21 23 (.fork 42 62 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000004004002 : Winning 29 0x1029 0x4000004004002 :=
  nodePacked 38 2 false
    [(0xfffbffbffbffac04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4000004004010 : Winning 29 0x1029 0x4000004004010 :=
  nodePacked 38 1 false
    [(0x2646, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))),
    (0xfffbffbffbff8980, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_400000400c000 : Winning 29 0x1029 0x400000400c000 :=
  nodePacked 38 1 false
    [(0x2646, .force 4 8 (.force 21 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0xfffaff9ffbff0990, .force 9 6 (.fork 1 2 13))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_80004002001010,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_88004000001010,
     True.intro⟩

public theorem win_1029_4002000000012 : Winning 29 0x1029 0x4002000000012 :=
  nodePacked 51 2 false
    [(0xefb1ed97edb7cd84, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x240, .force 38 25 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0x1042124012402000, .force 6 9 (.force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 10 15 (.force 2 14 (.fork 42 46 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4002000000042 : Winning 29 0x1029 0x4002000000042 :=
  nodePacked 63 2 false
    [(0x77733b9eddddee84, .force 4 8 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0x80444122220110, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x808800000000000, .force 46 29 (.force 43 23 (.force 42 21 (.force 38 34 (.force 41 40 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4004000200010 : Winning 29 0x1029 0x4004000200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 63 43 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))))),
    (0xff7bffbbfbdb8d80, .force 1 2 (.fork 9 6 13)),
    (0x400042000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9, 14, 26] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_226610000_1080090060008)),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1001001040008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1001000041008,
     True.intro⟩

public theorem win_1029_4004004000002 : Winning 29 0x1029 0x4004004000002 :=
  nodePacked 14 2 false
    [(0xfffbffbffbff0bd4, .fork 15 10 13),
    (0xa400, .force 4 8 (.fork 6 7 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4004004000010 : Winning 29 0x1029 0x4004004000010 :=
  nodePacked 14 1 false
    [(0xff7bffbffbdf0bc6, .fork 15 10 13),
    (0x400, .force 9 6 (.fork 13 1 15)),
    (0xa000, .force 6 9 (.fork 2 1 10))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_10042000400004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_4010002000400004,
     True.intro⟩

public theorem win_1029_4004004000100 : Winning 29 0x1029 0x4004004000100 :=
  nodePacked 14 1 false
    [(0xfffbffbffbff0ad6, .fork 15 10 13),
    (0x400, .force 9 6 (.fork 1 2 13)),
    (0xa000, .force 2 1 (.fork 6 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4004004008000 : Winning 29 0x1029 0x4004004008000 :=
  nodePacked 14 1 false
    [(0x406, .force 4 8 (.fork 6 7 9)),
    (0xfffaff9ffbff2990, .force 2 1 (.fork 6 9 10)),
    (0x200, .force 4 8 (.force 2 1 (.fork 6 7 10)))]
    [6, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_10002000408040,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_10002004408000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_11002000408000,
     True.intro⟩

public theorem win_1029_4040000000012 : Winning 29 0x1029 0x4040000000012 :=
  nodePacked 22 2 false
    [(0xedb3f9b7edb7ed84, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))),
    (0x248004812080240, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x1000020000000000, .force 15 10 (.force 7 11 (.force 13 14 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_4040000000210 : Winning 29 0x1029 0x4040000000210 :=
  nodePacked 51 1 false
    [(0x3404600070006, .force 15 10 (.force 39 27 (.force 14 13 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))),
    (0xfff0bbb0fff0edc0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x900080000, .force 1 2 (.force 15 10 (.force 25 38 (.force 27 39 (.force 26 24 (.force 37 48 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_5000000008040 : Winning 29 0x1029 0x5000000008040 :=
  nodePacked 37 1 false
    [(0x7f50bb9bdddd6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x80404422020110, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8880000000000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8808000000000201,
     True.intro⟩

public theorem win_1029_5000000008200 : Winning 29 0x1029 0x5000000008200 :=
  nodePacked 37 1 false
    [(0x30000b0400d40006, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))),
    (0x4fd0f0dbff0b6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8020040000200000, .force 1 2 (.force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8880000000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8808000000000041,
     True.intro⟩

public theorem win_1029_5000004008000 : Winning 29 0x1029 0x5000004008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 63 42 (.force 29 46 (.fork 25 17 51))))))),
    (0xfff0ff9ffbff0d90, .force 9 6 (.fork 1 2 13))]
    [14, 38, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8800040000000101,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8800040002000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8880040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8808040000000001,
     True.intro⟩

public theorem win_1029_5002000008000 : Winning 29 0x1029 0x5002000008000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfff0ffdffbff4d90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 63 21 (.force 43 23 (.fork 41 40 57))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8880040000000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8088040000000001,
     True.intro⟩

public theorem win_1029_7000000008000 : Winning 29 0x1029 0x7000000008000 :=
  nodePacked 51 1 false
    [(0x2246, .force 25 38 (.force 8 4 (.force 42 59 (.force 21 63 (.fork 17 29 34))))),
    (0xfff0ffdffbff4d90, .force 9 6 (.fork 1 2 13))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_800400b000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_400b001000,
     True.intro⟩

public theorem win_1029_8000000006010 : Winning 29 0x1029 0x8000000006010 :=
  nodePacked 37 1 false
    [(0x73567bde7bde0bc6, .force 21 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xc81800184018400, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))),
    (0x8020040000200000, .force 15 10 (.force 7 11 (.force 22 52 (.force 26 48 (.force 60 41 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000006040 : Winning 29 0x1029 0x8000000006040 :=
  nodePacked 37 1 false
    [(0x73567bde7bde0b92, .force 21 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x1000000000004, .force 10 15 (.force 4 8 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 55 38 39)))))))),
    (0x800184018400, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8ca0040000200000, .force 15 10 (.force 2 1 (.force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800000000a010 : Winning 29 0x1029 0x800000000a010 :=
  nodePacked 21 1 false
    [(0x6, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.fork 41 57 60))))))),
    (0x4fe7f06ff70f4fc0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x10091000d00000, .force 1 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x3000020000000000, .force 1 2 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))),
    (0x40000000000, .force 1 2 (.force 9 6 (.force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8000000000000000, .force 1 2 (.force 6 9 (.force 37 53 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 38 35 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_800000800a010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_800800000a010,
     True.intro⟩

public theorem win_1029_800000000a040 : Winning 29 0x1029 0x800000000a040 :=
  nodePacked 60 1 false
    [(0xe000060000e00006, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0xff7f87ff70f4f90, .force 22 41 (.force 2 1 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x10000100000, .force 22 41 (.force 2 1 (.force 42 62 (.force 28 44 (.force 25 19 (.fork 8 4 59))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_10024800000040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_10124000000040,
     True.intro⟩

public theorem win_1029_800000000a080 : Winning 29 0x1029 0x800000000a080 :=
  nodePacked 60 1 false
    [(0xeef6ee6ee6ee4e46, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101111111110110, .force 1 2 (.force 9 6 (.force 41 22 (.force 21 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_25800000040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_125000000040,
     True.intro⟩

public theorem win_1029_800000000a100 : Winning 29 0x1029 0x800000000a100 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 28 44 (.force 6 9 (.force 4 7 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0x4ff7f07ff70f4ed0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 9 6 (.force 1 2 (.force 41 22 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_24800800040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_124000800040,
     True.intro⟩

public theorem win_1029_800000000a200 : Winning 29 0x1029 0x800000000a200 :=
  nodePacked 60 1 false
    [(0xeef6ee6ee6ee4cc6, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101101111010110, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_248000000c0,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1240000000c0,
     True.intro⟩

public theorem win_1029_8000000200042 : Winning 29 0x1029 0x8000000200042 :=
  nodePacked 41 2 false
    [(0x30000224004cc84, .force 60 22 (.force 20 40 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 36 48 52)))))),
    (0xecb6fdddbb9b2310, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x1041000000400000, .force 10 15 (.force 8 4 (.force 11 9 (.force 26 56 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))),
    (0x4000000, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000200044 : Winning 29 0x1029 0x8000000200044 :=
  nodePacked 60 1 false
    [(0xeee6eeefeeceaa82, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111011001110110, .force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.force 28 44 (.fork 29 31 63)))))),
    (0x100010004000, .force 10 15 (.force 41 22 (.force 8 4 (.force 11 9 (.force 56 26 (.fork 40 20 24))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0020000000001,
     True.intro⟩

public theorem win_1029_8000000200210 : Winning 29 0x1029 0x8000000200210 :=
  nodePacked 38 1 false
    [(0xeef0edb7eb9f0146, .force 15 10 (.force 11 7 (.force 14 13 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28))))))),
    (0x103100814002880, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 42 62 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))))),
    (0x400000, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.force 60 28 (.force 45 30 (.fork 37 33 48))))))))),
    (0x1000020000000000, .force 1 2 (.force 15 10 (.force 14 13 (.force 26 50 (.force 48 37 (.force 36 24 (.force 32 16 (.force 33 18 (.force 34 35 (.force 46 42 (.force 63 29 (.force 47 31 (.fork 44 40 45))))))))))))),
    (0x4000000000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 22 54 (.force 42 62 (.force 58 26 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))))))]
    [10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8000020000000442,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8000020000000412,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8000020000001402,
     True.intro⟩

public theorem win_1029_8000000200240 : Winning 29 0x1029 0x8000000200240 :=
  nodePacked 60 1 false
    [(0xefe0eeee6aceec86, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x17011195110110, .force 15 10 (.force 11 7 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.fork 2 1 42))))))),
    (0x100000000000, .force 41 22 (.force 20 40 (.force 15 10 (.force 11 7 (.force 45 30 (.force 37 33 (.fork 26 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000200280 : Winning 29 0x1029 0x8000000200280 :=
  nodePacked 60 1 false
    [(0xefe0eeee6aceec46, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x17011195110010, .force 2 1 (.force 15 10 (.force 30 45 (.force 14 13 (.force 62 46 (.fork 22 41 42)))))),
    (0x100, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x100000000000, .force 15 10 (.force 13 14 (.force 45 30 (.force 61 29 (.force 22 41 (.force 2 1 (.fork 62 42 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000000200300 : Winning 29 0x1029 0x8000000200300 :=
  nodePacked 60 1 false
    [(0xeef6ddddbb0b6056, .force 15 10 (.force 11 7 (.force 45 30 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0x80, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x200040000800, .force 10 15 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 2 1 (.fork 6 7 14))))))))),
    (0x8000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 22 41 (.force 25 19 (.force 6 7 (.force 38 54 (.force 39 37 (.force 26 27 (.force 18 30 (.force 50 14 (.fork 2 1 34)))))))))))))),
    (0x101022204d40000, .force 28 44 (.force 15 10 (.force 11 7 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80020000800081,
     True.intro⟩

public theorem win_1029_8000000200440 : Winning 29 0x1029 0x8000000200440 :=
  nodePacked 60 1 false
    [(0xeee6eeefeecea082, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))),
    (0x111011001110a00, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x4000, .force 2 1 (.force 41 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 45 30 (.force 13 14 (.force 2 1 (.force 61 29 (.fork 62 42 63))))))))))))]
    [2, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0020000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_90020000040001,
     True.intro⟩

public theorem win_1029_8000000200600 : Winning 29 0x1029 0x8000000200600 :=
  nodePacked 60 1 false
    [(0xefe0eeee6acee0c6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x17011185110800, .force 8 4 (.force 28 44 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 13 14 (.force 45 30 (.force 61 29 (.force 2 1 (.fork 62 42 63))))))))))))]
    [8, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80020000800081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80020000040081,
     True.intro⟩

public theorem win_1029_8000000208040 : Winning 29 0x1029 0x8000000208040 :=
  nodePacked 60 1 false
    [(0xeee6ee6fe6ce6e86, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x10, .force 1 2 (.force 13 9 (.force 20 40 (.force 28 44 (.force 16 24 (.force 22 41 (.force 25 19 (.force 49 37 (.force 33 17 (.fork 48 18 32)))))))))),
    (0x100, .force 1 2 (.force 13 9 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 52 4 (.force 22 41 (.force 25 19 (.fork 37 7 49)))))))))),
    (0x111011001110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x100010000000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_10024800000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_10124000000001,
     True.intro⟩

public theorem win_1029_8000000208200 : Winning 29 0x1029 0x8000000208200 :=
  nodePacked 48 1 false
    [(0xee76ee2ee6ce6cc6, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x1000000010000000, .force 4 8 (.force 36 24 (.force 16 32 (.force 18 33 (.force 7 6 (.force 52 20 (.force 22 37 (.force 17 19 (.force 2 1 (.force 34 50 (.force 42 62 (.force 46 38 (.force 63 29 (.force 58 53 (.fork 26 10 30))))))))))))))),
    (0x100100000000, .force 4 8 (.force 7 6 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))),
    (0x180004000000000, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))]
    [4, 8, 16, 20, 24, 27, 36, 39, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24000022001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24020002001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24000102001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24000012001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24010002001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_124000002001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24000082001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24800002001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_24080002001,
     True.intro⟩

public theorem win_1029_8000004000012 : Winning 29 0x1029 0x8000004000012 :=
  nodePacked 60 2 false
    [(0xeef0ecceeaee6084, .force 9 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15))))))),
    (0x8640, .force 41 22 (.force 44 28 (.force 40 20 (.force 38 35 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))),
    (0x107033101100900, .force 9 6 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x100010010000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 10 15 (.force 8 11 (.fork 42 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000004000042 : Winning 29 0x1029 0x8000004000042 :=
  nodePacked 60 2 false
    [(0xeee6eeefeaeeee84, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x11011011110110, .force 15 10 (.force 22 41 (.force 30 45 (.force 14 13 (.force 62 46 (.force 42 2 (.fork 63 21 61))))))),
    (0x100100000000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 10 15 (.force 9 11 (.force 25 57 (.fork 42 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000004000210 : Winning 29 0x1029 0x8000004000210 :=
  nodePacked 60 1 false
    [(0xc000040000000806, .force 41 22 (.force 44 28 (.force 40 20 (.force 36 32 (.force 38 35 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))),
    (0x2cf7f0fff90fe5c0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x3000b0002b00000, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63))))))),
    (0x400000, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8000004000300 : Winning 29 0x1029 0x8000004000300 :=
  nodePacked 42 1 false
    [(0x4cb580a00800c0d6, .force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))),
    (0x33427b1f739f2800, .force 10 15 (.force 21 63 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.fork 22 52 62))))))),
    (0x200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 22 62 (.force 38 54 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60))))))))),
    (0x4000400000, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 33 45 (.fork 48 16 18))))))),
    (0x8000000080000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 22 62 (.force 38 54 (.force 60 41 (.force 20 40 (.fork 21 23 55)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_8002000000070,
     True.intro⟩

public theorem win_1029_8000004000600 : Winning 29 0x1029 0x8000004000600 :=
  nodePacked 42 1 false
    [(0x5000020000400006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))),
    (0xdb7f0fffb1fe0d0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x2240090000a00800, .force 8 4 (.force 2 1 (.force 25 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 8 4 (.force 20 40 (.force 28 44 (.fork 25 19 59)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_8002000000070,
     True.intro⟩

public theorem win_1029_800000800a000 : Winning 29 0x1029 0x800000800a000 :=
  nodePacked 39 1 false
    [(0xfff7ff7ff7ff4c06, .force 6 9 (.fork 4 7 8)),
    (0x100, .force 6 9 (.force 7 4 (.force 23 55 (.force 63 43 (.force 21 42 (.force 37 53 (.fork 22 20 52))))))),
    (0x200, .force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 22 20 (.fork 37 52 53)))))))]
    [4, 6, 7] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8000400002011,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8000400000211,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8000400000013,
     True.intro⟩

public theorem win_1029_8000008208000 : Winning 29 0x1029 0x8000008208000 :=
  nodePacked 39 1 false
    [(0xfff7ff7ff7df6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8002400000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8002400000041,
     True.intro⟩

public theorem win_1029_800000c008000 : Winning 29 0x1029 0x800000c008000 :=
  nodePacked 39 1 false
    [(0x2206, .force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 22 20 (.fork 37 52 53))))))),
    (0xfff6ff5ff0ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 24, 25, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8040400000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8440400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8044400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8040400200001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8008040400000001,
     True.intro⟩

public theorem win_1029_8004000000012 : Winning 29 0x1029 0x8004000000012 :=
  nodePacked 21 2 false
    [(0x7bd27b9efbde2bc4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4400, .force 6 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 36 24 (.force 40 44 (.fork 41 43 45))))))))),
    (0x8000, .force 6 9 (.force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.fork 36 24 44))))))))),
    (0x8405840104010000, .force 9 6 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x20002000000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000000042 : Winning 29 0x1029 0x8004000000042 :=
  nodePacked 22 2 false
    [(0xce76ecaeee8eee84, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))),
    (0x2080111111310110, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x1101020000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8004000000044 : Winning 29 0x1029 0x8004000000044 :=
  nodePacked 22 1 false
    [(0xee76ecaeee8eaa82, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))),
    (0x80111111310110, .force 15 10 (.force 14 13 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))),
    (0x4000, .force 10 15 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))),
    (0x1101020000000000, .force 15 10 (.force 14 13 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 63 42 43)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_1002000000222,
     True.intro⟩

public theorem win_1029_8004000008040 : Winning 29 0x1029 0x8004000008040 :=
  nodePacked 22 1 false
    [(0xe2402c0040a00006, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xdb7d03fb71f6f90, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x30000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.fork 37 7 53)))))))]
    [27, 39, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_1002001001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_1003000001020,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_8001002000001024),
     True.intro⟩

end TicTacToe.Qubic
