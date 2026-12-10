module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_a0000000008002 : Winning 29 0x200029 0xa0000000008002 :=
  nodePacked 12 2 false
    [(0xff0fffffffdf6c04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_b0000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_e0000000008002,
     True.intro⟩

public theorem win_200029_a0000000800080 : Winning 29 0x200029 0xa0000000800080 :=
  nodePacked 39 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 47 31 (.force 35 43 (.fork 51 19 27))))),
    (0xbf50, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xff0fff7fff5f4000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_b22,
     True.intro⟩

public theorem win_200029_a0008000000080 : Winning 29 0x200029 0xa0008000000080 :=
  nodePacked 23 1 false
    [(0x7f0ff37fff5fff56, .fork 63 42 43),
    (0x80000c0000000000, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_d0001000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500049_70001000000010,
     True.intro⟩

public theorem win_200029_a0008000800000 : Winning 29 0x200029 0xa0008000800000 :=
  nodePacked 7 1 false
    [(0xff0fff7fff5f7356, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_b0008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_e0008000800000,
     True.intro⟩

public theorem win_200029_b0000000000010 : Winning 29 0x200029 0xb0000000000010 :=
  nodePacked 54 1 false
    [(0x3000020000400006, .force 15 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xd0df1efff0fffc0, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc2020c0000800000, .force 1 2 (.force 9 13 (.force 6 12 (.force 22 38 (.fork 41 60 61)))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_e44,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_4e40,
     True.intro⟩

public theorem win_200029_b0000000000040 : Winning 29 0x200029 0xb0000000000040 :=
  nodePacked 54 1 false
    [(0x3000020000400002, .force 15 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 15 10 (.force 14 12 (.force 31 47 (.force 26 16 (.fork 11 7 56))))))))))),
    (0x81010d1000900010, .force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.fork 60 22 51))))),
    (0x4e0ef0efff0fff80, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000000080 : Winning 29 0x200029 0xb0000000000080 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0xbf50, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xff0fff5fff1f4000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [22, 23, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_e21,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_8e20,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_2e20,
     True.intro⟩

public theorem win_200029_b0000000000100 : Winning 29 0x200029 0xb0000000000100 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.fork 7 4 11)))))),
    (0xbed0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff0fffffffdf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000000200 : Winning 29 0x200029 0xb0000000000200 :=
  nodePacked 54 1 false
    [(0x1000030000500006, .force 15 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x104f0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xee0b0c0000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 22 38 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000000400 : Winning 29 0x200029 0xb0000000000400 :=
  nodePacked 54 1 false
    [(0x1000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 4 7 (.fork 12 8 9)))))),
    (0x2306f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xcc09050000900000, .force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.fork 22 38 60))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 42 63 (.force 41 61 (.force 57 25 (.force 40 43 (.fork 60 20 51))))))),
    (0x20000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 6 38 (.force 12 9 (.fork 4 7 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000000800 : Winning 29 0x200029 0xb0000000000800 :=
  nodePacked 54 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 4 7 (.fork 12 8 9)))))),
    (0xd7d0, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xff0fffffffdf2000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000001000 : Winning 29 0x200029 0xb0000000001000 :=
  nodePacked 54 1 false
    [(0x8000040000000006, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0x30000b1000900010, .force 2 1 (.force 10 15 (.force 42 63 (.force 58 26 (.fork 62 22 50))))),
    (0x4f0ff0efff0fefc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 13 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000008000 : Winning 29 0x200029 0xb0000000008000 :=
  nodePacked 54 1 false
    [(0x3202000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 4 7 (.fork 12 8 9)))))),
    (0xd0df1ffff0f7fd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0000c0000900000, .force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.fork 60 22 51))))),
    (0x20000400000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000040000 : Winning 29 0x200029 0xb0000000040000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0xd7d0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff0fffffffdb2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000000800000 : Winning 29 0x200029 0xb0000000800000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 22 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 9 25)))))))),
    (0xd750, .force 1 2 (.force 42 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xff0fff7fff5f2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_e22,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_2e02,
     True.intro⟩

public theorem win_200029_b0000080000000 : Winning 29 0x200029 0xb0000080000000 :=
  nodePacked 54 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 4 7 (.fork 12 8 9)))))),
    (0xfed0, .force 63 42 (.force 23 43 (.force 1 2 (.force 41 61 (.fork 22 20 60))))),
    (0xff0fffff7fdf0100, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0000200000000 : Winning 29 0x200029 0xb0000200000000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0xbf50, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xff0ffffdffdf4080, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0008000000000 : Winning 29 0x200029 0xb0008000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0xfe50, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff0fff7fff5f0100, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [7, 23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_2e20,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_2e02,
     True.intro⟩

public theorem win_200029_b4000000000000 : Winning 29 0x200029 0xb4000000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0x400400d7d0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xff0bffbffbdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000000010 : Winning 29 0x200029 0xe0000000000010 :=
  nodePacked 52 1 false
    [(0x7f0ff3dfff0f7046, .force 15 10 (.force 7 11 (.force 22 37 (.force 23 20 (.fork 63 42 43))))),
    (0x2000808f80, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000500000, .force 1 2 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000000080 : Winning 29 0x200029 0xe0000000000080 :=
  nodePacked 52 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))),
    (0x4f0ff07fff0fff50, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xb0000f0000500000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6)))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_b8800000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_d8800000,
     True.intro⟩

