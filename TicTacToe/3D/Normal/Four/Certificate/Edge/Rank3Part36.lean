module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_80002800000 : Winning 30 0x200003 0x80002800000 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0xfff47770fd50fff0, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80003000000 : Winning 30 0x200003 0x80003000000 :=
  nodePacked 26 2 false
    [(0x7bde73de78de7fdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842000008020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x1000180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004000100 : Winning 30 0x200003 0x80004000100 :=
  nodePacked 51 2 false
    [(0x7777b3bbd9ddeeec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444022001010, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80004002000 : Winning 30 0x200003 0x80004002000 :=
  nodePacked 51 2 false
    [(0x3002a000d800c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff4f7d1f9d05ff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008000004 : Winning 30 0x200003 0x80008000004 :=
  nodePacked 25 3 false
    [(0xd5fdf5ddd5ddd5d8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 11 10 (.force 12 4 (.force 56 26 (.force 40 24 (.force 60 20 (.fork 3 6 22))))))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20880800000000,
     True.intro⟩

public theorem win_200003_80008000008 : Winning 30 0x200003 0x80008000008 :=
  nodePacked 15 2 false
    [(0x73de73def05e73d4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))))))))),
    (0x401840004010000, .force 41 61 (.force 5 10 (.force 13 9 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x103800000, .force 63 42 (.force 5 10 (.force 37 53 (.force 26 48 (.fork 31 16 47))))),
    (0x20002000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 63 42 (.force 29 46 (.fork 61 41 45)))))))]
    [11, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_80008000808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_800080008000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000080008000008,
     True.intro⟩

public theorem win_200003_80008000040 : Winning 30 0x200003 0x80008000040 :=
  nodePacked 25 2 false
    [(0xd5fdf5ddd5ddd59c, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10880800000000,
     True.intro⟩

public theorem win_200003_80008000080 : Winning 30 0x200003 0x80008000080 :=
  nodePacked 15 2 false
    [(0x73de73df73de735c, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))),
    (0x8401840084010000, .force 3 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x20002000000000, .force 2 3 (.force 63 42 (.force 5 10 (.force 13 9 (.force 12 14 (.force 29 46 (.fork 61 41 45)))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_80008000880,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_800080008000080,
     True.intro⟩

public theorem win_200003_80008000100 : Winning 30 0x200003 0x80008000100 :=
  nodePacked 11 2 false
    [(0xc, .force 63 42 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 53 58 (.fork 37 5 15))))))),
    (0x7bde73df73de3210, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x42084200000c4e0, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8001000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008000200 : Winning 30 0x200003 0x80008000200 :=
  nodePacked 11 2 false
    [(0xc, .force 63 42 (.force 41 61 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x7bde73df73de3110, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x42084200000c4e0, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8001000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008000400 : Winning 30 0x200003 0x80008000400 :=
  nodePacked 9 2 false
    [(0xd5fdf5ddd5ddd1dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2220022020, .force 3 2 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x2202020002000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 11 26)))))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_400040004400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200051_4000400040000400,
     True.intro⟩

public theorem win_200003_80008000800 : Winning 30 0x200003 0x80008000800 :=
  nodePacked 59 2 false
    [(0x40018189004d000c, .force 41 61 (.force 63 42 (.force 51 55 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))))),
    (0x37743030f790f7f0, .force 3 2 (.force 63 42 (.force 51 55 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))),
    (0x8a424600020000, .force 3 2 (.force 42 63 (.force 8 25 (.force 12 4 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104008800_2e00000000,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_104008800_1000e00000000,
     True.intro⟩

public theorem win_200003_80008001000 : Winning 30 0x200003 0x80008001000 :=
  nodePacked 11 2 false
    [(0x5afe71de735663dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x2000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8501840184890000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008002000 : Winning 30 0x200003 0x80008002000 :=
  nodePacked 11 2 false
    [(0xc, .force 63 42 (.force 41 61 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x7bde73df73de1310, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x42084200000c4e0, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8001000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008040000 : Winning 30 0x200003 0x80008040000 :=
  nodePacked 11 2 false
    [(0x8c, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0xdefe71de73527770, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.fork 3 2 7)))))),
    (0x2000008000, .force 41 61 (.force 26 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 4 12 (.force 38 55 (.force 14 50 (.fork 2 3 6))))))))),
    (0x101840184890000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008080000 : Winning 30 0x200003 0x80008080000 :=
  nodePacked 31 2 false
    [(0x73de705673d673dc, .force 63 42 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 26 16 48))))),
    (0x2000008420, .force 16 26 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x21000004010000, .force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 46 29 (.force 62 30 (.fork 61 41 60))))))))),
    (0x8400858900000000, .force 26 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x20000000000, .force 26 16 (.force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220401_800000008000a00,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220401_800080000000a00,
     True.intro⟩

public theorem win_200003_80008100000 : Winning 30 0x200003 0x80008100000 :=
  nodePacked 11 2 false
    [(0x5afe71de734673dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x2000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8501840184890000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008400000 : Winning 30 0x200003 0x80008400000 :=
  nodePacked 11 2 false
    [(0x5ad6715e731677dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))),
    (0x420040000000020, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))),
    (0x2000008000, .force 42 63 (.force 41 61 (.force 26 56 (.force 10 58 (.force 8 9 (.force 4 12 (.force 38 55 (.force 14 50 (.fork 2 3 6))))))))),
    (0x8001800104010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))),
    (0x2108028080880000, .force 42 63 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80008800000 : Winning 30 0x200003 0x80008800000 :=
  nodePacked 31 2 false
    [(0x77de7057735e73dc, .force 63 42 (.force 26 16 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0xa000008420, .force 16 26 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x21000004010000, .force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 46 29 (.force 62 30 (.fork 61 41 60))))))))),
    (0x8000850800000000, .force 3 2 (.force 26 16 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x20000000000, .force 26 16 (.force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220401_800000008000900,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_220401_800080000000900,
     True.intro⟩

public theorem win_200003_8000a000000 : Winning 30 0x200003 0x8000a000000 :=
  nodePacked 26 2 false
    [(0x73fc73de715653dc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400040000008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 41 61 (.fork 22 30 60)))))),
    (0x3802180892000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_800000008000808,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_800080000000808,
     True.intro⟩

public theorem win_200003_8000c000000 : Winning 30 0x200003 0x8000c000000 :=
  nodePacked 25 2 false
    [(0x7777b3bbd1dde7ec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8088444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8880800000000,
     True.intro⟩

public theorem win_200003_80020000008 : Winning 30 0x200003 0x80020000008 :=
  nodePacked 5 2 false
    [(0x7bde73dedb5e7bd4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x401840104018400, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x20000000800000, .force 63 42 (.force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 31 47 (.force 26 16 (.force 41 61 (.force 56 11 (.force 24 40 (.fork 48 36 37)))))))))))]
    [37, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_82020000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_842000000100,
     True.intro⟩

public theorem win_200003_80020000040 : Winning 30 0x200003 0x80020000040 :=
  nodePacked 37 2 false
    [(0xdfddd5ddddddcd94, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2002220202023208, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000080 : Winning 30 0x200003 0x80020000080 :=
  nodePacked 37 2 false
    [(0xdfddd5dddddddd5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000100 : Winning 30 0x200003 0x80020000100 :=
  nodePacked 37 2 false
    [(0xddddd5ddddddd0dc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022a00, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000200 : Winning 30 0x200003 0x80020000200 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0f7f0dfd8fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000800 : Winning 30 0x200003 0x80020000800 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xf7f0f7f0d7d8f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20700000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20d00000000000,
     True.intro⟩

public theorem win_200003_80020002000 : Winning 30 0x200003 0x80020002000 :=
  nodePacked 48 2 false
    [(0x5bded0de5bde5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420070084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.force 33 18 (.fork 41 45 61)))))),
    (0x202000000000, .force 61 41 (.force 3 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 53 57 (.fork 63 42 58)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0400000000000,
     True.intro⟩

public theorem win_200003_80020040000 : Winning 30 0x200003 0x80020040000 :=
  nodePacked 15 2 false
    [(0x7bde70575bda7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0x842187a884010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020080000 : Winning 30 0x200003 0x80020080000 :=
  nodePacked 37 2 false
    [(0xddddd5ddddd5dddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020100000 : Winning 30 0x200003 0x80020100000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0f7f0dfc8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020400000 : Winning 30 0x200003 0x80020400000 :=
  nodePacked 37 2 false
    [(0x7bde73df5b9e7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020800000 : Winning 30 0x200003 0x80020800000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0f7f0df58fff0, .force 3 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80021000000 : Winning 30 0x200003 0x80021000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0f7f0ded8fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80022000000 : Winning 30 0x200003 0x80022000000 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff47770ddd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80024000000 : Winning 30 0x200003 0x80024000000 :=
  nodePacked 12 2 false
    [(0x7777b3bbd0ddeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x888844440b020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80028000000 : Winning 30 0x200003 0x80028000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xf7f0f7f0d7d8f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20700000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20e00000000000,
     True.intro⟩

public theorem win_200003_80080000004 : Winning 30 0x200003 0x80080000004 :=
  nodePacked 25 3 false
    [(0xddddf5dd5dddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000040 : Winning 30 0x200003 0x80080000040 :=
  nodePacked 37 2 false
    [(0xdfddd5dd5ddddd9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000080 : Winning 30 0x200003 0x80080000080 :=
  nodePacked 37 2 false
    [(0xdfddd5dd7ddddd5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000100 : Winning 30 0x200003 0x80080000100 :=
  nodePacked 37 2 false
    [(0xdfddd5dd5ddddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000200 : Winning 30 0x200003 0x80080000200 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xfff0f7f17fd0fdf0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000400 : Winning 30 0x200003 0x80080000400 :=
  nodePacked 25 2 false
    [(0xddddf5dd5dddd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000800 : Winning 30 0x200003 0x80080000800 :=
  nodePacked 25 2 false
    [(0xd5ddf5dd55ddd5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808c00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_888400000000,
     True.intro⟩

public theorem win_200003_80080001000 : Winning 30 0x200003 0x80080001000 :=
  nodePacked 37 2 false
    [(0x7bde73de7bde6bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8401840104018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080002000 : Winning 30 0x200003 0x80080002000 :=
  nodePacked 51 2 false
    [(0x7002a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xfff0f7d17dd0dff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080040000 : Winning 30 0x200003 0x80080040000 :=
  nodePacked 25 2 false
    [(0xddddf5dd5dd9dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080080000 : Winning 30 0x200003 0x80080080000 :=
  nodePacked 25 2 false
    [(0xddddf5dd5555dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800700000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800e00000000,
     True.intro⟩

public theorem win_200003_80080100000 : Winning 30 0x200003 0x80080100000 :=
  nodePacked 37 2 false
    [(0xdfddd5dd7dcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080400000 : Winning 30 0x200003 0x80080400000 :=
  nodePacked 37 2 false
    [(0xddddd5dd7d9ddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80081000000 : Winning 30 0x200003 0x80081000000 :=
  nodePacked 25 2 false
    [(0xddddf5dd5cdddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80082000000 : Winning 30 0x200003 0x80082000000 :=
  nodePacked 37 2 false
    [(0x7bde73de70de7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x42000000d008420, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x8001840100010000, .force 5 53 (.force 9 13 (.force 41 61 (.force 3 2 (.force 6 12 (.force 7 4 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80084000000 : Winning 30 0x200003 0x80084000000 :=
  nodePacked 25 2 false
    [(0xddddf5dd09dddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022250002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80088000000 : Winning 30 0x200003 0x80088000000 :=
  nodePacked 25 2 false
    [(0xd5ddf5dd5555d5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [11, 19, 23, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808c00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800e00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800d00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_880c00000000,
     True.intro⟩

public theorem win_200003_800a0000000 : Winning 30 0x200003 0x800a0000000 :=
  nodePacked 37 2 false
    [(0xdfddd5dd0ddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_810001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100810000000100,
     True.intro⟩

public theorem win_200003_80100000100 : Winning 30 0x200003 0x80100000100 :=
  nodePacked 15 2 false
    [(0x18dc, .force 5 10 (.force 9 13 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x2620, .force 3 2 (.force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xfffff7feffdf4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000200 : Winning 30 0x200003 0x80100000200 :=
  nodePacked 25 2 false
    [(0xddddd5d0dddddddc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222a00002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x420020000, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.force 8 59 (.force 12 4 (.force 44 28 (.fork 38 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000800 : Winning 30 0x200003 0x80100000800 :=
  nodePacked 25 2 false
    [(0xd5ddf5dcd5ddd5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x220020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_808820000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_888020000000,
     True.intro⟩

public theorem win_200003_80100001000 : Winning 30 0x200003 0x80100001000 :=
  nodePacked 37 2 false
    [(0xdfddd5dcddddcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100002000 : Winning 30 0x200003 0x80100002000 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xfff4f7d0fdd0dff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x2402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100008000 : Winning 30 0x200003 0x80100008000 :=
  nodePacked 25 2 false
    [(0xddddf5dcdddd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80101000000 : Winning 30 0x200003 0x80101000000 :=
  nodePacked 25 2 false
    [(0xddddf5dcdcdddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80102000000 : Winning 30 0x200003 0x80102000000 :=
  nodePacked 15 2 false
    [(0x7bde73de79de7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80104000000 : Winning 30 0x200003 0x80104000000 :=
  nodePacked 25 2 false
    [(0xddddf5dcd9dddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
