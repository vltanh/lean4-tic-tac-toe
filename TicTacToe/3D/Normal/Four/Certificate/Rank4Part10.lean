module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_20004000000440 : Winning 29 0x1029 0x20004000000440 :=
  nodePacked 22 1 false
    [(0x60000c0000a00002, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xfdff0bfff1feb90, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x10000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.force 21 63 (.force 20 23 (.fork 60 41 44)))))))),
    (0x20000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.force 21 63 (.force 20 23 (.fork 60 40 44)))))))),
    (0x9000000000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_40002000000222,
     True.intro⟩

public theorem win_1029_20004000000600 : Winning 29 0x1029 0x20004000000600 :=
  nodePacked 60 1 false
    [(0x6adeeeaeeeeee0c6, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x501101111010010, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x8000010000100800, .force 8 4 (.force 22 41 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 28 19 44))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_1080000000800180,
     True.intro⟩

public theorem win_1029_20004000008040 : Winning 29 0x1029 0x20004000008040 :=
  nodePacked 22 1 false
    [(0xe000040800800006, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))),
    (0xfdfe8b7ff0f6f90, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x1000010000100000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63)))))))),
    (0x200000, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x20000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 21 63 (.force 20 23 (.force 25 59 (.force 28 19 (.fork 60 40 44)))))))),
    (0x100000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 21 63 (.force 20 23 (.force 25 59 (.force 28 19 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20004000008200 : Winning 29 0x1029 0x20004000008200 :=
  nodePacked 48 1 false
    [(0xc000f000e0006, .force 4 8 (.force 36 24 (.force 52 20 (.force 7 6 (.force 22 37 (.fork 60 41 56)))))),
    (0xffd2ffb0fff06dd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20040000000012 : Winning 29 0x1029 0x20040000000012 :=
  nodePacked 22 2 false
    [(0xed07e9bfedb7ed84, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x2d8104012080240, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x1000020000000000, .force 6 9 (.force 15 10 (.force 14 13 (.force 38 54 (.force 26 50 (.force 18 30 (.fork 48 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20040000000042 : Winning 29 0x1029 0x20040000000042 :=
  nodePacked 48 2 false
    [(0xefceeaeeeeeeee84, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x10111011110110, .force 18 33 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 15 10 (.force 56 60 (.force 11 7 (.fork 26 37 41))))))),
    (0x1000000000000000, .force 18 33 (.force 15 10 (.force 14 13 (.force 26 37 (.force 50 38 (.force 34 2 (.fork 51 17 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20040000008040 : Winning 29 0x1029 0x20040000008040 :=
  nodePacked 48 1 false
    [(0xe0086080e0006, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0xffd0fb78f7f06f90, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20040004000400 : Winning 29 0x1029 0x20040004000400 :=
  nodePacked 58 1 false
    [(0x88cf88ef88efe006, .force 6 9 (.fork 4 7 8)),
    (0x7310731073100990, .force 9 6 (.fork 1 13 2))]
    [9, 6] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_1800020090001),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_1800020090001),
     True.intro⟩

public theorem win_1029_21000000008040 : Winning 29 0x1029 0x21000000008040 :=
  nodePacked 63 1 false
    [(0x50000b0000d00006, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x2fdef0dffb0f6f90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x200000, .force 43 23 (.force 4 8 (.force 1 2 (.force 13 9 (.force 29 46 (.force 61 45 (.force 60 62 (.force 20 40 (.force 52 36 (.force 22 41 (.force 37 7 (.force 25 49 (.fork 28 19 44))))))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 29 46 (.force 61 45 (.force 41 21 (.fork 60 22 62))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_8000040100280000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_40100280001,
     True.intro⟩

public theorem win_1029_21000004008000 : Winning 29 0x1029 0x21000004008000 :=
  nodePacked 37 1 false
    [(0x8ce8ccf88ef2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2)),
    (0x40, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 45 33 (.fork 61 21 29))))))))),
    (0x200, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 39 36 (.fork 55 21 23)))))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8420040000000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8021040000000001,
     True.intro⟩

public theorem win_1029_21002000008000 : Winning 29 0x1029 0x21002000008000 :=
  nodePacked 26 1 false
    [(0x8ce8ccf88ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 4 8 (.force 6 7 (.force 2 1 (.force 10 14 (.force 42 58 (.force 63 21 (.force 22 62 (.force 46 29 (.fork 38 34 54))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 25 59 (.force 43 23 (.fork 41 40 57)))))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8420040000000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8401040000000001,
     True.intro⟩

public theorem win_1029_22000000000440 : Winning 29 0x1029 0x22000000000440 :=
  nodePacked 48 1 false
    [(0xc000e000e0002, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0xddd0fff0fff0eb90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100000000, .force 18 33 (.force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [2, 16, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000020042004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000000142004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2002000000004044,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000400042004,
     True.intro⟩

public theorem win_1029_40000000200300 : Winning 29 0x1029 0x40000000200300 :=
  nodePacked 17 1 false
    [(0x3000200050006, .force 15 10 (.force 11 7 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0xffb4fff1ffd0e0d0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x80800, .force 10 15 (.force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x400000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 14 13 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))),
    (0x8000800000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 26 37 (.force 41 56 (.fork 60 22 40)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_40000000200700,
     True.intro⟩

public theorem win_1029_40000000200440 : Winning 29 0x1029 0x40000000200440 :=
  nodePacked 38 1 false
    [(0x80002, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0xffb4ffb079d0ab90, .force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x3000f84074000, .force 2 1 (.force 8 4 (.force 25 51 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))))]
    [2, 25, 51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_200200000000e0,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_20060000000060,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8020020000000060,
     True.intro⟩

public theorem win_1029_40000000200600 : Winning 29 0x1029 0x40000000200600 :=
  nodePacked 17 1 false
    [(0x6, .force 51 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))),
    (0xffb4fff1ffd0a090, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x3000000054040, .force 2 1 (.force 51 34 (.force 19 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59))))))),
    (0x800, .force 8 4 (.force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))),
    (0x8000800080000, .force 1 2 (.force 8 4 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.force 41 60 (.force 45 37 (.force 56 11 (.fork 8 4 40)))))))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21029_40000000200700,
     True.intro⟩

public theorem win_1029_40000000208040 : Winning 29 0x1029 0x40000000208040 :=
  nodePacked 51 1 false
    [(0x6, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xffb0ffb1ff902b90, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000404400, .force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x1000000090000, .force 17 34 (.force 1 2 (.force 49 33 (.force 13 9 (.fork 25 37 38))))),
    (0x2000600060000, .force 4 8 (.force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13))))))),
    (0x800000000, .force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60)))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_4000008881,
     True.intro⟩

public theorem win_1029_40000000208200 : Winning 29 0x1029 0x40000000208200 :=
  nodePacked 60 1 false
    [(0xefaeeece6ace6cc6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x110, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0x1100194010000, .force 22 41 (.force 20 40 (.force 4 8 (.force 7 6 (.fork 52 36 37))))),
    (0x10013001100000, .force 28 44 (.force 22 41 (.force 25 19 (.force 8 4 (.force 42 59 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000004000012 : Winning 29 0x1029 0x40000004000012 :=
  nodePacked 60 2 false
    [(0xedb7edb7a9b3ed84, .force 9 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x2081048520c0240, .force 20 40 (.force 15 10 (.force 14 13 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 7 11 52))))))),
    (0x20000400000, .force 20 40 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000004000210 : Winning 29 0x1029 0x40000004000210 :=
  nodePacked 60 1 false
    [(0xc000040000000806, .force 41 22 (.force 44 28 (.force 40 20 (.force 36 32 (.force 10 15 (.force 38 35 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))),
    (0x2cbff0fff90fe5c0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x3000b0002d00000, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x200000, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 14 13 (.force 46 62 (.fork 29 31 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40000004000300 : Winning 29 0x1029 0x40000004000300 :=
  nodePacked 42 1 false
    [(0x4435407040004056, .force 15 10 (.force 11 7 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x500080, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 33 45 (.fork 48 16 18))))))),
    (0x3b0abb8fbb8f2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 7 4 (.force 22 62 (.force 37 52 (.fork 21 53 63))))))),
    (0x8080000000008000, .force 2 1 (.force 22 62 (.force 60 41 (.force 40 20 (.force 44 28 (.force 32 36 (.force 37 47 (.force 52 7 (.fork 48 16 56))))))))),
    (0x200000, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_40002000000222,
     True.intro⟩

public theorem win_1029_40002000000012 : Winning 29 0x1029 0x40002000000012 :=
  nodePacked 60 2 false
    [(0xeda7ed97edb7ed04, .force 9 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x2180048004802c0, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x100012000000, .force 41 22 (.force 40 20 (.force 10 15 (.force 42 43 (.force 26 58 (.force 11 56 (.fork 9 6 8))))))),
    (0x20000000000, .force 9 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40002000000042 : Winning 29 0x1029 0x40002000000042 :=
  nodePacked 38 2 false
    [(0x6537bb9bdddfee84, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8a88440420200110, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28))))))),
    (0x2000000, .force 4 8 (.force 10 15 (.force 21 55 (.force 42 63 (.force 34 46 (.force 26 58 (.force 31 16 (.force 50 14 (.force 18 2 (.force 48 33 (.fork 51 17 49))))))))))),
    (0x1000000000000000, .force 4 8 (.force 10 15 (.force 21 55 (.force 42 63 (.force 34 46 (.force 26 58 (.force 31 16 (.force 50 14 (.force 18 2 (.force 48 33 (.fork 51 17 25)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40040000000012 : Winning 29 0x1029 0x40040000000012 :=
  nodePacked 25 2 false
    [(0x44, .force 15 10 (.force 14 13 (.force 38 51 (.force 26 50 (.force 24 27 (.fork 48 36 37)))))),
    (0xadb7e9b7edbfed80, .force 9 6 (.force 41 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))),
    (0x5200120810400200, .force 15 10 (.force 13 14 (.force 37 49 (.force 26 48 (.force 27 24 (.fork 51 38 39)))))),
    (0x8004000000000, .force 15 10 (.force 13 14 (.force 7 11 (.force 37 49 (.force 22 52 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40040000000210 : Winning 29 0x1029 0x40040000000210 :=
  nodePacked 48 1 false
    [(0x4002000e004f0006, .force 24 36 (.force 15 10 (.force 26 37 (.force 25 27 (.force 38 51 (.fork 14 13 50)))))),
    (0xbfb4fbf0ffb0edc0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 15 10 (.force 14 13 (.fork 26 37 38))))))),
    (0x8000000000000, .force 36 24 (.force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_40040002000100 : Winning 29 0x1029 0x40040002000100 :=
  nodePacked 59 1 false
    [(0x4000402006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xf7bffbbffdbfcc90, .force 9 6 (.fork 1 2 13)),
    (0x240, .force 2 1 (.force 15 10 (.force 11 7 (.force 27 43 (.force 51 39 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_41000000008040 : Winning 29 0x1029 0x41000000008040 :=
  nodePacked 38 1 false
    [(0x7f36bb9bd9dd6e86, .force 51 25 (.force 34 17 (.force 4 8 (.force 42 46 (.fork 21 55 63))))),
    (0x8080400420220110, .force 1 2 (.force 9 13 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35)))))),
    (0x8040002000000, .force 4 8 (.force 1 2 (.force 13 9 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_28004000001020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_28000002001020,
     True.intro⟩

public theorem win_1029_41000000008200 : Winning 29 0x1029 0x41000000008200 :=
  nodePacked 21 1 false
    [(0x70000e0004800006, .force 37 53 (.force 4 8 (.force 7 6 (.force 38 55 (.force 52 22 (.fork 36 20 39)))))),
    (0xfbef1dffb0f6dd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000500000, .force 1 2 (.force 4 8 (.force 6 7 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_41002000008200,
     True.intro⟩

public theorem win_1029_41000004008000 : Winning 29 0x1029 0x41000004008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))),
    (0xffbeffdffbff4d90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_41002000008000 : Winning 29 0x1029 0x41002000008000 :=
  nodePacked 26 1 false
    [(0xffbeffdffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_60000000000600 : Winning 29 0x1029 0x60000000000600 :=
  nodePacked 48 1 false
    [(0xee0efeeeeeeee8c6, .force 8 4 (.force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1100011011100010, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x100000000, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))))]
    [8, 16, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2004000020002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2002000000104004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2002000000004044,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2002000000004404,
     True.intro⟩

public theorem win_1029_70000000000400 : Winning 29 0x1029 0x70000000000400 :=
  nodePacked 55 1 false
    [(0xff0fffffffffe006, .force 6 9 (.fork 4 7 8)),
    (0x990, .force 1 2 (.fork 9 6 13)),
    (0x40, .force 4 8 (.force 38 21 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_d90000000,
     True.intro⟩

public theorem win_1029_80000000200014 : Winning 29 0x1029 0x80000000200014 :=
  nodePacked 38 1 false
    [(0x200000000000e402, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x20000000240, .force 15 10 (.force 14 13 (.force 26 50 (.force 25 51 (.force 48 37 (.fork 24 27 36)))))),
    (0xdf7ffdbfffdf0980, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000000200044 : Winning 29 0x1029 0x80000000200044 :=
  nodePacked 51 1 false
    [(0xff70ff0fd0dd0b92, .force 38 25 (.force 15 10 (.force 14 13 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0xa000, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0x8008004000, .force 10 15 (.force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 8 4 (.fork 9 11 13))))))))),
    (0x7007023020000, .force 4 8 (.force 19 35 (.force 15 10 (.force 14 13 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63)))))))),
    (0x4000000, .force 4 8 (.force 17 34 (.force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.fork 15 10 14)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_80000000800481,
     True.intro⟩

public theorem win_1029_80000000200410 : Winning 29 0x1029 0x80000000200410 :=
  nodePacked 38 1 false
    [(0x6006, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x240, .force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0xff7fffbfffdf8980, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000000200440 : Winning 29 0x1029 0x80000000200440 :=
  nodePacked 51 1 false
    [(0x2, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0x10, .force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0xdf72fdb0ddd0eb80, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x1000700070000, .force 4 8 (.force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13))))))),
    (0x2004024022000000, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))]
    [2, 19, 35] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_80000000800481,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_80000000040481,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_80000040000481,
     True.intro⟩

public theorem win_1029_80000000200600 : Winning 29 0x1029 0x80000000200600 :=
  nodePacked 48 1 false
    [(0xee7eeeaeeecee0c6, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x1100111011100000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))))))]
    [4, 8, 11, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000400022001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000420002001,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002e00010_80018000100081),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600022_2022000000008401),
     True.intro⟩

public theorem win_1029_80000000208010 : Winning 29 0x1029 0x80000000208010 :=
  nodePacked 38 1 false
    [(0x2006, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x240, .force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))),
    (0xff7fffbfffdf4d80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000000208040 : Winning 29 0x1029 0x80000000208040 :=
  nodePacked 51 1 false
    [(0x6, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xff74ff9079d06f90, .force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x9800d0000, .force 1 2 (.force 4 8 (.force 13 9 (.force 25 38 (.force 49 37 (.fork 17 33 34)))))),
    (0x3002604020000, .force 4 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13))))))),
    (0x4002000000, .force 4 8 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000000208200 : Winning 29 0x1029 0x80000000208200 :=
  nodePacked 51 1 false
    [(0x3000384050006, .force 4 8 (.force 6 7 (.force 38 25 (.force 22 54 (.force 17 34 (.force 35 19 (.fork 41 44 60))))))),
    (0xfd74fdb079d06dd0, .force 38 25 (.force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))),
    (0x20000, .force 4 8 (.force 7 6 (.force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 52 37 (.force 36 20 (.force 48 24 (.force 16 32 (.fork 60 41 56))))))))))),
    (0x800080000, .force 4 8 (.force 6 7 (.force 38 25 (.force 22 54 (.force 2 1 (.force 42 62 (.fork 34 17 46))))))),
    (0x200024002000000, .force 4 8 (.force 7 6 (.force 17 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))),
    (0x400000000, .force 4 8 (.force 6 7 (.force 38 25 (.force 22 54 (.force 1 2 (.force 35 19 (.fork 41 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000000210010 : Winning 29 0x1029 0x80000000210010 :=
  nodePacked 38 1 false
    [(0x2246, .force 51 25 (.force 15 10 (.force 11 7 (.force 39 27 (.force 37 36 (.force 35 19 (.force 41 44 (.fork 26 48 56)))))))),
    (0xff7fffbf7bdecd80, .force 9 6 (.fork 1 2 13))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000024800000002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000120800000002,
     True.intro⟩

public theorem win_1029_80000000240010 : Winning 29 0x1029 0x80000000240010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fffbfffdbcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000002200010 : Winning 29 0x1029 0x80000002200010 :=
  nodePacked 38 1 false
    [(0x246, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28))))))),
    (0xff7fffbfddddcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_20000e0000000002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000070000000002,
     True.intro⟩

public theorem win_1029_80000004000012 : Winning 29 0x1029 0x80000004000012 :=
  nodePacked 38 2 false
    [(0xef37edb7e0b7ed84, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x40000000400240, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0x100812081b080000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000004000042 : Winning 29 0x1029 0x80000004000042 :=
  nodePacked 51 2 false
    [(0x7733bbbbd99dae84, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8800000000004110, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0x44404422420000, .force 4 8 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0x200000, .force 17 34 (.force 19 35 (.force 16 18 (.force 32 48 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))))),
    (0x40000000000, .force 19 35 (.force 25 38 (.force 22 28 (.force 10 15 (.force 41 60 (.force 9 57 (.fork 8 4 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000004000210 : Winning 29 0x1029 0x80000004000210 :=
  nodePacked 21 1 false
    [(0x2000000000000002, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))),
    (0x58080b0000500004, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 15 10 14)))))),
    (0x777f0fffb8fedc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000004000300 : Winning 29 0x1029 0x80000004000300 :=
  nodePacked 42 1 false
    [(0x4c7d80200000c046, .force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))),
    (0x8000000080200090, .force 2 1 (.force 10 15 (.force 6 14 (.force 22 62 (.force 38 54 (.force 51 25 (.fork 34 17 46))))))),
    (0x33027b9f7b9f2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 7 4 (.force 21 63 (.force 37 53 (.fork 22 52 62))))))),
    (0x4000400000, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 33 45 (.fork 48 16 18)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201409_800002000000070,
     True.intro⟩

public theorem win_1029_80000004200010 : Winning 29 0x1029 0x80000004200010 :=
  nodePacked 38 1 false
    [(0x2006, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x240, .force 10 15 (.force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))),
    (0xff7fffbf7bdecd80, .force 9 6 (.fork 1 2 13))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000024800000002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000124000000002,
     True.intro⟩

public theorem win_1029_80000008200010 : Winning 29 0x1029 0x80000008200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))))),
    (0xff7fffbff7dfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000010200010 : Winning 29 0x1029 0x80000010200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fffbfefdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000020200010 : Winning 29 0x1029 0x80000020200010 :=
  nodePacked 38 1 false
    [(0x20246, .force 25 51 (.force 15 10 (.force 11 7 (.force 14 13 (.force 26 50 (.force 24 27 (.fork 48 36 37))))))),
    (0xff7fffbfddddcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000070000000002,
     True.intro⟩

public theorem win_1029_80000080200010 : Winning 29 0x1029 0x80000080200010 :=
  nodePacked 38 1 false
    [(0x2006, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x240, .force 10 15 (.force 1 2 (.force 51 25 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))),
    (0xff7fffbf7bdecd80, .force 9 6 (.fork 1 2 13))]
    [16, 26] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000120800000002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_2000124000000002,
     True.intro⟩

public theorem win_1029_80000100200010 : Winning 29 0x1029 0x80000100200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fffbeffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000200200010 : Winning 29 0x1029 0x80000200200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fffbdffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000400200010 : Winning 29 0x1029 0x80000400200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fffbbffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80002000000300 : Winning 29 0x1029 0x80002000000300 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.force 7 6 (.fork 15 10 11))))))),
    (0xff74ffd0fff0e0d0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10800, .force 10 15 (.force 18 33 (.force 2 1 (.force 14 6 (.force 50 34 (.force 38 26 (.fork 51 25 49))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 15 10 (.force 11 7 (.force 50 51 (.force 14 13 (.force 26 38 (.force 41 56 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000420002008,
     True.intro⟩

public theorem win_1029_80002000000600 : Winning 29 0x1029 0x80002000000600 :=
  nodePacked 48 1 false
    [(0xee6efe0eeecee8c6, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x111001d011300010, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000000420002008,
     True.intro⟩

public theorem win_1029_80002000008040 : Winning 29 0x1029 0x80002000008040 :=
  nodePacked 48 1 false
    [(0xef6eeeceeeee6e86, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1010111011100110, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80002000008200 : Winning 29 0x1029 0x80002000008200 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0xff74ffd0fff06dd0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80002004008000 : Winning 29 0x1029 0x80002004008000 :=
  nodePacked 48 1 false
    [(0x2246, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0xff7effdffbff4d90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80004004000010 : Winning 29 0x1029 0x80004004000010 :=
  nodePacked 21 1 false
    [(0x2246, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 18 33 (.force 36 24 (.force 40 44 (.force 41 43 (.fork 60 20 22))))))))),
    (0xff7bffbffbdf8d80, .force 1 2 (.fork 9 6 13))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_80004004004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_84004004000010,
     True.intro⟩

public theorem win_1029_80040000008040 : Winning 29 0x1029 0x80040000008040 :=
  nodePacked 48 1 false
    [(0xef6ecaeeaeee6e86, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x1010311051100110, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 13 9 (.force 49 17 (.force 37 25 (.force 41 45 (.fork 21 53 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80040000008200 : Winning 29 0x1029 0x80040000008200 :=
  nodePacked 48 1 false
    [(0x400e000e00460006, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0xbf70fbf0ffb86dd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0x100000000, .force 33 18 (.force 4 8 (.force 36 24 (.force 52 20 (.force 7 6 (.force 37 22 (.force 21 53 (.force 41 45 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80100000200010 : Winning 29 0x1029 0x80100000200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fefbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80400000200010 : Winning 29 0x1029 0x80400000200010 :=
  nodePacked 38 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0xff7fbfbfffdfcd80, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