public theorem win_200029_e0000000000100 : Winning 29 0x200029 0xe0000000000100 :=
  nodePacked 52 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 7 37 (.fork 15 10 11))))),
    (0xbed0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0fffffffdf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000000200 : Winning 29 0x200029 0xe0000000000200 :=
  nodePacked 52 1 false
    [(0x70000b0000900006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 7 11 22)))))),
    (0xf0ff0ffff0ffdd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000400000, .force 1 2 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000000400 : Winning 29 0x200029 0xe0000000000400 :=
  nodePacked 52 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 7 (.force 41 60 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))),
    (0x2302f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xcc0d050000900000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 37 (.fork 41 60 61)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 20 36 (.force 40 60 (.force 41 61 (.fork 42 43 63)))))))),
    (0x1000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 20 36 (.force 23 22 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000000800 : Winning 29 0x200029 0xe0000000000800 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 7 (.fork 23 20 43))))))),
    (0xd7d0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xff0fffffffdf2000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000001000 : Winning 29 0x200029 0xe0000000001000 :=
  nodePacked 52 1 false
    [(0xff0fffcfff0f6006, .force 15 10 (.force 7 11 (.force 22 37 (.force 20 23 (.fork 4 6 36))))),
    (0x3000808fd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x500000, .force 15 10 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 56 41 (.fork 48 37 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000008000 : Winning 29 0x200029 0xe0000000008000 :=
  nodePacked 52 1 false
    [(0x7202000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 7 37 (.force 4 6 (.force 12 8 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))),
    (0xd0df1ffff0f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x100000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 22 (.force 48 56 (.force 32 16 (.force 33 18 (.fork 37 45 47))))))))),
    (0x400000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 48 56 (.force 32 16 (.force 33 18 (.fork 37 45 47))))))))),
    (0x800000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000e0000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 20 (.force 48 24 (.force 16 32 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000040000 : Winning 29 0x200029 0xe0000000040000 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 22 37 (.force 23 20 (.fork 63 42 43))))),
    (0xd7d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xff0fffffffdb2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000000800000 : Winning 29 0x200029 0xe0000000800000 :=
  nodePacked 52 1 false
    [(0x6, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 7 11 22)))))),
    (0xbe50, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xff0fff7fff5f4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_b8800000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_e8800000,
     True.intro⟩

public theorem win_200029_e0000002000000 : Winning 29 0x200029 0xe0000002000000 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 22 37 (.force 20 23 (.fork 60 40 41))))),
    (0xbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xff0ffffffddf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000080000000 : Winning 29 0x200029 0xe0000080000000 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 22 37 (.force 23 20 (.fork 63 42 43))))),
    (0xbed0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0fffff7fdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0000200000000 : Winning 29 0x200029 0xe0000200000000 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 22 37 (.force 20 23 (.fork 60 40 41))))),
    (0xbed0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xff0ffffdffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0008000000000 : Winning 29 0x200029 0xe0008000000000 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 22 37 (.force 20 23 (.fork 4 6 36))))),
    (0xbe50, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xff0fff7fff5f4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [7, 23] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_d8800000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_e8800000,
     True.intro⟩

public theorem win_200029_e4000000000000 : Winning 29 0x200029 0xe4000000000000 :=
  nodePacked 52 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 22 37 (.force 20 23 (.fork 60 40 41))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xbb0bffffffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [58, 62] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_80088800800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_800000088800800,
     True.intro⟩

public theorem win_200029_100000000070000 : Winning 29 0x200029 0x100000000070000 :=
  nodePacked 19 1 false
    [(0x7aff70ff73507bd6, .force 15 10 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x84008f008c808400, .force 1 2 (.force 51 35 (.force 37 53 (.force 13 9 (.force 25 49 (.force 22 28 (.force 7 52 (.force 6 4 (.fork 38 12 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000000b0000 : Winning 29 0x200029 0x1000000000b0000 :=
  nodePacked 18 1 false
    [(0xfedeffddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100002001000100 : Winning 29 0x200029 0x100002001000100 :=
  nodePacked 40 1 false
    [(0x6efff0dffe8ffed6, .force 42 63 (.force 41 43 (.fork 60 20 22))),
    (0x90000e0000500000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100012000000100 : Winning 29 0x200029 0x100012000000100 :=
  nodePacked 24 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x200000200bed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfefdfedffcdf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100020004000010 : Winning 29 0x200029 0x100020004000010 :=
  nodePacked 11 1 false
    [(0xfefffdfffbdf7346, .fork 15 7 10),
    (0x8080, .force 1 2 (.force 9 13 (.force 8 10 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 12 6 38)))))))),
    (0x400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 15 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100020004000040 : Winning 29 0x200029 0x100020004000040 :=
  nodePacked 11 1 false
    [(0xfefffdfffbdf7316, .fork 15 7 10),
    (0x8080, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 15 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100020004001000 : Winning 29 0x200029 0x100020004001000 :=
  nodePacked 11 1 false
    [(0xfefffdfffbdf6356, .fork 15 7 10),
    (0x8080, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 17 29 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 51 34 55))))))))),
    (0x400, .force 2 1 (.force 7 15 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_101000001000100 : Winning 29 0x200029 0x101000001000100 :=
  nodePacked 40 1 false
    [(0x2000020010510006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xcefefcefee8eeed0, .force 60 20 (.force 1 2 (.fork 41 22 61)))]
    [12, 36, 60] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408048_a000000020003,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408048_a000400020002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200408048_b000000020002,
     True.intro⟩

public theorem win_200029_101000001001000 : Winning 29 0x200029 0x101000001001000 :=
  nodePacked 36 1 false
    [(0x60000e0000d00006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 15 10 11))))),
    (0xeeef0effe0feed0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [8, 40, 52, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000b00000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000e00000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1000a00080008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_9000a00000008,
     True.intro⟩

public theorem win_200029_101001000001000 : Winning 29 0x200029 0x101001000001000 :=
  nodePacked 24 1 false
    [(0x6000020000500006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 23 19 43)))))),
    (0xeeef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0000800000, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_7000200000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_d000200000008,
     True.intro⟩

public theorem win_200029_101020000000800 : Winning 29 0x200029 0x101020000000800 :=
  nodePacked 26 1 false
    [(0x6aeef9fffbdf73d6, .force 10 15 (.fork 42 58 63)),
    (0x8000040000000400, .force 16 31 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))))))))),
    (0x8000, .force 2 1 (.force 53 37 (.force 42 63 (.force 10 58 (.force 6 14 (.force 4 7 (.fork 12 8 9))))))),
    (0x400000000000000, .force 2 1 (.force 53 37 (.force 42 63 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_1000202240000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_1000222040000000,
     True.intro⟩

public theorem win_200029_101020004000000 : Winning 29 0x200029 0x101020004000000 :=
  nodePacked 11 1 false
    [(0xeeeefdfffbdf7356, .fork 15 7 10),
    (0x8080, .force 37 53 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 10))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 15))))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200829_111020004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200829_1101020004000000,
     True.intro⟩

public theorem win_200029_108000002001000 : Winning 29 0x200029 0x108000002001000 :=
  nodePacked 38 1 false
    [(0x7677ffbffddf6306, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x8880000000008cd0, .force 37 53 (.force 1 2 (.force 41 61 (.force 35 44 (.force 33 45 (.force 48 18 (.fork 32 16 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_108000008008000 : Winning 29 0x200029 0x108000008008000 :=
  nodePacked 39 1 false
    [(0x70000f0000500006, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xef7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000000000, .force 37 53 (.force 38 36 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_108004000001000 : Winning 29 0x200029 0x108004000001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xdcf7fdbffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_108008000008000 : Winning 29 0x200029 0x108008000008000 :=
  nodePacked 27 1 false
    [(0x2002204202023206, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0xded5dd1df5dd4dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))),
    (0x20022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_111000000001000 : Winning 29 0x200029 0x111000000001000 :=
  nodePacked 60 1 false
    [(0x2000020000000006, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0xceeefdeffe9fefd0, .force 1 2 (.fork 41 22 61)),
    (0x400000, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_52440000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_424c0000,
     True.intro⟩

public theorem win_200029_111000000040000 : Winning 29 0x200029 0x111000000040000 :=
  nodePacked 60 1 false
    [(0x6eeef0ffff0bffd6, .force 63 42 (.force 23 43 (.fork 20 22 40))),
    (0x80000f0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_111000200000000 : Winning 29 0x200029 0x111000200000000 :=
  nodePacked 60 1 false
    [(0x6e0ef2ddfe0ffed6, .force 20 40 (.force 23 22 (.force 37 53 (.fork 63 42 43)))),
    (0x80e00d2001d00100, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_111020000000000 : Winning 29 0x200029 0x111020000000000 :=
  nodePacked 60 1 false
    [(0x6eeef0dffa0ff656, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0x82001000180, .force 2 1 (.force 42 63 (.force 22 62 (.fork 20 23 40)))),
    (0x8000050000d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_200040448000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_1000000040448000,
     True.intro⟩

public theorem win_200029_120000001000100 : Winning 29 0x200029 0x120000001000100 :=
  nodePacked 40 1 false
    [(0x3000020010510006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xcedffcffee8efed0, .force 1 2 (.force 60 20 (.fork 41 22 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_120010000000100 : Winning 29 0x200029 0x120010000000100 :=
  nodePacked 24 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 31 47 (.force 26 16 (.fork 27 25 59))))))),
    (0xbed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfedffefffedf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000000b000 : Winning 29 0x200029 0x20000000000b000 :=
  nodePacked 14 1 false
    [(0x20000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdddd0ffdf8f0fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x70222b0000500000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 42 63 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000040000000000, .force 2 1 (.force 6 10 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000000d000 : Winning 29 0x200029 0x20000000000d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xfdffffffffdf0dd0, .fork 1 2 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000000e000 : Winning 29 0x200029 0x20000000000e000 :=
  nodePacked 12 1 false
    [(0xfdffffffffdf0c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200000000070000 : Winning 29 0x200029 0x200000000070000 :=
  nodePacked 19 1 false
    [(0x79ff73de73507bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x84008c218c800000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000000000b0000 : Winning 29 0x200029 0x2000000000b0000 :=
  nodePacked 18 1 false
    [(0x79de7bdcffd0ffd6, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0x8421842300000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200002004008000 : Winning 29 0x200029 0x200002004008000 :=
  nodePacked 48 1 false
    [(0x400006, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0xfdf4ffd0bb907fd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000f400f0000, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200004004004000 : Winning 29 0x200029 0x200004004004000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xdfbb8bfbb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000430040d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200007000000000 : Winning 29 0x200029 0x200007000000000 :=
  nodePacked 39 1 false
    [(0x7d7ff30fff5f7056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80080000008f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
